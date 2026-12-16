# nvarray full benchmark (arm64, darwin)

**2026-12-15 17:06 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1921/1997**
Median nvarray vs NumPy: **2.78× faster** · Average nvarray vs NumPy: **4.42× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 8,209.0 | 19,937.5 | 2.43× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 8,416.5 | 20,000.0 | 2.38× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,964.6 | 9,085.4 | 2.29× slower |
| exp **NumPy wins** | 1,024 elements | 2,752.1 | 6,101.7 | 2.22× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, contiguous | 2,625.0 | 5,291.0 | 2.02× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,392.5 | 14,645.0 | 1.75× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 833.5 | 1.67× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,757.7 | 5,875.2 | 1.56× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,479.5 | 11,458.0 | 1.53× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 3,500.0 | 5,250.0 | 1.50× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, reversed | 3,520.5 | 5,250.0 | 1.49× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,625.0 | 11,333.0 | 1.49× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,375.0 | 10,833.5 | 1.47× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,646.0 | 11,125.0 | 1.46× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.2 | 412.5 | 1.36× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 3,764.6 | 5,104.2 | 1.36× slower |
| unique with inverse indices **NumPy wins** | 512 elements, float64, contiguous | 11,604.5 | 15,417.0 | 1.33× slower |
| unique with inverse indices **NumPy wins** | 512 elements, float64, reversed | 11,687.0 | 15,500.0 | 1.33× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 3,770.8 | 4,983.3 | 1.32× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 4,708.3 | 6,054.2 | 1.29× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,375.0 | 11,916.0 | 1.27× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,583.0 | 12,125.0 | 1.27× slower |
| log **NumPy wins** | 1,024 elements | 3,246.5 | 4,074.6 | 1.26× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,125.0 | 11,333.0 | 1.24× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,417.0 | 11,458.0 | 1.22× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,375.0 | 11,333.0 | 1.21× slower |
| sin **NumPy wins** | 1,024 elements | 2,770.0 | 3,324.9 | 1.20× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 4,750.0 | 5,685.4 | 1.20× slower |
| cos **NumPy wins** | 1,024 elements | 2,847.8 | 3,406.3 | 1.20× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,625.0 | 11,416.0 | 1.19× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,125.0 | 12,000.0 | 1.19× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, reversed | 709.0 | 834.0 | 1.18× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 583.0 | 1.17× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 5,195.8 | 6,056.3 | 1.17× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,086.5 | 5,911.0 | 1.16× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,334.0 | 11,958.0 | 1.16× slower |
| log2 **NumPy wins** | 1,024 elements | 3,302.7 | 3,815.0 | 1.16× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,354.5 | 11,917.0 | 1.15× slower |
| log10 **NumPy wins** | 1,024 elements | 3,573.1 | 4,074.2 | 1.14× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 4,529.2 | 5,104.2 | 1.13× slower |
| 2D log2 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 520.5 | 583.0 | 1.12× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 4,704.2 | 5,193.7 | 1.10× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 312.5 | 341.7 | 1.09× slower |
| 2D sin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 458.0 | 500.0 | 1.09× slower |
| 2D cos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 458.0 | 500.0 | 1.09× slower |
| Output reuse: arcsinh **NumPy wins** | 8 × 3, float64 | 412.5 | 450.0 | 1.09× slower |
| expm1 **NumPy wins** | 1,024 elements | 3,233.3 | 3,495.0 | 1.08× slower |
| 2D log10 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 542.0 | 583.0 | 1.08× slower |
| Output reuse: log10 **NumPy wins** | 8 × 3, float64 | 320.9 | 341.7 | 1.06× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 22,104.5 | 23,209.0 | 1.05× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, transposed-strided | 2,625.0 | 2,750.0 | 1.05× slower |
| sinh **NumPy wins** | 1,024 elements | 3,496.7 | 3,656.5 | 1.05× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,108.3 | 8,470.9 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 917.0 | 958.0 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 22,333.0 | 23,312.5 | 1.04× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,291.5 | 12,792.0 | 1.04× slower |
| Output reuse: expm1 **NumPy wins** | 8 × 3, float64 | 312.5 | 325.0 | 1.04× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 10,670.8 | 11,050.0 | 1.04× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,875.0 | 12,292.0 | 1.04× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 1,708.5 | 1,750.0 | 1.02× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,083.5 | 12,333.0 | 1.02× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 331.3 | 337.5 | 1.02× slower |
| arcsinh **NumPy wins** | 1,024 elements | 7,271.2 | 7,402.7 | 1.02× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 2,667.0 | 2,709.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 59.0 | 59.8 | 1.01× slower |
| Output reuse: log2 **NumPy wins** | 8 × 3, float64 | 323.0 | 327.1 | 1.01× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,708.0 | 12,833.0 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,678.0 | 7,753.4 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,677.2 | 7,751.9 | 1.01× slower |
| sin out **NumPy wins** | 512 elements | 1,770.8 | 1,783.3 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 59.0 | 59.2 | 1.00× slower |
| 2D expm1 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.0 | 542.0 | 1.00× slower |
| 2D sinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.5 | 542.0 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| ascontiguousarray | 3 elements | 59.4 | 59.4 | same speed |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 583.0 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,012.5 | 9,954.2 | 1.01× faster |
| ascontiguousarray | 1,024 elements | 59.6 | 59.2 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.1 | 5,437.5 | 1.01× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 341.6 | 1.01× faster |
| Output reuse: sinh | 8 × 3, float64 | 333.3 | 327.1 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,091.7 | 11,866.7 | 1.02× faster |
| Arguments: asarray copy | 512 × 3, float64 | 106.2 | 104.2 | 1.02× faster |
| Array protocol: reversed | 3 int64 elements | 202.5 | 197.3 | 1.03× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 604.5 | 583.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 212.9 | 205.1 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.5 | 12,833.0 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 9,458.0 | 1.04× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,841.7 | 5,604.2 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 9,229.5 | 1.04× faster |
| tan | 1,024 elements | 3,559.6 | 3,407.8 | 1.04× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,666.5 | 8,292.0 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,500.0 | 8,125.0 | 1.05× faster |
| arctan | 1,024 elements | 3,984.0 | 3,776.3 | 1.06× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 5,862.5 | 1.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 12,791.5 | 1.06× faster |
| arccos | 1,024 elements | 4,173.7 | 3,912.8 | 1.07× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 325.0 | 1.08× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 541.0 | 500.0 | 1.08× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,295.8 | 3,041.6 | 1.08× faster |
| Output reuse: maximum | 512 × 3, float64 | 966.7 | 891.7 | 1.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,837.5 | 7,229.2 | 1.08× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,454.2 | 3,181.2 | 1.09× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.9 | 1.09× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.9 | 891.6 | 1.09× faster |
| Array method: tolist | 3 elements | 110.4 | 101.1 | 1.09× faster |
| divmod | 1,024 elements | 5,210.6 | 4,752.7 | 1.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 604.5 | 1.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,583.0 | 1.11× faster |
| Array method: tolist | 1,024 elements | 11,932.9 | 10,783.3 | 1.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 1,916.5 | 1.11× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.5 | 9,458.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,293.1 | 46,578.1 | 1.12× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,792.0 | 3,375.0 | 1.12× faster |
| Output reuse: sin | 8 × 3, float64 | 310.4 | 275.0 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 95.9 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 65,778.1 | 57,910.8 | 1.14× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 275.0 | 1.14× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.4 | 5,850.0 | 1.14× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.0 | 11,584.0 | 1.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,458.5 | 8,292.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,321.2 | 51,028.7 | 1.14× faster |
| Array method: transpose | 1,024 elements | 149.8 | 130.0 | 1.15× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 7,916.0 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,417.0 | 11,583.0 | 1.16× faster |
| Array method: transpose | 3 elements | 152.9 | 131.9 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 2,083.5 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 2,083.0 | 1.16× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,166.5 | 7,895.5 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 2,042.0 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,643.7 | 38,369.4 | 1.16× faster |
| hypot | 1,024 elements | 2,275.0 | 1,953.0 | 1.16× faster |
| log1p | 1,024 elements | 4,583.3 | 3,932.9 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,254.3 | 1,075.9 | 1.17× faster |
| Output reuse: tan | 8 × 3, float64 | 320.9 | 275.0 | 1.17× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,512.5 | 1,295.8 | 1.17× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.6 | 291.6 | 1.17× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,285.4 | 5,312.5 | 1.18× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,270.5 | 1,916.0 | 1.19× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,679.2 | 7,318.8 | 1.19× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,375.0 | 2,845.9 | 1.19× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,479.0 | 2,084.0 | 1.19× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 770.5 | 1.19× faster |
| floor divide | 1,024 elements | 5,154.0 | 4,329.0 | 1.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,291.0 | 1,916.0 | 1.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,145.5 | 958.0 | 1.20× faster |
| random.seed | seed value | 1,483.1 | 1,223.3 | 1.21× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 7,210.4 | 1.21× faster |
| Output reuse: stack | 512 × 3, float64 | 6,137.5 | 5,039.5 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,758.3 | 5,545.8 | 1.22× faster |
| arctan2 | 1,024 elements | 6,870.0 | 5,630.3 | 1.22× faster |
| Output reuse: isinf | 512 × 3, float64 | 412.5 | 337.5 | 1.22× faster |
| Array method: prod | 1,024 elements | 1,747.3 | 1,418.1 | 1.23× faster |
| Array method: ravel | 3 elements | 96.5 | 78.3 | 1.23× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 337.5 | 1.23× faster |
| vecdot | 1,024 elements | 629.6 | 506.9 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 169.4 | 135.8 | 1.25× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 833.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 760.4 | 604.2 | 1.26× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,437.5 | 8,291.5 | 1.26× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 7,875.0 | 1.26× faster |
| fromiter | 1,024 elements | 11,796.9 | 9,310.6 | 1.27× faster |
| Array method: ravel | 1,024 elements | 99.0 | 78.1 | 1.27× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,354.2 | 1,066.7 | 1.27× faster |
| arcsin | 1,024 elements | 4,504.4 | 3,544.0 | 1.27× faster |
| Arguments: fromiter count | 512 Python integers | 6,104.1 | 4,777.0 | 1.28× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,750.0 | 5,270.8 | 1.28× faster |
| concatenate | 3 elements | 390.4 | 304.8 | 1.28× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 583.0 | 1.29× faster |
| Output reuse: square | 512 × 3, float64 | 439.6 | 341.7 | 1.29× faster |
| mod | 1,024 elements | 5,223.3 | 4,042.7 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 133.5 | 103.3 | 1.29× faster |
| Array method: reshape | 1,024 elements | 141.3 | 108.3 | 1.30× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 709.0 | 541.5 | 1.31× faster |
| remainder | 1,024 elements | 5,192.7 | 3,962.3 | 1.31× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 4,166.0 | 1.32× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 204.2 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 500.0 | 1.33× faster |
| zeros | 1,024 elements | 241.8 | 179.6 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,639.5 | 11,608.3 | 1.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,616.7 | 11,562.5 | 1.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,750.0 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,875.0 | 11,677.1 | 1.36× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 812.5 | 593.8 | 1.37× faster |
| squeeze | 1 × 3 | 193.5 | 141.0 | 1.37× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,292.0 | 3,125.0 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 687.5 | 500.0 | 1.38× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.9 | 287.5 | 1.38× faster |
| Output reuse: square | 8 × 3, float64 | 258.3 | 187.5 | 1.38× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,917.0 | 7,916.0 | 1.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 816.7 | 591.7 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.5 | 1,750.0 | 1.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 1,750.0 | 1.38× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,195.8 | 864.5 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,487.8 | 1,075.5 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 542.0 | 1.38× faster |
| concatenate | 1,024 elements | 695.0 | 501.5 | 1.39× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,708.0 | 1.39× faster |
| right shift | 1,024 elements | 487.7 | 349.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 2,084.0 | 1.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,458.0 | 1,750.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,125.0 | 1.41× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 6,333.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,895.5 | 2,042.0 | 1.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 6,312.5 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.5 | 2,083.0 | 1.42× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,333.0 | 1.42× faster |
| Output reuse: logical not | 512 × 3, float64 | 800.0 | 562.5 | 1.42× faster |
| integer maximum | 1,024 elements, int64 | 505.0 | 355.0 | 1.42× faster |
| float64 | scalar 1,024 | 88.3 | 61.9 | 1.43× faster |
| left shift | 1,024 elements | 469.7 | 329.2 | 1.43× faster |
| integer minimum | 1,024 elements, int64 | 506.9 | 355.1 | 1.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.0 | 2,125.0 | 1.43× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 2,125.0 | 1.43× faster |
| float64 | scalar 3 | 88.3 | 61.7 | 1.43× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 6,250.0 | 1.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,729.5 | 3,292.0 | 1.44× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 304.2 | 1.44× faster |
| divide | 1,024 elements | 481.5 | 333.4 | 1.44× faster |
| true divide | 1,024 elements | 481.2 | 333.1 | 1.44× faster |
| Output reuse: trunc | 512 × 3, float64 | 439.5 | 304.2 | 1.44× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 181.3 | 1.45× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.6 | 304.2 | 1.45× faster |
| Output reuse: round | 512 × 3, float64 | 802.1 | 550.0 | 1.46× faster |
| Output reuse: divmod | 8 × 3, float64 | 820.9 | 562.5 | 1.46× faster |
| operator.left shift | 1,024 elements | 474.0 | 323.8 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,072.8 | 1,414.9 | 1.46× faster |
| nvarray | 1,024 elements | 236.9 | 161.4 | 1.47× faster |
| operator.right shift | 1,024 elements | 505.0 | 343.8 | 1.47× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.5 | 562.5 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,606.0 | 1,078.1 | 1.49× faster |
| Array method: reshape | 3 elements | 141.2 | 94.4 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 875.0 | 584.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 583.5 | 1.50× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,333.0 | 1.50× faster |
| atleast 1d | 1,024 elements | 158.5 | 105.4 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,725.0 | 2,475.0 | 1.51× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 250.0 | 166.0 | 1.51× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 166.0 | 1.51× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.3 | 220.9 | 1.51× faster |
| logical xor | 1,024 elements | 974.8 | 644.2 | 1.51× faster |
| atleast 1d | 3 elements | 159.8 | 105.6 | 1.51× faster |
| frombuffer.writable | 1,024 elements | 142.9 | 94.4 | 1.51× faster |
| frombuffer.writable | 3 elements | 143.3 | 94.4 | 1.52× faster |
| sqrt | 1,024 elements | 596.8 | 393.1 | 1.52× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 216.7 | 1.52× faster |
| flip | 3 elements | 268.5 | 176.2 | 1.52× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 679.1 | 1.53× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,125.0 | 2,042.0 | 1.53× faster |
| flip | 1,024 elements | 267.9 | 175.0 | 1.53× faster |
| repeat | 1,024 elements | 1,265.0 | 823.1 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.0 | 2,250.0 | 1.54× faster |
| operator.floordiv | 1,024 elements | 1,619.0 | 1,052.7 | 1.54× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,770.5 | 6,333.0 | 1.54× faster |
| integer divmod | 1,024 elements, int64 | 2,231.9 | 1,445.8 | 1.54× faster |
| Output reuse: rint | 512 × 3, float64 | 431.2 | 279.1 | 1.54× faster |
| Output reuse: abs | 512 × 3, float64 | 441.7 | 285.5 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 1,750.0 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 175.0 | 1.55× faster |
| maximum | 1,024 elements | 495.9 | 319.2 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| prod | 1,024 elements | 2,156.7 | 1,383.3 | 1.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 6,250.0 | 1.56× faster |
| Output reuse: invert | 512 × 3, int64 | 429.2 | 275.0 | 1.56× faster |
| operator.divmod | 1,024 elements | 2,241.7 | 1,435.8 | 1.56× faster |
| Output reuse: negative | 512 × 3, float64 | 445.8 | 285.5 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,667.0 | 1,708.0 | 1.56× faster |
| iterable | 3 elements | 92.5 | 59.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,750.0 | 1.57× faster |
| sqrt out | 512 elements | 439.5 | 279.2 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.0 | 1,770.5 | 1.58× faster |
| minimum | 1,024 elements | 496.3 | 314.4 | 1.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,291.0 | 2,083.5 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,042.0 | 1,916.5 | 1.59× faster |
| Arguments: fromiter count | 8 Python integers | 437.5 | 275.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 1,833.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,084.0 | 1,937.5 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 1,333.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,062.5 | 1,292.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 379.2 | 237.5 | 1.60× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 562.5 | 1.60× faster |
| iterable | 1,024 elements | 94.6 | 59.0 | 1.60× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,479.5 | 3,417.0 | 1.60× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 158.3 | 1.61× faster |
| empty | 1,024 elements | 143.2 | 88.8 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.5 | 1,833.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,959.0 | 1,833.0 | 1.61× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 270.5 | 167.0 | 1.62× faster |
| Output reuse: power | 8 × 3, float64 | 575.0 | 354.2 | 1.62× faster |
| add | 1,024 elements | 453.5 | 279.1 | 1.62× faster |
| var | 1,024 elements | 5,158.1 | 3,165.6 | 1.63× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 270.5 | 166.0 | 1.63× faster |
| subtract | 1,024 elements | 450.7 | 275.7 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,833.0 | 1.64× faster |
| nvarray | 3 elements | 122.9 | 74.8 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,395.5 | 2,667.0 | 1.65× faster |
| multiply | 1,024 elements | 452.7 | 274.6 | 1.65× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 687.5 | 416.5 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,542.0 | 2,750.0 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 1,918.0 | 1,160.0 | 1.65× faster |
| isnan | 1,024 elements | 383.8 | 232.1 | 1.65× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 895.5 | 541.5 | 1.65× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,095.8 | 1,266.7 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,562.5 | 2,750.0 | 1.66× faster |
| isinf | 1,024 elements | 386.9 | 232.9 | 1.66× faster |
| zeros | 3 elements | 122.4 | 73.5 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| pow | 3 elements | 272.0 | 162.9 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 675.0 | 404.2 | 1.67× faster |
| power | 3 elements | 272.0 | 162.7 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,792.0 | 1.67× faster |
| square | 3 elements | 230.4 | 137.1 | 1.68× faster |
| square | 1,024 elements | 399.0 | 237.1 | 1.68× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,160.5 | 1,283.3 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,667.0 | 6,312.5 | 1.69× faster |
| empty | 3 elements | 117.8 | 69.7 | 1.69× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,729.5 | 6,333.0 | 1.69× faster |
| var | 3 elements | 4,404.4 | 2,596.5 | 1.70× faster |
| Array method: copy | 1,024 elements | 336.9 | 198.6 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 417.0 | 1.70× faster |
| array | 3 elements | 223.0 | 131.2 | 1.70× faster |
| where(condition): 2d | 8 × 2 | 425.0 | 250.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 417.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,645.5 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 416.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 416.0 | 1.70× faster |
| frombuffer | 1,024 elements | 159.6 | 93.3 | 1.71× faster |
| frombuffer | 3 elements | 159.4 | 93.1 | 1.71× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 650.0 | 379.2 | 1.71× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 379.2 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,750.0 | 1.71× faster |
| ndim | 1,024 elements | 120.4 | 70.2 | 1.72× faster |
| sin out | 8 elements | 264.5 | 154.1 | 1.72× faster |
| ndim | 3 elements | 120.6 | 70.2 | 1.72× faster |
| Array method: flatten | 1,024 elements | 343.8 | 200.1 | 1.72× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 648.0 | 377.1 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,479.5 | 2,604.5 | 1.72× faster |
| where(condition): 1d | 8 elements | 258.3 | 150.0 | 1.72× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,846.4 | 1,071.5 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,604.5 | 2,667.0 | 1.73× faster |
| trunc | 1,024 elements | 408.8 | 235.6 | 1.74× faster |
| integer mod | 1,024 elements, int64 | 1,835.3 | 1,057.6 | 1.74× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 479.5 | 1.74× faster |
| diagonal | 32 × 32 | 400.6 | 230.4 | 1.74× faster |
| diagonal | 1 × 3 | 399.4 | 229.6 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 167.0 | 1.74× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| integer remainder | 1,024 elements, int64 | 1,835.5 | 1,048.8 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,417.0 | 5,375.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,417.0 | 2,520.5 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 166.5 | 1.75× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.9 | 154.2 | 1.76× faster |
| trunc | 3 elements | 236.9 | 134.4 | 1.76× faster |
| around.decimals | 1,024 elements | 1,977.5 | 1,120.2 | 1.77× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 537.5 | 304.2 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,645.5 | 5,458.0 | 1.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,500.0 | 5,375.0 | 1.77× faster |
| fromiter | 3 elements | 345.4 | 195.4 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,833.0 | 5,562.5 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,989.5 | 5,631.3 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,034.2 | 1,710.0 | 1.77× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 375.0 | 1.78× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 733.4 | 412.5 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| interp | 1,024 elements | 4,956.3 | 2,769.8 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,625.0 | 2,583.0 | 1.79× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,716.7 | 17,135.4 | 1.79× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,291.0 | 1,833.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 417.0 | 1.80× faster |
| round.decimals | 1,024 elements | 2,013.1 | 1,118.7 | 1.80× faster |
| Arguments: take clip | 8 × 3, float64 | 720.9 | 400.0 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 416.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 416.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| linalg.norm | 1,024 elements | 816.2 | 451.6 | 1.81× faster |
| array split | 1,024 elements | 3,515.4 | 1,941.5 | 1.81× faster |
| sqrt out | 8 elements | 241.7 | 133.3 | 1.81× faster |
| Output reuse: left shift | 512 × 3, int64 | 650.0 | 358.4 | 1.81× faster |
| Output reuse: right shift | 512 × 3, int64 | 650.0 | 358.4 | 1.81× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,275.0 | 700.0 | 1.82× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 141.7 | 1.82× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 141.7 | 1.82× faster |
| Output reuse: positive | 8 × 3, float64 | 258.4 | 141.7 | 1.82× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 143.8 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.5 | 1,208.0 | 1.83× faster |
| logical not | 1,024 elements | 639.4 | 349.2 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 916.0 | 500.0 | 1.83× faster |
| Output reuse: sqrt | 8 × 3, float64 | 252.0 | 137.5 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 375.0 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,250.0 | 1.83× faster |
| Array method: copy | 3 elements | 168.2 | 91.4 | 1.84× faster |
| Output reuse: floor divide | 8 × 3, float64 | 529.2 | 287.5 | 1.84× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 337.5 | 183.3 | 1.84× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 135.5 | 1.85× faster |
| Array method: flatten | 3 elements | 174.5 | 94.5 | 1.85× faster |
| arange | 1,024 elements | 425.2 | 229.8 | 1.85× faster |
| fmin | 1,024 elements | 507.9 | 272.9 | 1.86× faster |
| fmax | 1,024 elements | 505.6 | 271.5 | 1.86× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,247.9 | 16,779.1 | 1.86× faster |
| isfinite | 1,024 elements | 375.6 | 201.5 | 1.86× faster |
| Output reuse: fmax | 512 × 3, float64 | 816.6 | 437.5 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 816.6 | 437.5 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 816.7 | 437.5 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,187.5 | 1,167.0 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 133.3 | 1.88× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 354.5 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 354.5 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 354.5 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,375.0 | 5,500.0 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 185.4 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| floor | 1,024 elements | 400.0 | 211.5 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,479.5 | 5,541.0 | 1.89× faster |
| mod | 3 elements | 268.1 | 141.7 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,937.5 | 5,250.0 | 1.89× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,000.0 | 5,271.0 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.5 | 417.0 | 1.90× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,566.7 | 825.0 | 1.90× faster |
| remainder | 3 elements | 269.1 | 141.7 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 417.0 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 416.0 | 1.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 416.0 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 416.0 | 1.90× faster |
| split | 1,024 elements | 3,830.2 | 2,009.4 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 459.0 | 1.91× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| Output reuse: isinf | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 275.0 | 1.91× faster |
| Output reuse: take | 8 × 3, float64 | 1,010.4 | 529.1 | 1.91× faster |
| normalize | 1,024 elements | 1,454.2 | 759.4 | 1.91× faster |
| fmin.different | 1,024 elements | 479.6 | 250.0 | 1.92× faster |
| ceil | 1,024 elements | 405.4 | 211.3 | 1.92× faster |
| size | 3 elements | 144.0 | 75.0 | 1.92× faster |
| atleast 2d | 1,024 elements | 302.7 | 157.5 | 1.92× faster |
| rint | 1,024 elements | 400.0 | 208.1 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,208.0 | 1,667.0 | 1.92× faster |
| size | 1,024 elements | 144.4 | 75.0 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,208.5 | 1,666.0 | 1.93× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 2,333.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.0 | 1,791.0 | 1.93× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 475.0 | 245.8 | 1.93× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 129.2 | 1.93× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 133.3 | 1.94× faster |
| integer add | 1,024 elements, int64 | 448.5 | 231.2 | 1.94× faster |
| atleast 2d | 3 elements | 304.0 | 156.7 | 1.94× faster |
| bitwise and | 1,024 elements | 445.4 | 229.5 | 1.94× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 375.0 | 1.95× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 154.2 | 1.95× faster |
| bitwise or | 1,024 elements | 447.1 | 229.7 | 1.95× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.9 | 241.7 | 1.95× faster |
| bitwise xor | 1,024 elements | 447.4 | 229.6 | 1.95× faster |
| integer subtract | 1,024 elements, int64 | 445.7 | 228.4 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 1,792.0 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 844.6 | 431.1 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,041.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.0 | 1,125.0 | 1.96× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,520.5 | 1,792.0 | 1.96× faster |
| subtract | 3 elements | 254.3 | 129.4 | 1.97× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 475.0 | 241.7 | 1.97× faster |
| interp.periodic | 1,024 elements | 22,099.8 | 11,241.0 | 1.97× faster |
| Output reuse: subtract | 512 × 3, float64 | 598.0 | 304.1 | 1.97× faster |
| Output reuse: multiply | 512 × 3, float64 | 598.0 | 304.1 | 1.97× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,747.9 | 17,158.4 | 1.97× faster |
| empty like | 3 elements | 177.7 | 90.2 | 1.97× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 304.2 | 1.97× faster |
| add | 3 elements | 256.2 | 129.8 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,458.5 | 1,750.0 | 1.98× faster |
| multiply | 3 elements | 255.1 | 129.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,958.0 | 2,000.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| bincount | 3 elements | 234.2 | 117.9 | 1.99× faster |
| Arguments: take wrap | 8 × 3, float64 | 741.6 | 372.9 | 1.99× faster |
| array split | 3 elements | 3,037.5 | 1,525.2 | 1.99× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 334.0 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 209.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 209.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 334.0 | 2.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,127.0 | 17,095.8 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 458.5 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,125.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 875.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,125.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| integer abs | 1,024 elements, int64 | 401.6 | 200.1 | 2.01× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 310.5 | 154.2 | 2.01× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.8 | 283.3 | 2.01× faster |
| fabs | 3 elements | 229.8 | 113.8 | 2.02× faster |
| copysign | 3 elements | 257.1 | 127.3 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 1,917.0 | 2.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,875.0 | 1,916.5 | 2.02× faster |
| where(condition): 2d | 512 × 2 | 4,445.9 | 2,197.9 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.5 | 1,750.0 | 2.02× faster |
| integer less | 1,024 elements, int64 | 431.6 | 213.2 | 2.02× faster |
| integer positive | 1,024 elements, int64 | 396.9 | 196.0 | 2.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,708.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 1,458.0 | 2.03× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.9 | 133.4 | 2.03× faster |
| integer less equal | 1,024 elements, int64 | 432.9 | 213.0 | 2.03× faster |
| invert | 1,024 elements | 399.6 | 196.6 | 2.03× faster |
| integer equal | 1,024 elements, int64 | 433.2 | 213.0 | 2.03× faster |
| fmax | 3 elements | 266.2 | 130.8 | 2.04× faster |
| arcsinh | 3 elements | 249.8 | 122.7 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,209.0 | 1,084.0 | 2.04× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 314.6 | 154.2 | 2.04× faster |
| fmin | 3 elements | 266.9 | 130.8 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,521.0 | 5,646.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,229.5 | 5,500.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.5 | 1,459.0 | 2.04× faster |
| copy | 1,024 elements | 443.8 | 217.3 | 2.04× faster |
| integer greater equal | 1,024 elements, int64 | 435.3 | 213.1 | 2.04× faster |
| integer greater | 1,024 elements, int64 | 434.9 | 212.9 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,709.0 | 5,729.0 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.8 | 279.2 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,542.0 | 5,645.5 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,333.0 | 5,542.0 | 2.04× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,233.3 | 1,091.6 | 2.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,615.6 | 789.2 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,729.5 | 5,729.5 | 2.05× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 854.5 | 417.0 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,395.5 | 1,167.0 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,708.5 | 2,292.0 | 2.05× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 375.0 | 2.05× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 375.0 | 2.05× faster |
| integer operator.add | 1,024 elements, int64 | 467.5 | 227.5 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,625.0 | 2,250.0 | 2.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,619.8 | 787.9 | 2.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,541.5 | 2,209.0 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,229.0 | 5,458.5 | 2.06× faster |
| integer multiply | 1,024 elements, int64 | 723.8 | 351.7 | 2.06× faster |
| bitwise invert | 1,024 elements | 402.1 | 195.1 | 2.06× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 463.3 | 224.5 | 2.06× faster |
| integer not equal | 1,024 elements, int64 | 441.0 | 213.2 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| degrees | 3 elements | 228.5 | 110.2 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,667.0 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,729.5 | 833.5 | 2.07× faster |
| arange | 3 elements | 258.8 | 124.7 | 2.08× faster |
| integer operator.subtract | 1,024 elements, int64 | 465.0 | 224.0 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,250.0 | 5,417.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,895.5 | 1,875.0 | 2.08× faster |
| negative | 1,024 elements | 407.4 | 195.9 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| operator.xor | 1,024 elements | 466.8 | 224.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.0 | 1,459.0 | 2.08× faster |
| rad2deg | 3 elements | 229.5 | 110.1 | 2.08× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 467.7 | 224.3 | 2.09× faster |
| Arguments: index range | 512 × 3, float64 | 16,841.6 | 8,062.5 | 2.09× faster |
| absolute | 1,024 elements | 409.3 | 195.5 | 2.09× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 589.6 | 281.3 | 2.10× faster |
| bitwise not | 1,024 elements | 405.9 | 193.6 | 2.10× faster |
| signbit | 1,024 elements | 355.4 | 169.4 | 2.10× faster |
| radians | 3 elements | 229.4 | 109.1 | 2.10× faster |
| abs | 1,024 elements | 413.4 | 196.6 | 2.10× faster |
| deg2rad | 3 elements | 228.6 | 108.7 | 2.10× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 791.0 | 375.0 | 2.11× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 2,250.0 | 2.11× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| floor divide | 3 elements | 267.8 | 126.7 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,437.5 | 1,625.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,062.5 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,708.0 | 1,750.0 | 2.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 1,042.0 | 2.12× faster |
| arcsin | 3 elements | 239.8 | 113.1 | 2.12× faster |
| integer operator.multiply | 1,024 elements, int64 | 739.9 | 348.1 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 333.5 | 2.13× faster |
| integer operator.less | 1,024 elements, int64 | 445.0 | 209.2 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 959.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| integer operator.positive | 1,024 elements, int64 | 409.0 | 192.0 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,500.0 | 5,395.5 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.7 | 108.2 | 2.13× faster |
| split | 3 elements | 3,379.0 | 1,584.2 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,208.4 | 1,970.9 | 2.14× faster |
| Array method: astype | 3 elements | 211.4 | 99.0 | 2.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 447.1 | 209.2 | 2.14× faster |
| Array protocol: pickle | 3 int64 elements | 2,885.6 | 1,346.5 | 2.14× faster |
| integer operator.greater equal | 1,024 elements, int64 | 448.5 | 209.2 | 2.14× faster |
| integer operator.equal | 1,024 elements, int64 | 449.3 | 209.2 | 2.15× faster |
| logical xor | 3 elements | 256.7 | 119.5 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,104.5 | 979.5 | 2.15× faster |
| integer absolute | 1,024 elements, int64 | 408.7 | 190.0 | 2.15× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.1 | 350.0 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,604.5 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,417.0 | 5,292.0 | 2.16× faster |
| integer operator.greater | 1,024 elements, int64 | 451.8 | 209.2 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,792.0 | 5,458.5 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,437.5 | 5,292.0 | 2.16× faster |
| log10 | 3 elements | 237.9 | 110.0 | 2.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,820.8 | 841.7 | 2.16× faster |
| Output reuse: right shift | 8 × 3, int64 | 468.8 | 216.6 | 2.16× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 356.3 | 164.6 | 2.16× faster |
| logical or | 3 elements | 259.6 | 119.9 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,479.5 | 1,604.0 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,750.0 | 5,416.0 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,395.5 | 5,250.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 479.5 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,437.5 | 1,583.0 | 2.17× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.8 | 216.7 | 2.17× faster |
| 3D vector subtraction | pre-existing rows | 271.6 | 125.0 | 2.17× faster |
| rint | 3 elements | 230.4 | 106.0 | 2.17× faster |
| log1p | 3 elements | 240.6 | 110.6 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,792.0 | 5,416.0 | 2.18× faster |
| log2 | 3 elements | 237.7 | 109.0 | 2.18× faster |
| integer operator.not equal | 1,024 elements, int64 | 457.4 | 209.7 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| log | 3 elements | 236.9 | 108.5 | 2.18× faster |
| sign | 1,024 elements | 977.9 | 447.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,333.0 | 2.19× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 729.5 | 333.0 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,458.0 | 5,229.5 | 2.19× faster |
| integer operator.absolute | 1,024 elements, int64 | 417.0 | 189.9 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 458.0 | 208.0 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| Output reuse: vecdot | 8 × 3, float64 | 583.3 | 264.5 | 2.21× faster |
| squeeze | 1 × 16 × 64 | 199.4 | 90.4 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 208.0 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 1,208.0 | 2.21× faster |
| 2D vector subtraction | pre-existing rows | 270.5 | 122.4 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,583.0 | 2.21× faster |
| fmin.different | 3 elements | 242.3 | 109.4 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 770.5 | 2.22× faster |
| integer operator.negative | 1,024 elements, int64 | 422.1 | 190.2 | 2.22× faster |
| 3D vector component-wise multiplication | pre-existing rows | 276.4 | 124.5 | 2.22× faster |
| 3D vector addition | pre-existing rows | 275.8 | 124.0 | 2.22× faster |
| 2D vector component-wise multiplication | pre-existing rows | 273.9 | 123.0 | 2.23× faster |
| arctan | 3 elements | 240.8 | 108.1 | 2.23× faster |
| exp | 3 elements | 236.5 | 106.0 | 2.23× faster |
| Array method: max | 1,024 elements | 466.6 | 209.1 | 2.23× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 283.8 | 127.1 | 2.23× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 354.5 | 2.23× faster |
| sinh | 3 elements | 239.0 | 106.9 | 2.24× faster |
| integer operator.invert | 1,024 elements, int64 | 412.3 | 184.3 | 2.24× faster |
| shape | 1,024 elements | 135.6 | 60.6 | 2.24× faster |
| Array method: min | 1,024 elements | 467.5 | 208.6 | 2.24× faster |
| shape | 3 elements | 136.3 | 60.8 | 2.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 445.9 | 2.24× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| expm1 | 3 elements | 238.1 | 106.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,333.5 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D vector addition | pre-existing rows | 275.3 | 122.3 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| integer negative | 1,024 elements, int64 | 427.2 | 189.4 | 2.26× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 312.5 | 2.27× faster |
| unique | 1,024 elements | 13,598.7 | 5,987.9 | 2.27× faster |
| logical and | 1,024 elements | 1,060.7 | 466.9 | 2.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,084.0 | 916.5 | 2.27× faster |
| true divide | 3 elements | 247.4 | 108.7 | 2.28× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,087.5 | 916.7 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 750.0 | 2.28× faster |
| operator.divmod | 3 elements | 611.3 | 268.4 | 2.28× faster |
| empty like | 1,024 elements | 206.0 | 90.4 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,042.0 | 2.28× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 1,042.0 | 2.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 292.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,292.0 | 2.29× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,152.1 | 8,797.9 | 2.29× faster |
| divide | 3 elements | 249.0 | 108.7 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 1,000.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 1,000.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.0 | 1,270.5 | 2.30× faster |
| Output reuse: var | 512 × 3, float64 | 13,041.7 | 5,679.2 | 2.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 416.5 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,979.5 | 3,895.5 | 2.31× faster |
| Array method: all | 1,024 elements | 1,076.5 | 465.3 | 2.31× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 333.0 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 333.0 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,583.0 | 3,708.0 | 2.31× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,709.0 | 1,166.0 | 2.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 1,792.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,625.0 | 3,708.0 | 2.33× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| integer divide | 1,024 elements, int64 | 1,585.5 | 680.3 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.5 | 250.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,083.0 | 3,875.0 | 2.34× faster |
| integer true divide | 1,024 elements, int64 | 1,596.5 | 679.8 | 2.35× faster |
| Output reuse: divide | 8 × 3, float64 | 391.7 | 166.6 | 2.35× faster |
| Arguments: var correction | 512 × 3, float64 | 13,085.4 | 5,564.5 | 2.35× faster |
| signbit | 3 elements | 225.8 | 96.0 | 2.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,354.5 | 1,000.0 | 2.35× faster |
| Output reuse: hypot | 8 × 3, float64 | 441.7 | 187.5 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,167.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 1,750.0 | 2.36× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,183.4 | 5,591.7 | 2.36× faster |
| integer divmod | 3 elements, int64 | 597.1 | 252.5 | 2.36× faster |
| Output reuse: std | 512 × 3, float64 | 13,518.7 | 5,714.6 | 2.37× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,041.6 | 5,500.0 | 2.37× faster |
| arctan2 | 3 elements | 263.5 | 111.1 | 2.37× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,437.5 | 2,291.0 | 2.37× faster |
| vstack | 1,024 elements | 1,503.5 | 633.3 | 2.37× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 1,208.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.5 | 1,084.0 | 2.38× faster |
| squared distance | 1,024 elements | 983.4 | 412.1 | 2.39× faster |
| copy | 3 elements | 280.2 | 117.3 | 2.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,603.6 | 671.0 | 2.39× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,395.5 | 1,000.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.5 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,379.1 | 575.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 1,750.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.5 | 1,750.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 604.5 | 250.0 | 2.42× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,043.8 | 431.3 | 2.42× faster |
| Output reuse: add | 8 × 3, float64 | 404.2 | 166.7 | 2.42× faster |
| maximum | 3 elements | 259.4 | 106.9 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.0 | 1,167.0 | 2.43× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 709.0 | 292.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,458.0 | 1,833.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,562.5 | 1,875.0 | 2.43× faster |
| isinf | 3 elements | 236.5 | 97.1 | 2.44× faster |
| in-place power | 1,024 elements | 709.0 | 291.0 | 2.44× faster |
| minimum | 3 elements | 259.5 | 106.4 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 812.5 | 333.0 | 2.44× faster |
| Arguments: std correction | 512 × 3, float64 | 13,577.1 | 5,560.4 | 2.44× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,620.8 | 5,577.1 | 2.44× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,750.0 | 1,125.0 | 2.44× faster |
| transpose | 16 × 64 | 237.1 | 96.9 | 2.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,020.5 | 417.0 | 2.45× faster |
| isnan | 3 elements | 237.7 | 97.1 | 2.45× faster |
| Output reuse: multiply | 8 × 3, float64 | 398.0 | 162.5 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,083.5 | 3,708.0 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| transpose | 1 × 3 | 237.3 | 96.7 | 2.45× faster |
| integer pow | 3 elements, int64 | 255.3 | 103.8 | 2.46× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,535.4 | 5,502.1 | 2.46× faster |
| Arguments: tobytes order | 8 × 3, float64 | 266.7 | 108.4 | 2.46× faster |
| Arguments: reshape copy | 512 × 3, float64 | 902.1 | 366.6 | 2.46× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 162.5 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,083.5 | 3,687.5 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 1,167.0 | 2.46× faster |
| isfinite | 3 elements | 234.6 | 95.0 | 2.47× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,297.9 | 525.0 | 2.47× faster |
| integer power | 3 elements, int64 | 256.3 | 103.6 | 2.47× faster |
| Arguments: interp period | 512 elements | 9,437.4 | 3,808.3 | 2.48× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,042.0 | 2.48× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,041.0 | 2.48× faster |
| arccos | 3 elements | 235.1 | 94.7 | 2.48× faster |
| ceil | 3 elements | 232.9 | 93.8 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| Output reuse: round | 8 × 3, float64 | 612.5 | 245.8 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 334.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,729.5 | 3,500.0 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.5 | 334.0 | 2.50× faster |
| unravel index | 3 elements | 466.7 | 186.7 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 593.8 | 237.5 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 333.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 834.0 | 333.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,958.0 | 2,375.0 | 2.51× faster |
| where(condition): 1d | 512 elements | 1,066.7 | 425.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,792.0 | 3,500.0 | 2.51× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.3 | 162.5 | 2.51× faster |
| tan | 3 elements | 234.9 | 93.3 | 2.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 1,042.0 | 2.52× faster |
| Output reuse: clip | 512 × 3, float64 | 2,220.9 | 879.2 | 2.53× faster |
| cos | 3 elements | 234.8 | 92.9 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,020.5 | 2.53× faster |
| unique: return counts | 512 elements | 7,543.7 | 2,977.1 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,167.0 | 2.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,959.0 | 1,167.0 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,542.0 | 1,395.5 | 2.54× faster |
| Output reuse: minimum | 8 × 3, float64 | 412.5 | 162.5 | 2.54× faster |
| count nonzero | 3 elements | 165.2 | 65.0 | 2.54× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 1,000.0 | 2.54× faster |
| column stack | 1,024 elements | 1,886.5 | 741.3 | 2.54× faster |
| sin | 3 elements | 233.9 | 91.9 | 2.55× faster |
| floor | 3 elements | 231.7 | 91.0 | 2.55× faster |
| logical and | 3 elements | 259.2 | 101.7 | 2.55× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.1 | 158.3 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,416.0 | 1,729.5 | 2.55× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.2 | 158.3 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,520.5 | 1,375.0 | 2.56× faster |
| integer less | 3 elements, int64 | 256.3 | 100.1 | 2.56× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,041.0 | 2.56× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 95.9 | 2.56× faster |
| integer greater equal | 3 elements, int64 | 257.7 | 100.5 | 2.56× faster |
| hypot | 3 elements | 257.7 | 100.4 | 2.57× faster |
| integer equal | 3 elements, int64 | 256.1 | 99.7 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,604.5 | 1,792.0 | 2.57× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 875.0 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| integer negative | 3 elements, int64 | 228.7 | 88.9 | 2.57× faster |
| integer floor divide | 3 elements, int64 | 255.7 | 99.3 | 2.58× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,481.3 | 575.0 | 2.58× faster |
| equal | 3 elements | 259.0 | 100.5 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 792.0 | 2.58× faster |
| integer mod | 3 elements, int64 | 255.4 | 99.0 | 2.58× faster |
| less | 3 elements | 260.8 | 101.0 | 2.58× faster |
| integer not equal | 3 elements, int64 | 256.7 | 99.4 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,000.0 | 2.58× faster |
| integer greater | 3 elements, int64 | 257.3 | 99.6 | 2.58× faster |
| integer remainder | 3 elements, int64 | 255.9 | 98.9 | 2.59× faster |
| integer less equal | 3 elements, int64 | 258.8 | 99.9 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,062.5 | 5,042.0 | 2.59× faster |
| less equal | 3 elements | 259.1 | 100.0 | 2.59× faster |
| sign | 3 elements | 236.0 | 91.0 | 2.59× faster |
| nonzero | 3 elements | 337.7 | 130.2 | 2.59× faster |
| right shift | 3 elements | 252.2 | 97.2 | 2.59× faster |
| integer add | 3 elements, int64 | 252.8 | 97.4 | 2.60× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,914.6 | 2,660.4 | 2.60× faster |
| integer positive | 3 elements, int64 | 230.8 | 88.8 | 2.60× faster |
| left shift | 3 elements | 253.0 | 97.3 | 2.60× faster |
| greater equal | 3 elements | 261.5 | 100.5 | 2.60× faster |
| bitwise not | 3 elements | 230.1 | 88.2 | 2.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,937.5 | 1,125.0 | 2.61× faster |
| bitwise and | 3 elements | 254.0 | 97.1 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,625.0 | 5,208.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 334.0 | 2.62× faster |
| bincount | 1,024 elements | 1,547.9 | 590.8 | 2.62× faster |
| 3D vector component-wise division | pre-existing rows | 263.7 | 100.6 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.0 | 1,208.0 | 2.62× faster |
| bitwise or | 3 elements | 254.5 | 97.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 1,000.0 | 2.62× faster |
| greater | 3 elements | 262.3 | 99.9 | 2.63× faster |
| bitwise xor | 3 elements | 254.7 | 97.0 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 333.0 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,312.5 | 5,062.5 | 2.63× faster |
| result type | 1,024 elements | 134.4 | 51.1 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,479.5 | 5,125.0 | 2.63× faster |
| not equal | 3 elements | 262.0 | 99.6 | 2.63× faster |
| isscalar | 1,024 elements | 471.5 | 179.2 | 2.63× faster |
| positive | 3 elements | 233.5 | 88.7 | 2.63× faster |
| result type | 3 elements | 134.6 | 51.1 | 2.63× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 406.3 | 154.2 | 2.63× faster |
| Output reuse: fmin | 8 × 3, float64 | 406.3 | 154.2 | 2.63× faster |
| integer multiply | 3 elements, int64 | 256.2 | 97.2 | 2.64× faster |
| integer subtract | 3 elements, int64 | 252.9 | 95.9 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 292.0 | 2.64× faster |
| isscalar | 3 elements | 474.2 | 179.4 | 2.64× faster |
| integer abs | 3 elements, int64 | 232.9 | 88.0 | 2.65× faster |
| bitwise invert | 3 elements | 231.0 | 87.1 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.5 | 2,291.5 | 2.65× faster |
| unravel index | 1,024 elements | 1,884.2 | 709.0 | 2.66× faster |
| 2D vector component-wise division | pre-existing rows | 260.3 | 97.8 | 2.66× faster |
| invert | 3 elements | 232.1 | 87.1 | 2.66× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 250.0 | 2.67× faster |
| count nonzero | 1,024 elements | 511.5 | 191.5 | 2.67× faster |
| Output reuse: mean | 512 × 3, float64 | 5,279.2 | 1,975.0 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,125.0 | 2,291.0 | 2.67× faster |
| searchsorted | 1,024 elements | 8,117.1 | 3,032.9 | 2.68× faster |
| integer absolute | 3 elements, int64 | 235.3 | 87.7 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,125.0 | 792.0 | 2.68× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 562.5 | 209.0 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 562.5 | 209.0 | 2.69× faster |
| copysign | 1,024 elements | 700.8 | 260.2 | 2.69× faster |
| logical not | 3 elements | 235.5 | 87.4 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,646.0 | 5,062.0 | 2.70× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.9 | 137.5 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 834.0 | 2.70× faster |
| integer operator.power | 3 elements, int64 | 268.8 | 99.4 | 2.70× faster |
| integer maximum | 3 elements, int64 | 252.4 | 93.3 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,000.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,823.0 | 670.8 | 2.72× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,833.0 | 1,042.0 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 1,042.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 291.0 | 2.72× faster |
| Arguments: tobytes order | 512 × 3, float64 | 864.6 | 316.7 | 2.73× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,706.3 | 625.0 | 2.73× faster |
| Array method: sum | 1,024 elements | 570.7 | 208.9 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,354.0 | 4,875.0 | 2.74× faster |
| integer minimum | 3 elements, int64 | 256.2 | 93.1 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 333.0 | 2.75× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 379.2 | 137.5 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,125.0 | 4,750.0 | 2.76× faster |
| sqrt | 3 elements | 227.0 | 82.1 | 2.76× faster |
| reshape | 1,024 elements | 416.3 | 150.4 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,042.0 | 4,709.0 | 2.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,333.0 | 4,792.0 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 812.5 | 292.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,333.0 | 4,791.5 | 2.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 939.6 | 337.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.5 | 792.0 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 209.0 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 209.0 | 2.79× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 1,000.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,750.0 | 4,562.5 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 208.5 | 2.80× faster |
| Output reuse: positive | 512 × 3, float64 | 793.8 | 283.3 | 2.80× faster |
| operator.floordiv | 3 elements | 266.3 | 95.0 | 2.80× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,191.7 | 425.0 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.5 | 208.0 | 2.81× faster |
| abs | 3 elements | 232.9 | 83.0 | 2.81× faster |
| diag | 32 elements | 924.4 | 329.2 | 2.81× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 925.0 | 329.2 | 2.81× faster |
| negative | 3 elements | 234.4 | 83.3 | 2.81× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,725.0 | 612.5 | 2.82× faster |
| integer operator.less | 3 elements, int64 | 272.8 | 96.8 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,229.5 | 791.0 | 2.82× faster |
| integer operator.equal | 3 elements, int64 | 272.1 | 96.5 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 234.8 | 83.2 | 2.82× faster |
| integer operator.greater equal | 3 elements, int64 | 273.8 | 96.9 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,833.0 | 4,541.0 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 273.2 | 96.5 | 2.83× faster |
| integer operator.power | 1,024 elements, int64 | 1,826.0 | 644.6 | 2.83× faster |
| column stack | 3 elements | 1,086.5 | 383.5 | 2.83× faster |
| absolute | 3 elements | 235.2 | 83.0 | 2.83× faster |
| integer operator.remainder | 3 elements, int64 | 265.8 | 93.7 | 2.84× faster |
| bool | scalar 1,024 | 161.0 | 56.7 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,042.0 | 2.84× faster |
| Arguments: bincount weights | 512 elements | 1,633.3 | 575.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| diff | 1,024 elements | 1,312.3 | 461.7 | 2.84× faster |
| integer pow | 1,024 elements, int64 | 1,815.2 | 637.8 | 2.85× faster |
| integer operator.greater | 3 elements, int64 | 274.0 | 96.2 | 2.85× faster |
| integer power | 1,024 elements, int64 | 1,813.6 | 636.5 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 833.0 | 292.0 | 2.85× faster |
| bool | scalar 3 | 161.3 | 56.5 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 291.5 | 2.86× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,916.5 | 1,020.5 | 2.86× faster |
| integer operator.less equal | 3 elements, int64 | 275.8 | 96.4 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 291.0 | 2.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 833.0 | 291.0 | 2.86× faster |
| 2D vector absolute value | pre-existing rows | 236.2 | 82.5 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.5 | 291.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 770.5 | 2.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 834.0 | 291.0 | 2.87× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 991.7 | 345.9 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| vstack | 3 elements | 1,175.4 | 409.4 | 2.87× faster |
| Array method: astype | 1,024 elements | 652.1 | 226.8 | 2.88× faster |
| around.decimals | 3 elements | 1,452.9 | 504.6 | 2.88× faster |
| Output reuse: not equal | 8 × 3, float64 | 408.4 | 141.6 | 2.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 750.0 | 2.89× faster |
| stack | 1,024 elements | 1,563.3 | 540.9 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 958.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,291.0 | 792.0 | 2.89× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| Arguments: searchsorted right | 512 elements | 660.4 | 227.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 959.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 959.0 | 2.91× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 141.6 | 2.91× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 141.6 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.0 | 2.91× faster |
| integer operator.positive | 3 elements, int64 | 241.3 | 82.6 | 2.92× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,412.5 | 483.3 | 2.92× faster |
| Arguments: ones like shape | 512 × 3, float64 | 962.5 | 329.1 | 2.92× faster |
| round.decimals | 3 elements | 1,456.9 | 498.1 | 2.92× faster |
| operator.right shift | 3 elements | 270.1 | 92.3 | 2.93× faster |
| integer operator.subtract | 3 elements, int64 | 266.3 | 90.9 | 2.93× faster |
| 2D vector unary plus | pre-existing rows | 241.3 | 82.3 | 2.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,812.5 | 959.0 | 2.93× faster |
| matmul | 1,024 elements | 652.5 | 222.2 | 2.94× faster |
| integer operator.multiply | 3 elements, int64 | 275.9 | 93.9 | 2.94× faster |
| broadcast arrays | 3 elements | 761.3 | 259.0 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,375.0 | 4,542.0 | 2.94× faster |
| take | 1,024 elements | 2,885.6 | 979.6 | 2.95× faster |
| operator.left shift | 3 elements | 271.0 | 91.9 | 2.95× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 139.6 | 2.95× faster |
| integer operator.negative | 3 elements, int64 | 239.5 | 81.0 | 2.96× faster |
| distance | 1,024 elements | 1,304.8 | 440.7 | 2.96× faster |
| integer operator.bitwise or | 3 elements, int64 | 273.3 | 92.3 | 2.96× faster |
| Output reuse: stack | 8 × 3, float64 | 1,525.0 | 514.5 | 2.96× faster |
| broadcast arrays | 1,024 elements | 768.7 | 259.2 | 2.97× faster |
| operator.xor | 3 elements | 272.6 | 91.9 | 2.97× faster |
| dot | 1,024 elements | 504.9 | 170.1 | 2.97× faster |
| 3D vector unary plus | pre-existing rows | 245.2 | 82.6 | 2.97× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.3 | 137.5 | 2.97× faster |
| Output reuse: greater | 8 × 3, float64 | 408.4 | 137.5 | 2.97× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,052.1 | 354.2 | 2.97× faster |
| integer operator.invert | 3 elements, int64 | 242.4 | 81.6 | 2.97× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,903.7 | 6,692.1 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,959.0 | 4,354.5 | 2.98× faster |
| integer operator.bitwise and | 3 elements, int64 | 274.5 | 92.2 | 2.98× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,489.6 | 500.0 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,292.0 | 4,458.0 | 2.98× faster |
| fliplr | 1,024 elements | 229.4 | 76.9 | 2.98× faster |
| fliplr | 3 elements | 230.6 | 77.3 | 2.98× faster |
| random.rand | 3 elements | 342.7 | 114.8 | 2.99× faster |
| linalg.det | 32 × 32 | 4,784.3 | 1,598.7 | 2.99× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| integer operator.add | 3 elements, int64 | 275.2 | 91.9 | 2.99× faster |
| determinant | 32 × 32 | 4,789.0 | 1,598.7 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 292.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,167.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 875.0 | 291.5 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 875.0 | 291.5 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,041.5 | 4,333.0 | 3.01× faster |
| array | 1,024 elements | 20,027.5 | 6,653.7 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,583.0 | 3,167.0 | 3.03× faster |
| Arguments: full like shape | 512 × 3, float64 | 970.8 | 320.8 | 3.03× faster |
| integer operator.absolute | 3 elements, int64 | 243.5 | 80.2 | 3.04× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,417.0 | 1,125.0 | 3.04× faster |
| Array protocol: iter | 1,024 int64 elements | 20,105.8 | 6,613.2 | 3.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,033.4 | 3,952.1 | 3.04× faster |
| reshape | 3 elements | 418.3 | 137.3 | 3.05× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,747.9 | 1,558.4 | 3.05× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,664.5 | 545.8 | 3.05× faster |
| Arguments: index range | 8 × 3, float64 | 1,270.9 | 416.7 | 3.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,416.0 | 792.0 | 3.05× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,917.0 | 3,250.0 | 3.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,666.6 | 545.9 | 3.05× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 249.6 | 81.7 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,958.0 | 3,250.0 | 3.06× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,816.7 | 591.7 | 3.07× faster |
| Array method: max | 3 elements | 372.6 | 121.3 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,604.5 | 3,125.0 | 3.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 270.5 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 500.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,416.5 | 458.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,229.5 | 1,042.0 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 833.0 | 3.10× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 979.5 | 3.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,166.5 | 3.11× faster |
| Array method: prod | 3 elements | 435.4 | 139.6 | 3.12× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,250.0 | 1,042.0 | 3.12× faster |
| array equiv | 3 elements | 936.2 | 299.4 | 3.13× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 770.8 | 245.8 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 916.0 | 292.0 | 3.14× faster |
| inner | 1,024 elements | 609.6 | 194.2 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 292.0 | 3.14× faster |
| equal | 1,024 elements | 668.6 | 212.9 | 3.14× faster |
| less | 1,024 elements | 670.2 | 213.3 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,145.5 | 1,000.0 | 3.15× faster |
| greater equal | 1,024 elements | 671.7 | 213.5 | 3.15× faster |
| greater | 1,024 elements | 672.0 | 213.3 | 3.15× faster |
| sort | 3 elements, non-monotonic | 519.8 | 164.8 | 3.15× faster |
| diag | 3 elements | 669.2 | 211.9 | 3.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| not equal | 1,024 elements | 672.3 | 212.7 | 3.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| eye | 32 × 32 | 980.2 | 309.6 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| Array method: min | 3 elements | 379.6 | 119.8 | 3.17× faster |
| hstack | 1,024 elements | 1,131.9 | 357.1 | 3.17× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 220.8 | 3.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.0 | 959.0 | 3.17× faster |
| less equal | 1,024 elements | 677.1 | 213.2 | 3.18× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,167.0 | 3.18× faster |
| frombuffer.offset | 3 elements | 314.8 | 99.0 | 3.18× faster |
| frombuffer.offset | 1,024 elements | 315.0 | 99.0 | 3.18× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 209.0 | 3.19× faster |
| in-place right shift | 1,024 elements | 666.0 | 209.0 | 3.19× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,283.3 | 1,968.8 | 3.19× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 833.0 | 3.20× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 987.5 | 308.3 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise and | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise or | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| Arguments: unique equal nan | 512 elements | 7,579.2 | 2,362.5 | 3.21× faster |
| flatnonzero | 3 elements | 584.2 | 182.1 | 3.21× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.4 | 345.8 | 3.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,233.4 | 693.8 | 3.22× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,197.9 | 679.2 | 3.24× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,083.0 | 334.0 | 3.24× faster |
| squared length | 1,024 elements | 521.7 | 160.7 | 3.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 812.5 | 250.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,125.0 | 958.0 | 3.26× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 459.0 | 3.27× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,185.4 | 666.7 | 3.28× faster |
| Output reuse: clip | 8 × 3, float64 | 1,216.7 | 370.8 | 3.28× faster |
| cumprod | 1,024 elements | 4,399.1 | 1,340.0 | 3.28× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,654.2 | 808.3 | 3.28× faster |
| 3D vector negation | pre-existing rows | 247.1 | 75.2 | 3.29× faster |
| moveaxis | 1 × 3 | 1,567.7 | 476.0 | 3.29× faster |
| positive | 1,024 elements | 631.9 | 191.6 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 14,117.9 | 4,279.9 | 3.30× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,438.0 | 1,042.0 | 3.30× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 1,041.0 | 3.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,166.7 | 1,562.5 | 3.31× faster |
| 2D vector negation | pre-existing rows | 246.9 | 74.6 | 3.31× faster |
| moveaxis | 16 × 64 | 1,576.3 | 475.4 | 3.32× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,937.5 | 584.0 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 562.5 | 3.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 834.0 | 250.0 | 3.34× faster |
| nonzero | 1,024 elements | 2,389.2 | 713.5 | 3.35× faster |
| Array protocol: iter | 3 int64 elements | 425.5 | 126.7 | 3.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,042.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 459.0 | 3.36× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,179.2 | 350.0 | 3.37× faster |
| array equiv | 1,024 elements | 1,396.7 | 414.2 | 3.37× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,708.4 | 1,395.8 | 3.37× faster |
| ix  | 1,024 elements | 1,297.9 | 384.7 | 3.37× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,129.1 | 333.4 | 3.39× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 562.5 | 166.0 | 3.39× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 562.5 | 166.0 | 3.39× faster |
| all | 1,024 elements | 1,470.3 | 433.3 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,979.5 | 583.0 | 3.40× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,395.5 | 1,000.0 | 3.40× faster |
| rollaxis | 16 × 64 | 391.3 | 115.0 | 3.40× faster |
| rollaxis | 1 × 3 | 391.0 | 114.8 | 3.41× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 1,000.0 | 3.42× faster |
| array equal | 3 elements | 775.6 | 226.9 | 3.42× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,214.6 | 1,525.0 | 3.42× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,854.5 | 542.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,708.0 | 1,666.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 583.0 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,291.5 | 959.0 | 3.43× faster |
| flatnonzero | 1,024 elements | 2,630.0 | 766.0 | 3.43× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,229.5 | 1,812.5 | 3.44× faster |
| trace | 32 × 32 | 690.6 | 200.8 | 3.44× faster |
| int64 | scalar 1,024 | 189.6 | 55.0 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 459.0 | 3.45× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,229.2 | 645.8 | 3.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| intp | scalar 3 | 190.2 | 55.0 | 3.46× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,000.0 | 3.46× faster |
| intp | scalar 1,024 | 190.4 | 55.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 541.5 | 3.46× faster |
| full | 1,024 elements | 634.4 | 183.1 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| int64 | scalar 3 | 190.0 | 54.8 | 3.47× faster |
| logical or | 1,024 elements | 1,061.2 | 305.2 | 3.48× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,625.0 | 1,042.0 | 3.48× faster |
| Output reuse: not equal | 512 × 3, float64 | 960.5 | 275.0 | 3.49× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,895.5 | 542.0 | 3.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,354.0 | 959.0 | 3.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,354.5 | 958.5 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| eye | 2 × 2 | 680.6 | 193.8 | 3.51× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 583.0 | 166.0 | 3.51× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 583.0 | 166.0 | 3.51× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,375.0 | 959.0 | 3.52× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,375.0 | 958.5 | 3.52× faster |
| meshgrid | two 32-element vectors | 6,368.5 | 1,807.5 | 3.52× faster |
| where | 1,024 elements | 1,044.0 | 296.3 | 3.52× faster |
| operator.matmul | 1,024 elements | 679.6 | 192.5 | 3.53× faster |
| ix  | 3 elements | 1,302.2 | 368.8 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,041.5 | 1,708.5 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,042.0 | 1,708.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,750.5 | 1,625.0 | 3.54× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,916.0 | 541.0 | 3.54× faster |
| Output reuse: argmax | 8 × 3, float64 | 620.8 | 175.0 | 3.55× faster |
| Arguments: index tuple | 512 × 3, float64 | 945.8 | 266.6 | 3.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,416.0 | 959.0 | 3.56× faster |
| Arguments: index tuple | 8 × 3, float64 | 950.0 | 266.7 | 3.56× faster |
| diff | 3 elements | 1,134.6 | 317.7 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,666.0 | 1,584.0 | 3.58× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 209.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,083.5 | 1,416.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,395.5 | 1,500.0 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,145.5 | 1,708.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,104.5 | 1,416.5 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.6 | 275.0 | 3.61× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,866.7 | 6,608.3 | 3.61× faster |
| divmod | 3 elements | 609.3 | 168.7 | 3.61× faster |
| Array method: any | 3 elements | 739.2 | 204.6 | 3.61× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,150.0 | 1,970.8 | 3.63× faster |
| full like | 1,024 elements | 731.9 | 201.7 | 3.63× faster |
| Output reuse: argmin | 8 × 3, float64 | 620.9 | 170.9 | 3.63× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,739.5 | 1,304.2 | 3.63× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 584.0 | 3.64× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,168.8 | 1,966.7 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,771.0 | 1,583.0 | 3.65× faster |
| array equal | 1,024 elements | 1,250.2 | 342.7 | 3.65× faster |
| trace | 1 × 3 | 680.4 | 186.5 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.0 | 1,208.0 | 3.66× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,045.8 | 6,568.7 | 3.66× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,087.5 | 6,570.9 | 3.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,834.0 | 500.0 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,125.0 | 1,667.0 | 3.67× faster |
| Output reuse: greater | 512 × 3, float64 | 964.6 | 262.5 | 3.67× faster |
| Output reuse: less | 512 × 3, float64 | 966.6 | 262.5 | 3.68× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.7 | 262.5 | 3.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,537.5 | 416.7 | 3.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,687.5 | 1,541.0 | 3.69× faster |
| Output reuse: amax | 512 × 3, float64 | 6,650.0 | 1,800.0 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 416.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,334.0 | 1,708.0 | 3.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,854.5 | 500.0 | 3.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,709.0 | 1,000.0 | 3.71× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,816.7 | 489.6 | 3.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,381.2 | 6,560.4 | 3.72× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,167.0 | 583.0 | 3.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 750.0 | 3.72× faster |
| Output reuse: equal | 512 × 3, float64 | 962.5 | 258.4 | 3.72× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,354.5 | 1,437.5 | 3.72× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 258.3 | 3.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,020.5 | 542.0 | 3.73× faster |
| take | 3 elements | 576.7 | 154.2 | 3.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| Arguments: astype dtype | 512 × 3, float64 | 891.6 | 237.5 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,417.0 | 1,708.0 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,417.0 | 1,708.0 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,333.0 | 1,416.5 | 3.76× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,687.5 | 445.8 | 3.79× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,833.5 | 1,541.0 | 3.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,895.5 | 500.0 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,479.0 | 1,708.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,583.0 | 417.0 | 3.80× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,087.5 | 1,866.7 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 416.5 | 3.80× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 979.5 | 3.81× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 458.0 | 3.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,158.3 | 6,583.3 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,666.5 | 1,479.5 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,500.0 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 500.0 | 3.83× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,204.2 | 833.3 | 3.85× faster |
| identity | 32 × 32 | 1,225.6 | 318.3 | 3.85× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,197.9 | 829.2 | 3.86× faster |
| around | 1,024 elements | 775.0 | 200.8 | 3.86× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,483.4 | 1,416.6 | 3.87× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,483.4 | 1,416.6 | 3.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,437.5 | 6,566.7 | 3.87× faster |
| Output reuse: prod | 512 × 3, float64 | 3,845.9 | 991.7 | 3.88× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.0 | 1,041.0 | 3.88× faster |
| stack | 3 elements | 1,240.7 | 319.6 | 3.88× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,791.5 | 459.0 | 3.90× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,068.8 | 6,677.1 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,625.0 | 416.0 | 3.91× faster |
| expand dims | 3 elements | 910.2 | 232.9 | 3.91× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 766.7 | 195.8 | 3.92× faster |
| expand dims | 1,024 elements | 913.8 | 233.3 | 3.92× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,670.8 | 6,550.0 | 3.92× faster |
| ones | 1,024 elements | 708.2 | 180.5 | 3.92× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,537.5 | 391.7 | 3.93× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 516.7 | 131.4 | 3.93× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,312.5 | 333.0 | 3.94× faster |
| isneginf | 1,024 elements | 1,136.9 | 288.1 | 3.95× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 500.0 | 3.96× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,104.5 | 1,541.0 | 3.96× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,125.0 | 1,542.0 | 3.97× faster |
| ravel multi index | 3 elements | 596.3 | 150.0 | 3.98× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 517.7 | 130.1 | 3.98× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 506.3 | 127.2 | 3.98× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,104.2 | 277.1 | 3.98× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,812.5 | 1,458.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 523.3 | 130.9 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 187.5 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,667.0 | 1,416.5 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 333.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 583.0 | 145.5 | 4.01× faster |
| 2D vector addition | indexed row, tuple as left operand | 523.0 | 130.4 | 4.01× faster |
| 2D vector addition | indexed row, tuple as right operand | 523.4 | 130.4 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,020.5 | 1,000.0 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,125.0 | 1,520.5 | 4.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 448.1 | 111.2 | 4.03× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,645.8 | 408.3 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 535.6 | 132.6 | 4.04× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 1,000.0 | 4.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,395.5 | 1,334.0 | 4.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,084.0 | 1,500.0 | 4.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,062.5 | 1,000.0 | 4.06× faster |
| Arguments: ones like shape | 8 × 3, float64 | 787.5 | 193.7 | 4.07× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,877.0 | 706.3 | 4.07× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 540.5 | 132.6 | 4.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,270.5 | 1,041.0 | 4.10× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 770.5 | 187.5 | 4.11× faster |
| broadcast shapes | 3 elements | 779.2 | 189.0 | 4.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,125.0 | 1,000.0 | 4.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,125.0 | 1,000.0 | 4.12× faster |
| 3D vector addition | indexed row, tuple as left operand | 546.4 | 132.4 | 4.13× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| broadcast shapes | 1,024 elements | 780.6 | 188.8 | 4.13× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 528.6 | 127.7 | 4.14× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 522.9 | 125.9 | 4.15× faster |
| cumsum | 1,024 elements | 4,457.9 | 1,068.7 | 4.17× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 541.6 | 129.6 | 4.18× faster |
| round | 1,024 elements | 801.2 | 191.5 | 4.18× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,675.0 | 400.0 | 4.19× faster |
| Arguments: searchsorted right | 8 elements | 645.8 | 154.2 | 4.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,416.0 | 1,291.5 | 4.19× faster |
| integer divide | 3 elements, int64 | 531.0 | 126.5 | 4.20× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 546.1 | 130.0 | 4.20× faster |
| argmax | 1,024 elements | 1,289.0 | 306.7 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,458.5 | 583.0 | 4.22× faster |
| 3D vector addition | indexed row, tuple as right operand | 545.9 | 129.4 | 4.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,458.5 | 1,292.0 | 4.22× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,162.5 | 275.0 | 4.23× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 511.7 | 121.0 | 4.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,167.0 | 1,458.0 | 4.23× faster |
| Arguments: take clip | 512 × 3, float64 | 4,483.3 | 1,058.3 | 4.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,104.1 | 495.8 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 166.5 | 4.26× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,154.2 | 270.9 | 4.26× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,437.5 | 1,041.0 | 4.26× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 708.0 | 166.0 | 4.27× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.5 | 312.5 | 4.27× faster |
| Output reuse: take | 512 × 3, float64 | 3,920.8 | 916.7 | 4.28× faster |
| integer true divide | 3 elements, int64 | 541.4 | 126.5 | 4.28× faster |
| Array method: mean | 1,024 elements | 1,376.9 | 321.5 | 4.28× faster |
| Array method: sum | 3 elements | 378.5 | 88.3 | 4.29× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 417.0 | 4.30× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,416.7 | 329.1 | 4.30× faster |
| broadcast to | 3 elements | 1,388.7 | 322.5 | 4.31× faster |
| ptp | 1,024 elements | 1,509.0 | 349.8 | 4.31× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 791.6 | 183.4 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 125.0 | 4.34× faster |
| Arguments: full like shape | 8 × 3, float64 | 795.8 | 183.3 | 4.34× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 535.9 | 123.4 | 4.34× faster |
| interp.unordered | 3 elements | 496.2 | 114.2 | 4.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,354.5 | 1,000.0 | 4.35× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.8 | 475.0 | 4.36× faster |
| broadcast to | 1,024 elements | 1,407.1 | 322.3 | 4.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,270.5 | 291.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| identity | 2 × 2 | 916.3 | 209.2 | 4.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 604.1 | 137.5 | 4.39× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 312.5 | 4.40× faster |
| interp | 3 elements | 494.4 | 112.3 | 4.40× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,166.7 | 945.9 | 4.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,041.5 | 917.0 | 4.41× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,085.4 | 470.9 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.5 | 291.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 291.0 | 4.44× faster |
| where | 3 elements | 521.0 | 117.1 | 4.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 583.5 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,312.5 | 291.0 | 4.51× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,960.4 | 1,095.8 | 4.53× faster |
| meshgrid | two 3-element vectors | 5,872.1 | 1,290.0 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.0 | 292.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,521.0 | 333.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,666.5 | 583.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,666.5 | 583.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,334.0 | 291.0 | 4.58× faster |
| zeros like: dtype=int | 512 elements | 841.6 | 183.3 | 4.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 625.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| integer operator.true divide | 3 elements, int64 | 547.0 | 118.5 | 4.62× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 334.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 541.5 | 4.62× faster |
| 2D vector subtraction | existing row, tuple as right operand | 446.4 | 96.5 | 4.63× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D vector addition | existing row, tuple as left operand | 452.8 | 97.8 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 451.8 | 97.3 | 4.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,520.5 | 542.0 | 4.65× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,141.7 | 675.0 | 4.65× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 375.0 | 4.67× faster |
| 2D vector subtraction | existing row, tuple as left operand | 448.8 | 96.1 | 4.67× faster |
| ones like | 1,024 elements | 853.7 | 182.7 | 4.67× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,235.4 | 477.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,541.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,541.5 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| indices | 32 × 32 | 2,082.9 | 444.0 | 4.69× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,562.5 | 545.8 | 4.69× faster |
| 2D vector addition | existing row, tuple as right operand | 451.3 | 95.9 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,375.0 | 291.7 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 291.5 | 4.72× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,166.5 | 458.0 | 4.73× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 437.8 | 92.5 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.0 | 167.0 | 4.74× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,852.1 | 1,445.9 | 4.74× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,666.0 | 562.5 | 4.74× faster |
| full | 3 elements | 471.2 | 99.4 | 4.74× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 449.8 | 94.8 | 4.74× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,354.5 | 917.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 791.5 | 166.5 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.5 | 333.0 | 4.76× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,584.0 | 333.0 | 4.76× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 270.5 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,396.0 | 292.0 | 4.78× faster |
| matmul | 3 elements | 512.5 | 107.1 | 4.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,395.5 | 917.0 | 4.79× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,441.7 | 1,133.3 | 4.80× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,733.3 | 6,808.3 | 4.81× faster |
| 3D vector addition | existing row, tuple as left operand | 476.6 | 98.6 | 4.83× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,860.5 | 1,004.2 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| zeros like | 1,024 elements | 797.3 | 164.4 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 541.0 | 4.85× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 476.0 | 98.1 | 4.85× faster |
| full like | 3 elements | 575.0 | 118.5 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,258.4 | 464.6 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| zeros like: dtype=float | 512 elements | 791.6 | 162.5 | 4.87× faster |
| 3D vector subtraction | existing row, tuple as left operand | 472.9 | 97.0 | 4.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 709.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,625.0 | 333.0 | 4.88× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,129.2 | 6,775.0 | 4.89× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 440.7 | 89.9 | 4.90× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,145.8 | 437.5 | 4.90× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 462.1 | 94.1 | 4.91× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,458.0 | 500.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,666.0 | 542.0 | 4.92× faster |
| repeat | 3 elements | 565.0 | 114.8 | 4.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 584.0 | 4.92× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,872.9 | 583.3 | 4.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 312.5 | 4.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 583.0 | 4.93× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,564.5 | 316.7 | 4.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,687.5 | 541.5 | 4.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 473.8 | 95.4 | 4.97× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,104.5 | 625.0 | 4.97× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,879.1 | 579.2 | 4.97× faster |
| sum | 1,024 elements | 1,045.5 | 209.6 | 4.99× faster |
| 3D vector subtraction | existing row, tuple as right operand | 471.4 | 94.5 | 4.99× faster |
| std | 1,024 elements | 5,413.1 | 1,084.2 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 3D vector addition | existing row, tuple as right operand | 473.8 | 94.6 | 5.01× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,812.5 | 1,958.0 | 5.01× faster |
| vecdot | 3 elements | 471.7 | 94.0 | 5.02× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,712.5 | 5,879.2 | 5.05× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 465.4 | 91.8 | 5.07× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,877.0 | 564.6 | 5.10× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 29,722.9 | 5,827.0 | 5.10× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,500.0 | 292.0 | 5.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,854.0 | 750.0 | 5.14× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.8 | 179.1 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| Output reuse: logical and | 8 × 3, float64 | 925.0 | 179.2 | 5.16× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,656.2 | 320.8 | 5.16× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.7 | 341.7 | 5.17× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,306.3 | 445.8 | 5.17× faster |
| rad2deg | 1,024 elements | 1,270.8 | 245.2 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 458.0 | 5.19× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,958.5 | 1,917.0 | 5.19× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.5 | 417.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,625.0 | 312.5 | 5.20× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.0 | 583.0 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 375.0 | 5.22× faster |
| amax | 1,024 elements | 913.2 | 174.8 | 5.22× faster |
| amin | 1,024 elements | 912.3 | 174.6 | 5.23× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 270.5 | 5.24× faster |
| degrees | 1,024 elements | 1,270.1 | 242.3 | 5.24× faster |
| integer operator.matmul | 3 elements, int64 | 498.9 | 95.1 | 5.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,312.5 | 250.0 | 5.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 333.0 | 5.26× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,416.5 | 459.0 | 5.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,416.5 | 458.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D vector cross product | pre-existing rows | 302.5 | 57.1 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,812.5 | 529.2 | 5.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 250.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 375.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,334.0 | 250.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 125.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 125.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 125.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 125.0 | 5.34× faster |
| clip | 1,024 elements | 1,900.3 | 356.0 | 5.34× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,229.5 | 417.0 | 5.35× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,125.0 | 583.5 | 5.36× faster |
| Array method: all | 3 elements | 636.0 | 118.7 | 5.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 500.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,612.5 | 1,031.3 | 5.44× faster |
| Array method: any | 1,024 elements | 1,119.2 | 204.8 | 5.46× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,292.0 | 417.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,545.8 | 279.1 | 5.54× faster |
| zeros like: dtype=bool | 512 elements | 739.6 | 133.4 | 5.54× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,550.0 | 279.1 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,606.7 | 648.5 | 5.56× faster |
| zeros like: dtype=bool | 8 elements | 695.9 | 125.0 | 5.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,395.5 | 250.0 | 5.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,562.5 | 458.0 | 5.59× faster |
| zeros like: dtype=float | 8 elements | 700.0 | 125.0 | 5.60× faster |
| interp.unordered | 1,024 elements | 52,074.4 | 9,296.9 | 5.60× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,404.2 | 429.2 | 5.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 459.0 | 5.63× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,525.0 | 270.9 | 5.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,354.5 | 417.0 | 5.65× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,708.0 | 833.0 | 5.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,187.0 | 917.0 | 5.66× faster |
| Output reuse: logical or | 8 × 3, float64 | 920.9 | 162.5 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| linspace: dtype=float64 | 512 samples | 3,004.2 | 529.1 | 5.68× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,084.0 | 541.0 | 5.70× faster |
| zeros like: dtype=int | 8 elements | 737.5 | 129.2 | 5.71× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 308.4 | 5.71× faster |
| radians | 1,024 elements | 1,270.4 | 222.0 | 5.72× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,396.0 | 417.0 | 5.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 500.0 | 5.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| deg2rad | 1,024 elements | 1,270.0 | 220.7 | 5.75× faster |
| Array method: mean | 3 elements | 1,182.5 | 205.0 | 5.77× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,431.2 | 766.7 | 5.78× faster |
| Output reuse: amin | 512 × 3, float64 | 6,662.5 | 1,150.0 | 5.79× faster |
| argmin | 3 elements | 604.0 | 104.0 | 5.81× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,125.0 | 537.5 | 5.81× faster |
| fabs | 1,024 elements | 1,284.6 | 220.6 | 5.82× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.5 | 500.0 | 5.83× faster |
| Output reuse: sum | 8 × 3, float64 | 1,166.7 | 200.0 | 5.83× faster |
| tile | 1,024 elements | 1,875.6 | 321.5 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 250.0 | 5.84× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,459.0 | 250.0 | 5.84× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,416.0 | 583.0 | 5.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,458.5 | 417.0 | 5.90× faster |
| argmax | 3 elements | 606.2 | 102.7 | 5.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,208.0 | 541.0 | 5.93× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place left shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,458.5 | 917.0 | 5.95× faster |
| argwhere | 1,024 elements | 3,782.8 | 635.4 | 5.95× faster |
| inner | 3 elements | 466.9 | 78.1 | 5.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 417.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 542.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 583.5 | 6.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,206.2 | 366.7 | 6.02× faster |
| operator.matmul | 3 elements | 512.7 | 85.0 | 6.03× faster |
| searchsorted | 3 elements | 578.5 | 95.8 | 6.04× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,020.5 | 500.0 | 6.04× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,191.7 | 360.4 | 6.08× faster |
| unique: return index | 512 elements | 13,793.7 | 2,258.4 | 6.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.0 | 375.0 | 6.11× faster |
| Output reuse: isneginf | 8 × 3, float64 | 816.7 | 133.3 | 6.13× faster |
| hstack | 3 elements | 825.1 | 134.5 | 6.13× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,404.2 | 391.7 | 6.14× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 947.9 | 154.2 | 6.15× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,093.8 | 177.0 | 6.18× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,562.5 | 412.5 | 6.21× faster |
| in-place bitwise and | 3 elements | 520.5 | 83.5 | 6.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,562.5 | 250.0 | 6.25× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,643.8 | 262.5 | 6.26× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,625.0 | 417.0 | 6.29× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,771.0 | 916.0 | 6.30× faster |
| around | 3 elements | 620.0 | 98.3 | 6.31× faster |
| linspace: dtype=int64 | 512 samples | 3,787.5 | 600.0 | 6.31× faster |
| Output reuse: prod | 8 × 3, float64 | 1,133.3 | 179.2 | 6.32× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 279.1 | 6.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,334.0 | 208.0 | 6.41× faster |
| Output reuse: amax | 8 × 3, float64 | 1,235.4 | 191.7 | 6.44× faster |
| argsort | 3 elements, non-monotonic | 737.5 | 114.2 | 6.46× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 458.0 | 6.46× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,583.5 | 708.0 | 6.47× faster |
| mean | 1,024 elements | 1,574.4 | 242.9 | 6.48× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,708.0 | 417.0 | 6.49× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 458.0 | 6.55× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,375.0 | 209.0 | 6.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 416.0 | 6.61× faster |
| unique: return index | 8 elements | 2,593.8 | 391.7 | 6.62× faster |
| 3D vector dot product | pre-existing rows | 366.3 | 55.3 | 6.62× faster |
| dot | 3 elements | 365.8 | 55.2 | 6.63× faster |
| 2D vector dot product | pre-existing rows | 365.8 | 54.5 | 6.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 209.0 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| Output reuse: any | 8 × 3, float64 | 1,164.6 | 170.9 | 6.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 458.0 | 6.82× faster |
| Output reuse: all | 8 × 3, float64 | 1,166.6 | 170.8 | 6.83× faster |
| diagflat | 32 elements | 2,551.5 | 373.1 | 6.84× faster |
| Output reuse: all | 512 × 3, float64 | 4,502.0 | 658.3 | 6.84× faster |
| Arguments: unique options | 512 elements | 20,160.4 | 2,941.6 | 6.85× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,291.5 | 334.0 | 6.86× faster |
| ones | 3 elements | 549.3 | 79.9 | 6.87× faster |
| Output reuse: amin | 8 × 3, float64 | 1,233.4 | 179.2 | 6.88× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 417.0 | 6.89× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,583.0 | 229.5 | 6.90× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,021.0 | 291.0 | 6.95× faster |
| 3D vector squared length | pre-existing rows | 380.6 | 54.8 | 6.95× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 416.0 | 6.96× faster |
| squared length | 3 elements | 381.1 | 54.7 | 6.97× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 209.0 | 6.98× faster |
| ones like | 3 elements | 689.2 | 98.5 | 7.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| isclose | 1,024 elements | 9,579.4 | 1,361.9 | 7.03× faster |
| 2D vector squared length | pre-existing rows | 380.2 | 53.9 | 7.05× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,062.5 | 292.0 | 7.06× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 209.0 | 7.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 458.0 | 7.10× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,495.9 | 350.0 | 7.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,083.0 | 292.0 | 7.13× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,291.0 | 458.0 | 7.19× faster |
| linspace: dtype=int64 | 8 samples | 3,058.3 | 425.0 | 7.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| argmin | 1,024 elements | 1,288.1 | 178.5 | 7.22× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,441.6 | 335.4 | 7.28× faster |
| round | 3 elements | 609.6 | 83.7 | 7.28× faster |
| linspace: dtype=bool | 512 samples | 3,402.1 | 466.7 | 7.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.0 | 417.0 | 7.29× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,852.1 | 1,756.3 | 7.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 375.0 | 7.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,493.8 | 1,687.5 | 7.40× faster |
| cumsum | 3 elements | 841.9 | 113.5 | 7.42× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,497.9 | 1,683.3 | 7.42× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,104.5 | 417.0 | 7.44× faster |
| allclose | 1,024 elements | 10,603.7 | 1,423.5 | 7.45× faster |
| outer | 3 elements | 1,083.3 | 143.7 | 7.54× faster |
| outer | 1,024 elements | 8,095.4 | 1,071.9 | 7.55× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,000.0 | 792.0 | 7.58× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,583.0 | 208.5 | 7.59× faster |
| ptp | 3 elements | 1,312.3 | 172.1 | 7.63× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 375.0 | 7.67× faster |
| vector norm: ord=1, axis=0 | 8 elements | 958.4 | 125.0 | 7.67× faster |
| isposinf | 1,024 elements | 1,451.0 | 189.2 | 7.67× faster |
| linspace: dtype=float64 | 8 samples | 2,591.7 | 337.5 | 7.68× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,512.5 | 195.8 | 7.72× faster |
| random.uniform | 3 elements | 1,063.7 | 137.3 | 7.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,157.5 | 149.1 | 7.76× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,854.2 | 2,679.2 | 7.78× faster |
| Arguments: interp period | 8 elements | 5,404.2 | 687.5 | 7.86× faster |
| nansum | 1,024 elements, finite/NaN | 4,200.0 | 532.3 | 7.89× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| 3D vector squared distance | pre-existing rows | 618.5 | 77.2 | 8.01× faster |
| squared distance | 3 elements | 621.6 | 77.0 | 8.07× faster |
| zeros like | 3 elements | 630.3 | 77.4 | 8.14× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,062.5 | 129.2 | 8.22× faster |
| prod | 3 elements | 839.6 | 101.7 | 8.26× faster |
| 2D vector squared distance | pre-existing rows | 616.9 | 74.7 | 8.26× faster |
| linspace: endpoint=False | 512 samples | 2,622.9 | 316.7 | 8.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| cross | 1,024 × 3 | 14,921.7 | 1,789.8 | 8.34× faster |
| Output reuse: any | 512 × 3, float64 | 4,170.8 | 500.0 | 8.34× faster |
| indices | 2 × 2 | 1,480.2 | 177.3 | 8.35× faster |
| isneginf | 3 elements | 774.8 | 92.7 | 8.36× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,150.0 | 137.5 | 8.36× faster |
| linspace: retstep=True | 512 samples | 2,858.3 | 341.7 | 8.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,145.5 | 375.0 | 8.39× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,643.8 | 195.9 | 8.39× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,229.2 | 145.9 | 8.42× faster |
| cumprod | 3 elements | 812.8 | 96.3 | 8.44× faster |
| diagflat | 3 elements | 2,242.5 | 264.6 | 8.48× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,660.4 | 195.9 | 8.48× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,104.1 | 129.2 | 8.55× faster |
| linspace: dtype=bool | 8 samples | 2,770.9 | 320.9 | 8.63× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 167.0 | 8.73× faster |
| Arguments: index memoryview | 8 × 3, float64 | 964.6 | 108.4 | 8.90× faster |
| linspace: retstep=True | 8 samples | 2,418.8 | 270.8 | 8.93× faster |
| any | 3 elements | 1,110.6 | 124.2 | 8.94× faster |
| linspace: endpoint=False | 8 samples | 2,220.8 | 245.8 | 9.03× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.0 | 187.5 | 9.11× faster |
| 3D vector distance | pre-existing rows | 948.2 | 103.3 | 9.18× faster |
| distance | 3 elements | 949.5 | 103.3 | 9.19× faster |
| interp.periodic | 3 elements | 5,211.0 | 559.0 | 9.32× faster |
| 2D vector distance | pre-existing rows | 949.6 | 100.4 | 9.46× faster |
| amax | 3 elements | 820.6 | 86.4 | 9.50× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,191.6 | 125.0 | 9.53× faster |
| sum | 3 elements | 849.0 | 89.0 | 9.54× faster |
| linspace | 1,024 elements | 2,999.5 | 312.8 | 9.59× faster |
| amin | 3 elements | 819.2 | 85.2 | 9.62× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,164.6 | 225.0 | 9.62× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,150.0 | 220.9 | 9.73× faster |
| roll | 1,024 elements | 3,497.1 | 350.4 | 9.98× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,664.6 | 166.7 | 9.99× faster |
| clip | 3 elements | 1,179.0 | 116.6 | 10.11× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,800.0 | 175.0 | 10.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,041.0 | 583.0 | 10.36× faster |
| Output reuse: mean | 8 × 3, float64 | 2,083.4 | 200.0 | 10.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,145.5 | 584.0 | 10.52× faster |
| isposinf | 3 elements | 984.6 | 93.3 | 10.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,167.0 | 583.0 | 10.58× faster |
| random.randint | 3 elements | 2,165.8 | 204.4 | 10.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,249.5 | 583.5 | 10.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,334.0 | 583.0 | 10.86× faster |
| linalg.norm | 3 elements | 672.5 | 61.7 | 10.90× faster |
| 3D vector length (norm) | pre-existing rows | 675.0 | 61.7 | 10.94× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,377.1 | 670.9 | 11.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,458.5 | 584.0 | 11.06× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,312.5 | 209.0 | 11.06× faster |
| 2D vector length (norm) | pre-existing rows | 673.9 | 60.7 | 11.10× faster |
| mean | 3 elements | 1,366.9 | 122.5 | 11.16× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,542.0 | 583.5 | 11.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,562.5 | 583.0 | 11.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 209.0 | 11.36× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,077.1 | 1,304.1 | 11.56× faster |
| nansum | 3 elements, finite/NaN | 2,136.0 | 183.3 | 11.65× faster |
| any | 1,024 elements | 1,503.1 | 125.0 | 12.02× faster |
| all | 3 elements | 1,039.3 | 84.9 | 12.24× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,489.6 | 120.9 | 12.32× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,750.0 | 458.0 | 12.55× faster |
| Output reuse: var | 8 × 3, float64 | 5,079.2 | 400.0 | 12.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,833.5 | 458.0 | 12.74× faster |
| determinant | 3 × 3 | 1,414.9 | 110.5 | 12.80× faster |
| unique: return counts | 8 elements | 4,429.2 | 345.9 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,875.0 | 458.0 | 12.83× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,575.0 | 200.0 | 12.88× faster |
| linalg.det | 3 × 3 | 1,433.4 | 110.6 | 12.96× faster |
| roll | 3 elements | 3,291.3 | 252.3 | 13.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,250.0 | 395.5 | 13.27× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,833.0 | 437.5 | 13.33× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,320.8 | 172.9 | 13.42× faster |
| Output reuse: std | 8 × 3, float64 | 5,393.7 | 395.9 | 13.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,250.0 | 458.0 | 13.65× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,610.5 | 554.2 | 13.73× faster |
| argwhere | 3 elements | 1,266.3 | 91.4 | 13.85× faster |
| tile | 3 elements | 1,604.2 | 115.2 | 13.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,125.0 | 437.5 | 14.00× faster |
| normalize | 3 elements | 1,071.3 | 76.1 | 14.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,167.0 | 437.5 | 14.10× faster |
| Arguments: unique equal nan | 8 elements | 4,350.0 | 308.3 | 14.11× faster |
| linspace | 3 elements | 2,283.9 | 160.2 | 14.26× faster |
| 3D vector normalization | pre-existing rows | 1,095.0 | 76.2 | 14.37× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,862.5 | 129.2 | 14.42× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,895.5 | 333.0 | 14.70× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,145.5 | 417.0 | 14.74× faster |
| 2D vector normalization | pre-existing rows | 1,098.0 | 74.4 | 14.76× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,979.5 | 333.0 | 14.95× faster |
| Arguments: unique options | 8 elements | 7,543.8 | 491.6 | 15.35× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,791.0 | 375.0 | 15.44× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,810.4 | 437.5 | 15.57× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,764.5 | 812.5 | 15.71× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,206.3 | 1,716.6 | 15.85× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,241.6 | 1,712.5 | 15.91× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,270.8 | 329.1 | 16.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,375.0 | 333.0 | 16.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,417.0 | 334.0 | 16.22× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,458.0 | 334.0 | 16.34× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,226.7 | 1,664.6 | 16.36× faster |
| Arguments: var correction | 8 × 3, float64 | 5,158.3 | 314.6 | 16.40× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,875.1 | 1,687.5 | 16.52× faster |
| nanmax | 3 elements, finite/NaN | 1,506.0 | 91.0 | 16.55× faster |
| nanmin | 3 elements, finite/NaN | 1,505.8 | 90.8 | 16.58× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,233.4 | 1,687.5 | 16.73× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,093.7 | 300.0 | 16.98× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,666.0 | 333.0 | 17.02× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,666.5 | 333.0 | 17.02× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,525.0 | 314.6 | 17.56× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,391.7 | 304.2 | 17.72× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,683.4 | 1,447.9 | 17.74× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,722.9 | 1,441.7 | 17.84× faster |
| Arguments: std correction | 8 × 3, float64 | 5,429.2 | 300.0 | 18.10× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,777.1 | 1,420.8 | 18.85× faster |
| Array protocol: contains | 3 int64 elements | 954.8 | 50.5 | 18.91× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,343.7 | 1,387.5 | 18.99× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,610.4 | 706.2 | 19.27× faster |
| unique | 3 elements | 3,792.0 | 182.1 | 20.82× faster |
| std | 3 elements | 4,668.5 | 169.4 | 27.56× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,745.8 | 560.5 | 28.09× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,178.3 | 1,294.6 | 28.72× faster |
| unique: axis=0, return index | 8 × 2 | 12,939.6 | 431.2 | 30.01× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,960.4 | 591.7 | 30.35× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,064.6 | 5,458.3 | 31.52× faster |
| unique: axis=0, return counts | 512 × 2 | 126,241.7 | 3,966.7 | 31.83× faster |
| unique: axis=0, return counts | 8 × 2 | 14,737.5 | 437.5 | 33.69× faster |
| isclose | 3 elements | 7,312.7 | 214.6 | 34.08× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,183.3 | 4,008.4 | 35.22× faster |
| unique: axis=0, return index | 512 × 2 | 133,850.0 | 3,441.7 | 38.89× faster |
| allclose | 3 elements | 8,204.8 | 122.3 | 67.09× faster |
| cross | 3 elements | 9,479.0 | 80.6 | 117.61× faster |
| 3D vector cross product | pre-existing rows | 9,508.9 | 80.6 | 117.98× faster |
| Array protocol: repr | 3 int64 elements | 10,081.0 | 81.5 | 123.69× faster |
| coplanar | 4 points | 11,598.7 | 49.2 | 235.75× faster |
| coplanar | 1,024 points | 694,127.9 | 1,081.5 | 641.82× faster |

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

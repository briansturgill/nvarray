# nvarray full benchmark (arm64, darwin)

**2026-12-15 20:30 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1922/1997**
Median nvarray vs NumPy: **2.72× faster** · Average nvarray vs NumPy: **4.38× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 8,042.0 | 19,500.0 | 2.42× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 8,229.5 | 19,625.0 | 2.38× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.7 | 9,095.9 | 2.29× slower |
| exp **NumPy wins** | 1,024 elements | 2,767.3 | 6,110.6 | 2.21× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, contiguous | 2,542.0 | 5,167.0 | 2.03× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 479.5 | 833.0 | 1.74× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,320.8 | 14,387.5 | 1.73× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 3,125.0 | 5,145.5 | 1.65× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, reversed | 3,166.5 | 5,125.0 | 1.62× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,762.1 | 5,889.0 | 1.57× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,270.5 | 11,083.5 | 1.52× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,500.0 | 11,125.0 | 1.48× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,375.0 | 10,875.0 | 1.47× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,625.0 | 10,875.0 | 1.43× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 3,770.8 | 5,108.3 | 1.35× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 306.3 | 412.5 | 1.35× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 3,775.0 | 4,987.5 | 1.32× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 4,712.5 | 6,066.7 | 1.29× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,187.5 | 11,708.0 | 1.27× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,417.0 | 11,875.0 | 1.26× slower |
| log **NumPy wins** | 1,024 elements | 3,246.7 | 4,076.0 | 1.26× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 8,958.5 | 11,084.0 | 1.24× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,229.5 | 11,250.0 | 1.22× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,187.5 | 11,166.0 | 1.22× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 4,752.0 | 5,691.7 | 1.20× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,458.0 | 11,209.0 | 1.19× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,917.0 | 11,750.0 | 1.18× slower |
| 2D cos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 459.0 | 541.0 | 1.18× slower |
| sin **NumPy wins** | 1,024 elements | 2,774.1 | 3,266.7 | 1.18× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, reversed | 709.0 | 833.0 | 1.17× slower |
| cos **NumPy wins** | 1,024 elements | 2,852.6 | 3,345.7 | 1.17× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 5,204.1 | 6,070.8 | 1.17× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 583.0 | 1.17× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,125.0 | 11,708.0 | 1.16× slower |
| log2 **NumPy wins** | 1,024 elements | 3,301.5 | 3,816.9 | 1.16× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,166.5 | 11,708.0 | 1.15× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,106.0 | 5,859.4 | 1.15× slower |
| log10 **NumPy wins** | 1,024 elements | 3,573.5 | 4,075.6 | 1.14× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 4,527.1 | 5,112.5 | 1.13× slower |
| 2D log2 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 520.5 | 583.0 | 1.12× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 4,706.3 | 5,197.9 | 1.10× slower |
| Output reuse: arcsinh **NumPy wins** | 8 × 3, float64 | 412.5 | 454.1 | 1.10× slower |
| 2D sin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 458.5 | 500.0 | 1.09× slower |
| 2D expm1 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 542.0 | 1.08× slower |
| expm1 **NumPy wins** | 1,024 elements | 3,240.2 | 3,501.9 | 1.08× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 316.6 | 341.7 | 1.08× slower |
| 2D log10 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.0 | 583.0 | 1.08× slower |
| Output reuse: log10 **NumPy wins** | 8 × 3, float64 | 323.0 | 341.7 | 1.06× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 21,667.0 | 22,833.0 | 1.05× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, transposed-strided | 2,583.0 | 2,708.0 | 1.05× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,104.2 | 8,475.0 | 1.05× slower |
| 2D arcsinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 916.5 | 958.0 | 1.05× slower |
| sinh **NumPy wins** | 1,024 elements | 3,446.9 | 3,594.4 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 21,875.0 | 22,792.0 | 1.04× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 2,584.0 | 2,687.5 | 1.04× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,625.0 | 12,084.0 | 1.04× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 10,677.0 | 11,066.7 | 1.04× slower |
| Output reuse: log2 **NumPy wins** | 8 × 3, float64 | 314.6 | 325.0 | 1.03× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,187.5 | 12,583.0 | 1.03× slower |
| Output reuse: expm1 **NumPy wins** | 8 × 3, float64 | 316.6 | 325.0 | 1.03× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,875.0 | 12,145.5 | 1.02× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,437.5 | 12,625.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.4 | 60.2 | 1.01× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 333.3 | 337.5 | 1.01× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 1,667.0 | 1,687.5 | 1.01× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 1,687.5 | 1,708.0 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,675.1 | 7,756.5 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,678.6 | 7,756.8 | 1.01× slower |
| sin out **NumPy wins** | 512 elements | 1,733.4 | 1,745.9 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.6 | 60.0 | 1.01× slower |
| 2D sinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.0 | 542.0 | 1.00× slower |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: log1p | 8 × 3, float64 | 341.7 | 341.7 | same speed |
| asarray | 1,024 elements | 59.6 | 59.6 | same speed |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 583.0 | 1.00× faster |
| asarray | 3 elements | 59.8 | 59.6 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.7 | 9,960.5 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 38.0 | 37.7 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,485.5 | 5,439.6 | 1.01× faster |
| Output reuse: sinh | 8 × 3, float64 | 329.2 | 325.0 | 1.01× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.8 | 958.4 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 11,870.8 | 1.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 9,291.0 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 203.2 | 196.1 | 1.04× faster |
| arcsinh | 1,024 elements | 7,542.7 | 7,279.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,417.0 | 9,062.5 | 1.04× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,500.0 | 8,166.0 | 1.04× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,854.1 | 5,612.5 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,084.0 | 12,542.0 | 1.04× faster |
| tan | 1,024 elements | 3,568.9 | 3,411.4 | 1.05× faster |
| arctan | 1,024 elements | 3,906.5 | 3,707.3 | 1.05× faster |
| Output reuse: arcsin | 8 × 3, float64 | 343.8 | 325.0 | 1.06× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,227.0 | 5,864.5 | 1.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,334.0 | 12,542.0 | 1.06× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,562.5 | 8,042.0 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 220.2 | 205.9 | 1.07× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 583.5 | 1.07× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.5 | 542.0 | 1.08× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.8 | 900.0 | 1.08× faster |
| arccos | 1,024 elements | 4,177.4 | 3,839.9 | 1.09× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,310.4 | 3,041.6 | 1.09× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,466.7 | 3,179.1 | 1.09× faster |
| Array method: tolist | 3 elements | 110.6 | 101.4 | 1.09× faster |
| divmod | 1,024 elements | 5,209.7 | 4,771.3 | 1.09× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,908.3 | 7,222.9 | 1.09× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,097.1 | 10,925.4 | 1.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,083.5 | 1,875.0 | 1.11× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,375.0 | 9,291.0 | 1.12× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 279.1 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,706.7 | 46,868.3 | 1.12× faster |
| arctan2 | 1,024 elements | 6,827.5 | 6,068.2 | 1.13× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 275.0 | 1.14× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,660.4 | 5,850.0 | 1.14× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,959.0 | 11,375.0 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 2,083.0 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 2,083.0 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,354.5 | 2,062.5 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,624.0 | 51,317.3 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,679.0 | 58,213.1 | 1.15× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,729.5 | 3,250.0 | 1.15× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,500.0 | 1,300.0 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 541.5 | 1.15× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,937.5 | 7,729.5 | 1.16× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,354.0 | 8,083.0 | 1.16× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 8,979.5 | 7,750.0 | 1.16× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,208.0 | 11,375.0 | 1.16× faster |
| log1p | 1,024 elements | 4,581.3 | 3,940.2 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 2,042.0 | 1.16× faster |
| hypot | 1,024 elements | 2,278.8 | 1,958.2 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,225.3 | 1,052.6 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,905.2 | 38,520.0 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.0 | 2,000.0 | 1.17× faster |
| Array method: transpose | 3 elements | 147.9 | 126.5 | 1.17× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.7 | 291.7 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,208.0 | 1,875.0 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 275.0 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,177.0 | 5,220.8 | 1.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,379.2 | 2,854.2 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.3 | 7,329.2 | 1.18× faster |
| floor divide | 1,024 elements | 5,059.2 | 4,264.2 | 1.19× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,125.0 | 937.5 | 1.20× faster |
| Array method: transpose | 1,024 elements | 151.9 | 126.5 | 1.20× faster |
| Arguments: array copy | 512 × 3, float64 | 110.4 | 91.7 | 1.20× faster |
| random.seed | seed value | 1,484.4 | 1,224.0 | 1.21× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 7,212.5 | 1.21× faster |
| Output reuse: stack | 512 × 3, float64 | 6,129.1 | 5,039.6 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,647.9 | 5,445.9 | 1.22× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 750.0 | 1.22× faster |
| vecdot | 1,024 elements | 617.5 | 501.5 | 1.23× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 337.5 | 1.23× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 337.5 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 167.1 | 134.6 | 1.24× faster |
| Array method: prod | 1,024 elements | 1,737.1 | 1,392.1 | 1.25× faster |
| Array method: ravel | 3 elements | 97.2 | 77.8 | 1.25× faster |
| Array method: ravel | 1,024 elements | 97.2 | 77.8 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.4 | 606.2 | 1.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,708.0 | 7,750.0 | 1.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,208.0 | 8,125.0 | 1.26× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,325.0 | 1,050.0 | 1.26× faster |
| fromiter | 1,024 elements | 11,781.2 | 9,317.7 | 1.26× faster |
| arcsin | 1,024 elements | 4,529.2 | 3,570.8 | 1.27× faster |
| Output reuse: square | 512 × 3, float64 | 439.6 | 345.8 | 1.27× faster |
| Arguments: fromiter count | 512 Python integers | 6,114.6 | 4,781.3 | 1.28× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,756.2 | 5,270.9 | 1.28× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 2,250.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.8 | 103.5 | 1.30× faster |
| zeros | 1,024 elements | 239.5 | 183.5 | 1.31× faster |
| concatenate | 3 elements | 398.5 | 305.0 | 1.31× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,292.0 | 1,750.0 | 1.31× faster |
| mod | 1,024 elements | 5,194.0 | 3,959.8 | 1.31× faster |
| remainder | 1,024 elements | 5,195.5 | 3,958.0 | 1.31× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,041.0 | 792.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,312.5 | 1,750.0 | 1.32× faster |
| Array method: reshape | 1,024 elements | 144.1 | 108.7 | 1.33× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,417.0 | 4,083.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,334.0 | 1,750.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 500.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.0 | 500.0 | 1.33× faster |
| Output reuse: square | 8 × 3, float64 | 256.2 | 191.6 | 1.34× faster |
| squeeze | 1 × 3 | 191.5 | 143.1 | 1.34× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,479.0 | 7,770.5 | 1.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,433.3 | 11,429.2 | 1.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 1,750.0 | 1.36× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.9 | 291.7 | 1.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,479.2 | 11,387.5 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,687.5 | 11,439.5 | 1.37× faster |
| Output reuse: degrees | 8 × 3, float64 | 275.0 | 200.0 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,454.5 | 1,055.7 | 1.38× faster |
| concatenate | 1,024 elements | 696.7 | 505.2 | 1.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 816.7 | 591.7 | 1.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 2,125.0 | 1.38× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 542.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 542.0 | 1.38× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,179.1 | 850.0 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,833.5 | 2,041.0 | 1.39× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,708.0 | 1.39× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.7 | 316.7 | 1.39× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,250.0 | 3,042.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,916.0 | 2,084.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.0 | 2,083.0 | 1.40× faster |
| Output reuse: logical not | 512 × 3, float64 | 800.0 | 566.7 | 1.41× faster |
| integer minimum | 1,024 elements, int64 | 509.0 | 360.0 | 1.41× faster |
| right shift | 1,024 elements | 492.8 | 348.2 | 1.42× faster |
| left shift | 1,024 elements | 464.3 | 328.0 | 1.42× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 843.8 | 595.8 | 1.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,667.0 | 3,292.0 | 1.42× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,833.0 | 6,229.5 | 1.42× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 709.0 | 500.0 | 1.42× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 2,084.0 | 1.42× faster |
| float64 | scalar 1,024 | 85.8 | 60.4 | 1.42× faster |
| integer maximum | 1,024 elements, int64 | 505.4 | 355.4 | 1.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,833.0 | 6,208.0 | 1.42× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 833.0 | 584.0 | 1.43× faster |
| float64 | scalar 3 | 86.3 | 60.4 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 583.0 | 1.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,791.0 | 6,145.5 | 1.43× faster |
| Output reuse: floor | 512 × 3, float64 | 441.6 | 308.4 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 183.3 | 1.43× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,791.5 | 6,125.0 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 1,993.2 | 1,387.1 | 1.44× faster |
| Output reuse: ceil | 512 × 3, float64 | 443.7 | 308.3 | 1.44× faster |
| Output reuse: divmod | 8 × 3, float64 | 818.7 | 564.6 | 1.45× faster |
| Output reuse: round | 512 × 3, float64 | 816.6 | 562.5 | 1.45× faster |
| true divide | 1,024 elements | 484.1 | 332.4 | 1.46× faster |
| operator.right shift | 1,024 elements | 503.0 | 344.9 | 1.46× faster |
| divide | 1,024 elements | 485.9 | 332.2 | 1.46× faster |
| operator.left shift | 1,024 elements | 476.5 | 325.1 | 1.47× faster |
| frombuffer.writable | 3 elements | 139.4 | 95.0 | 1.47× faster |
| frombuffer.writable | 1,024 elements | 139.4 | 94.6 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,146.0 | 2,125.0 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,600.7 | 1,079.0 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,598.1 | 1,073.9 | 1.49× faster |
| nvarray | 1,024 elements | 245.7 | 165.0 | 1.49× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 250.0 | 167.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,625.0 | 1,750.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 250.0 | 166.5 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,733.3 | 2,483.3 | 1.50× faster |
| atleast 1d | 3 elements | 162.3 | 107.9 | 1.50× faster |
| atleast 1d | 1,024 elements | 162.3 | 107.9 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 250.0 | 166.0 | 1.51× faster |
| logical xor | 1,024 elements | 970.7 | 643.2 | 1.51× faster |
| flip | 1,024 elements | 265.4 | 175.8 | 1.51× faster |
| flip | 3 elements | 264.8 | 175.0 | 1.51× faster |
| sqrt out | 512 elements | 416.7 | 275.0 | 1.52× faster |
| Output reuse: sign | 512 × 3, float64 | 1,035.4 | 683.3 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,416.0 | 2,250.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,416.5 | 2,250.0 | 1.52× faster |
| sqrt | 1,024 elements | 597.0 | 392.8 | 1.52× faster |
| Array method: reshape | 3 elements | 144.4 | 94.9 | 1.52× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,667.0 | 1,750.0 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,667.0 | 1,750.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,375.0 | 2,208.5 | 1.53× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,125.0 | 2,042.0 | 1.53× faster |
| operator.divmod | 1,024 elements | 2,239.2 | 1,462.9 | 1.53× faster |
| integer divmod | 1,024 elements, int64 | 2,220.5 | 1,446.8 | 1.53× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 542.0 | 1.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,542.0 | 6,208.0 | 1.54× faster |
| Output reuse: invert | 512 × 3, int64 | 429.2 | 279.2 | 1.54× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 833.5 | 542.0 | 1.54× faster |
| Output reuse: signbit | 512 × 3, float64 | 372.9 | 241.7 | 1.54× faster |
| Output reuse: negative | 512 × 3, float64 | 443.7 | 287.5 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,417.0 | 2,209.0 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 175.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.5 | 1,750.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 1,292.0 | 1.55× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,292.0 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,625.0 | 6,208.0 | 1.55× faster |
| Output reuse: rint | 512 × 3, float64 | 433.4 | 279.2 | 1.55× faster |
| maximum | 1,024 elements | 497.6 | 319.5 | 1.56× faster |
| Output reuse: abs | 512 × 3, float64 | 447.9 | 287.5 | 1.56× faster |
| minimum | 1,024 elements | 498.0 | 319.6 | 1.56× faster |
| prod | 1,024 elements | 2,161.7 | 1,383.8 | 1.56× faster |
| repeat | 1,024 elements | 1,282.5 | 820.6 | 1.56× faster |
| subtract | 1,024 elements | 454.9 | 290.3 | 1.57× faster |
| Arguments: transpose axes | 512 × 3, float64 | 333.3 | 212.5 | 1.57× faster |
| multiply | 1,024 elements | 456.4 | 289.6 | 1.58× faster |
| add | 1,024 elements | 457.2 | 289.8 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 791.0 | 500.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 500.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.5 | 500.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,104.5 | 1,958.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,041.5 | 1,916.0 | 1.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 2,042.0 | 1.59× faster |
| Arguments: fromiter count | 8 Python integers | 445.9 | 279.2 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,937.5 | 1,833.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 416.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 416.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,875.0 | 1,792.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 1,792.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,916.0 | 1,812.5 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,083.0 | 1,292.0 | 1.61× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 904.2 | 560.5 | 1.61× faster |
| Output reuse: trunc | 8 × 3, float64 | 256.2 | 158.3 | 1.62× faster |
| empty | 1,024 elements | 144.9 | 89.4 | 1.62× faster |
| isinf | 1,024 elements | 386.0 | 237.1 | 1.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,020.5 | 1,854.5 | 1.63× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 270.5 | 166.0 | 1.63× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,375.0 | 3,292.0 | 1.63× faster |
| Output reuse: power | 8 × 3, float64 | 579.2 | 354.2 | 1.64× faster |
| var | 1,024 elements | 5,117.1 | 3,120.2 | 1.64× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,093.8 | 1,275.0 | 1.64× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 416.5 | 1.65× faster |
| var | 3 elements | 4,315.2 | 2,596.7 | 1.66× faster |
| Output reuse: divide | 512 × 3, float64 | 679.1 | 408.3 | 1.66× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 416.0 | 250.0 | 1.66× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 645.8 | 387.5 | 1.67× faster |
| Array protocol: unpickle | 3 int64 elements | 1,902.3 | 1,141.4 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 375.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 375.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 1,750.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 834.0 | 500.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 834.0 | 500.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 834.0 | 500.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 250.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 250.0 | 1.67× faster |
| Array method: flatten | 1,024 elements | 338.7 | 202.9 | 1.67× faster |
| square | 3 elements | 235.2 | 140.8 | 1.67× faster |
| iterable | 1,024 elements | 97.1 | 58.1 | 1.67× faster |
| array | 3 elements | 224.0 | 133.9 | 1.67× faster |
| frombuffer | 3 elements | 156.2 | 93.3 | 1.67× faster |
| frombuffer | 1,024 elements | 156.2 | 93.3 | 1.67× faster |
| pow | 3 elements | 273.6 | 163.3 | 1.68× faster |
| iterable | 3 elements | 97.1 | 57.9 | 1.68× faster |
| power | 3 elements | 273.7 | 163.1 | 1.68× faster |
| empty | 3 elements | 120.2 | 71.5 | 1.68× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,166.6 | 1,287.5 | 1.68× faster |
| square | 1,024 elements | 404.2 | 240.0 | 1.68× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 395.5 | 1.69× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 650.0 | 385.4 | 1.69× faster |
| Array method: copy | 1,024 elements | 333.1 | 197.4 | 1.69× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 650.0 | 383.3 | 1.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,458.0 | 6,167.0 | 1.70× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,458.5 | 2,625.0 | 1.70× faster |
| isnan | 1,024 elements | 401.2 | 236.2 | 1.70× faster |
| nvarray | 3 elements | 128.1 | 75.4 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 709.0 | 417.0 | 1.70× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 708.0 | 416.0 | 1.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,916.0 | 1,708.0 | 1.71× faster |
| ndim | 1,024 elements | 117.9 | 69.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,416.0 | 2,584.0 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,229.5 | 5,396.0 | 1.71× faster |
| ndim | 3 elements | 118.1 | 69.0 | 1.71× faster |
| fromiter | 3 elements | 345.6 | 201.5 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,604.5 | 5,584.0 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,250.0 | 5,375.0 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,541.5 | 5,542.0 | 1.72× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 459.0 | 1.73× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 459.0 | 1.73× faster |
| integer remainder | 1,024 elements, int64 | 1,833.8 | 1,061.3 | 1.73× faster |
| integer mod | 1,024 elements, int64 | 1,834.3 | 1,061.1 | 1.73× faster |
| sin out | 8 elements | 266.6 | 154.2 | 1.73× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,417.0 | 2,542.0 | 1.74× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 735.5 | 420.9 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| around.decimals | 1,024 elements | 1,925.6 | 1,099.4 | 1.75× faster |
| zeros | 3 elements | 129.8 | 74.1 | 1.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,875.0 | 6,208.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 166.0 | 1.75× faster |
| trunc | 1,024 elements | 399.6 | 227.7 | 1.75× faster |
| where(condition): 2d | 8 × 2 | 425.0 | 241.7 | 1.76× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,208.0 | 1.76× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 156.3 | 1.76× faster |
| round.decimals | 1,024 elements | 1,930.6 | 1,096.0 | 1.76× faster |
| arange | 1,024 elements | 429.5 | 243.8 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,333.0 | 2,458.0 | 1.76× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,849.2 | 1,046.9 | 1.77× faster |
| Arguments: take clip | 8 × 3, float64 | 722.9 | 408.4 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 2,542.0 | 1.77× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 539.5 | 304.1 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,025.0 | 5,645.9 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 375.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| linalg.norm | 1,024 elements | 805.7 | 452.2 | 1.78× faster |
| trunc | 3 elements | 234.0 | 131.0 | 1.79× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 395.5 | 1.79× faster |
| interp | 1,024 elements | 4,869.8 | 2,720.0 | 1.79× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,120.8 | 16,808.3 | 1.79× faster |
| Output reuse: right shift | 512 × 3, int64 | 650.0 | 362.5 | 1.79× faster |
| Output reuse: abs | 8 × 3, float64 | 254.2 | 141.7 | 1.79× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 145.9 | 1.80× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 291.7 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 416.5 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,239.5 | 687.5 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,104.0 | 1,166.0 | 1.80× faster |
| isfinite | 1,024 elements | 377.5 | 209.2 | 1.80× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.2 | 362.5 | 1.80× faster |
| Array method: flatten | 3 elements | 174.8 | 96.6 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,167.0 | 1,750.0 | 1.81× faster |
| Output reuse: positive | 8 × 3, float64 | 260.4 | 143.8 | 1.81× faster |
| Arguments: bincount weights | 8 elements | 347.9 | 191.6 | 1.82× faster |
| logical not | 1,024 elements | 624.6 | 343.6 | 1.82× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 137.5 | 1.82× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 137.5 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,125.0 | 1,167.0 | 1.82× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 141.7 | 1.82× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,664.6 | 16,775.0 | 1.83× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,049.5 | 1,663.5 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 375.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 687.5 | 375.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 687.5 | 375.0 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,937.0 | 5,417.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,145.5 | 1,167.0 | 1.84× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 337.5 | 183.4 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,145.5 | 1,708.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,458.0 | 2,416.0 | 1.85× faster |
| Array method: copy | 3 elements | 170.3 | 92.2 | 1.85× faster |
| where(condition): 1d | 8 elements | 254.2 | 137.5 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,875.0 | 5,333.0 | 1.85× faster |
| diagonal | 32 × 32 | 401.2 | 216.5 | 1.85× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 818.8 | 441.6 | 1.85× faster |
| fmax | 1,024 elements | 495.4 | 267.1 | 1.85× faster |
| fmin | 1,024 elements | 494.8 | 266.5 | 1.86× faster |
| rint | 1,024 elements | 397.9 | 214.2 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,271.0 | 5,520.5 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,354.0 | 5,562.5 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 1,875.0 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 1,875.0 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 816.7 | 437.5 | 1.87× faster |
| diagonal | 1 × 3 | 405.6 | 216.9 | 1.87× faster |
| sqrt out | 8 elements | 241.7 | 129.2 | 1.87× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 334.0 | 1.87× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 334.0 | 1.87× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 334.0 | 1.87× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 334.0 | 1.87× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 304.2 | 162.5 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 133.4 | 1.87× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,375.0 | 2,334.0 | 1.87× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 133.3 | 1.88× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| arange | 3 elements | 259.8 | 138.2 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 354.5 | 1.88× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 822.9 | 437.5 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,547.9 | 822.9 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 354.5 | 1.88× faster |
| ceil | 1,024 elements | 401.0 | 212.6 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 395.5 | 1.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 395.5 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,083.5 | 1,625.0 | 1.90× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.8 | 247.9 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,167.0 | 1,666.5 | 1.90× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 133.4 | 1.91× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 468.7 | 245.9 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 459.0 | 1.91× faster |
| Output reuse: multiply | 512 × 3, float64 | 595.9 | 312.5 | 1.91× faster |
| Output reuse: take | 8 × 3, float64 | 1,025.0 | 537.5 | 1.91× faster |
| subtract | 3 elements | 258.4 | 135.5 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 458.5 | 1.91× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,375.0 | 2,292.0 | 1.91× faster |
| multiply | 3 elements | 254.8 | 133.4 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,458.0 | 2,333.0 | 1.91× faster |
| mod | 3 elements | 271.0 | 141.7 | 1.91× faster |
| floor | 1,024 elements | 405.1 | 211.8 | 1.91× faster |
| Arguments: take wrap | 8 × 3, float64 | 741.7 | 387.5 | 1.91× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.8 | 245.9 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,083.5 | 1,604.5 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,625.0 | 1.92× faster |
| Output reuse: remainder | 8 × 3, float64 | 537.5 | 279.1 | 1.93× faster |
| remainder | 3 elements | 272.4 | 141.3 | 1.93× faster |
| atleast 2d | 3 elements | 311.3 | 161.3 | 1.93× faster |
| fmin.different | 1,024 elements | 474.2 | 245.4 | 1.93× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 645.5 | 334.0 | 1.93× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 645.5 | 334.0 | 1.93× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 334.0 | 1.93× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 333.5 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| integer add | 1,024 elements, int64 | 449.8 | 232.3 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.4 | 133.4 | 1.94× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 645.5 | 333.0 | 1.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 841.3 | 432.7 | 1.94× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 308.4 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,084.0 | 1,584.0 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,083.0 | 1,583.0 | 1.95× faster |
| Arguments: empty like shape | 512 × 3, float64 | 308.3 | 158.3 | 1.95× faster |
| atleast 2d | 1,024 elements | 314.2 | 161.2 | 1.95× faster |
| bincount | 3 elements | 234.6 | 120.2 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,416.5 | 1,750.0 | 1.95× faster |
| size | 1,024 elements | 141.9 | 72.5 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,959.0 | 1,000.0 | 1.96× faster |
| Output reuse: add | 512 × 3, float64 | 604.2 | 308.4 | 1.96× faster |
| size | 3 elements | 142.1 | 72.5 | 1.96× faster |
| integer subtract | 1,024 elements, int64 | 447.9 | 228.5 | 1.96× faster |
| normalize | 1,024 elements | 1,464.6 | 745.5 | 1.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,035.4 | 16,812.5 | 1.96× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,959.0 | 1,500.0 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,083.0 | 1,562.5 | 1.97× faster |
| bitwise and | 1,024 elements | 453.0 | 229.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,041.0 | 2,042.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,042.0 | 2,042.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,042.0 | 2,042.0 | 1.98× faster |
| empty like | 3 elements | 180.2 | 91.0 | 1.98× faster |
| bitwise xor | 1,024 elements | 452.6 | 228.2 | 1.98× faster |
| Output reuse: concatenate | 8 × 3, float64 | 562.5 | 283.4 | 1.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,329.2 | 16,770.8 | 1.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,562.5 | 1,792.0 | 1.99× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,812.5 | 1,917.0 | 1.99× faster |
| bitwise or | 1,024 elements | 454.8 | 228.6 | 1.99× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 334.0 | 1.99× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 334.0 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 916.5 | 459.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 354.5 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 833.0 | 417.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 316.7 | 158.4 | 2.00× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.9 | 285.5 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,917.0 | 1,458.5 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.5 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,084.0 | 1,542.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 416.0 | 208.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,666.5 | 833.0 | 2.00× faster |
| copysign | 3 elements | 252.1 | 126.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 833.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| add | 3 elements | 263.9 | 131.7 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| interp.periodic | 1,024 elements | 21,725.4 | 10,833.1 | 2.01× faster |
| fabs | 3 elements | 235.0 | 117.1 | 2.01× faster |
| bitwise not | 1,024 elements | 396.7 | 197.2 | 2.01× faster |
| integer absolute | 1,024 elements, int64 | 403.6 | 199.8 | 2.02× faster |
| where(condition): 2d | 512 × 2 | 4,350.0 | 2,150.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.0 | 1,708.5 | 2.02× faster |
| fmin | 3 elements | 260.6 | 128.5 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 1,458.0 | 2.03× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.9 | 133.4 | 2.03× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,708.0 | 1,333.5 | 2.03× faster |
| arcsinh | 3 elements | 267.9 | 131.9 | 2.03× faster |
| integer negative | 1,024 elements, int64 | 403.5 | 198.5 | 2.03× faster |
| integer equal | 1,024 elements, int64 | 429.5 | 211.2 | 2.03× faster |
| integer less equal | 1,024 elements, int64 | 429.5 | 211.2 | 2.03× faster |
| degrees | 3 elements | 224.8 | 110.5 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,645.5 | 1,791.5 | 2.03× faster |
| fmax | 3 elements | 262.7 | 129.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,208.0 | 1,084.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,542.0 | 2,229.5 | 2.04× faster |
| absolute | 1,024 elements | 403.2 | 197.9 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,562.0 | 5,667.0 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,145.5 | 5,458.0 | 2.04× faster |
| invert | 1,024 elements | 401.3 | 196.4 | 2.04× faster |
| bitwise invert | 1,024 elements | 398.3 | 194.8 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,167.0 | 5,458.0 | 2.05× faster |
| integer less | 1,024 elements, int64 | 431.2 | 210.7 | 2.05× faster |
| rad2deg | 3 elements | 227.0 | 110.9 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,645.5 | 5,687.5 | 2.05× faster |
| signbit | 1,024 elements | 355.0 | 173.3 | 2.05× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,195.8 | 1,070.8 | 2.05× faster |
| integer abs | 1,024 elements, int64 | 411.8 | 200.5 | 2.05× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 375.0 | 2.05× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 375.0 | 2.05× faster |
| copy | 1,024 elements | 439.2 | 213.7 | 2.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,625.0 | 2,250.0 | 2.06× faster |
| integer operator.subtract | 1,024 elements, int64 | 460.1 | 223.7 | 2.06× faster |
| integer multiply | 1,024 elements, int64 | 724.2 | 352.1 | 2.06× faster |
| integer greater | 1,024 elements, int64 | 435.8 | 211.7 | 2.06× faster |
| nanmin | 1,024 elements, finite/NaN | 1,600.2 | 776.2 | 2.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,601.5 | 776.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,979.5 | 958.0 | 2.07× faster |
| integer greater equal | 1,024 elements, int64 | 436.3 | 211.0 | 2.07× faster |
| divide | 3 elements | 252.6 | 122.1 | 2.07× faster |
| operator.xor | 1,024 elements | 468.8 | 226.6 | 2.07× faster |
| negative | 1,024 elements | 415.3 | 200.7 | 2.07× faster |
| integer operator.add | 1,024 elements, int64 | 468.4 | 226.1 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,583.0 | 1,729.5 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,333.0 | 1,125.0 | 2.07× faster |
| integer not equal | 1,024 elements, int64 | 442.2 | 213.0 | 2.08× faster |
| deg2rad | 3 elements | 225.6 | 108.5 | 2.08× faster |
| abs | 1,024 elements | 416.0 | 200.0 | 2.08× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 467.6 | 224.7 | 2.08× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 470.6 | 225.9 | 2.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,083.0 | 1,958.5 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 959.0 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 2,732.9 | 1,310.4 | 2.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,042.0 | 1,458.0 | 2.09× faster |
| radians | 3 elements | 226.5 | 108.5 | 2.09× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 1,375.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 958.0 | 458.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 958.5 | 458.0 | 2.09× faster |
| arcsin | 3 elements | 241.5 | 115.2 | 2.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,104.5 | 1,000.0 | 2.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 223.5 | 106.1 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,666.5 | 791.0 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,021.0 | 958.5 | 2.11× faster |
| integer operator.less | 1,024 elements, int64 | 444.4 | 210.7 | 2.11× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.0 | 375.0 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,125.0 | 5,270.5 | 2.11× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,479.0 | 5,437.5 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,542.0 | 5,458.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,583.0 | 2,167.0 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,417.0 | 3,979.0 | 2.12× faster |
| 3D vector subtraction | pre-existing rows | 273.1 | 129.1 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 750.0 | 354.5 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 354.5 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 354.5 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,208.5 | 1,042.0 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,084.0 | 5,229.5 | 2.12× faster |
| integer operator.equal | 1,024 elements, int64 | 444.3 | 209.6 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 334.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 334.0 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.0 | 334.0 | 2.12× faster |
| integer operator.multiply | 1,024 elements, int64 | 739.1 | 348.2 | 2.12× faster |
| integer operator.less equal | 1,024 elements, int64 | 445.2 | 209.6 | 2.12× faster |
| 2D vector subtraction | pre-existing rows | 271.7 | 127.9 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.0 | 1,333.5 | 2.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,542.0 | 1,666.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| log1p | 3 elements | 240.6 | 113.1 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.5 | 333.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.0 | 959.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 333.0 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,218.8 | 1,979.2 | 2.13× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.8 | 220.8 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,625.0 | 2,167.0 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,562.5 | 5,417.0 | 2.13× faster |
| integer positive | 1,024 elements, int64 | 402.8 | 188.7 | 2.13× faster |
| logical xor | 3 elements | 256.7 | 120.2 | 2.14× faster |
| 3D vector addition | pre-existing rows | 277.6 | 129.7 | 2.14× faster |
| Array method: astype | 3 elements | 213.4 | 99.6 | 2.14× faster |
| 3D vector component-wise multiplication | pre-existing rows | 276.8 | 129.0 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,667.0 | 1,708.0 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,458.0 | 5,334.0 | 2.15× faster |
| floor divide | 3 elements | 270.3 | 125.8 | 2.15× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 358.3 | 166.7 | 2.15× faster |
| logical or | 3 elements | 258.5 | 120.2 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,167.0 | 5,187.5 | 2.15× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.7 | 216.7 | 2.15× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,768.8 | 820.9 | 2.15× faster |
| integer operator.absolute | 1,024 elements, int64 | 409.2 | 189.7 | 2.16× faster |
| integer operator.greater | 1,024 elements, int64 | 452.5 | 209.6 | 2.16× faster |
| integer operator.greater equal | 1,024 elements, int64 | 452.5 | 209.6 | 2.16× faster |
| rint | 3 elements | 231.3 | 107.1 | 2.16× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 756.3 | 350.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,208.0 | 1,020.5 | 2.16× faster |
| expm1 | 3 elements | 239.4 | 110.6 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,167.0 | 1,000.0 | 2.17× faster |
| Arguments: index range | 512 × 3, float64 | 17,147.9 | 7,912.5 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 542.0 | 250.0 | 2.17× faster |
| integer operator.not equal | 1,024 elements, int64 | 455.9 | 210.2 | 2.17× faster |
| integer operator.negative | 1,024 elements, int64 | 412.4 | 190.1 | 2.17× faster |
| Array method: max | 1,024 elements | 467.1 | 215.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 354.5 | 2.17× faster |
| 2D vector component-wise multiplication | pre-existing rows | 275.7 | 126.7 | 2.18× faster |
| log10 | 3 elements | 239.2 | 109.8 | 2.18× faster |
| 2D vector addition | pre-existing rows | 276.5 | 126.9 | 2.18× faster |
| integer operator.invert | 1,024 elements, int64 | 414.2 | 189.9 | 2.18× faster |
| true divide | 3 elements | 252.8 | 115.9 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,270.5 | 5,167.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,833.5 | 4,042.0 | 2.19× faster |
| integer operator.positive | 1,024 elements, int64 | 420.1 | 191.9 | 2.19× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 729.5 | 333.0 | 2.19× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 729.5 | 333.0 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 209.0 | 2.19× faster |
| sign | 1,024 elements | 962.0 | 438.8 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,770.5 | 4,000.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.0 | 1,292.0 | 2.19× faster |
| squeeze | 1 × 16 × 64 | 195.4 | 89.0 | 2.20× faster |
| arctan | 3 elements | 236.5 | 107.7 | 2.20× faster |
| sinh | 3 elements | 235.2 | 107.1 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 417.0 | 2.20× faster |
| log2 | 3 elements | 238.7 | 108.5 | 2.20× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 614.6 | 279.2 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,375.0 | 3,792.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,854.5 | 1,292.0 | 2.21× faster |
| log | 3 elements | 238.3 | 107.7 | 2.21× faster |
| fmin.different | 3 elements | 237.9 | 107.5 | 2.21× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 283.3 | 127.7 | 2.22× faster |
| exp | 3 elements | 236.5 | 106.5 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,666.0 | 750.0 | 2.22× faster |
| Output reuse: vecdot | 8 × 3, float64 | 602.1 | 270.8 | 2.22× faster |
| unique | 1,024 elements | 13,601.2 | 6,103.5 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,229.5 | 1,000.0 | 2.23× faster |
| empty like | 1,024 elements | 210.2 | 94.2 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,187.5 | 979.5 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,500.0 | 5,145.5 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,083.0 | 4,958.5 | 2.24× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,333.5 | 1,042.0 | 2.24× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,334.0 | 1,042.0 | 2.24× faster |
| Array method: min | 1,024 elements | 468.0 | 208.9 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,500.0 | 5,125.0 | 2.24× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 334.0 | 2.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 987.5 | 439.6 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.5 | 2.25× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,625.0 | 1,167.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,250.0 | 5,000.0 | 2.25× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,625.0 | 1,166.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,208.0 | 979.5 | 2.25× faster |
| logical and | 1,024 elements | 1,037.7 | 458.1 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 520.5 | 229.5 | 2.27× faster |
| Output reuse: var | 512 × 3, float64 | 12,966.7 | 5,712.5 | 2.27× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,068.8 | 8,835.4 | 2.27× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,052.0 | 900.0 | 2.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 292.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.0 | 291.5 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,292.0 | 1,000.0 | 2.29× faster |
| Array method: all | 1,024 elements | 1,068.8 | 466.0 | 2.29× faster |
| shape | 3 elements | 133.3 | 58.1 | 2.29× faster |
| shape | 1,024 elements | 133.3 | 58.1 | 2.29× faster |
| minimum | 3 elements | 261.4 | 113.8 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 416.0 | 2.31× faster |
| operator.divmod | 3 elements | 606.3 | 262.6 | 2.31× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 1,167.0 | 2.32× faster |
| squared distance | 1,024 elements | 975.9 | 420.5 | 2.32× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.5 | 1,167.0 | 2.32× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,709.0 | 1,167.0 | 2.32× faster |
| vstack | 1,024 elements | 1,489.6 | 640.4 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 291.0 | 125.0 | 2.33× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| integer true divide | 1,024 elements, int64 | 1,581.8 | 678.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| integer divide | 1,024 elements, int64 | 1,582.8 | 678.5 | 2.33× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,042.0 | 875.0 | 2.33× faster |
| maximum | 3 elements | 256.7 | 109.9 | 2.34× faster |
| Arguments: var correction | 512 × 3, float64 | 13,045.9 | 5,572.9 | 2.34× faster |
| signbit | 3 elements | 231.0 | 98.5 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 959.0 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,541.0 | 1,083.0 | 2.35× faster |
| copy | 3 elements | 274.0 | 116.7 | 2.35× faster |
| integer divmod | 3 elements, int64 | 596.9 | 254.1 | 2.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,141.7 | 5,585.4 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,833.0 | 3,750.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,833.0 | 3,750.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 1,167.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 1,167.0 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 541.0 | 229.5 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 541.5 | 229.5 | 2.36× faster |
| Output reuse: std | 512 × 3, float64 | 13,466.6 | 5,704.2 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 229.5 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,041.5 | 1,708.0 | 2.37× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,023.0 | 5,500.0 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 395.5 | 167.0 | 2.37× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,225.0 | 516.7 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 334.0 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,500.0 | 3,583.0 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,500.0 | 3,583.0 | 2.37× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,588.1 | 669.4 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 791.0 | 333.0 | 2.38× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.9 | 187.5 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.0 | 2.38× faster |
| Output reuse: divide | 8 × 3, float64 | 391.7 | 164.5 | 2.38× faster |
| isfinite | 3 elements | 242.9 | 101.9 | 2.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,084.0 | 1,708.5 | 2.39× faster |
| count nonzero | 3 elements | 166.9 | 69.8 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 500.0 | 209.0 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 209.0 | 2.39× faster |
| arctan2 | 3 elements | 267.3 | 111.6 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.5 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 834.0 | 2.40× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 166.7 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 750.0 | 312.5 | 2.40× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 166.6 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 1,709.0 | 2.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,125.0 | 1,708.5 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,334.0 | 2,209.0 | 2.41× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,016.7 | 420.8 | 2.42× faster |
| isinf | 3 elements | 238.1 | 98.3 | 2.42× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,393.7 | 575.0 | 2.42× faster |
| isnan | 3 elements | 238.8 | 98.5 | 2.42× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,229.5 | 917.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 334.0 | 2.43× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,334.0 | 959.0 | 2.43× faster |
| Arguments: std correction | 512 × 3, float64 | 13,518.7 | 5,550.0 | 2.44× faster |
| Output reuse: maximum | 8 × 3, float64 | 406.3 | 166.6 | 2.44× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,606.2 | 5,568.7 | 2.44× faster |
| transpose | 16 × 64 | 232.7 | 95.2 | 2.44× faster |
| Arguments: interp period | 512 elements | 9,323.0 | 3,812.5 | 2.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,208.0 | 2.45× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.3 | 166.7 | 2.45× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,487.5 | 5,497.9 | 2.45× faster |
| Arguments: tobytes order | 8 × 3, float64 | 266.6 | 108.4 | 2.46× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 162.5 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,416.0 | 1,792.0 | 2.46× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.8 | 241.7 | 2.47× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,291.5 | 1,333.5 | 2.47× faster |
| integer power | 3 elements, int64 | 256.4 | 103.8 | 2.47× faster |
| transpose | 1 × 3 | 233.3 | 94.4 | 2.47× faster |
| integer pow | 3 elements, int64 | 256.6 | 103.8 | 2.47× faster |
| arccos | 3 elements | 233.1 | 94.1 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,812.5 | 2.48× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.2 | 162.5 | 2.49× faster |
| tan | 3 elements | 237.0 | 95.1 | 2.49× faster |
| ceil | 3 elements | 231.2 | 92.7 | 2.49× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 292.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,792.0 | 2,312.5 | 2.50× faster |
| floor | 3 elements | 230.8 | 92.1 | 2.51× faster |
| unravel index | 3 elements | 465.4 | 185.6 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,458.0 | 1,375.0 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,459.0 | 1,375.0 | 2.52× faster |
| Output reuse: round | 8 × 3, float64 | 629.2 | 250.0 | 2.52× faster |
| unique: return counts | 512 elements | 7,364.6 | 2,925.0 | 2.52× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,464.6 | 581.3 | 2.52× faster |
| cos | 3 elements | 234.4 | 93.0 | 2.52× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,520.5 | 1,000.0 | 2.52× faster |
| sin | 3 elements | 233.3 | 92.4 | 2.52× faster |
| logical and | 3 elements | 259.3 | 102.5 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 312.5 | 2.53× faster |
| column stack | 1,024 elements | 1,888.7 | 745.2 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,542.0 | 1,000.0 | 2.54× faster |
| Output reuse: fmax | 8 × 3, float64 | 408.3 | 160.4 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,229.5 | 875.0 | 2.55× faster |
| bitwise not | 3 elements | 226.6 | 88.9 | 2.55× faster |
| sign | 3 elements | 234.3 | 91.9 | 2.55× faster |
| Output reuse: clip | 512 × 3, float64 | 2,254.1 | 883.3 | 2.55× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.2 | 158.3 | 2.55× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,875.0 | 1,125.0 | 2.56× faster |
| nonzero | 3 elements | 337.7 | 132.1 | 2.56× faster |
| 3D vector component-wise division | pre-existing rows | 267.8 | 104.7 | 2.56× faster |
| right shift | 3 elements | 251.3 | 98.2 | 2.56× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,914.5 | 2,700.0 | 2.56× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 95.9 | 2.56× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 292.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| integer negative | 3 elements, int64 | 230.0 | 89.5 | 2.57× faster |
| integer floor divide | 3 elements, int64 | 256.5 | 99.8 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,291.0 | 5,166.0 | 2.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.0 | 792.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.0 | 2.58× faster |
| where(condition): 1d | 512 elements | 1,064.6 | 412.5 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,583.5 | 1,000.0 | 2.58× faster |
| invert | 3 elements | 229.7 | 88.9 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,584.0 | 1,000.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,584.0 | 1,000.0 | 2.58× faster |
| integer equal | 3 elements, int64 | 258.0 | 99.8 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,417.0 | 1,708.0 | 2.59× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.1 | 156.2 | 2.59× faster |
| integer positive | 3 elements, int64 | 230.3 | 89.0 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,270.5 | 5,125.0 | 2.59× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 366.7 | 141.6 | 2.59× faster |
| integer less | 3 elements, int64 | 254.6 | 98.3 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 541.5 | 209.0 | 2.59× faster |
| integer add | 3 elements, int64 | 254.6 | 98.2 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,917.0 | 4,979.5 | 2.59× faster |
| integer mod | 3 elements, int64 | 256.4 | 98.8 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,875.0 | 4,958.5 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,167.0 | 834.0 | 2.60× faster |
| isscalar | 3 elements | 459.8 | 176.9 | 2.60× faster |
| integer abs | 3 elements, int64 | 231.2 | 88.9 | 2.60× faster |
| integer remainder | 3 elements, int64 | 256.8 | 98.7 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,729.0 | 2.60× faster |
| integer absolute | 3 elements, int64 | 230.1 | 88.4 | 2.60× faster |
| Arguments: reshape copy | 512 × 3, float64 | 943.7 | 362.5 | 2.60× faster |
| integer not equal | 3 elements, int64 | 257.5 | 98.9 | 2.60× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,604.5 | 1,000.0 | 2.60× faster |
| integer greater | 3 elements, int64 | 258.7 | 99.1 | 2.61× faster |
| integer greater equal | 3 elements, int64 | 256.8 | 98.3 | 2.61× faster |
| count nonzero | 1,024 elements | 510.8 | 195.4 | 2.61× faster |
| bincount | 1,024 elements | 1,547.5 | 591.7 | 2.62× faster |
| 2D vector component-wise division | pre-existing rows | 266.3 | 101.8 | 2.62× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.9 | 141.6 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 334.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 334.0 | 2.62× faster |
| isscalar | 1,024 elements | 459.0 | 175.2 | 2.62× faster |
| integer multiply | 3 elements, int64 | 254.8 | 97.2 | 2.62× faster |
| hypot | 3 elements | 260.4 | 99.3 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 1,000.0 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 1,000.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 1,000.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 875.0 | 333.0 | 2.63× faster |
| integer less equal | 3 elements, int64 | 257.3 | 97.9 | 2.63× faster |
| positive | 3 elements | 230.6 | 87.6 | 2.63× faster |
| greater | 3 elements | 260.9 | 99.1 | 2.63× faster |
| result type | 3 elements | 134.8 | 51.2 | 2.63× faster |
| result type | 1,024 elements | 134.8 | 51.2 | 2.63× faster |
| integer minimum | 3 elements, int64 | 257.0 | 97.6 | 2.63× faster |
| bitwise and | 3 elements | 254.5 | 96.6 | 2.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 292.0 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 292.0 | 2.64× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,772.9 | 670.8 | 2.64× faster |
| bitwise invert | 3 elements | 228.2 | 86.3 | 2.64× faster |
| left shift | 3 elements | 255.5 | 96.6 | 2.64× faster |
| integer subtract | 3 elements, int64 | 253.7 | 95.9 | 2.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,084.0 | 2.65× faster |
| Output reuse: mean | 512 × 3, float64 | 5,264.6 | 1,983.4 | 2.65× faster |
| logical not | 3 elements | 232.0 | 87.1 | 2.66× faster |
| unravel index | 1,024 elements | 1,887.1 | 708.3 | 2.66× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,000.0 | 375.0 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,000.0 | 2,250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| bitwise xor | 3 elements | 257.3 | 96.4 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,959.0 | 2,229.5 | 2.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 1,041.0 | 2.68× faster |
| reshape | 1,024 elements | 400.4 | 149.2 | 2.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 791.0 | 2.69× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 895.5 | 333.0 | 2.69× faster |
| less | 3 elements | 264.9 | 98.3 | 2.69× faster |
| bitwise or | 3 elements | 260.0 | 96.4 | 2.70× faster |
| equal | 3 elements | 264.9 | 98.2 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,208.0 | 4,896.0 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,812.5 | 1,041.0 | 2.70× faster |
| not equal | 3 elements | 267.5 | 99.0 | 2.70× faster |
| less equal | 3 elements | 265.1 | 98.1 | 2.70× faster |
| integer operator.power | 3 elements, int64 | 267.9 | 99.1 | 2.70× faster |
| integer maximum | 3 elements, int64 | 255.5 | 94.5 | 2.70× faster |
| greater equal | 3 elements | 266.3 | 98.4 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,209.0 | 4,875.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 791.5 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,145.5 | 791.5 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,770.5 | 4,708.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 291.5 | 2.72× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,604.5 | 959.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 291.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 791.5 | 291.0 | 2.72× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,833.0 | 1,041.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.0 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| copysign | 1,024 elements | 701.9 | 257.7 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,875.0 | 4,708.5 | 2.73× faster |
| Output reuse: positive | 512 × 3, float64 | 797.9 | 291.6 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 959.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,166.0 | 791.0 | 2.74× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 958.5 | 2.74× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,666.6 | 608.4 | 2.74× faster |
| Array method: sum | 1,024 elements | 573.4 | 209.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,938.0 | 4,708.0 | 2.75× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,683.4 | 612.5 | 2.75× faster |
| sqrt | 3 elements | 225.1 | 81.9 | 2.75× faster |
| negative | 3 elements | 231.7 | 84.1 | 2.76× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 770.5 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 4,708.5 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,875.0 | 1,041.0 | 2.76× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 458.5 | 166.0 | 2.76× faster |
| abs | 3 elements | 230.9 | 83.4 | 2.77× faster |
| absolute | 3 elements | 232.7 | 83.8 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,195.9 | 429.2 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,666.0 | 4,542.0 | 2.79× faster |
| 3D vector absolute value | pre-existing rows | 239.0 | 85.6 | 2.79× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 954.1 | 341.6 | 2.79× faster |
| searchsorted | 1,024 elements | 8,314.0 | 2,976.0 | 2.79× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.5 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,708.5 | 4,541.0 | 2.80× faster |
| integer pow | 1,024 elements, int64 | 1,813.9 | 647.4 | 2.80× faster |
| 2D vector absolute value | pre-existing rows | 236.3 | 84.3 | 2.80× faster |
| integer power | 1,024 elements, int64 | 1,813.1 | 646.8 | 2.80× faster |
| column stack | 3 elements | 1,080.6 | 385.4 | 2.80× faster |
| Output reuse: copysign | 8 × 3, float64 | 397.9 | 141.6 | 2.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,229.5 | 792.0 | 2.82× faster |
| integer operator.greater equal | 3 elements, int64 | 273.5 | 97.1 | 2.82× faster |
| integer operator.less equal | 3 elements, int64 | 273.4 | 96.9 | 2.82× faster |
| diff | 1,024 elements | 1,354.6 | 479.8 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,708.0 | 958.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,708.0 | 958.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,708.0 | 958.0 | 2.83× faster |
| integer operator.remainder | 3 elements, int64 | 266.0 | 94.1 | 2.83× faster |
| integer operator.less | 3 elements, int64 | 274.8 | 97.2 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 274.0 | 96.9 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,709.0 | 958.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,417.0 | 1,208.0 | 2.83× faster |
| integer operator.equal | 3 elements, int64 | 274.2 | 96.8 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,833.5 | 1,000.0 | 2.83× faster |
| diag | 32 elements | 928.7 | 327.5 | 2.84× faster |
| integer operator.positive | 3 elements, int64 | 240.5 | 84.8 | 2.84× faster |
| vstack | 3 elements | 1,173.1 | 412.7 | 2.84× faster |
| bool | scalar 3 | 157.7 | 55.4 | 2.85× faster |
| operator.floordiv | 3 elements | 275.6 | 96.7 | 2.85× faster |
| bool | scalar 1,024 | 157.9 | 55.4 | 2.85× faster |
| integer operator.greater | 3 elements, int64 | 275.4 | 96.6 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 833.0 | 291.0 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| integer operator.negative | 3 elements, int64 | 238.9 | 83.3 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.0 | 2.87× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.0 | 2.87× faster |
| Arguments: bincount weights | 512 elements | 1,639.6 | 570.8 | 2.87× faster |
| stack | 1,024 elements | 1,578.8 | 549.5 | 2.87× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,000.0 | 347.9 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,937.5 | 4,500.0 | 2.88× faster |
| integer operator.power | 1,024 elements, int64 | 1,827.2 | 634.5 | 2.88× faster |
| Arguments: tobytes order | 512 × 3, float64 | 902.1 | 312.5 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,500.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,167.0 | 750.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,291.5 | 792.0 | 2.89× faster |
| around.decimals | 3 elements | 1,430.0 | 494.2 | 2.89× faster |
| operator.right shift | 3 elements | 269.8 | 93.2 | 2.89× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.4 | 141.7 | 2.90× faster |
| matmul | 1,024 elements | 654.3 | 225.8 | 2.90× faster |
| Output reuse: equal | 8 × 3, float64 | 410.4 | 141.6 | 2.90× faster |
| Output reuse: less | 8 × 3, float64 | 410.4 | 141.6 | 2.90× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,427.1 | 491.6 | 2.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,208.0 | 1,104.5 | 2.90× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,016.7 | 350.0 | 2.90× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 141.7 | 2.91× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 141.7 | 2.91× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 141.6 | 2.91× faster |
| integer operator.invert | 3 elements, int64 | 243.3 | 83.5 | 2.91× faster |
| distance | 1,024 elements | 1,308.9 | 447.9 | 2.92× faster |
| Output reuse: stack | 8 × 3, float64 | 1,510.4 | 516.7 | 2.92× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 240.0 | 82.1 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,166.5 | 1,083.0 | 2.92× faster |
| Array method: astype | 1,024 elements | 657.3 | 224.6 | 2.93× faster |
| integer operator.bitwise and | 3 elements, int64 | 274.2 | 93.6 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,583.5 | 4,292.0 | 2.93× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 916.5 | 312.5 | 2.93× faster |
| operator.left shift | 3 elements | 272.6 | 92.8 | 2.94× faster |
| fliplr | 1,024 elements | 224.0 | 76.2 | 2.94× faster |
| Array protocol: iter | 1,024 int64 elements | 19,782.1 | 6,721.0 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,333.0 | 792.0 | 2.95× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,479.1 | 502.0 | 2.95× faster |
| integer operator.absolute | 3 elements, int64 | 241.9 | 82.0 | 2.95× faster |
| round.decimals | 3 elements | 1,445.0 | 489.6 | 2.95× faster |
| integer operator.multiply | 3 elements, int64 | 273.6 | 92.7 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,666.0 | 4,291.0 | 2.95× faster |
| Array method: max | 3 elements | 374.4 | 126.8 | 2.95× faster |
| integer operator.add | 3 elements, int64 | 273.5 | 92.5 | 2.96× faster |
| 3D vector unary plus | pre-existing rows | 247.8 | 83.8 | 2.96× faster |
| 2D vector unary plus | pre-existing rows | 247.0 | 83.5 | 2.96× faster |
| fliplr | 3 elements | 225.0 | 76.0 | 2.96× faster |
| Arguments: index range | 8 × 3, float64 | 1,270.8 | 429.2 | 2.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,208.0 | 1,083.0 | 2.96× faster |
| integer operator.subtract | 3 elements, int64 | 269.1 | 90.8 | 2.96× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,845.0 | 6,693.1 | 2.96× faster |
| operator.xor | 3 elements | 277.0 | 92.9 | 2.98× faster |
| integer operator.bitwise or | 3 elements, int64 | 275.0 | 92.2 | 2.98× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.8 | 250.0 | 2.98× faster |
| take | 1,024 elements | 2,891.2 | 966.9 | 2.99× faster |
| dot | 1,024 elements | 506.4 | 169.2 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| in-place bitwise or | 1,024 elements | 625.0 | 208.5 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 833.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 625.0 | 208.0 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place left shift | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| reshape | 3 elements | 409.6 | 136.3 | 3.01× faster |
| Arguments: searchsorted right | 512 elements | 664.5 | 220.8 | 3.01× faster |
| array | 1,024 elements | 20,039.8 | 6,658.7 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| determinant | 32 × 32 | 4,823.5 | 1,593.7 | 3.03× faster |
| random.rand | 3 elements | 346.0 | 114.2 | 3.03× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,820.8 | 600.0 | 3.03× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,770.5 | 583.0 | 3.04× faster |
| linalg.det | 32 × 32 | 4,844.9 | 1,593.9 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,750.0 | 1,558.4 | 3.05× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,417.0 | 3,083.0 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,064.5 | 3,941.7 | 3.06× faster |
| broadcast arrays | 3 elements | 759.4 | 247.9 | 3.06× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,917.0 | 625.0 | 3.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,208.5 | 1,041.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 500.0 | 3.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,959.0 | 958.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,416.0 | 458.0 | 3.09× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,792.0 | 3,167.0 | 3.09× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,792.0 | 3,166.5 | 3.09× faster |
| Arguments: reshape copy | 8 × 3, float64 | 695.8 | 225.0 | 3.09× faster |
| Arguments: ones like shape | 512 × 3, float64 | 966.7 | 312.5 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,416.5 | 3,042.0 | 3.10× faster |
| broadcast arrays | 1,024 elements | 775.8 | 250.6 | 3.10× faster |
| diag | 3 elements | 663.3 | 214.0 | 3.10× faster |
| in-place right shift | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,333.0 | 750.0 | 3.11× faster |
| frombuffer.offset | 3 elements | 308.3 | 99.0 | 3.11× faster |
| flatnonzero | 3 elements | 581.9 | 186.7 | 3.12× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 962.5 | 308.3 | 3.12× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,679.1 | 537.5 | 3.12× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,604.5 | 833.0 | 3.13× faster |
| Array method: min | 3 elements | 375.1 | 119.8 | 3.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 916.0 | 292.0 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,833.0 | 584.0 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,666.0 | 1,167.0 | 3.14× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,679.2 | 533.3 | 3.15× faster |
| frombuffer.offset | 1,024 elements | 310.8 | 98.7 | 3.15× faster |
| array equiv | 3 elements | 949.6 | 301.3 | 3.15× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,247.9 | 1,979.1 | 3.16× faster |
| Arguments: unique equal nan | 512 elements | 7,493.7 | 2,370.8 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,191.7 | 691.6 | 3.17× faster |
| less equal | 1,024 elements | 668.8 | 211.0 | 3.17× faster |
| not equal | 1,024 elements | 670.1 | 211.4 | 3.17× faster |
| less | 1,024 elements | 667.7 | 210.6 | 3.17× faster |
| equal | 1,024 elements | 669.3 | 211.0 | 3.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,771.0 | 1,187.5 | 3.18× faster |
| greater | 1,024 elements | 671.0 | 211.3 | 3.18× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,143.8 | 675.0 | 3.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,583.5 | 1,125.0 | 3.19× faster |
| greater equal | 1,024 elements | 671.0 | 210.6 | 3.19× faster |
| positive | 1,024 elements | 623.1 | 195.3 | 3.19× faster |
| eye | 32 × 32 | 1,001.9 | 314.0 | 3.19× faster |
| hstack | 1,024 elements | 1,154.1 | 361.4 | 3.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 958.0 | 3.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,666.5 | 520.5 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| sort | 3 elements, non-monotonic | 529.4 | 165.2 | 3.20× faster |
| Array method: prod | 3 elements | 436.9 | 136.3 | 3.21× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.5 | 958.0 | 3.22× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,135.4 | 662.5 | 3.22× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 995.9 | 308.4 | 3.23× faster |
| Arguments: full like shape | 512 × 3, float64 | 983.3 | 304.2 | 3.23× faster |
| inner | 1,024 elements | 626.9 | 192.9 | 3.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,250.0 | 1,000.0 | 3.25× faster |
| squared length | 1,024 elements | 520.8 | 160.1 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.5 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 541.0 | 166.0 | 3.26× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,125.0 | 958.5 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 166.0 | 3.27× faster |
| 3D vector negation | pre-existing rows | 248.8 | 76.2 | 3.27× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,666.7 | 816.7 | 3.27× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,102.1 | 337.5 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 459.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 459.0 | 3.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,416.5 | 1,042.0 | 3.28× faster |
| Output reuse: clip | 8 × 3, float64 | 1,216.7 | 370.8 | 3.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 1,041.0 | 3.28× faster |
| cumprod | 1,024 elements | 4,485.7 | 1,365.7 | 3.28× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,160.5 | 1,570.8 | 3.29× faster |
| 2D vector negation | pre-existing rows | 248.2 | 75.5 | 3.29× faster |
| moveaxis | 1 × 3 | 1,544.2 | 469.0 | 3.29× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,792.0 | 542.0 | 3.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 1,020.5 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 541.0 | 3.31× faster |
| moveaxis | 16 × 64 | 1,558.1 | 467.7 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,812.5 | 542.0 | 3.34× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,209.0 | 958.0 | 3.35× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,812.5 | 541.0 | 3.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,542.0 | 459.0 | 3.36× faster |
| array equal | 3 elements | 775.4 | 230.8 | 3.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,041.0 | 3.36× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 1,000.0 | 3.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 1,000.0 | 3.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 1,000.0 | 3.38× faster |
| Array protocol: repr | 1,024 int64 elements | 14,124.6 | 4,180.7 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,833.0 | 541.5 | 3.39× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,729.1 | 1,395.9 | 3.39× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,225.0 | 1,539.6 | 3.39× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,395.5 | 1,000.0 | 3.40× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,395.5 | 1,000.0 | 3.40× faster |
| Array protocol: iter | 3 int64 elements | 420.9 | 123.8 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,667.0 | 1,666.0 | 3.40× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,173.0 | 637.5 | 3.41× faster |
| int64 | scalar 1,024 | 184.8 | 54.2 | 3.41× faster |
| intp | scalar 1,024 | 185.0 | 54.2 | 3.41× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,271.0 | 958.0 | 3.41× faster |
| array equiv | 1,024 elements | 1,412.5 | 413.5 | 3.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,416.0 | 1,000.0 | 3.42× faster |
| rollaxis | 1 × 3 | 383.1 | 112.1 | 3.42× faster |
| rollaxis | 16 × 64 | 383.1 | 112.1 | 3.42× faster |
| logical or | 1,024 elements | 1,037.8 | 303.4 | 3.42× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,854.0 | 542.0 | 3.42× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,185.4 | 345.9 | 3.43× faster |
| all | 1,024 elements | 1,485.5 | 433.4 | 3.43× faster |
| operator.matmul | 1,024 elements | 689.8 | 201.2 | 3.43× faster |
| intp | scalar 3 | 185.2 | 54.0 | 3.43× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,129.2 | 329.1 | 3.43× faster |
| int64 | scalar 3 | 184.6 | 53.7 | 3.44× faster |
| ix  | 1,024 elements | 1,303.0 | 378.4 | 3.44× faster |
| full | 1,024 elements | 649.4 | 188.5 | 3.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 979.5 | 3.45× faster |
| trace | 32 × 32 | 691.9 | 200.6 | 3.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,042.0 | 1,750.0 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,020.5 | 583.0 | 3.47× faster |
| eye | 2 × 2 | 689.6 | 198.3 | 3.48× faster |
| Arguments: index tuple | 512 × 3, float64 | 958.3 | 275.0 | 3.48× faster |
| Output reuse: argmax | 8 × 3, float64 | 625.0 | 179.1 | 3.49× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 500.0 | 3.50× faster |
| Output reuse: not equal | 512 × 3, float64 | 962.5 | 275.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 729.5 | 208.0 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,145.5 | 1,750.0 | 3.51× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 959.0 | 3.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 958.0 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,020.5 | 1,708.0 | 3.52× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,062.5 | 584.0 | 3.53× faster |
| divmod | 3 elements | 604.2 | 170.9 | 3.54× faster |
| full like | 1,024 elements | 746.0 | 211.0 | 3.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 542.0 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,041.5 | 1,708.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,687.5 | 1,604.5 | 3.54× faster |
| Output reuse: copysign | 512 × 3, float64 | 993.8 | 279.2 | 3.56× faster |
| Output reuse: argmin | 8 × 3, float64 | 637.5 | 179.1 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,645.5 | 1,583.0 | 3.57× faster |
| ix  | 3 elements | 1,295.9 | 362.3 | 3.58× faster |
| Arguments: index tuple | 8 × 3, float64 | 954.2 | 266.7 | 3.58× faster |
| diff | 3 elements | 1,150.8 | 321.2 | 3.58× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,791.5 | 500.0 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,333.0 | 1,208.0 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,979.0 | 1,666.0 | 3.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 417.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,533.3 | 425.0 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,741.6 | 1,308.3 | 3.62× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.6 | 266.7 | 3.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,812.5 | 500.0 | 3.62× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,162.5 | 1,975.0 | 3.63× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,042.0 | 562.5 | 3.63× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,667.0 | 459.0 | 3.63× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,667.0 | 458.5 | 3.64× faster |
| array equal | 1,024 elements | 1,251.5 | 344.2 | 3.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,000.0 | 1,375.0 | 3.64× faster |
| where | 1,024 elements | 1,047.3 | 287.7 | 3.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,564.6 | 6,462.5 | 3.65× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,531.2 | 6,452.1 | 3.65× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,795.8 | 491.7 | 3.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,499.5 | 958.0 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,334.0 | 1,459.0 | 3.66× faster |
| Array method: any | 3 elements | 732.9 | 200.2 | 3.66× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,245.8 | 1,977.1 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.0 | 500.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,833.0 | 500.0 | 3.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,041.0 | 1,375.0 | 3.67× faster |
| Output reuse: less | 512 × 3, float64 | 962.5 | 262.5 | 3.67× faster |
| Output reuse: amax | 512 × 3, float64 | 6,648.0 | 1,812.5 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,354.5 | 1,458.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,666.5 | 1,541.0 | 3.68× faster |
| Output reuse: less equal | 512 × 3, float64 | 966.6 | 262.5 | 3.68× faster |
| Output reuse: greater | 512 × 3, float64 | 966.6 | 262.5 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,687.5 | 1,541.5 | 3.69× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,645.8 | 445.9 | 3.69× faster |
| trace | 1 × 3 | 690.0 | 186.7 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 417.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,542.0 | 417.0 | 3.70× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,562.0 | 959.0 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,729.0 | 1,542.0 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,729.5 | 1,542.0 | 3.72× faster |
| Arguments: astype dtype | 512 × 3, float64 | 883.4 | 237.5 | 3.72× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,020.9 | 6,443.7 | 3.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,102.1 | 6,441.7 | 3.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,312.5 | 1,416.5 | 3.75× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,066.7 | 1,883.3 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 625.0 | 166.5 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,416.5 | 1,708.5 | 3.76× faster |
| Output reuse: equal | 512 × 3, float64 | 970.9 | 258.4 | 3.76× faster |
| take | 3 elements | 584.2 | 155.2 | 3.76× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 625.0 | 166.0 | 3.77× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 708.5 | 187.5 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,459.0 | 1,708.0 | 3.78× faster |
| identity | 32 × 32 | 1,232.5 | 325.6 | 3.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.5 | 979.5 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,312.5 | 1,666.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,375.0 | 1,416.0 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,333.5 | 1,666.0 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,708.0 | 1,500.0 | 3.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,664.6 | 6,477.1 | 3.81× faster |
| meshgrid | two 32-element vectors | 6,441.0 | 1,686.3 | 3.82× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,235.5 | 6,589.6 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,916.5 | 500.0 | 3.83× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,935.3 | 6,466.7 | 3.86× faster |
| Output reuse: prod | 512 × 3, float64 | 3,843.7 | 995.9 | 3.86× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,475.0 | 1,416.7 | 3.86× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,477.1 | 1,416.7 | 3.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 959.0 | 3.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,708.5 | 958.0 | 3.87× faster |
| Arguments: searchsorted right | 8 elements | 645.8 | 166.6 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,291.0 | 333.0 | 3.88× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,292.0 | 333.0 | 3.88× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,233.3 | 833.3 | 3.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 708.5 | 3.88× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,056.2 | 6,437.5 | 3.89× faster |
| isneginf | 1,024 elements | 1,147.1 | 294.6 | 3.89× faster |
| ravel multi index | 3 elements | 600.6 | 154.2 | 3.89× faster |
| stack | 3 elements | 1,240.7 | 318.5 | 3.90× faster |
| ones | 1,024 elements | 706.9 | 181.4 | 3.90× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,917.0 | 1,000.0 | 3.92× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,231.3 | 820.9 | 3.94× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,558.4 | 395.9 | 3.94× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.8 | 128.0 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,083.5 | 1,541.0 | 3.95× faster |
| round | 1,024 elements | 776.4 | 196.3 | 3.96× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,958.0 | 1,000.0 | 3.96× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,959.0 | 1,000.0 | 3.96× faster |
| expand dims | 3 elements | 903.5 | 228.1 | 3.96× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 517.9 | 130.4 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,042.0 | 1,520.5 | 3.97× faster |
| around | 1,024 elements | 784.0 | 196.9 | 3.98× faster |
| expand dims | 1,024 elements | 905.6 | 226.9 | 3.99× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,833.0 | 959.0 | 4.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,667.0 | 1,417.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 666.0 | 166.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 666.0 | 166.0 | 4.01× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,687.5 | 1,417.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 666.5 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,625.0 | 404.1 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,041.0 | 1,500.0 | 4.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 448.7 | 110.9 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,083.0 | 1,500.0 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,333.5 | 1,312.5 | 4.06× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 1,000.0 | 4.08× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,616.7 | 395.9 | 4.08× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 531.0 | 130.0 | 4.08× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,791.7 | 683.4 | 4.09× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,125.0 | 275.0 | 4.09× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 523.8 | 127.9 | 4.10× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 687.5 | 167.0 | 4.12× faster |
| 2D vector addition | indexed row, tuple as left operand | 526.9 | 127.9 | 4.12× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 333.0 | 4.13× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.0 | 125.4 | 4.14× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 777.1 | 187.5 | 4.14× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.6 | 123.8 | 4.15× faster |
| broadcast shapes | 1,024 elements | 780.6 | 187.7 | 4.16× faster |
| Arguments: ones like shape | 8 × 3, float64 | 814.6 | 195.8 | 4.16× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 541.8 | 130.0 | 4.17× faster |
| broadcast shapes | 3 elements | 782.3 | 187.3 | 4.18× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,395.5 | 333.0 | 4.19× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 524.1 | 125.0 | 4.19× faster |
| cumsum | 1,024 elements | 4,474.4 | 1,067.1 | 4.19× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.2 | 125.0 | 4.20× faster |
| ptp | 1,024 elements | 1,490.4 | 353.8 | 4.21× faster |
| Arguments: full like shape | 8 × 3, float64 | 816.7 | 193.8 | 4.21× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 546.7 | 129.7 | 4.22× faster |
| argmax | 1,024 elements | 1,296.9 | 307.5 | 4.22× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,077.1 | 491.7 | 4.22× faster |
| Arguments: take clip | 512 × 3, float64 | 4,456.3 | 1,054.2 | 4.23× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.3 | 129.7 | 4.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,229.0 | 1,000.0 | 4.23× faster |
| integer true divide | 3 elements, int64 | 529.9 | 125.3 | 4.23× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,375.0 | 1,270.5 | 4.23× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 793.7 | 187.5 | 4.23× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 333.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.0 | 333.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 166.5 | 4.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 542.8 | 127.5 | 4.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,041.5 | 1,417.0 | 4.26× faster |
| Output reuse: take | 512 × 3, float64 | 3,918.8 | 916.7 | 4.27× faster |
| integer divide | 3 elements, int64 | 535.3 | 125.2 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,250.0 | 292.0 | 4.28× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 537.5 | 125.4 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 583.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,250.0 | 291.5 | 4.29× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,170.8 | 272.9 | 4.29× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,154.2 | 268.8 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 291.0 | 4.30× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 417.0 | 4.30× faster |
| Array method: sum | 3 elements | 380.2 | 88.3 | 4.31× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,437.5 | 333.5 | 4.31× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 547.5 | 127.0 | 4.31× faster |
| 3D vector addition | indexed row, tuple as right operand | 547.7 | 127.0 | 4.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,958.0 | 917.0 | 4.32× faster |
| identity | 2 × 2 | 919.0 | 212.9 | 4.32× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,052.1 | 475.0 | 4.32× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 125.0 | 4.34× faster |
| interp.unordered | 3 elements | 496.2 | 114.4 | 4.34× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,270.5 | 292.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,542.0 | 583.5 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,541.0 | 583.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,541.0 | 583.0 | 4.36× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,270.5 | 291.5 | 4.36× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 137.5 | 4.36× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,400.0 | 320.8 | 4.36× faster |
| Array method: mean | 1,024 elements | 1,373.8 | 314.2 | 4.37× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,010.5 | 458.3 | 4.39× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,562.5 | 583.0 | 4.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 312.5 | 4.40× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,160.4 | 943.8 | 4.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,208.0 | 500.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.0 | 584.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,291.5 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,291.0 | 291.5 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,583.0 | 583.0 | 4.43× faster |
| array split | 1,024 elements | 3,566.2 | 804.8 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,291.0 | 291.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,291.5 | 291.0 | 4.44× faster |
| interp | 3 elements | 496.7 | 111.9 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,604.5 | 583.0 | 4.47× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,312.5 | 292.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,312.5 | 292.0 | 4.49× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,062.5 | 458.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,312.5 | 291.0 | 4.51× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,970.9 | 1,100.0 | 4.52× faster |
| broadcast to | 1,024 elements | 1,376.0 | 303.8 | 4.53× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,416.5 | 312.5 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,458.0 | 542.0 | 4.54× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,458.5 | 542.0 | 4.54× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,459.0 | 542.0 | 4.54× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,458.0 | 541.5 | 4.54× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,459.0 | 541.5 | 4.54× faster |
| broadcast to | 3 elements | 1,367.5 | 300.8 | 4.55× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,708.0 | 375.0 | 4.55× faster |
| split | 1,024 elements | 3,909.6 | 858.3 | 4.56× faster |
| integer operator.true divide | 3 elements, int64 | 537.9 | 117.9 | 4.56× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,370.8 | 300.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,479.5 | 542.0 | 4.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,583.0 | 1,000.0 | 4.58× faster |
| full | 3 elements | 480.4 | 104.2 | 4.61× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,068.7 | 664.5 | 4.62× faster |
| zeros like | 1,024 elements | 794.4 | 172.0 | 4.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,625.0 | 1,000.0 | 4.62× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,139.6 | 462.5 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,250.0 | 917.0 | 4.63× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,250.0 | 916.0 | 4.64× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,354.5 | 291.5 | 4.65× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,937.5 | 416.5 | 4.65× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 312.5 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,459.0 | 312.5 | 4.67× faster |
| array split | 3 elements | 3,105.4 | 663.5 | 4.68× faster |
| indices | 32 × 32 | 2,046.7 | 436.7 | 4.69× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,822.9 | 1,454.1 | 4.69× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,375.0 | 291.5 | 4.72× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,577.0 | 545.8 | 4.72× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| full like | 3 elements | 586.2 | 124.0 | 4.73× faster |
| split | 3 elements | 3,398.5 | 718.7 | 4.73× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,256.2 | 477.0 | 4.73× faster |
| matmul | 3 elements | 513.1 | 108.2 | 4.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,375.0 | 500.0 | 4.75× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,079.1 | 437.5 | 4.75× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 442.7 | 93.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| where | 3 elements | 518.1 | 108.7 | 4.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 708.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,584.0 | 542.0 | 4.77× faster |
| zeros like: dtype=int | 512 elements | 795.9 | 166.7 | 4.77× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,583.0 | 541.0 | 4.77× faster |
| ones like | 1,024 elements | 882.1 | 184.6 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,395.5 | 292.0 | 4.78× faster |
| 2D vector subtraction | existing row, tuple as left operand | 453.2 | 94.8 | 4.78× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,792.0 | 583.5 | 4.78× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,058.3 | 6,675.0 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 520.5 | 4.80× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 456.2 | 94.8 | 4.81× faster |
| 2D vector addition | existing row, tuple as left operand | 456.6 | 94.7 | 4.82× faster |
| meshgrid | two 3-element vectors | 5,929.2 | 1,229.6 | 4.82× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,812.0 | 583.0 | 4.82× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,858.3 | 1,006.3 | 4.83× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,554.2 | 320.9 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 541.5 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,416.5 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| flatnonzero | 1,024 elements | 2,635.4 | 542.5 | 4.86× faster |
| nonzero | 1,024 elements | 2,375.6 | 488.1 | 4.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 333.5 | 4.87× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 32,404.1 | 6,625.0 | 4.89× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 465.0 | 95.0 | 4.89× faster |
| zeros like: dtype=float | 512 elements | 795.8 | 162.5 | 4.90× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,891.7 | 589.6 | 4.90× faster |
| 3D vector subtraction | existing row, tuple as left operand | 474.0 | 96.6 | 4.91× faster |
| 2D vector subtraction | existing row, tuple as right operand | 450.5 | 91.8 | 4.91× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,891.6 | 587.5 | 4.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,875.0 | 583.5 | 4.93× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 444.5 | 90.0 | 4.94× faster |
| 3D vector addition | existing row, tuple as left operand | 478.7 | 96.6 | 4.96× faster |
| Output reuse: logical xor | 8 × 3, float64 | 929.2 | 187.5 | 4.96× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 454.1 | 91.6 | 4.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 478.9 | 96.6 | 4.96× faster |
| 2D vector addition | existing row, tuple as right operand | 454.8 | 91.5 | 4.97× faster |
| vecdot | 3 elements | 459.6 | 92.1 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,916.0 | 584.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| repeat | 3 elements | 567.1 | 113.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,583.5 | 917.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,875.0 | 375.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,250.0 | 250.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 291.5 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,292.0 | 458.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 291.5 | 5.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,354.5 | 270.5 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 477.3 | 95.1 | 5.02× faster |
| 3D vector subtraction | existing row, tuple as right operand | 472.3 | 93.7 | 5.04× faster |
| std | 1,024 elements | 5,377.5 | 1,065.6 | 5.05× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,789.6 | 552.1 | 5.05× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,479.0 | 292.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.0 | 312.5 | 5.07× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| sum | 1,024 elements | 1,063.0 | 209.5 | 5.07× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.0 | 91.8 | 5.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 270.5 | 5.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 270.5 | 5.08× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,133.3 | 5,718.7 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,333.5 | 458.0 | 5.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,125.0 | 416.5 | 5.10× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,212.5 | 433.3 | 5.11× faster |
| 3D vector addition | existing row, tuple as right operand | 477.5 | 93.4 | 5.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,708.5 | 334.0 | 5.12× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| Output reuse: logical and | 8 × 3, float64 | 941.7 | 183.3 | 5.14× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.6 | 343.7 | 5.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,354.5 | 458.0 | 5.14× faster |
| amax | 1,024 elements | 925.6 | 180.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.0 | 250.0 | 5.16× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,292.0 | 250.0 | 5.17× faster |
| degrees | 1,024 elements | 1,272.2 | 245.9 | 5.17× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,708.5 | 1,875.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,375.0 | 458.0 | 5.19× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,620.8 | 312.5 | 5.19× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,750.0 | 1,875.0 | 5.20× faster |
| integer operator.matmul | 3 elements, int64 | 496.5 | 95.1 | 5.22× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 29,672.9 | 5,683.3 | 5.22× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,834.0 | 542.0 | 5.23× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.0 | 270.5 | 5.23× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 270.5 | 5.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,062.5 | 584.0 | 5.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,062.5 | 583.5 | 5.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 500.0 | 5.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,625.0 | 500.0 | 5.25× faster |
| 2D vector cross product | pre-existing rows | 302.0 | 57.2 | 5.28× faster |
| clip | 1,024 elements | 1,887.3 | 357.3 | 5.28× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,829.2 | 535.4 | 5.28× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,208.5 | 417.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| amin | 1,024 elements | 927.5 | 174.7 | 5.31× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 666.5 | 125.0 | 5.33× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,500.0 | 281.3 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,666.5 | 500.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 125.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 125.0 | 5.34× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,562.5 | 292.0 | 5.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,813.0 | 709.0 | 5.38× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,504.2 | 279.2 | 5.39× faster |
| rad2deg | 1,024 elements | 1,273.9 | 236.1 | 5.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,250.0 | 417.0 | 5.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,812.5 | 520.5 | 5.40× faster |
| zeros like: dtype=bool | 8 elements | 697.9 | 129.1 | 5.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,584.0 | 292.0 | 5.42× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,600.0 | 1,029.2 | 5.44× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,500.0 | 275.0 | 5.45× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 458.0 | 5.46× faster |
| Array method: all | 3 elements | 651.5 | 118.5 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,521.0 | 458.0 | 5.50× faster |
| interp.unordered | 1,024 elements | 52,099.8 | 9,401.3 | 5.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,084.0 | 917.0 | 5.54× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,312.5 | 958.0 | 5.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,542.0 | 458.0 | 5.55× faster |
| zeros like: dtype=bool | 512 elements | 743.8 | 133.4 | 5.58× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.7 | 316.7 | 5.58× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,370.9 | 425.0 | 5.58× faster |
| ravel multi index | 1,024 elements | 3,640.2 | 651.7 | 5.59× faster |
| linspace: dtype=float64 | 512 samples | 2,935.4 | 525.0 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,333.0 | 417.0 | 5.59× faster |
| zeros like: dtype=int | 8 elements | 700.0 | 125.0 | 5.60× faster |
| zeros like: dtype=float | 8 elements | 700.0 | 125.0 | 5.60× faster |
| Array method: any | 1,024 elements | 1,136.0 | 202.5 | 5.61× faster |
| Output reuse: logical or | 8 × 3, float64 | 937.5 | 166.7 | 5.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,062.5 | 541.0 | 5.66× faster |
| radians | 1,024 elements | 1,251.8 | 221.1 | 5.66× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,416.5 | 250.0 | 5.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,083.5 | 542.0 | 5.69× faster |
| Output reuse: sum | 8 × 3, float64 | 1,187.5 | 208.3 | 5.70× faster |
| deg2rad | 1,024 elements | 1,272.7 | 222.4 | 5.72× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,416.7 | 770.9 | 5.73× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,354.5 | 584.0 | 5.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| Output reuse: amin | 512 × 3, float64 | 6,645.8 | 1,154.2 | 5.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,125.0 | 542.0 | 5.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,375.0 | 583.5 | 5.78× faster |
| fabs | 1,024 elements | 1,285.8 | 221.9 | 5.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,417.0 | 417.0 | 5.80× faster |
| argmax | 3 elements | 618.5 | 106.5 | 5.81× faster |
| argwhere | 1,024 elements | 3,704.8 | 635.8 | 5.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,104.5 | 875.0 | 5.83× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,089.6 | 529.1 | 5.84× faster |
| tile | 1,024 elements | 1,898.1 | 324.8 | 5.84× faster |
| argmin | 3 elements | 613.5 | 104.8 | 5.85× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,937.5 | 500.0 | 5.88× faster |
| Array method: mean | 3 elements | 1,160.6 | 196.9 | 5.89× faster |
| Output reuse: isneginf | 8 × 3, float64 | 814.6 | 137.5 | 5.92× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| searchsorted | 3 elements | 572.1 | 95.8 | 5.97× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,250.0 | 375.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,250.0 | 375.0 | 6.00× faster |
| operator.matmul | 3 elements | 536.7 | 89.2 | 6.02× faster |
| unique: return index | 512 elements | 13,402.1 | 2,220.8 | 6.03× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,414.6 | 400.0 | 6.04× faster |
| Output reuse: amax | 8 × 3, float64 | 1,233.3 | 204.1 | 6.04× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,170.8 | 358.4 | 6.06× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,162.5 | 354.2 | 6.11× faster |
| inner | 3 elements | 469.6 | 76.9 | 6.11× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,502.1 | 408.3 | 6.13× faster |
| hstack | 3 elements | 831.6 | 135.4 | 6.14× faster |
| linspace: dtype=int64 | 512 samples | 3,662.5 | 595.9 | 6.15× faster |
| Output reuse: prod | 8 × 3, float64 | 1,158.3 | 187.5 | 6.18× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,108.3 | 179.2 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,584.0 | 417.0 | 6.20× faster |
| around | 3 elements | 601.9 | 96.9 | 6.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,125.0 | 500.0 | 6.25× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 941.6 | 150.0 | 6.28× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,312.5 | 209.0 | 6.28× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,625.0 | 417.0 | 6.29× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 279.2 | 6.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,333.0 | 208.5 | 6.39× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,541.5 | 709.0 | 6.41× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,333.0 | 208.0 | 6.41× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 416.0 | 6.41× faster |
| argsort | 3 elements, non-monotonic | 734.4 | 113.5 | 6.47× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,708.0 | 875.0 | 6.52× faster |
| mean | 1,024 elements | 1,591.0 | 243.3 | 6.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 458.0 | 6.55× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,670.9 | 254.2 | 6.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| 3D vector dot product | pre-existing rows | 361.9 | 55.0 | 6.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 208.5 | 6.59× faster |
| Output reuse: amin | 8 × 3, float64 | 1,237.5 | 187.5 | 6.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,041.5 | 459.0 | 6.63× faster |
| dot | 3 elements | 363.8 | 54.9 | 6.63× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.5 | 458.0 | 6.64× faster |
| unique: return index | 8 elements | 2,604.2 | 391.7 | 6.65× faster |
| 2D vector dot product | pre-existing rows | 361.5 | 54.2 | 6.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 1,958.0 | 292.0 | 6.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,792.0 | 416.0 | 6.71× faster |
| Output reuse: all | 8 × 3, float64 | 1,191.6 | 177.1 | 6.73× faster |
| ones | 3 elements | 541.7 | 80.5 | 6.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,084.0 | 458.0 | 6.73× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.0 | 209.0 | 6.78× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.0 | 209.0 | 6.78× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| round | 3 elements | 580.2 | 85.5 | 6.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,834.0 | 417.0 | 6.80× faster |
| diagflat | 32 elements | 2,551.7 | 375.2 | 6.80× faster |
| Output reuse: all | 512 × 3, float64 | 4,510.4 | 662.5 | 6.81× faster |
| Output reuse: any | 8 × 3, float64 | 1,193.7 | 175.0 | 6.82× faster |
| Arguments: unique options | 512 elements | 20,170.9 | 2,950.0 | 6.84× faster |
| ones like | 3 elements | 707.3 | 103.3 | 6.85× faster |
| argmin | 1,024 elements | 1,315.0 | 191.9 | 6.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 437.5 | 6.86× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,000.0 | 291.0 | 6.87× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,187.5 | 458.0 | 6.96× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 375.0 | 7.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.5 | 458.0 | 7.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| isclose | 1,024 elements | 9,649.6 | 1,364.6 | 7.07× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 209.0 | 7.08× faster |
| 3D vector squared length | pre-existing rows | 382.3 | 53.7 | 7.12× faster |
| squared length | 3 elements | 381.7 | 53.6 | 7.12× faster |
| 2D vector squared length | pre-existing rows | 380.5 | 53.1 | 7.17× faster |
| linspace: dtype=bool | 512 samples | 3,320.9 | 462.5 | 7.18× faster |
| linspace: dtype=int64 | 8 samples | 2,939.5 | 408.4 | 7.20× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,425.0 | 333.4 | 7.27× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,633.3 | 1,733.3 | 7.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,083.0 | 417.0 | 7.39× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,437.5 | 1,541.0 | 7.42× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,443.7 | 329.2 | 7.42× faster |
| allclose | 1,024 elements | 10,631.5 | 1,428.8 | 7.44× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,445.8 | 1,662.5 | 7.49× faster |
| Arguments: interp period | 8 elements | 5,366.7 | 716.6 | 7.49× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,404.2 | 1,654.2 | 7.50× faster |
| outer | 3 elements | 1,087.9 | 144.6 | 7.52× faster |
| isposinf | 1,024 elements | 1,469.6 | 195.0 | 7.54× faster |
| ptp | 3 elements | 1,309.2 | 173.5 | 7.55× faster |
| linspace: dtype=float64 | 8 samples | 2,537.5 | 333.4 | 7.61× faster |
| cumsum | 3 elements | 859.2 | 112.5 | 7.64× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,917.0 | 250.0 | 7.67× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,514.5 | 195.9 | 7.73× faster |
| Array protocol: contains | 1,024 int64 elements | 1,137.0 | 146.3 | 7.77× faster |
| vector norm: ord=1, axis=0 | 8 elements | 941.7 | 120.9 | 7.79× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,041.7 | 133.3 | 7.81× faster |
| nansum | 1,024 elements, finite/NaN | 4,160.4 | 532.3 | 7.82× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,785.5 | 2,654.2 | 7.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,937.5 | 375.0 | 7.83× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,143.8 | 145.8 | 7.84× faster |
| random.uniform | 3 elements | 1,082.9 | 136.0 | 7.96× faster |
| outer | 1,024 elements | 8,606.5 | 1,072.7 | 8.02× faster |
| squared distance | 3 elements | 624.4 | 76.8 | 8.13× faster |
| zeros like | 3 elements | 634.4 | 78.0 | 8.13× faster |
| isneginf | 3 elements | 790.4 | 97.1 | 8.14× faster |
| 3D vector squared distance | pre-existing rows | 623.9 | 76.5 | 8.16× faster |
| linspace: endpoint=False | 512 samples | 2,595.8 | 316.7 | 8.20× faster |
| prod | 3 elements | 838.5 | 102.1 | 8.21× faster |
| Output reuse: any | 512 × 3, float64 | 4,177.0 | 508.3 | 8.22× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,643.7 | 200.0 | 8.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,083.0 | 375.0 | 8.22× faster |
| linspace: retstep=True | 512 samples | 2,795.8 | 337.5 | 8.28× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,662.5 | 200.0 | 8.31× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,214.6 | 145.8 | 8.33× faster |
| diagflat | 3 elements | 2,230.2 | 267.7 | 8.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| Arguments: index memoryview | 8 × 3, float64 | 975.0 | 116.7 | 8.35× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,079.2 | 129.1 | 8.36× faster |
| cross | 1,024 × 3 | 14,977.9 | 1,791.6 | 8.36× faster |
| cumprod | 3 elements | 805.1 | 96.0 | 8.39× faster |
| indices | 2 × 2 | 1,462.5 | 174.2 | 8.40× faster |
| 2D vector squared distance | pre-existing rows | 622.2 | 74.0 | 8.41× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,483.3 | 647.9 | 8.46× faster |
| linspace: dtype=bool | 8 samples | 2,718.7 | 320.9 | 8.47× faster |
| linspace: endpoint=False | 8 samples | 2,181.3 | 250.0 | 8.73× faster |
| any | 3 elements | 1,105.2 | 125.8 | 8.79× faster |
| linspace: retstep=True | 8 samples | 2,391.6 | 270.9 | 8.83× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,417.0 | 1,292.0 | 8.84× faster |
| interp.periodic | 3 elements | 5,221.5 | 583.5 | 8.95× faster |
| amax | 3 elements | 826.7 | 91.4 | 9.04× faster |
| distance | 3 elements | 952.6 | 103.6 | 9.19× faster |
| 3D vector distance | pre-existing rows | 959.8 | 103.7 | 9.26× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.9 | 129.1 | 9.46× faster |
| 2D vector distance | pre-existing rows | 952.8 | 100.7 | 9.46× faster |
| linspace | 1,024 elements | 2,988.3 | 313.4 | 9.54× faster |
| sum | 3 elements | 851.3 | 88.9 | 9.58× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,143.7 | 220.8 | 9.71× faster |
| amin | 3 elements | 829.0 | 85.2 | 9.73× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,625.0 | 167.0 | 9.73× faster |
| clip | 3 elements | 1,157.6 | 118.7 | 9.75× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,129.2 | 216.7 | 9.83× faster |
| roll | 1,024 elements | 3,547.3 | 355.4 | 9.98× faster |
| Output reuse: mean | 8 × 3, float64 | 2,081.2 | 208.3 | 9.99× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,979.5 | 583.0 | 10.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,041.0 | 583.0 | 10.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,062.5 | 583.0 | 10.40× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,825.0 | 175.0 | 10.43× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,654.2 | 158.4 | 10.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,104.5 | 584.0 | 10.45× faster |
| isposinf | 3 elements | 1,012.3 | 96.7 | 10.47× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,237.5 | 675.0 | 10.72× faster |
| random.randint | 3 elements | 2,142.9 | 197.3 | 10.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,354.5 | 583.0 | 10.90× faster |
| 3D vector length (norm) | pre-existing rows | 681.6 | 62.3 | 10.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,395.5 | 583.0 | 10.97× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,417.0 | 583.0 | 11.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,417.0 | 583.0 | 11.01× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 208.0 | 11.02× faster |
| linalg.norm | 3 elements | 676.1 | 61.2 | 11.05× faster |
| 2D vector length (norm) | pre-existing rows | 679.9 | 61.3 | 11.09× faster |
| mean | 3 elements | 1,378.1 | 124.0 | 11.11× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,354.5 | 209.0 | 11.27× faster |
| nansum | 3 elements, finite/NaN | 2,134.0 | 184.8 | 11.55× faster |
| any | 1,024 elements | 1,516.0 | 126.2 | 12.01× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,862.5 | 1,229.1 | 12.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,708.5 | 458.0 | 12.46× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,750.0 | 458.0 | 12.55× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,466.7 | 116.7 | 12.57× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,581.3 | 204.2 | 12.64× faster |
| all | 3 elements | 1,069.6 | 84.6 | 12.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,791.5 | 458.0 | 12.65× faster |
| unique: return counts | 8 elements | 4,366.6 | 343.7 | 12.70× faster |
| linalg.det | 3 × 3 | 1,425.7 | 111.0 | 12.84× faster |
| determinant | 3 × 3 | 1,428.7 | 111.0 | 12.87× faster |
| Output reuse: var | 8 × 3, float64 | 5,085.4 | 391.7 | 12.98× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,331.3 | 179.1 | 13.02× faster |
| roll | 3 elements | 3,352.9 | 253.1 | 13.25× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,497.9 | 564.5 | 13.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,083.5 | 458.0 | 13.28× faster |
| argwhere | 3 elements | 1,255.1 | 93.3 | 13.45× faster |
| Output reuse: std | 8 × 3, float64 | 5,366.7 | 398.0 | 13.48× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,667.0 | 417.0 | 13.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,125.0 | 375.0 | 13.67× faster |
| tile | 3 elements | 1,630.2 | 117.3 | 13.90× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,125.0 | 437.5 | 14.00× faster |
| normalize | 3 elements | 1,080.8 | 77.1 | 14.02× faster |
| Arguments: unique equal nan | 8 elements | 4,404.2 | 312.5 | 14.09× faster |
| linspace | 3 elements | 2,238.5 | 158.5 | 14.12× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,852.1 | 129.2 | 14.34× faster |
| 3D vector normalization | pre-existing rows | 1,116.8 | 77.4 | 14.43× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,812.5 | 333.0 | 14.45× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,600.0 | 1,839.5 | 14.46× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,083.5 | 417.0 | 14.59× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,870.8 | 1,837.5 | 14.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,125.0 | 417.0 | 14.69× faster |
| 2D vector normalization | pre-existing rows | 1,120.5 | 76.2 | 14.70× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,958.0 | 333.0 | 14.89× faster |
| Arguments: unique options | 8 elements | 7,577.1 | 508.3 | 14.91× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,154.2 | 1,812.5 | 14.98× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,312.5 | 1,812.5 | 15.07× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,666.0 | 375.0 | 15.11× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,758.4 | 820.8 | 15.54× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,764.6 | 433.3 | 15.61× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,220.9 | 331.2 | 15.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,270.5 | 333.0 | 15.83× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,991.7 | 1,575.0 | 15.87× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,291.5 | 333.0 | 15.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,333.5 | 333.0 | 16.02× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,337.5 | 1,575.0 | 16.09× faster |
| nanmax | 3 elements, finite/NaN | 1,486.3 | 92.3 | 16.10× faster |
| nanmin | 3 elements, finite/NaN | 1,486.0 | 91.9 | 16.17× faster |
| Arguments: var correction | 8 × 3, float64 | 5,141.6 | 316.7 | 16.23× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,259.0 | 1,668.3 | 16.34× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,525.0 | 331.2 | 16.68× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,970.8 | 1,554.1 | 16.71× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,106.3 | 304.2 | 16.79× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,991.6 | 1,545.8 | 16.81× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,604.5 | 333.0 | 16.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,708.5 | 333.0 | 17.14× faster |
| Arguments: std correction | 8 × 3, float64 | 5,468.7 | 304.1 | 17.98× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,427.1 | 300.0 | 18.09× faster |
| Array protocol: contains | 3 int64 elements | 946.3 | 50.1 | 18.89× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,222.9 | 691.6 | 19.12× faster |
| unique | 3 elements | 3,833.0 | 184.1 | 20.82× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,097.9 | 604.2 | 26.64× faster |
| std | 3 elements | 4,656.5 | 172.1 | 27.06× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,244.0 | 1,297.9 | 28.70× faster |
| unique: axis=0, return index | 8 × 2 | 12,766.7 | 433.3 | 29.46× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,789.5 | 600.0 | 29.65× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 176,781.3 | 5,437.5 | 32.51× faster |
| unique: axis=0, return counts | 512 × 2 | 126,979.2 | 3,854.2 | 32.95× faster |
| unique: axis=0, return counts | 8 × 2 | 14,518.7 | 437.5 | 33.19× faster |
| isclose | 3 elements | 7,362.1 | 217.5 | 33.85× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 142,604.2 | 3,941.6 | 36.18× faster |
| unique: axis=0, return index | 512 × 2 | 135,285.4 | 3,331.2 | 40.61× faster |
| allclose | 3 elements | 8,273.7 | 124.2 | 66.62× faster |
| cross | 3 elements | 9,561.5 | 81.8 | 116.89× faster |
| 3D vector cross product | pre-existing rows | 9,554.1 | 81.7 | 116.94× faster |
| Array protocol: repr | 3 int64 elements | 9,903.1 | 80.0 | 123.79× faster |
| coplanar | 4 points | 11,580.8 | 48.3 | 239.77× faster |
| coplanar | 1,024 points | 695,557.7 | 1,083.5 | 641.95× faster |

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

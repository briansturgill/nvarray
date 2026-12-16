# nvarray full benchmark (arm64, darwin)

**2026-12-15 18:53 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1921/1997**
Median nvarray vs NumPy: **2.78× faster** · Average nvarray vs NumPy: **4.44× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 8,208.0 | 19,792.0 | 2.41× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 8,437.5 | 20,041.0 | 2.38× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.7 | 9,089.6 | 2.29× slower |
| exp **NumPy wins** | 1,024 elements | 2,749.6 | 6,097.3 | 2.22× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, contiguous | 2,625.0 | 5,250.0 | 2.00× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,593.1 | 14,670.4 | 1.71× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 834.0 | 1.67× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 3,187.5 | 5,250.0 | 1.65× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, reversed | 3,209.0 | 5,250.0 | 1.64× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,778.3 | 5,871.9 | 1.55× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,416.5 | 11,250.0 | 1.52× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,666.0 | 11,416.0 | 1.49× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,542.0 | 11,145.5 | 1.48× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,750.0 | 11,083.0 | 1.43× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 3,766.7 | 5,108.4 | 1.36× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 306.2 | 412.5 | 1.35× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 3,766.7 | 4,987.5 | 1.32× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 4,706.3 | 6,056.3 | 1.29× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,375.0 | 11,917.0 | 1.27× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,166.0 | 11,625.0 | 1.27× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,625.0 | 12,125.0 | 1.26× slower |
| log **NumPy wins** | 1,024 elements | 3,246.9 | 4,070.8 | 1.25× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,417.0 | 11,458.5 | 1.22× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,334.0 | 11,334.0 | 1.21× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 4,750.0 | 5,691.6 | 1.20× slower |
| sin **NumPy wins** | 1,024 elements | 2,784.9 | 3,325.4 | 1.19× slower |
| cos **NumPy wins** | 1,024 elements | 2,857.9 | 3,407.5 | 1.19× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,625.0 | 11,458.0 | 1.19× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, reversed | 709.0 | 833.0 | 1.17× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,145.5 | 11,916.0 | 1.17× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 5,195.9 | 6,058.3 | 1.17× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,292.0 | 11,916.0 | 1.16× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,122.3 | 5,905.0 | 1.15× slower |
| log2 **NumPy wins** | 1,024 elements | 3,306.7 | 3,811.7 | 1.15× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,375.0 | 11,917.0 | 1.15× slower |
| log10 **NumPy wins** | 1,024 elements | 3,572.5 | 4,070.8 | 1.14× slower |
| 2D cos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 459.0 | 520.5 | 1.13× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 4,525.0 | 5,106.3 | 1.13× slower |
| 2D tan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 520.5 | 583.0 | 1.12× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 4,700.0 | 5,195.8 | 1.11× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 316.7 | 345.8 | 1.09× slower |
| Output reuse: arcsinh **NumPy wins** | 8 × 3, float64 | 412.5 | 450.0 | 1.09× slower |
| 2D sin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 459.0 | 500.0 | 1.09× slower |
| expm1 **NumPy wins** | 1,024 elements | 3,233.3 | 3,497.1 | 1.08× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.0 | 583.0 | 1.08× slower |
| 2D log2 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.0 | 583.0 | 1.08× slower |
| Output reuse: log10 **NumPy wins** | 8 × 3, float64 | 323.0 | 341.7 | 1.06× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 22,083.0 | 23,270.5 | 1.05× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, transposed-strided | 2,625.0 | 2,750.0 | 1.05× slower |
| sinh **NumPy wins** | 1,024 elements | 3,495.6 | 3,656.3 | 1.05× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,114.6 | 8,479.1 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 22,333.0 | 23,229.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.3 | 60.6 | 1.04× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,875.0 | 12,333.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.3 | 60.4 | 1.04× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 10,670.8 | 11,054.1 | 1.04× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,416.5 | 12,833.0 | 1.03× slower |
| Output reuse: expm1 **NumPy wins** | 8 × 3, float64 | 312.5 | 320.9 | 1.03× slower |
| Output reuse: log2 **NumPy wins** | 8 × 3, float64 | 316.6 | 325.0 | 1.03× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 329.2 | 337.5 | 1.03× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 2,646.0 | 2,709.0 | 1.02× slower |
| arcsinh **NumPy wins** | 1,024 elements | 7,261.9 | 7,406.5 | 1.02× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,084.0 | 12,291.5 | 1.02× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,729.0 | 12,916.5 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 58.3 | 59.0 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,682.6 | 7,752.4 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,684.3 | 7,753.4 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 58.3 | 58.8 | 1.01× slower |
| sin out **NumPy wins** | 512 elements | 1,770.9 | 1,783.3 | 1.01× slower |
| 2D expm1 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.0 | 542.0 | 1.00× slower |
| 2D sinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.5 | 542.0 | 1.00× slower |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 958.0 | 958.0 | same speed |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 583.0 | 583.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 325.0 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 10,020.8 | 9,954.2 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,489.6 | 5,441.7 | 1.01× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 339.5 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,106.2 | 11,870.8 | 1.02× faster |
| Array protocol: reversed | 3 int64 elements | 208.0 | 201.8 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,831.3 | 5,620.9 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,604.5 | 9,250.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 12,833.0 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,875.0 | 9,458.0 | 1.04× faster |
| tan | 1,024 elements | 3,573.9 | 3,408.2 | 1.05× faster |
| arctan | 1,024 elements | 3,983.1 | 3,771.7 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 220.2 | 208.0 | 1.06× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,220.9 | 5,860.4 | 1.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 12,792.0 | 1.06× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 325.0 | 1.06× faster |
| arccos | 1,024 elements | 4,181.7 | 3,912.5 | 1.07× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 625.0 | 583.0 | 1.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.5 | 1,583.0 | 1.08× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,291.7 | 3,041.7 | 1.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,845.8 | 7,235.4 | 1.08× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,454.2 | 3,168.8 | 1.09× faster |
| Array method: tolist | 3 elements | 110.6 | 101.1 | 1.09× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.3 | 1.10× faster |
| divmod | 1,024 elements | 5,224.6 | 4,757.9 | 1.10× faster |
| Output reuse: maximum | 512 × 3, float64 | 979.2 | 891.7 | 1.10× faster |
| Output reuse: minimum | 512 × 3, float64 | 979.2 | 891.7 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,172.1 | 11,051.7 | 1.10× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,687.5 | 7,833.0 | 1.11× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,584.0 | 9,459.0 | 1.12× faster |
| Output reuse: sin | 8 × 3, float64 | 308.4 | 275.0 | 1.12× faster |
| Output reuse: cos | 8 × 3, float64 | 308.4 | 275.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,536.5 | 46,724.4 | 1.12× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 7,750.0 | 1.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,145.5 | 1,895.5 | 1.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,542.0 | 1.13× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,791.0 | 3,334.0 | 1.14× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,791.0 | 3,333.0 | 1.14× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.4 | 5,850.0 | 1.14× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 584.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,701.9 | 51,408.1 | 1.14× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,250.0 | 11,583.0 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,757.1 | 58,292.3 | 1.15× faster |
| Array method: transpose | 1,024 elements | 152.3 | 132.9 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 2,104.5 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,166.0 | 7,937.5 | 1.15× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 7,937.5 | 1.15× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,459.0 | 11,583.0 | 1.16× faster |
| log1p | 1,024 elements | 4,581.5 | 3,931.7 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,816.0 | 38,441.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,255.3 | 1,076.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,479.5 | 2,125.0 | 1.17× faster |
| Output reuse: tan | 8 × 3, float64 | 320.9 | 275.0 | 1.17× faster |
| hypot | 1,024 elements | 2,283.0 | 1,952.1 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,437.5 | 2,084.0 | 1.17× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,520.8 | 1,293.8 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,458.0 | 2,084.0 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,691.7 | 7,327.1 | 1.19× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,389.5 | 2,848.0 | 1.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,291.5 | 1,917.0 | 1.20× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,358.3 | 5,318.8 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.0 | 1,916.0 | 1.20× faster |
| arctan2 | 1,024 elements | 6,911.9 | 5,761.7 | 1.20× faster |
| Output reuse: arccos | 8 × 3, float64 | 350.0 | 291.7 | 1.20× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.5 | 2,458.0 | 1.20× faster |
| floor divide | 1,024 elements | 5,189.0 | 4,309.9 | 1.20× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 89.6 | 1.21× faster |
| Array method: transpose | 3 elements | 159.0 | 131.0 | 1.21× faster |
| Output reuse: stack | 512 × 3, float64 | 6,116.6 | 5,035.4 | 1.21× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,770.8 | 7,208.4 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.5 | 958.0 | 1.22× faster |
| Output reuse: isnan | 512 × 3, float64 | 412.5 | 337.5 | 1.22× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 2,417.0 | 1.22× faster |
| random.seed | seed value | 1,512.5 | 1,235.8 | 1.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 7,750.0 | 1.23× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,020.5 | 2,458.0 | 1.23× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,816.7 | 5,545.8 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,761.5 | 1,428.1 | 1.23× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 337.5 | 1.23× faster |
| vecdot | 1,024 elements | 629.8 | 509.4 | 1.24× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.4 | 608.3 | 1.25× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 2,437.5 | 1.25× faster |
| Array method: ravel | 3 elements | 97.5 | 77.8 | 1.25× faster |
| Array method: ravel | 1,024 elements | 97.5 | 77.8 | 1.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,895.5 | 7,895.5 | 1.25× faster |
| Output reuse: square | 512 × 3, float64 | 433.4 | 343.7 | 1.26× faster |
| fromiter | 1,024 elements | 11,801.3 | 9,315.0 | 1.27× faster |
| arcsin | 1,024 elements | 4,512.3 | 3,543.7 | 1.27× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 958.0 | 750.0 | 1.28× faster |
| Arguments: fromiter count | 512 Python integers | 6,116.7 | 4,781.2 | 1.28× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,754.2 | 5,270.8 | 1.28× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,377.1 | 1,068.8 | 1.29× faster |
| mod | 1,024 elements | 5,233.1 | 4,056.3 | 1.29× faster |
| remainder | 1,024 elements | 5,234.3 | 4,047.8 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 174.4 | 134.4 | 1.30× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,083.0 | 833.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.7 | 101.0 | 1.30× faster |
| Array method: reshape | 1,024 elements | 142.2 | 108.4 | 1.31× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 204.1 | 1.33× faster |
| concatenate | 3 elements | 392.1 | 295.0 | 1.33× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,541.0 | 4,166.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 562.5 | 1.33× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,625.0 | 7,917.0 | 1.34× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 185.5 | 1.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,637.5 | 11,577.1 | 1.35× faster |
| squeeze | 1 × 3 | 192.7 | 142.5 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,689.5 | 11,585.5 | 1.35× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 808.4 | 593.8 | 1.36× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 812.5 | 595.9 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,883.3 | 11,645.8 | 1.36× faster |
| zeros | 1,024 elements | 244.1 | 178.4 | 1.37× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 291.7 | 1.37× faster |
| concatenate | 1,024 elements | 691.7 | 503.3 | 1.37× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,791.5 | 7,833.5 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,486.7 | 1,079.1 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.0 | 1,750.0 | 1.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,416.5 | 1,750.0 | 1.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 1,750.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 542.0 | 1.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,166.5 | 1.38× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 237.5 | 1.39× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,334.0 | 3,125.0 | 1.39× faster |
| Arguments: transpose axes | 512 × 3, float64 | 331.2 | 237.5 | 1.39× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,729.5 | 1.40× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,208.4 | 862.5 | 1.40× faster |
| float64 | scalar 1,024 | 86.5 | 61.7 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,458.0 | 1,750.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 2,104.5 | 1.41× faster |
| float64 | scalar 3 | 86.5 | 61.5 | 1.41× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.9 | 564.6 | 1.41× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,937.5 | 6,333.0 | 1.41× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 308.3 | 1.42× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,937.5 | 6,292.0 | 1.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,333.0 | 1.42× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 584.0 | 1.43× faster |
| Output reuse: ceil | 512 × 3, float64 | 437.5 | 306.3 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 2,042.0 | 1.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,292.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 834.0 | 583.0 | 1.43× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 2,125.0 | 1.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 2,125.0 | 1.43× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 304.2 | 1.44× faster |
| right shift | 1,024 elements | 500.4 | 347.7 | 1.44× faster |
| left shift | 1,024 elements | 473.8 | 327.5 | 1.45× faster |
| integer maximum | 1,024 elements, int64 | 515.1 | 355.8 | 1.45× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 181.3 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,959.0 | 2,042.0 | 1.45× faster |
| integer minimum | 1,024 elements, int64 | 515.9 | 356.0 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,048.6 | 1,390.6 | 1.47× faster |
| Output reuse: divmod | 8 × 3, float64 | 829.2 | 560.4 | 1.48× faster |
| Output reuse: round | 512 × 3, float64 | 820.9 | 554.1 | 1.48× faster |
| operator.right shift | 1,024 elements | 510.0 | 343.8 | 1.48× faster |
| true divide | 1,024 elements | 491.5 | 331.0 | 1.48× faster |
| divide | 1,024 elements | 491.5 | 330.9 | 1.49× faster |
| operator.left shift | 1,024 elements | 483.0 | 323.8 | 1.49× faster |
| atleast 1d | 3 elements | 161.7 | 108.3 | 1.49× faster |
| operator.floordiv | 1,024 elements | 1,603.8 | 1,073.7 | 1.49× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 584.0 | 1.50× faster |
| integer floor divide | 1,024 elements, int64 | 1,616.4 | 1,078.6 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 500.0 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,727.1 | 2,483.3 | 1.50× faster |
| flip | 1,024 elements | 266.9 | 177.5 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 166.0 | 1.51× faster |
| Array method: reshape | 3 elements | 142.2 | 94.3 | 1.51× faster |
| atleast 1d | 1,024 elements | 164.2 | 108.5 | 1.51× faster |
| flip | 3 elements | 268.8 | 177.3 | 1.52× faster |
| logical xor | 1,024 elements | 977.0 | 644.1 | 1.52× faster |
| frombuffer.writable | 3 elements | 144.0 | 94.6 | 1.52× faster |
| sqrt out | 512 elements | 425.0 | 279.2 | 1.52× faster |
| nvarray | 1,024 elements | 246.4 | 161.2 | 1.53× faster |
| Output reuse: sign | 512 × 3, float64 | 1,033.4 | 675.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,479.5 | 2,270.5 | 1.53× faster |
| sqrt | 1,024 elements | 602.7 | 393.1 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,791.0 | 1.54× faster |
| Output reuse: negative | 512 × 3, float64 | 441.7 | 287.5 | 1.54× faster |
| repeat | 1,024 elements | 1,262.3 | 821.5 | 1.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,208.5 | 2,083.5 | 1.54× faster |
| frombuffer.writable | 1,024 elements | 145.4 | 94.2 | 1.54× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 175.0 | 1.55× faster |
| operator.divmod | 1,024 elements | 2,252.0 | 1,454.2 | 1.55× faster |
| Output reuse: abs | 512 × 3, float64 | 445.8 | 287.5 | 1.55× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 279.1 | 1.55× faster |
| Output reuse: invert | 512 × 3, int64 | 433.3 | 279.1 | 1.55× faster |
| integer divmod | 1,024 elements, int64 | 2,241.1 | 1,442.2 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.0 | 6,291.0 | 1.56× faster |
| maximum | 1,024 elements | 502.9 | 321.9 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 2,000.0 | 1.56× faster |
| iterable | 1,024 elements | 92.5 | 59.2 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,084.0 | 1,333.0 | 1.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.5 | 6,250.0 | 1.57× faster |
| prod | 1,024 elements | 2,167.3 | 1,383.3 | 1.57× faster |
| Output reuse: signbit | 512 × 3, float64 | 373.0 | 237.5 | 1.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.5 | 2,042.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,750.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,541.5 | 2,250.0 | 1.57× faster |
| iterable | 3 elements | 93.1 | 58.8 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 1,709.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,583.0 | 2,250.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.5 | 1,750.0 | 1.60× faster |
| subtract | 1,024 elements | 462.0 | 288.9 | 1.60× faster |
| multiply | 1,024 elements | 461.4 | 288.1 | 1.60× faster |
| add | 1,024 elements | 464.8 | 289.9 | 1.60× faster |
| minimum | 1,024 elements | 503.4 | 313.7 | 1.60× faster |
| Arguments: fromiter count | 8 Python integers | 452.1 | 281.2 | 1.61× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| Array protocol: unpickle | 3 int64 elements | 1,881.0 | 1,165.0 | 1.61× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 270.5 | 167.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 500.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,979.5 | 1,833.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,542.0 | 2,792.0 | 1.63× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 3,375.0 | 1.63× faster |
| Output reuse: trunc | 8 × 3, float64 | 258.3 | 158.4 | 1.63× faster |
| in-place mod | 1,024 elements | 2,041.0 | 1,250.0 | 1.63× faster |
| var | 1,024 elements | 5,207.1 | 3,187.5 | 1.63× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 912.5 | 558.4 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,834.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,833.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,188.0 | 1,333.0 | 1.64× faster |
| isnan | 1,024 elements | 380.4 | 231.7 | 1.64× faster |
| isinf | 1,024 elements | 379.4 | 231.0 | 1.64× faster |
| Array method: copy | 1,024 elements | 339.0 | 206.1 | 1.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,229.5 | 1,354.0 | 1.65× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 416.0 | 1.65× faster |
| Output reuse: power | 8 × 3, float64 | 587.5 | 354.2 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.5 | 1,833.5 | 1.66× faster |
| square | 3 elements | 235.4 | 141.5 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,583.0 | 2,750.0 | 1.67× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 312.5 | 187.5 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.5 | 500.0 | 1.67× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,108.4 | 1,262.5 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,792.0 | 1.67× faster |
| empty | 1,024 elements | 151.5 | 90.1 | 1.68× faster |
| var | 3 elements | 4,427.1 | 2,632.7 | 1.68× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,708.5 | 2,792.0 | 1.69× faster |
| Array method: flatten | 1,024 elements | 340.5 | 201.4 | 1.69× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,170.8 | 1,283.3 | 1.69× faster |
| square | 1,024 elements | 402.7 | 237.7 | 1.69× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 417.0 | 1.70× faster |
| integer mod | 1,024 elements, int64 | 1,844.4 | 1,085.5 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.5 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 416.5 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 687.5 | 404.2 | 1.70× faster |
| integer remainder | 1,024 elements, int64 | 1,844.1 | 1,084.0 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 337.5 | 197.9 | 1.71× faster |
| ndim | 3 elements | 120.0 | 70.2 | 1.71× faster |
| frombuffer | 1,024 elements | 159.4 | 93.1 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,750.0 | 1.71× faster |
| ndim | 1,024 elements | 120.0 | 70.0 | 1.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,874.5 | 6,333.0 | 1.72× faster |
| frombuffer | 3 elements | 159.6 | 92.9 | 1.72× faster |
| power | 3 elements | 281.1 | 162.7 | 1.73× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 662.5 | 383.4 | 1.73× faster |
| pow | 3 elements | 281.1 | 162.6 | 1.73× faster |
| sin out | 8 elements | 266.7 | 154.2 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,375.0 | 5,416.0 | 1.73× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,821.1 | 1,051.7 | 1.73× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 658.4 | 379.2 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,029.1 | 1,744.3 | 1.74× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 479.5 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,417.0 | 5,416.0 | 1.74× faster |
| array | 3 elements | 229.8 | 132.1 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 2,583.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,500.0 | 2,583.0 | 1.74× faster |
| diagonal | 32 × 32 | 405.0 | 232.3 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 167.0 | 1.75× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 725.0 | 414.6 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 664.6 | 379.2 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 166.0 | 1.75× faster |
| diagonal | 1 × 3 | 405.4 | 231.2 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 166.5 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,792.0 | 5,562.5 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,792.0 | 5,562.5 | 1.76× faster |
| trunc | 1,024 elements | 407.3 | 229.8 | 1.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 11,229.5 | 6,333.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,583.5 | 2,584.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,583.0 | 2,583.5 | 1.77× faster |
| empty | 3 elements | 126.6 | 71.3 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 375.0 | 1.78× faster |
| fromiter | 3 elements | 352.5 | 198.3 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| trunc | 3 elements | 236.9 | 133.1 | 1.78× faster |
| around.decimals | 1,024 elements | 1,992.5 | 1,118.3 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,125.0 | 1,750.0 | 1.79× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,668.7 | 17,158.3 | 1.79× faster |
| Output reuse: rint | 8 × 3, float64 | 245.8 | 137.5 | 1.79× faster |
| interp | 1,024 elements | 4,862.9 | 2,719.6 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 1,792.0 | 1.79× faster |
| Arguments: empty like shape | 8 × 3, float64 | 283.4 | 158.3 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,208.5 | 1,791.0 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 395.5 | 1.79× faster |
| Output reuse: negative | 8 × 3, float64 | 254.2 | 141.7 | 1.79× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 417.0 | 1.80× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,062.5 | 5,593.7 | 1.80× faster |
| nvarray | 3 elements | 135.1 | 75.1 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 416.0 | 1.80× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,287.5 | 712.5 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,750.0 | 1.81× faster |
| linalg.norm | 1,024 elements | 821.4 | 453.2 | 1.81× faster |
| sqrt out | 8 elements | 241.7 | 133.3 | 1.81× faster |
| where(condition): 2d | 8 × 2 | 445.8 | 245.8 | 1.81× faster |
| isfinite | 1,024 elements | 366.5 | 201.9 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 458.5 | 1.82× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 137.5 | 1.82× faster |
| round.decimals | 1,024 elements | 2,008.7 | 1,103.8 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,645.5 | 2,000.0 | 1.82× faster |
| array split | 1,024 elements | 3,562.1 | 1,954.2 | 1.82× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 141.7 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 479.5 | 1.82× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,275.0 | 17,129.2 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 375.0 | 1.83× faster |
| logical not | 1,024 elements | 642.7 | 349.7 | 1.84× faster |
| zeros | 3 elements | 136.1 | 73.9 | 1.84× faster |
| Arguments: take clip | 8 × 3, float64 | 737.5 | 400.0 | 1.84× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 545.9 | 295.9 | 1.84× faster |
| fmin | 1,024 elements | 506.0 | 274.2 | 1.85× faster |
| fmax | 1,024 elements | 505.0 | 272.7 | 1.85× faster |
| Output reuse: positive | 8 × 3, float64 | 262.5 | 141.7 | 1.85× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 141.7 | 1.85× faster |
| Output reuse: right shift | 512 × 3, int64 | 664.6 | 358.3 | 1.85× faster |
| Output reuse: floor divide | 8 × 3, float64 | 533.3 | 287.5 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 1,750.0 | 1.86× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,209.0 | 1.87× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,541.6 | 825.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,270.5 | 1,750.0 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 1,917.0 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,208.5 | 5,458.0 | 1.87× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.8 | 358.4 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,187.5 | 1,167.0 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 133.3 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,709.0 | 1.88× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 829.1 | 441.6 | 1.88× faster |
| arange | 1,024 elements | 431.8 | 229.7 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 354.5 | 1.88× faster |
| Output reuse: fmin | 512 × 3, float64 | 825.0 | 437.5 | 1.89× faster |
| Output reuse: fmax | 512 × 3, float64 | 829.2 | 439.5 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| Array method: flatten | 3 elements | 180.8 | 95.7 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,167.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,250.0 | 5,417.0 | 1.89× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 2,375.0 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 833.4 | 439.6 | 1.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 395.5 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 791.5 | 417.0 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.0 | 417.0 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 416.0 | 1.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 416.0 | 1.90× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 133.4 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,521.0 | 5,520.5 | 1.91× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| Output reuse: invert | 8 × 3, int64 | 254.2 | 133.3 | 1.91× faster |
| Arguments: bincount weights | 8 elements | 358.3 | 187.5 | 1.91× faster |
| Array method: copy | 3 elements | 176.2 | 92.2 | 1.91× faster |
| rint | 1,024 elements | 399.8 | 209.2 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,542.0 | 2,375.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,542.0 | 2,375.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,625.0 | 2,417.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 2,479.5 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 958.0 | 500.0 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 958.0 | 500.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,645.5 | 2,416.5 | 1.92× faster |
| split | 1,024 elements | 3,868.5 | 2,009.6 | 1.93× faster |
| fmin.different | 1,024 elements | 480.2 | 249.2 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,625.0 | 1,875.0 | 1.93× faster |
| atleast 2d | 3 elements | 310.6 | 160.6 | 1.93× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 306.2 | 158.3 | 1.93× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.4 | 133.4 | 1.94× faster |
| floor | 1,024 elements | 410.9 | 212.1 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,812.0 | 5,562.5 | 1.94× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 375.0 | 1.95× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 375.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,667.0 | 1.95× faster |
| atleast 2d | 1,024 elements | 312.9 | 160.4 | 1.95× faster |
| Output reuse: remainder | 8 × 3, float64 | 537.5 | 275.0 | 1.95× faster |
| empty like | 3 elements | 177.3 | 90.6 | 1.96× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.8 | 291.6 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,125.0 | 1.96× faster |
| integer add | 1,024 elements, int64 | 458.1 | 233.4 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.5 | 1,125.0 | 1.96× faster |
| bincount | 3 elements | 234.8 | 119.6 | 1.96× faster |
| remainder | 3 elements | 278.0 | 141.5 | 1.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,745.8 | 17,162.5 | 1.97× faster |
| integer operator.matmul | 1,024 elements, int64 | 847.4 | 430.8 | 1.97× faster |
| Output reuse: take | 8 × 3, float64 | 1,033.4 | 525.0 | 1.97× faster |
| ceil | 1,024 elements | 416.5 | 211.5 | 1.97× faster |
| size | 1,024 elements | 145.8 | 74.0 | 1.97× faster |
| where(condition): 1d | 8 elements | 279.2 | 141.7 | 1.97× faster |
| Output reuse: add | 512 × 3, float64 | 608.3 | 308.3 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,604.5 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,583.0 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,521.0 | 5,833.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,458.0 | 5,791.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| mod | 3 elements | 280.1 | 141.4 | 1.98× faster |
| size | 3 elements | 147.1 | 74.0 | 1.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,479.5 | 1,750.0 | 1.99× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,979.5 | 2,000.0 | 1.99× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 334.0 | 1.99× faster |
| integer subtract | 1,024 elements, int64 | 457.1 | 229.2 | 1.99× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 354.5 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,042.0 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 312.5 | 156.3 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,584.0 | 2.00× faster |
| Output reuse: subtract | 512 × 3, float64 | 608.3 | 304.2 | 2.00× faster |
| interp.periodic | 1,024 elements | 22,033.1 | 11,018.3 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,333.5 | 1,667.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.0 | 395.5 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,166.0 | 1,583.0 | 2.00× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 575.0 | 287.5 | 2.00× faster |
| Output reuse: multiply | 512 × 3, float64 | 608.4 | 304.2 | 2.00× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 491.7 | 245.8 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 333.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| fabs | 3 elements | 235.0 | 117.3 | 2.00× faster |
| fmin | 3 elements | 267.1 | 133.3 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| copysign | 3 elements | 257.9 | 128.5 | 2.01× faster |
| bitwise and | 1,024 elements | 458.3 | 228.0 | 2.01× faster |
| bitwise or | 1,024 elements | 459.1 | 227.8 | 2.02× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 491.7 | 243.8 | 2.02× faster |
| normalize | 1,024 elements | 1,503.8 | 745.0 | 2.02× faster |
| copy | 1,024 elements | 442.1 | 219.0 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,021.0 | 1,000.0 | 2.02× faster |
| bitwise xor | 1,024 elements | 461.2 | 228.2 | 2.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,958.0 | 1,958.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,541.0 | 1,750.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,750.0 | 2.02× faster |
| array split | 3 elements | 3,088.5 | 1,523.1 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,445.8 | 2,191.6 | 2.03× faster |
| arcsinh | 3 elements | 252.1 | 124.2 | 2.03× faster |
| Arguments: take wrap | 8 × 3, float64 | 762.5 | 375.0 | 2.03× faster |
| subtract | 3 elements | 265.2 | 130.4 | 2.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,167.0 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,791.5 | 5,791.5 | 2.04× faster |
| bitwise not | 1,024 elements | 416.9 | 204.5 | 2.04× faster |
| fmax | 3 elements | 267.1 | 131.0 | 2.04× faster |
| multiply | 3 elements | 265.1 | 130.0 | 2.04× faster |
| add | 3 elements | 267.2 | 130.9 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,333.5 | 5,542.0 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 834.0 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 2,857.7 | 1,394.6 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,792.0 | 5,750.0 | 2.05× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 495.9 | 241.7 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,417.0 | 5,562.5 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,229.5 | 1,084.0 | 2.06× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 133.4 | 2.06× faster |
| integer abs | 1,024 elements, int64 | 410.3 | 198.9 | 2.06× faster |
| nanmin | 1,024 elements, finite/NaN | 1,632.1 | 790.6 | 2.06× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 333.0 | 2.06× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 333.0 | 2.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,630.4 | 789.0 | 2.07× faster |
| integer equal | 1,024 elements, int64 | 437.8 | 211.7 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| signbit | 1,024 elements | 356.5 | 172.1 | 2.07× faster |
| integer multiply | 1,024 elements, int64 | 732.8 | 353.5 | 2.07× faster |
| integer less equal | 1,024 elements, int64 | 440.3 | 212.1 | 2.08× faster |
| integer positive | 1,024 elements, int64 | 416.7 | 200.6 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,268.7 | 1,091.6 | 2.08× faster |
| integer less | 1,024 elements, int64 | 440.5 | 211.7 | 2.08× faster |
| invert | 1,024 elements | 414.6 | 199.0 | 2.08× faster |
| integer greater equal | 1,024 elements, int64 | 441.8 | 212.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 979.5 | 2.08× faster |
| Arguments: index range | 512 × 3, float64 | 16,843.8 | 8,079.2 | 2.08× faster |
| integer greater | 1,024 elements, int64 | 444.1 | 211.9 | 2.10× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 471.0 | 224.5 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 834.0 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 471.9 | 224.4 | 2.10× faster |
| integer operator.add | 1,024 elements, int64 | 475.5 | 225.9 | 2.10× faster |
| abs | 1,024 elements | 414.7 | 196.7 | 2.11× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| arcsin | 3 elements | 240.8 | 114.0 | 2.11× faster |
| arange | 3 elements | 263.3 | 124.6 | 2.11× faster |
| negative | 1,024 elements | 418.9 | 198.1 | 2.11× faster |
| integer not equal | 1,024 elements, int64 | 449.4 | 212.4 | 2.12× faster |
| integer operator.subtract | 1,024 elements, int64 | 473.2 | 223.6 | 2.12× faster |
| operator.xor | 1,024 elements | 474.6 | 224.2 | 2.12× faster |
| degrees | 3 elements | 234.5 | 110.7 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 334.0 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 334.0 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.5 | 334.0 | 2.12× faster |
| integer absolute | 1,024 elements, int64 | 421.5 | 198.7 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.5 | 333.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,218.8 | 1,977.1 | 2.13× faster |
| bitwise invert | 1,024 elements | 419.4 | 196.4 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,792.0 | 5,520.5 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,854.5 | 5,542.0 | 2.14× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,750.0 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,396.0 | 5,312.5 | 2.15× faster |
| rint | 3 elements | 231.7 | 107.9 | 2.15× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 358.4 | 166.6 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,375.0 | 2.15× faster |
| split | 3 elements | 3,420.6 | 1,588.5 | 2.15× faster |
| rad2deg | 3 elements | 238.0 | 110.5 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,792.0 | 5,458.0 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,687.5 | 4,020.5 | 2.16× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 752.0 | 348.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 1,041.0 | 2.16× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 612.5 | 283.3 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 770.5 | 2.16× faster |
| integer operator.multiply | 1,024 elements, int64 | 752.7 | 347.9 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,458.0 | 5,292.0 | 2.17× faster |
| log1p | 3 elements | 240.4 | 111.0 | 2.17× faster |
| integer operator.equal | 1,024 elements, int64 | 456.1 | 210.5 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,833.0 | 5,458.5 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 959.0 | 2.17× faster |
| logical xor | 3 elements | 265.8 | 122.3 | 2.17× faster |
| absolute | 1,024 elements | 423.6 | 194.8 | 2.17× faster |
| deg2rad | 3 elements | 234.7 | 107.9 | 2.18× faster |
| integer negative | 1,024 elements, int64 | 414.3 | 190.4 | 2.18× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,016.7 | 466.6 | 2.18× faster |
| integer operator.less | 1,024 elements, int64 | 456.0 | 209.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 235.4 | 107.7 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,858.4 | 850.0 | 2.19× faster |
| integer operator.less equal | 1,024 elements, int64 | 459.0 | 209.7 | 2.19× faster |
| integer operator.greater | 1,024 elements, int64 | 459.1 | 209.7 | 2.19× faster |
| integer operator.greater equal | 1,024 elements, int64 | 458.4 | 209.3 | 2.19× faster |
| expm1 | 3 elements | 238.3 | 108.8 | 2.19× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 729.5 | 333.0 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,792.0 | 4,000.0 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,937.5 | 1,334.0 | 2.20× faster |
| radians | 3 elements | 238.1 | 108.1 | 2.20× faster |
| shape | 1,024 elements | 134.4 | 61.0 | 2.20× faster |
| floor divide | 3 elements | 276.2 | 125.2 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 208.0 | 2.21× faster |
| sign | 1,024 elements | 988.0 | 447.6 | 2.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.5 | 1,000.0 | 2.21× faster |
| Array method: astype | 3 elements | 220.3 | 99.6 | 2.21× faster |
| 3D vector subtraction | pre-existing rows | 278.1 | 125.7 | 2.21× faster |
| log | 3 elements | 238.3 | 107.7 | 2.21× faster |
| shape | 3 elements | 134.6 | 60.8 | 2.21× faster |
| integer operator.not equal | 1,024 elements, int64 | 466.2 | 210.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 750.0 | 2.22× faster |
| log2 | 3 elements | 238.7 | 107.3 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,687.5 | 1,208.0 | 2.22× faster |
| log10 | 3 elements | 239.4 | 107.5 | 2.23× faster |
| 2D vector subtraction | pre-existing rows | 276.0 | 123.8 | 2.23× faster |
| arctan | 3 elements | 241.9 | 108.5 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,708.5 | 5,250.0 | 2.23× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 354.5 | 2.23× faster |
| unique | 1,024 elements | 13,610.8 | 6,095.1 | 2.23× faster |
| fmin.different | 3 elements | 243.1 | 108.8 | 2.23× faster |
| logical or | 3 elements | 272.3 | 121.8 | 2.24× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.5 | 354.0 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 203.1 | 90.8 | 2.24× faster |
| Output reuse: vecdot | 8 × 3, float64 | 587.5 | 262.5 | 2.24× faster |
| Array method: max | 1,024 elements | 473.0 | 211.0 | 2.24× faster |
| sinh | 3 elements | 241.0 | 107.5 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,771.0 | 5,250.0 | 2.24× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,417.0 | 5,083.0 | 2.25× faster |
| Output reuse: left shift | 8 × 3, int64 | 487.5 | 216.7 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 562.5 | 250.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 562.5 | 250.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 286.2 | 127.1 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 333.0 | 2.25× faster |
| exp | 3 elements | 236.2 | 104.8 | 2.25× faster |
| 3D vector component-wise multiplication | pre-existing rows | 280.9 | 124.6 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,417.0 | 5,062.5 | 2.26× faster |
| empty like | 1,024 elements | 204.2 | 90.4 | 2.26× faster |
| Output reuse: right shift | 8 × 3, int64 | 489.6 | 216.7 | 2.26× faster |
| 3D vector addition | pre-existing rows | 282.6 | 124.9 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,959.0 | 3,958.0 | 2.26× faster |
| Array method: min | 1,024 elements | 474.1 | 209.4 | 2.26× faster |
| integer operator.absolute | 1,024 elements, int64 | 421.6 | 186.0 | 2.27× faster |
| integer operator.negative | 1,024 elements, int64 | 426.0 | 187.5 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 458.0 | 2.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 916.0 | 2.27× faster |
| Array method: all | 1,024 elements | 1,062.5 | 466.5 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,042.0 | 2.28× faster |
| 2D vector component-wise multiplication | pre-existing rows | 279.9 | 122.8 | 2.28× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,168.8 | 8,845.9 | 2.28× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 292.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,042.0 | 3,958.0 | 2.28× faster |
| Output reuse: var | 512 × 3, float64 | 13,004.1 | 5,689.6 | 2.29× faster |
| 2D vector addition | pre-existing rows | 281.3 | 123.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,958.0 | 1,292.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,292.0 | 2.29× faster |
| logical and | 1,024 elements | 1,065.9 | 465.4 | 2.29× faster |
| integer operator.positive | 1,024 elements, int64 | 430.4 | 187.9 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 1,000.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,292.0 | 1,000.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 1,000.0 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 417.0 | 2.30× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,520.5 | 1,959.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,312.5 | 1,000.0 | 2.31× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 333.0 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 770.5 | 333.0 | 2.31× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,133.3 | 920.8 | 2.32× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 1,042.0 | 2.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,542.0 | 1,958.0 | 2.32× faster |
| vstack | 1,024 elements | 1,478.3 | 635.4 | 2.33× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| signbit | 3 elements | 226.9 | 97.3 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 584.0 | 250.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 292.0 | 125.0 | 2.34× faster |
| integer operator.invert | 1,024 elements, int64 | 427.9 | 183.1 | 2.34× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.5 | 1,104.5 | 2.34× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,958.0 | 2,541.5 | 2.34× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 1,208.0 | 2.35× faster |
| integer true divide | 1,024 elements, int64 | 1,596.1 | 679.8 | 2.35× faster |
| integer divide | 1,024 elements, int64 | 1,596.7 | 680.0 | 2.35× faster |
| Arguments: var correction | 512 × 3, float64 | 13,068.8 | 5,562.5 | 2.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,170.8 | 5,595.8 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,166.5 | 5,583.5 | 2.36× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 2,291.5 | 2.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,145.5 | 1,750.0 | 2.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 334.0 | 2.37× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,031.2 | 5,495.9 | 2.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 334.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 334.0 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 334.0 | 2.37× faster |
| Output reuse: std | 512 × 3, float64 | 13,535.4 | 5,704.2 | 2.37× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 333.0 | 2.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 333.0 | 2.38× faster |
| squared distance | 1,024 elements | 993.5 | 418.1 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 791.5 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| divide | 3 elements | 258.7 | 108.7 | 2.38× faster |
| true divide | 3 elements | 259.9 | 109.0 | 2.38× faster |
| operator.divmod | 3 elements | 626.7 | 262.4 | 2.39× faster |
| copy | 3 elements | 282.5 | 118.1 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,167.0 | 2.39× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,188.0 | 1,750.0 | 2.39× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,058.3 | 441.7 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.5 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 187.5 | 2.40× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,281.3 | 533.4 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 1,750.0 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 1,125.0 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,709.0 | 1,125.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,250.0 | 5,500.0 | 2.41× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,612.5 | 669.0 | 2.41× faster |
| Output reuse: divide | 8 × 3, float64 | 402.1 | 166.7 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,583.0 | 5,625.0 | 2.41× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 1,000.0 | 2.42× faster |
| isnan | 3 elements | 233.8 | 96.5 | 2.42× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.9 | 245.8 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,000.0 | 3,708.0 | 2.43× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 292.0 | 2.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 1,750.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,021.0 | 3,708.0 | 2.43× faster |
| Arguments: std correction | 512 × 3, float64 | 13,552.1 | 5,564.6 | 2.44× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,643.8 | 5,583.4 | 2.44× faster |
| isinf | 3 elements | 234.2 | 95.8 | 2.44× faster |
| isfinite | 3 elements | 234.2 | 95.8 | 2.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,854.5 | 1,167.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,667.0 | 3,542.0 | 2.45× faster |
| count nonzero | 3 elements | 167.7 | 68.5 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.5 | 2.45× faster |
| Output reuse: add | 8 × 3, float64 | 408.4 | 166.7 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| Output reuse: multiply | 8 × 3, float64 | 408.4 | 166.6 | 2.45× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,495.8 | 5,497.9 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,708.0 | 3,542.0 | 2.46× faster |
| Arguments: tobytes order | 8 × 3, float64 | 266.7 | 108.4 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,875.0 | 1,167.0 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 270.5 | 2.47× faster |
| integer divmod | 3 elements, int64 | 618.1 | 250.6 | 2.47× faster |
| transpose | 1 × 3 | 236.9 | 96.0 | 2.47× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,404.2 | 566.7 | 2.48× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,041.0 | 2.48× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,041.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,542.0 | 5,437.5 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| unravel index | 3 elements | 469.4 | 188.3 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 416.5 | 167.0 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 334.0 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 334.0 | 2.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 417.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 417.0 | 167.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,541.0 | 1,417.0 | 2.50× faster |
| Arguments: interp period | 512 elements | 9,477.1 | 3,791.7 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,542.0 | 1,417.0 | 2.50× faster |
| column stack | 1,024 elements | 1,858.1 | 743.3 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 625.0 | 250.0 | 2.50× faster |
| arctan2 | 3 elements | 275.3 | 110.1 | 2.50× faster |
| transpose | 16 × 64 | 240.6 | 96.2 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| in-place mod | 3 elements | 520.5 | 208.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 834.0 | 333.0 | 2.50× faster |
| maximum | 3 elements | 267.5 | 106.6 | 2.51× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 1,020.5 | 2.51× faster |
| Output reuse: subtract | 8 × 3, float64 | 408.4 | 162.5 | 2.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,041.5 | 1,208.5 | 2.52× faster |
| minimum | 3 elements | 267.3 | 106.1 | 2.52× faster |
| integer pow | 3 elements, int64 | 263.9 | 104.5 | 2.53× faster |
| Arguments: reshape copy | 512 × 3, float64 | 927.1 | 366.6 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,500.0 | 5,334.0 | 2.53× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,466.7 | 579.2 | 2.53× faster |
| Output reuse: round | 8 × 3, float64 | 622.9 | 245.9 | 2.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 312.5 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 312.5 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,166.0 | 2.54× faster |
| Output reuse: maximum | 8 × 3, float64 | 414.6 | 162.5 | 2.55× faster |
| integer power | 3 elements, int64 | 264.0 | 103.4 | 2.55× faster |
| arccos | 3 elements | 243.5 | 95.2 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,042.0 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,041.5 | 2.56× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,916.6 | 2,700.0 | 2.56× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 416.6 | 162.5 | 2.56× faster |
| Output reuse: fmax | 8 × 3, float64 | 416.6 | 162.5 | 2.56× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 854.5 | 333.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| unique: return counts | 512 elements | 7,645.9 | 2,975.0 | 2.57× faster |
| Output reuse: clip | 512 × 3, float64 | 2,256.2 | 875.0 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 645.5 | 250.0 | 2.58× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,000.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,000.0 | 2.58× faster |
| result type | 3 elements | 134.4 | 51.9 | 2.59× faster |
| result type | 1,024 elements | 134.4 | 51.9 | 2.59× faster |
| where(condition): 1d | 512 elements | 1,102.1 | 425.0 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,083.5 | 5,041.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,542.0 | 1,750.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,542.0 | 1,750.0 | 2.60× faster |
| tan | 3 elements | 243.6 | 93.6 | 2.60× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,604.5 | 1,000.0 | 2.60× faster |
| cos | 3 elements | 243.7 | 93.5 | 2.61× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 95.8 | 2.61× faster |
| isscalar | 1,024 elements | 473.5 | 181.2 | 2.61× faster |
| floor | 3 elements | 238.4 | 91.1 | 2.62× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 414.6 | 158.4 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 334.0 | 2.62× faster |
| nonzero | 3 elements | 341.7 | 130.2 | 2.62× faster |
| isscalar | 3 elements | 471.9 | 179.8 | 2.62× faster |
| ceil | 3 elements | 239.9 | 91.4 | 2.62× faster |
| Output reuse: minimum | 8 × 3, float64 | 416.7 | 158.4 | 2.63× faster |
| sin | 3 elements | 242.9 | 92.3 | 2.63× faster |
| Output reuse: fmin | 8 × 3, float64 | 416.6 | 158.3 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,167.0 | 5,000.0 | 2.63× faster |
| integer add | 3 elements, int64 | 262.7 | 99.7 | 2.63× faster |
| integer floor divide | 3 elements, int64 | 263.4 | 99.8 | 2.64× faster |
| count nonzero | 1,024 elements | 513.1 | 194.2 | 2.64× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 385.4 | 145.8 | 2.64× faster |
| logical and | 3 elements | 273.0 | 103.2 | 2.65× faster |
| bincount | 1,024 elements | 1,549.6 | 585.6 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,562.5 | 5,125.0 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,020.5 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,084.0 | 2,292.0 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,084.0 | 2,291.0 | 2.66× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.8 | 139.6 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,958.0 | 4,875.0 | 2.66× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,937.5 | 1,104.5 | 2.66× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 312.5 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 1,000.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,333.5 | 875.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.5 | 312.5 | 2.67× faster |
| unravel index | 1,024 elements | 1,890.0 | 708.3 | 2.67× faster |
| Output reuse: mean | 512 × 3, float64 | 5,283.3 | 1,979.1 | 2.67× faster |
| integer greater equal | 3 elements, int64 | 266.0 | 99.5 | 2.67× faster |
| integer less | 3 elements, int64 | 265.8 | 99.3 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,937.5 | 4,833.0 | 2.68× faster |
| searchsorted | 1,024 elements | 8,119.8 | 3,032.9 | 2.68× faster |
| positive | 3 elements | 242.4 | 90.5 | 2.68× faster |
| integer positive | 3 elements, int64 | 242.0 | 90.2 | 2.68× faster |
| sign | 3 elements | 244.7 | 91.2 | 2.68× faster |
| integer mod | 3 elements, int64 | 265.7 | 99.0 | 2.68× faster |
| copysign | 1,024 elements | 701.9 | 261.5 | 2.68× faster |
| integer remainder | 3 elements, int64 | 266.0 | 99.0 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 1,000.0 | 2.69× faster |
| integer not equal | 3 elements, int64 | 265.4 | 98.7 | 2.69× faster |
| integer abs | 3 elements, int64 | 237.2 | 88.2 | 2.69× faster |
| integer equal | 3 elements, int64 | 265.8 | 98.8 | 2.69× faster |
| integer less equal | 3 elements, int64 | 265.9 | 98.8 | 2.69× faster |
| integer greater | 3 elements, int64 | 266.2 | 98.5 | 2.70× faster |
| integer multiply | 3 elements, int64 | 265.9 | 98.3 | 2.70× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,837.5 | 679.2 | 2.71× faster |
| hypot | 3 elements | 267.8 | 98.9 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,000.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| reshape | 1,024 elements | 411.5 | 151.5 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 291.0 | 2.72× faster |
| integer absolute | 3 elements, int64 | 239.8 | 88.2 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.0 | 2.72× faster |
| 3D vector component-wise division | pre-existing rows | 273.0 | 100.3 | 2.72× faster |
| logical not | 3 elements | 243.3 | 89.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,166.5 | 792.0 | 2.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,187.5 | 2.74× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,854.5 | 1,042.0 | 2.74× faster |
| integer negative | 3 elements, int64 | 240.9 | 87.9 | 2.74× faster |
| less | 3 elements | 269.4 | 98.2 | 2.74× faster |
| bitwise not | 3 elements | 242.4 | 88.3 | 2.75× faster |
| integer subtract | 3 elements, int64 | 264.8 | 96.3 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 687.5 | 250.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 916.0 | 333.0 | 2.75× faster |
| right shift | 3 elements | 264.1 | 96.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 333.0 | 2.75× faster |
| greater | 3 elements | 272.1 | 98.8 | 2.75× faster |
| diff | 1,024 elements | 1,317.3 | 477.9 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| less equal | 3 elements | 270.5 | 97.9 | 2.76× faster |
| greater equal | 3 elements | 271.9 | 98.3 | 2.77× faster |
| integer operator.power | 3 elements, int64 | 273.7 | 98.9 | 2.77× faster |
| 2D vector component-wise division | pre-existing rows | 271.5 | 98.1 | 2.77× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 287.5 | 2.77× faster |
| equal | 3 elements | 271.0 | 97.9 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,270.5 | 4,792.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,292.0 | 4,792.0 | 2.77× faster |
| bitwise and | 3 elements | 263.9 | 95.1 | 2.77× faster |
| column stack | 3 elements | 1,069.0 | 385.2 | 2.78× faster |
| not equal | 3 elements | 272.0 | 98.0 | 2.78× faster |
| Arguments: tobytes order | 512 × 3, float64 | 872.9 | 314.5 | 2.78× faster |
| invert | 3 elements | 244.9 | 88.2 | 2.78× faster |
| Array method: sum | 1,024 elements | 580.9 | 209.2 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| integer maximum | 3 elements, int64 | 261.9 | 94.2 | 2.78× faster |
| bitwise invert | 3 elements | 244.7 | 88.0 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 812.5 | 292.0 | 2.78× faster |
| bitwise or | 3 elements | 264.7 | 95.1 | 2.78× faster |
| vstack | 3 elements | 1,144.0 | 410.6 | 2.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 1,166.0 | 2.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 1,104.5 | 2.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 791.0 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 1,000.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.5 | 791.0 | 2.79× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 954.2 | 341.7 | 2.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,209.0 | 791.0 | 2.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,745.9 | 625.0 | 2.79× faster |
| left shift | 3 elements | 268.0 | 95.7 | 2.80× faster |
| integer pow | 1,024 elements, int64 | 1,825.6 | 651.2 | 2.80× faster |
| bitwise xor | 3 elements | 266.7 | 95.1 | 2.80× faster |
| integer power | 1,024 elements, int64 | 1,825.3 | 650.3 | 2.81× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 208.0 | 2.81× faster |
| diag | 32 elements | 918.3 | 326.7 | 2.81× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,770.8 | 629.2 | 2.81× faster |
| integer minimum | 3 elements, int64 | 263.6 | 93.6 | 2.82× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,633.4 | 579.1 | 2.82× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,037.5 | 366.7 | 2.83× faster |
| in-place power | 1,024 elements | 708.0 | 250.0 | 2.83× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,042.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 292.0 | 2.86× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,650.0 | 577.0 | 2.86× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 234.4 | 81.9 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| Arguments: bincount weights | 512 elements | 1,635.5 | 570.9 | 2.86× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 995.9 | 345.9 | 2.88× faster |
| Output reuse: copysign | 8 × 3, float64 | 408.4 | 141.7 | 2.88× faster |
| integer operator.equal | 3 elements, int64 | 278.8 | 96.6 | 2.89× faster |
| Array method: astype | 1,024 elements | 656.4 | 227.2 | 2.89× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 979.5 | 2.89× faster |
| sqrt | 3 elements | 234.6 | 81.1 | 2.89× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,241.7 | 429.2 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,292.0 | 792.0 | 2.89× faster |
| integer operator.power | 1,024 elements, int64 | 1,835.4 | 634.1 | 2.89× faster |
| integer operator.less equal | 3 elements, int64 | 280.4 | 96.7 | 2.90× faster |
| abs | 3 elements | 243.9 | 84.1 | 2.90× faster |
| bool | scalar 1,024 | 163.3 | 56.3 | 2.90× faster |
| operator.floordiv | 3 elements | 278.0 | 95.8 | 2.90× faster |
| integer operator.not equal | 3 elements, int64 | 280.1 | 96.5 | 2.90× faster |
| absolute | 3 elements | 243.0 | 83.7 | 2.90× faster |
| 3D vector absolute value | pre-existing rows | 242.9 | 83.6 | 2.91× faster |
| integer operator.less | 3 elements, int64 | 281.0 | 96.7 | 2.91× faster |
| bool | scalar 3 | 163.8 | 56.3 | 2.91× faster |
| integer operator.greater equal | 3 elements, int64 | 281.4 | 96.7 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 959.0 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 959.0 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 959.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.5 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,520.5 | 1,208.5 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,000.0 | 2.92× faster |
| negative | 3 elements | 242.8 | 83.1 | 2.92× faster |
| integer operator.greater | 3 elements, int64 | 281.4 | 96.1 | 2.93× faster |
| stack | 1,024 elements | 1,595.7 | 544.9 | 2.93× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,416.7 | 483.3 | 2.93× faster |
| broadcast arrays | 1,024 elements | 764.4 | 260.6 | 2.93× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 917.0 | 312.5 | 2.93× faster |
| around.decimals | 3 elements | 1,458.8 | 497.1 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,270.5 | 4,521.0 | 2.94× faster |
| integer operator.remainder | 3 elements, int64 | 274.9 | 93.6 | 2.94× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,487.5 | 506.2 | 2.94× faster |
| broadcast arrays | 3 elements | 765.8 | 260.4 | 2.94× faster |
| Output reuse: greater | 8 × 3, float64 | 416.7 | 141.6 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,209.0 | 750.0 | 2.95× faster |
| 2D vector absolute value | pre-existing rows | 244.1 | 82.8 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,895.5 | 4,354.5 | 2.96× faster |
| 2D vector unary plus | pre-existing rows | 249.7 | 84.3 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,270.5 | 4,479.5 | 2.96× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,583.0 | 1,209.0 | 2.96× faster |
| Output reuse: stack | 8 × 3, float64 | 1,520.8 | 512.5 | 2.97× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,848.3 | 6,687.6 | 2.97× faster |
| 3D vector unary plus | pre-existing rows | 251.1 | 84.6 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,875.0 | 4,333.0 | 2.97× faster |
| Output reuse: equal | 8 × 3, float64 | 420.8 | 141.6 | 2.97× faster |
| fliplr | 3 elements | 229.2 | 77.1 | 2.97× faster |
| matmul | 1,024 elements | 662.7 | 222.4 | 2.98× faster |
| round.decimals | 3 elements | 1,464.6 | 491.5 | 2.98× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.9 | 250.0 | 2.98× faster |
| operator.right shift | 3 elements | 278.5 | 93.2 | 2.99× faster |
| distance | 1,024 elements | 1,324.5 | 443.1 | 2.99× faster |
| fliplr | 1,024 elements | 229.4 | 76.7 | 2.99× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| Arguments: index range | 8 × 3, float64 | 1,275.0 | 425.0 | 3.00× faster |
| dot | 1,024 elements | 508.9 | 169.6 | 3.00× faster |
| take | 1,024 elements | 2,897.3 | 965.4 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 270.5 | 3.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,456.3 | 17,120.8 | 3.01× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.0 | 3.01× faster |
| integer operator.positive | 3 elements, int64 | 254.1 | 84.5 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| array | 1,024 elements | 20,044.8 | 6,652.3 | 3.01× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,820.8 | 602.1 | 3.02× faster |
| random.rand | 3 elements | 348.3 | 115.0 | 3.03× faster |
| operator.xor | 3 elements | 282.4 | 93.2 | 3.03× faster |
| Output reuse: not equal | 8 × 3, float64 | 416.7 | 137.5 | 3.03× faster |
| integer operator.bitwise and | 3 elements, int64 | 279.6 | 92.2 | 3.03× faster |
| linalg.det | 32 × 32 | 4,834.6 | 1,592.8 | 3.04× faster |
| integer operator.add | 3 elements, int64 | 280.5 | 92.4 | 3.04× faster |
| integer operator.bitwise or | 3 elements, int64 | 279.9 | 92.2 | 3.04× faster |
| Arguments: searchsorted right | 512 elements | 670.8 | 220.9 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,167.0 | 3.04× faster |
| integer operator.subtract | 3 elements, int64 | 279.1 | 91.7 | 3.04× faster |
| Output reuse: less equal | 8 × 3, float64 | 418.8 | 137.5 | 3.05× faster |
| Output reuse: greater equal | 8 × 3, float64 | 418.8 | 137.5 | 3.05× faster |
| Array protocol: iter | 1,024 int64 elements | 20,137.3 | 6,605.8 | 3.05× faster |
| determinant | 32 × 32 | 4,856.0 | 1,592.6 | 3.05× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,741.6 | 1,554.2 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,050.0 | 3,945.8 | 3.05× faster |
| reshape | 3 elements | 420.2 | 137.5 | 3.06× faster |
| operator.left shift | 3 elements | 281.4 | 92.0 | 3.06× faster |
| integer operator.multiply | 3 elements, int64 | 283.3 | 92.6 | 3.06× faster |
| Output reuse: less | 8 × 3, float64 | 420.8 | 137.5 | 3.06× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.0 | 3,250.0 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,959.0 | 3,250.0 | 3.06× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 270.5 | 3.08× faster |
| integer operator.negative | 3 elements, int64 | 252.4 | 81.9 | 3.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 1,000.0 | 3.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,084.0 | 1,000.0 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,645.5 | 3,125.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| Array method: max | 3 elements | 379.6 | 122.9 | 3.09× faster |
| sort | 3 elements, non-monotonic | 516.7 | 167.1 | 3.09× faster |
| integer operator.invert | 3 elements, int64 | 254.7 | 82.3 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 833.0 | 3.10× faster |
| integer operator.absolute | 3 elements, int64 | 250.2 | 80.5 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,334.0 | 750.0 | 3.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 334.0 | 3.12× faster |
| array equiv | 3 elements | 941.9 | 301.3 | 3.13× faster |
| Arguments: reshape copy | 8 × 3, float64 | 704.2 | 225.0 | 3.13× faster |
| Array method: prod | 3 elements | 445.6 | 141.9 | 3.14× faster |
| variable-count repeat | 8 elements, float64, reversed | 917.0 | 292.0 | 3.14× faster |
| variable-count repeat | 8 elements, int64, reversed | 917.0 | 292.0 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 292.0 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.0 | 1,167.0 | 3.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.5 | 979.5 | 3.15× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,187.5 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| Array method: min | 3 elements | 380.3 | 120.1 | 3.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 964.6 | 304.2 | 3.17× faster |
| diag | 3 elements | 669.8 | 211.2 | 3.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,312.5 | 1,042.0 | 3.18× faster |
| inner | 1,024 elements | 611.5 | 192.3 | 3.18× faster |
| greater equal | 1,024 elements | 672.3 | 211.4 | 3.18× faster |
| Arguments: unique equal nan | 512 elements | 7,518.7 | 2,362.5 | 3.18× faster |
| greater | 1,024 elements | 672.0 | 211.1 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,458.5 | 458.0 | 3.18× faster |
| less equal | 1,024 elements | 674.7 | 211.5 | 3.19× faster |
| less | 1,024 elements | 673.8 | 211.2 | 3.19× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,181.2 | 683.3 | 3.19× faster |
| in-place left shift | 1,024 elements | 666.5 | 208.5 | 3.20× faster |
| not equal | 1,024 elements | 676.5 | 211.6 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 208.5 | 3.20× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,133.3 | 354.2 | 3.20× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,314.6 | 1,973.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 833.0 | 3.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,268.7 | 708.4 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise or | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| equal | 1,024 elements | 677.5 | 211.1 | 3.21× faster |
| eye | 32 × 32 | 989.6 | 308.3 | 3.21× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,220.8 | 691.7 | 3.21× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 991.7 | 308.4 | 3.22× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 479.5 | 3.22× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 583.0 | 3.22× faster |
| hstack | 1,024 elements | 1,166.0 | 362.3 | 3.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 993.8 | 308.4 | 3.22× faster |
| positive | 1,024 elements | 641.5 | 198.7 | 3.23× faster |
| flatnonzero | 3 elements | 584.0 | 180.8 | 3.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,375.0 | 1,042.0 | 3.24× faster |
| frombuffer.offset | 1,024 elements | 324.6 | 99.8 | 3.25× faster |
| Arguments: ones like shape | 512 × 3, float64 | 991.7 | 304.2 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| Output reuse: clip | 8 × 3, float64 | 1,225.0 | 375.0 | 3.27× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,656.2 | 810.5 | 3.28× faster |
| frombuffer.offset | 3 elements | 324.6 | 99.0 | 3.28× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 292.0 | 3.28× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 1,041.0 | 3.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 1,041.0 | 3.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 1,041.0 | 3.28× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 583.0 | 3.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,172.9 | 1,573.0 | 3.29× faster |
| cumprod | 1,024 elements | 4,500.4 | 1,365.5 | 3.30× faster |
| moveaxis | 1 × 3 | 1,563.8 | 474.2 | 3.30× faster |
| moveaxis | 16 × 64 | 1,567.1 | 475.2 | 3.30× faster |
| 3D vector negation | pre-existing rows | 251.4 | 76.2 | 3.30× faster |
| squared length | 1,024 elements | 530.2 | 160.2 | 3.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,521.0 | 459.0 | 3.31× faster |
| 2D vector negation | pre-existing rows | 251.3 | 75.7 | 3.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,041.5 | 3.32× faster |
| variable-count repeat | 8 elements, int64, contiguous | 833.0 | 250.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,667.0 | 500.0 | 3.33× faster |
| int64 | scalar 1,024 | 187.9 | 56.3 | 3.34× faster |
| all | 1,024 elements | 1,451.3 | 434.4 | 3.34× faster |
| nonzero | 1,024 elements | 2,395.8 | 714.0 | 3.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,042.0 | 3.36× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,204.1 | 358.3 | 3.36× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,041.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 458.0 | 3.37× faster |
| Array protocol: repr | 1,024 int64 elements | 14,364.4 | 4,265.0 | 3.37× faster |
| array equal | 3 elements | 782.5 | 232.1 | 3.37× faster |
| full | 1,024 elements | 624.8 | 184.6 | 3.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,020.5 | 3.39× faster |
| int64 | scalar 3 | 189.8 | 56.0 | 3.39× faster |
| Array protocol: iter | 3 int64 elements | 427.9 | 126.2 | 3.39× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,229.2 | 1,541.7 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 958.0 | 3.39× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,725.0 | 1,391.7 | 3.40× faster |
| operator.matmul | 1,024 elements | 668.3 | 196.7 | 3.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,625.0 | 1,062.5 | 3.41× faster |
| array equiv | 1,024 elements | 1,409.4 | 412.9 | 3.41× faster |
| intp | scalar 1,024 | 188.3 | 55.0 | 3.42× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,141.7 | 333.4 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| Output reuse: not equal | 512 × 3, float64 | 970.9 | 283.3 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,291.0 | 959.0 | 3.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 1,000.0 | 3.44× faster |
| diff | 3 elements | 1,116.7 | 324.8 | 3.44× faster |
| flatnonzero | 1,024 elements | 2,637.3 | 766.2 | 3.44× faster |
| rollaxis | 16 × 64 | 394.2 | 114.4 | 3.45× faster |
| ix  | 1,024 elements | 1,304.3 | 377.6 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 458.0 | 3.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,875.0 | 542.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| rollaxis | 1 × 3 | 395.6 | 114.2 | 3.46× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,266.6 | 654.2 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 541.0 | 3.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 541.0 | 3.47× faster |
| Array method: any | 3 elements | 729.0 | 210.0 | 3.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 1,000.0 | 3.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,250.0 | 1,792.0 | 3.49× faster |
| intp | scalar 3 | 191.3 | 54.8 | 3.49× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 583.0 | 167.0 | 3.49× faster |
| logical or | 1,024 elements | 1,067.3 | 305.2 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,354.5 | 959.0 | 3.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| Arguments: index tuple | 8 × 3, float64 | 962.5 | 275.0 | 3.50× faster |
| eye | 2 × 2 | 675.0 | 192.3 | 3.51× faster |
| trace | 32 × 32 | 701.3 | 199.6 | 3.51× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,375.0 | 959.0 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,167.0 | 1,750.0 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,875.0 | 1,666.5 | 3.53× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,545.9 | 437.5 | 3.53× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.5 | 541.5 | 3.54× faster |
| meshgrid | two 32-element vectors | 6,470.8 | 1,817.3 | 3.56× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,417.0 | 959.0 | 3.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,458.0 | 1,250.0 | 3.57× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,084.0 | 584.0 | 3.57× faster |
| ix  | 3 elements | 1,292.2 | 362.1 | 3.57× faster |
| Output reuse: argmin | 8 × 3, float64 | 625.0 | 175.0 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,084.0 | 583.0 | 3.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,937.5 | 542.0 | 3.57× faster |
| Arguments: index tuple | 512 × 3, float64 | 958.3 | 266.6 | 3.59× faster |
| Output reuse: argmax | 8 × 3, float64 | 629.1 | 175.0 | 3.59× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,004.1 | 279.2 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,771.0 | 1,604.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,104.5 | 1,417.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 416.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 542.0 | 3.61× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,889.5 | 6,608.3 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,125.0 | 1,417.0 | 3.62× faster |
| array equal | 1,024 elements | 1,243.3 | 343.7 | 3.62× faster |
| full like | 1,024 elements | 731.7 | 201.9 | 3.62× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,743.7 | 1,308.3 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,208.0 | 1,709.0 | 3.63× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,975.0 | 6,595.8 | 3.63× faster |
| where | 1,024 elements | 1,060.0 | 291.4 | 3.64× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,187.5 | 1,975.0 | 3.64× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,187.5 | 1,970.9 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,083.5 | 1,667.0 | 3.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,208.5 | 604.5 | 3.65× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,858.4 | 508.3 | 3.66× faster |
| Arguments: astype dtype | 512 × 3, float64 | 883.4 | 241.6 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.5 | 500.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,812.5 | 1,583.5 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,125.0 | 1,667.0 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,833.5 | 1,042.0 | 3.68× faster |
| divmod | 3 elements | 620.2 | 168.4 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,654.2 | 1,804.1 | 3.69× faster |
| trace | 1 × 3 | 684.0 | 185.4 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 542.0 | 3.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,541.5 | 959.0 | 3.69× faster |
| Output reuse: equal | 512 × 3, float64 | 970.9 | 262.5 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,708.5 | 1,542.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 416.0 | 3.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 1,000.0 | 3.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,439.6 | 6,585.4 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,750.0 | 3.71× faster |
| Output reuse: greater equal | 512 × 3, float64 | 975.0 | 262.5 | 3.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 750.0 | 3.72× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,516.7 | 6,562.5 | 3.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.0 | 1,000.0 | 3.75× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,720.9 | 458.4 | 3.75× faster |
| Output reuse: less | 512 × 3, float64 | 975.0 | 258.4 | 3.77× faster |
| Output reuse: less equal | 512 × 3, float64 | 975.0 | 258.4 | 3.77× faster |
| Output reuse: greater | 512 × 3, float64 | 975.0 | 258.4 | 3.77× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,106.2 | 1,879.2 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,833.0 | 1,542.0 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,520.5 | 1,459.0 | 3.78× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,895.5 | 500.0 | 3.79× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,097.9 | 6,618.8 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,875.0 | 1,542.0 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,875.0 | 1,541.0 | 3.81× faster |
| take | 3 elements | 599.8 | 157.1 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 458.0 | 3.82× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,295.8 | 6,600.0 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,916.0 | 1,542.0 | 3.84× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,616.7 | 420.8 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,458.5 | 1,416.5 | 3.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,020.5 | 1,041.0 | 3.86× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,770.5 | 458.0 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,604.5 | 1,708.0 | 3.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,470.8 | 6,583.4 | 3.87× faster |
| identity | 32 × 32 | 1,248.5 | 322.1 | 3.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.5 | 1,042.0 | 3.88× faster |
| Output reuse: prod | 512 × 3, float64 | 3,847.9 | 991.7 | 3.88× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,491.6 | 1,412.5 | 3.89× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,595.9 | 6,579.2 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,520.5 | 1,417.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 812.5 | 208.0 | 3.91× faster |
| stack | 3 elements | 1,240.3 | 317.5 | 3.91× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,531.3 | 1,412.5 | 3.92× faster |
| isneginf | 1,024 elements | 1,149.6 | 293.5 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,541.5 | 1,667.0 | 3.92× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,277.1 | 833.3 | 3.93× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,279.1 | 833.4 | 3.93× faster |
| expand dims | 3 elements | 919.0 | 233.5 | 3.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,583.0 | 1,667.0 | 3.95× faster |
| expand dims | 1,024 elements | 921.7 | 233.1 | 3.95× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 1,020.5 | 3.96× faster |
| ravel multi index | 3 elements | 598.8 | 151.0 | 3.97× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,833.4 | 712.5 | 3.98× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 833.0 | 209.0 | 3.99× faster |
| Arguments: searchsorted right | 8 elements | 656.2 | 164.5 | 3.99× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,167.0 | 1,541.5 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 333.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 333.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 833.0 | 208.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,187.5 | 1,542.0 | 4.01× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,771.0 | 1,437.5 | 4.01× faster |
| ones | 1,024 elements | 725.1 | 180.5 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,854.0 | 959.0 | 4.02× faster |
| round | 1,024 elements | 800.6 | 199.1 | 4.02× faster |
| around | 1,024 elements | 802.5 | 199.4 | 4.02× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 517.6 | 127.9 | 4.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,770.5 | 1,417.0 | 4.07× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 531.2 | 130.4 | 4.07× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 459.0 | 112.5 | 4.08× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,702.1 | 416.6 | 4.09× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 538.1 | 131.2 | 4.10× faster |
| 2D vector addition | indexed row, tuple as left operand | 541.4 | 131.8 | 4.11× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,150.0 | 279.2 | 4.12× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,716.7 | 416.7 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,208.0 | 1,500.0 | 4.14× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 687.5 | 166.0 | 4.14× faster |
| broadcast shapes | 1,024 elements | 778.3 | 186.9 | 4.16× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,396.0 | 333.0 | 4.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,312.5 | 1,500.0 | 4.21× faster |
| Arguments: take clip | 512 × 3, float64 | 4,479.1 | 1,062.5 | 4.22× faster |
| argmax | 1,024 elements | 1,298.5 | 307.7 | 4.22× faster |
| broadcast shapes | 3 elements | 790.2 | 187.1 | 4.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 708.0 | 167.0 | 4.24× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 542.8 | 127.9 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| Array method: mean | 1,024 elements | 1,378.5 | 324.6 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 333.5 | 4.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,500.0 | 1,292.0 | 4.26× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 312.5 | 4.27× faster |
| Output reuse: take | 512 × 3, float64 | 3,916.6 | 916.7 | 4.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,229.5 | 1,458.0 | 4.27× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 539.7 | 126.3 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,584.0 | 604.5 | 4.27× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,102.0 | 491.7 | 4.27× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 554.4 | 129.6 | 4.28× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,141.7 | 266.7 | 4.28× faster |
| cumsum | 1,024 elements | 4,481.9 | 1,044.8 | 4.29× faster |
| 2D vector addition | indexed row, tuple as right operand | 540.1 | 125.9 | 4.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,164.6 | 504.2 | 4.29× faster |
| ptp | 1,024 elements | 1,509.6 | 351.5 | 4.29× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 537.0 | 125.0 | 4.30× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 417.0 | 4.30× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 559.7 | 130.2 | 4.30× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 937.5 | 4.31× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 800.0 | 185.4 | 4.31× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| interp.unordered | 3 elements | 496.5 | 115.0 | 4.32× faster |
| broadcast to | 1,024 elements | 1,389.4 | 321.5 | 4.32× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 775.0 | 179.2 | 4.32× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,414.6 | 327.0 | 4.33× faster |
| broadcast to | 3 elements | 1,392.1 | 321.7 | 4.33× faster |
| 3D vector addition | indexed row, tuple as left operand | 561.3 | 129.7 | 4.33× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,154.2 | 266.7 | 4.33× faster |
| in-place bitwise and | 3 elements | 541.0 | 125.0 | 4.33× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 556.3 | 128.5 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,354.0 | 312.5 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 125.0 | 4.34× faster |
| identity | 2 × 2 | 918.5 | 211.7 | 4.34× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,066.7 | 475.0 | 4.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,354.0 | 1,000.0 | 4.35× faster |
| integer divide | 3 elements, int64 | 555.1 | 127.3 | 4.36× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 334.0 | 4.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,458.5 | 1,250.0 | 4.37× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 602.0 | 137.5 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| Arguments: full like shape | 8 × 3, float64 | 839.6 | 191.6 | 4.38× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 527.9 | 120.4 | 4.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,562.5 | 583.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,562.5 | 583.0 | 4.40× faster |
| Array method: sum | 3 elements | 388.2 | 88.3 | 4.40× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 564.9 | 128.0 | 4.41× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,195.9 | 950.0 | 4.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,417.0 | 1,000.0 | 4.42× faster |
| Arguments: ones like shape | 8 × 3, float64 | 829.2 | 187.5 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,583.0 | 584.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 3D vector addition | indexed row, tuple as right operand | 561.7 | 126.9 | 4.43× faster |
| interp | 3 elements | 499.4 | 112.7 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,583.5 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.5 | 583.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 291.5 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,604.5 | 584.0 | 4.46× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,127.0 | 475.0 | 4.48× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,479.5 | 1,000.0 | 4.48× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| integer true divide | 3 elements, int64 | 570.6 | 126.9 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 750.0 | 166.5 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,312.5 | 291.0 | 4.51× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,312.5 | 291.0 | 4.51× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 551.4 | 122.0 | 4.52× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,983.3 | 1,100.0 | 4.53× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 1,041.0 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,667.0 | 1,020.5 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,666.5 | 583.0 | 4.57× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,562.5 | 341.6 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,334.0 | 291.0 | 4.58× faster |
| meshgrid | two 3-element vectors | 5,897.1 | 1,281.9 | 4.60× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,370.8 | 295.8 | 4.63× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,354.5 | 292.0 | 4.64× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,354.5 | 291.0 | 4.65× faster |
| indices | 32 × 32 | 2,078.1 | 445.6 | 4.66× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 583.0 | 125.0 | 4.66× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 583.0 | 125.0 | 4.66× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,804.2 | 1,458.3 | 4.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 750.0 | 4.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,541.5 | 542.0 | 4.69× faster |
| integer operator.true divide | 3 elements, int64 | 563.1 | 120.0 | 4.69× faster |
| ones like | 1,024 elements | 856.9 | 182.5 | 4.70× faster |
| full | 3 elements | 471.2 | 100.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.5 | 4.72× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,167.0 | 458.0 | 4.73× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,583.3 | 545.8 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 312.5 | 4.73× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,133.4 | 450.0 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 792.0 | 167.0 | 4.74× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 453.1 | 95.4 | 4.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,258.4 | 475.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.5 | 333.0 | 4.76× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.5 | 333.0 | 4.76× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.0 | 166.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| where | 3 elements | 534.3 | 112.1 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,584.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,584.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,584.0 | 542.0 | 4.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 917.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,584.0 | 541.5 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,583.0 | 541.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 541.0 | 4.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,395.5 | 917.0 | 4.79× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,396.0 | 291.0 | 4.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,741.7 | 6,810.4 | 4.81× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,604.5 | 333.0 | 4.82× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,462.5 | 1,133.3 | 4.82× faster |
| full like | 3 elements | 578.3 | 119.8 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| zeros like: dtype=float | 512 elements | 829.2 | 170.9 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 583.0 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.5 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| matmul | 3 elements | 523.2 | 107.4 | 4.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 709.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,541.5 | 520.5 | 4.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,854.0 | 583.5 | 4.89× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 476.7 | 97.1 | 4.91× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,458.0 | 500.0 | 4.92× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,350.0 | 681.3 | 4.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 584.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 584.0 | 4.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.0 | 604.5 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.5 | 541.0 | 4.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 312.5 | 4.93× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,868.7 | 983.3 | 4.95× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,891.7 | 583.3 | 4.96× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,891.7 | 583.3 | 4.96× faster |
| 2D vector subtraction | existing row, tuple as left operand | 462.2 | 93.1 | 4.96× faster |
| zeros like | 1,024 elements | 814.2 | 164.0 | 4.96× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 467.5 | 93.8 | 4.98× faster |
| 2D vector addition | existing row, tuple as left operand | 468.5 | 94.0 | 4.98× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,664.6 | 333.3 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,459.0 | 292.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,562.5 | 312.5 | 5.00× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,270.9 | 454.1 | 5.00× faster |
| repeat | 3 elements | 565.6 | 113.1 | 5.00× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,856.3 | 570.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 291.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| sum | 1,024 elements | 1,055.6 | 210.3 | 5.02× faster |
| vecdot | 3 elements | 469.6 | 93.5 | 5.02× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,625.0 | 520.5 | 5.04× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,635.4 | 5,860.4 | 5.06× faster |
| 2D vector subtraction | existing row, tuple as right operand | 462.4 | 91.3 | 5.06× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| std | 1,024 elements | 5,505.0 | 1,083.1 | 5.08× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 417.0 | 5.10× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 465.6 | 91.2 | 5.11× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,042.0 | 1,958.5 | 5.13× faster |
| 3D vector subtraction | existing row, tuple as left operand | 486.6 | 94.8 | 5.13× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,500.0 | 292.0 | 5.14× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 455.7 | 88.7 | 5.14× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 492.1 | 95.7 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 3D vector addition | existing row, tuple as left operand | 491.9 | 95.4 | 5.16× faster |
| 2D vector addition | existing row, tuple as right operand | 466.7 | 90.5 | 5.16× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,764.6 | 341.7 | 5.16× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,937.5 | 375.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 250.0 | 5.17× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,125.0 | 1,958.0 | 5.17× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 479.4 | 92.5 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,375.0 | 458.0 | 5.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 488.6 | 94.0 | 5.20× faster |
| zeros like: dtype=int | 512 elements | 866.6 | 166.7 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.5 | 584.0 | 5.21× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 416.0 | 5.21× faster |
| 3D vector subtraction | existing row, tuple as right operand | 485.1 | 93.1 | 5.21× faster |
| rad2deg | 1,024 elements | 1,281.7 | 245.7 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 375.0 | 5.22× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,293.7 | 5,800.0 | 5.22× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.0 | 270.5 | 5.23× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,312.5 | 250.0 | 5.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 333.0 | 5.26× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 333.0 | 5.26× faster |
| amax | 1,024 elements | 927.2 | 176.1 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,417.0 | 459.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,416.5 | 458.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| degrees | 1,024 elements | 1,278.3 | 242.1 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| integer operator.matmul | 3 elements, int64 | 501.7 | 94.9 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.5 | 5.29× faster |
| Array method: any | 1,024 elements | 1,116.5 | 210.6 | 5.30× faster |
| 3D vector addition | existing row, tuple as right operand | 490.2 | 92.4 | 5.31× faster |
| 2D vector cross product | pre-existing rows | 304.3 | 57.2 | 5.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,437.5 | 458.0 | 5.32× faster |
| clip | 1,024 elements | 1,901.7 | 356.6 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 500.0 | 5.33× faster |
| amin | 1,024 elements | 928.8 | 174.1 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 125.0 | 5.34× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,562.5 | 292.0 | 5.35× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,902.1 | 541.7 | 5.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,687.5 | 500.0 | 5.38× faster |
| Output reuse: logical xor | 8 × 3, float64 | 945.8 | 175.0 | 5.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.0 | 500.0 | 5.42× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,620.8 | 1,037.5 | 5.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 437.5 | 5.43× faster |
| Output reuse: logical and | 8 × 3, float64 | 950.0 | 175.0 | 5.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.5 | 291.0 | 5.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,187.0 | 584.0 | 5.46× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,292.0 | 417.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,375.0 | 250.0 | 5.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 687.5 | 125.0 | 5.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 687.5 | 125.0 | 5.50× faster |
| interp.unordered | 1,024 elements | 51,929.8 | 9,425.8 | 5.51× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,456.2 | 445.8 | 5.51× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,547.9 | 279.2 | 5.54× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,895.5 | 520.5 | 5.56× faster |
| ravel multi index | 1,024 elements | 3,617.3 | 650.0 | 5.57× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,531.3 | 275.0 | 5.57× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,558.3 | 279.2 | 5.58× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 833.0 | 5.60× faster |
| Output reuse: radians | 512 × 3, float64 | 1,764.6 | 314.6 | 5.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,584.0 | 458.5 | 5.64× faster |
| zeros like: dtype=bool | 8 elements | 729.2 | 129.2 | 5.64× faster |
| Array method: all | 3 elements | 669.7 | 118.5 | 5.65× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,062.5 | 541.5 | 5.66× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 708.0 | 125.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,406.2 | 777.0 | 5.67× faster |
| zeros like: dtype=int | 8 elements | 733.3 | 129.2 | 5.68× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,209.0 | 917.0 | 5.68× faster |
| zeros like: dtype=float | 8 elements | 733.4 | 129.1 | 5.68× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 270.5 | 5.70× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,229.5 | 917.0 | 5.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.0 | 562.5 | 5.70× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 459.0 | 5.72× faster |
| zeros like: dtype=bool | 512 elements | 775.0 | 135.5 | 5.72× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 500.0 | 5.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 250.0 | 5.75× faster |
| Output reuse: amin | 512 × 3, float64 | 6,658.4 | 1,154.1 | 5.77× faster |
| linspace: dtype=float64 | 512 samples | 3,079.1 | 533.4 | 5.77× faster |
| radians | 1,024 elements | 1,280.4 | 221.7 | 5.78× faster |
| Array method: mean | 3 elements | 1,176.7 | 202.9 | 5.80× faster |
| deg2rad | 1,024 elements | 1,278.0 | 219.8 | 5.81× faster |
| fabs | 1,024 elements | 1,286.0 | 220.6 | 5.83× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,200.0 | 377.1 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 250.0 | 5.84× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,459.0 | 250.0 | 5.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,167.0 | 542.0 | 5.84× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,160.4 | 368.8 | 5.86× faster |
| Output reuse: logical or | 8 × 3, float64 | 952.1 | 162.5 | 5.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,417.0 | 583.0 | 5.86× faster |
| argwhere | 1,024 elements | 3,763.4 | 640.1 | 5.88× faster |
| tile | 1,024 elements | 1,892.1 | 321.5 | 5.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,416.5 | 750.0 | 5.89× faster |
| argmax | 3 elements | 607.3 | 103.1 | 5.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,458.0 | 417.0 | 5.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,458.0 | 417.0 | 5.89× faster |
| argmin | 3 elements | 608.5 | 102.9 | 5.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,958.5 | 500.0 | 5.92× faster |
| Output reuse: sum | 8 × 3, float64 | 1,185.5 | 200.0 | 5.93× faster |
| searchsorted | 3 elements | 569.2 | 96.0 | 5.93× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,547.9 | 429.2 | 5.94× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 583.5 | 6.00× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,410.4 | 400.0 | 6.03× faster |
| unique: return index | 512 elements | 13,731.2 | 2,268.7 | 6.05× faster |
| inner | 3 elements | 468.1 | 76.9 | 6.09× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.0 | 375.0 | 6.11× faster |
| operator.matmul | 3 elements | 519.6 | 84.6 | 6.14× faster |
| hstack | 3 elements | 835.5 | 135.1 | 6.18× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,379.1 | 543.8 | 6.21× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,333.0 | 375.0 | 6.22× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,116.7 | 179.2 | 6.23× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 966.6 | 154.2 | 6.27× faster |
| Output reuse: isneginf | 8 × 3, float64 | 837.5 | 133.4 | 6.28× faster |
| linspace: dtype=int64 | 512 samples | 3,825.0 | 608.3 | 6.29× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 279.1 | 6.33× faster |
| around | 3 elements | 621.3 | 98.1 | 6.33× faster |
| Output reuse: prod | 8 × 3, float64 | 1,164.6 | 183.3 | 6.35× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,916.0 | 458.0 | 6.37× faster |
| Output reuse: amax | 8 × 3, float64 | 1,235.4 | 193.8 | 6.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,187.5 | 500.0 | 6.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 209.0 | 6.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,854.5 | 916.0 | 6.39× faster |
| argsort | 3 elements, non-monotonic | 737.5 | 115.2 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 416.0 | 6.41× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,666.6 | 258.4 | 6.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 416.0 | 6.51× faster |
| isclose | 1,024 elements | 9,741.0 | 1,492.9 | 6.52× faster |
| mean | 1,024 elements | 1,587.7 | 242.5 | 6.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 416.0 | 6.61× faster |
| diagflat | 32 elements | 2,527.7 | 381.9 | 6.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,041.5 | 458.0 | 6.64× faster |
| 3D vector dot product | pre-existing rows | 369.2 | 55.0 | 6.71× faster |
| allclose | 1,024 elements | 10,674.2 | 1,587.7 | 6.72× faster |
| dot | 3 elements | 370.1 | 54.9 | 6.74× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| Output reuse: amin | 8 × 3, float64 | 1,233.3 | 181.3 | 6.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.5 | 416.5 | 6.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D vector dot product | pre-existing rows | 369.4 | 54.2 | 6.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,125.0 | 458.0 | 6.82× faster |
| Output reuse: all | 512 × 3, float64 | 4,508.3 | 658.4 | 6.85× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,146.0 | 458.0 | 6.87× faster |
| unique: return index | 8 elements | 2,691.7 | 391.7 | 6.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 417.0 | 6.89× faster |
| Arguments: unique options | 512 elements | 20,318.8 | 2,933.3 | 6.93× faster |
| ones like | 3 elements | 690.6 | 99.6 | 6.93× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,020.5 | 291.0 | 6.94× faster |
| Output reuse: all | 8 × 3, float64 | 1,187.5 | 170.9 | 6.95× faster |
| Output reuse: any | 8 × 3, float64 | 1,189.6 | 170.8 | 6.96× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 209.0 | 6.98× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.5 | 6.99× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 417.0 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,042.0 | 292.0 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,042.0 | 292.0 | 6.99× faster |
| ones | 3 elements | 561.8 | 80.2 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,462.5 | 350.0 | 7.04× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 458.0 | 7.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 375.0 | 7.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,270.5 | 458.0 | 7.14× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,441.7 | 341.7 | 7.15× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,687.5 | 792.0 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,291.5 | 458.0 | 7.19× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.5 | 7.19× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| 3D vector squared length | pre-existing rows | 387.7 | 53.6 | 7.23× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,818.7 | 1,770.8 | 7.24× faster |
| squared length | 3 elements | 389.6 | 53.6 | 7.27× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,834.0 | 1,625.0 | 7.28× faster |
| linspace: dtype=bool | 512 samples | 3,462.5 | 475.0 | 7.29× faster |
| round | 3 elements | 613.1 | 84.1 | 7.29× faster |
| argmin | 1,024 elements | 1,295.6 | 177.3 | 7.31× faster |
| linspace: dtype=int64 | 8 samples | 3,050.0 | 416.7 | 7.32× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 209.0 | 7.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,583.3 | 1,704.1 | 7.38× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 49,981.3 | 6,762.5 | 7.39× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,570.8 | 1,700.0 | 7.39× faster |
| 2D vector squared length | pre-existing rows | 392.6 | 53.0 | 7.41× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 208.0 | 7.41× faster |
| outer | 3 elements | 1,074.8 | 143.1 | 7.51× faster |
| isposinf | 1,024 elements | 1,470.8 | 192.9 | 7.62× faster |
| cumsum | 3 elements | 849.2 | 110.8 | 7.66× faster |
| ptp | 3 elements | 1,315.2 | 171.3 | 7.68× faster |
| Arguments: interp period | 8 elements | 5,518.8 | 708.3 | 7.79× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,245.8 | 2,720.8 | 7.81× faster |
| linspace: dtype=float64 | 8 samples | 2,668.7 | 341.7 | 7.81× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,558.3 | 197.9 | 7.87× faster |
| nansum | 1,024 elements, finite/NaN | 4,172.7 | 529.4 | 7.88× faster |
| vector norm: ord=1, axis=0 | 8 elements | 985.4 | 125.0 | 7.88× faster |
| Array protocol: contains | 1,024 int64 elements | 1,184.4 | 149.1 | 7.94× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| random.uniform | 3 elements | 1,097.5 | 136.9 | 8.02× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,652.1 | 204.2 | 8.09× faster |
| outer | 1,024 elements | 8,686.2 | 1,068.1 | 8.13× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,068.8 | 131.2 | 8.15× faster |
| isneginf | 3 elements | 786.0 | 95.6 | 8.22× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,679.2 | 204.2 | 8.22× faster |
| linspace: endpoint=False | 512 samples | 2,718.7 | 329.2 | 8.26× faster |
| indices | 2 × 2 | 1,481.7 | 179.0 | 8.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 375.0 | 8.33× faster |
| cross | 1,024 × 3 | 14,969.8 | 1,795.5 | 8.34× faster |
| squared distance | 3 elements | 641.4 | 76.8 | 8.35× faster |
| Output reuse: any | 512 × 3, float64 | 4,179.1 | 500.0 | 8.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,145.5 | 375.0 | 8.39× faster |
| 3D vector squared distance | pre-existing rows | 643.0 | 76.6 | 8.39× faster |
| linspace: retstep=True | 512 samples | 2,943.8 | 350.0 | 8.41× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,750.0 | 208.0 | 8.41× faster |
| diagflat | 3 elements | 2,224.2 | 264.0 | 8.42× faster |
| prod | 3 elements | 860.4 | 101.9 | 8.44× faster |
| zeros like | 3 elements | 654.8 | 77.4 | 8.46× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 167.0 | 8.49× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,245.8 | 145.9 | 8.54× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,833.5 | 1,375.0 | 8.61× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,150.0 | 133.3 | 8.63× faster |
| 2D vector squared distance | pre-existing rows | 641.5 | 74.0 | 8.67× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,123.0 | 129.2 | 8.69× faster |
| linspace: dtype=bool | 8 samples | 2,825.0 | 325.0 | 8.69× faster |
| any | 3 elements | 1,100.2 | 126.0 | 8.73× faster |
| cumprod | 3 elements | 822.7 | 94.1 | 8.74× faster |
| Arguments: index memoryview | 8 × 3, float64 | 975.0 | 108.3 | 9.00× faster |
| linspace: retstep=True | 8 samples | 2,516.7 | 279.1 | 9.02× faster |
| linspace: endpoint=False | 8 samples | 2,297.9 | 254.2 | 9.04× faster |
| interp.periodic | 3 elements | 5,229.6 | 562.9 | 9.29× faster |
| 3D vector distance | pre-existing rows | 975.8 | 104.4 | 9.35× faster |
| distance | 3 elements | 978.0 | 104.4 | 9.37× faster |
| amax | 3 elements | 827.2 | 88.0 | 9.40× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,225.0 | 129.1 | 9.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 250.0 | 9.50× faster |
| 2D vector distance | pre-existing rows | 973.5 | 101.7 | 9.57× faster |
| sum | 3 elements | 857.7 | 89.1 | 9.63× faster |
| linspace | 1,024 elements | 3,031.3 | 314.5 | 9.64× faster |
| amin | 3 elements | 835.0 | 85.2 | 9.80× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,250.0 | 225.0 | 10.00× faster |
| clip | 3 elements | 1,174.2 | 117.2 | 10.02× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,225.0 | 220.9 | 10.07× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,679.2 | 166.6 | 10.08× faster |
| roll | 1,024 elements | 3,509.0 | 347.3 | 10.10× faster |
| Output reuse: mean | 8 × 3, float64 | 2,106.3 | 204.1 | 10.32× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,829.2 | 175.0 | 10.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,125.0 | 583.0 | 10.51× faster |
| isposinf | 3 elements | 1,007.9 | 95.4 | 10.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,167.0 | 583.0 | 10.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,187.5 | 584.0 | 10.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,250.0 | 584.0 | 10.70× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,418.8 | 687.5 | 10.79× faster |
| linalg.norm | 3 elements | 676.7 | 62.0 | 10.91× faster |
| 3D vector length (norm) | pre-existing rows | 679.0 | 62.0 | 10.95× faster |
| random.randint | 3 elements | 2,249.4 | 202.9 | 11.09× faster |
| 2D vector length (norm) | pre-existing rows | 681.7 | 61.0 | 11.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 208.5 | 11.19× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,562.5 | 584.0 | 11.24× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,563.0 | 584.0 | 11.24× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,584.0 | 584.0 | 11.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,604.0 | 583.0 | 11.33× faster |
| mean | 3 elements | 1,392.3 | 120.8 | 11.53× faster |
| nansum | 3 elements, finite/NaN | 2,131.2 | 180.4 | 11.81× faster |
| any | 1,024 elements | 1,495.8 | 125.4 | 11.93× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,312.5 | 1,250.0 | 12.25× faster |
| all | 3 elements | 1,066.9 | 84.4 | 12.64× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,529.2 | 120.8 | 12.66× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,854.0 | 458.0 | 12.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,875.0 | 458.0 | 12.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,937.5 | 458.0 | 12.96× faster |
| unique: return counts | 8 elements | 4,512.5 | 345.9 | 13.05× faster |
| determinant | 3 × 3 | 1,443.8 | 110.4 | 13.08× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,627.0 | 200.0 | 13.13× faster |
| linalg.det | 3 × 3 | 1,455.4 | 110.4 | 13.18× faster |
| Output reuse: var | 8 × 3, float64 | 5,152.1 | 389.5 | 13.23× faster |
| roll | 3 elements | 3,306.0 | 249.4 | 13.26× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,341.7 | 175.0 | 13.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,229.0 | 458.0 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,229.0 | 458.0 | 13.60× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,856.2 | 568.7 | 13.81× faster |
| argwhere | 3 elements | 1,272.9 | 91.3 | 13.94× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,833.0 | 417.0 | 13.99× faster |
| Output reuse: std | 8 × 3, float64 | 5,437.5 | 387.5 | 14.03× faster |
| tile | 3 elements | 1,621.2 | 115.2 | 14.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,291.0 | 375.0 | 14.11× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,916.7 | 133.3 | 14.38× faster |
| Arguments: unique equal nan | 8 elements | 4,420.8 | 306.3 | 14.43× faster |
| linspace | 3 elements | 2,323.3 | 160.4 | 14.48× faster |
| normalize | 3 elements | 1,109.9 | 76.5 | 14.51× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,487.6 | 1,875.0 | 14.66× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,722.9 | 1,883.3 | 14.72× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,188.0 | 417.0 | 14.84× faster |
| 3D vector normalization | pre-existing rows | 1,135.9 | 76.4 | 14.87× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,802.1 | 1,858.3 | 14.96× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,920.8 | 1,854.2 | 15.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,291.5 | 417.0 | 15.09× faster |
| 2D vector normalization | pre-existing rows | 1,132.4 | 74.8 | 15.14× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,083.0 | 333.0 | 15.26× faster |
| Arguments: unique options | 8 elements | 7,710.4 | 500.0 | 15.42× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,268.8 | 341.6 | 15.42× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,167.0 | 333.0 | 15.52× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,912.5 | 441.6 | 15.65× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,785.4 | 812.5 | 15.74× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,014.6 | 1,618.7 | 16.07× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,079.2 | 1,608.4 | 16.21× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,295.6 | 1,668.1 | 16.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,458.0 | 333.5 | 16.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,459.0 | 333.0 | 16.39× faster |
| nanmin | 3 elements, finite/NaN | 1,528.3 | 92.7 | 16.49× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,542.0 | 334.0 | 16.59× faster |
| nanmax | 3 elements, finite/NaN | 1,532.1 | 91.9 | 16.67× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,627.1 | 1,595.8 | 16.69× faster |
| Arguments: var correction | 8 × 3, float64 | 5,218.8 | 312.5 | 16.70× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,775.0 | 1,587.5 | 16.87× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,133.3 | 300.0 | 17.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,729.5 | 333.0 | 17.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 334.0 | 17.22× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,608.4 | 318.7 | 17.60× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,958.5 | 333.0 | 17.89× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,464.6 | 300.0 | 18.22× faster |
| Arguments: std correction | 8 × 3, float64 | 5,510.4 | 300.0 | 18.37× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,741.7 | 704.1 | 19.52× faster |
| Array protocol: contains | 3 int64 elements | 1,000.3 | 50.5 | 19.81× faster |
| unique | 3 elements | 3,875.0 | 181.3 | 21.37× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,097.9 | 608.3 | 26.46× faster |
| std | 3 elements | 4,731.5 | 169.2 | 27.96× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,213.7 | 1,303.7 | 28.54× faster |
| unique: axis=0, return index | 8 × 2 | 13,000.0 | 437.5 | 29.71× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,343.7 | 608.3 | 30.16× faster |
| unique: axis=0, return counts | 8 × 2 | 14,866.7 | 441.7 | 33.66× faster |
| isclose | 3 elements | 7,415.2 | 220.2 | 33.67× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 194,185.4 | 5,404.1 | 35.93× faster |
| unique: axis=0, return counts | 512 × 2 | 145,606.2 | 3,945.9 | 36.90× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 160,718.7 | 4,000.0 | 40.18× faster |
| unique: axis=0, return index | 512 × 2 | 153,281.2 | 3,410.4 | 44.95× faster |
| allclose | 3 elements | 8,292.7 | 123.5 | 67.15× faster |
| cross | 3 elements | 9,532.3 | 80.6 | 118.27× faster |
| 3D vector cross product | pre-existing rows | 9,644.6 | 80.9 | 119.22× faster |
| Array protocol: repr | 3 int64 elements | 10,134.8 | 81.8 | 123.90× faster |
| coplanar | 4 points | 11,726.0 | 49.4 | 237.37× faster |
| coplanar | 1,024 points | 696,522.3 | 1,081.9 | 643.80× faster |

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

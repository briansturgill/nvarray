# nvarray full benchmark (arm64, darwin)

**2026-12-15 17:48 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1920/1997**
Median nvarray vs NumPy: **2.75× faster** · Average nvarray vs NumPy: **4.37× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 8,208.0 | 19,916.5 | 2.43× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 8,458.0 | 20,000.0 | 2.36× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,970.8 | 9,100.0 | 2.29× slower |
| exp **NumPy wins** | 1,024 elements | 2,750.8 | 6,272.5 | 2.28× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, contiguous | 2,625.0 | 5,250.0 | 2.00× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,475.2 | 14,729.4 | 1.74× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 833.0 | 1.67× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 3,208.0 | 5,250.0 | 1.64× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, reversed | 3,250.0 | 5,250.0 | 1.62× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,777.1 | 5,872.9 | 1.55× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,417.0 | 11,416.5 | 1.54× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,667.0 | 11,375.0 | 1.48× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,542.0 | 11,125.0 | 1.48× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,792.0 | 11,062.5 | 1.42× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.2 | 416.6 | 1.37× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 3,772.9 | 5,112.5 | 1.36× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 3,775.0 | 4,995.8 | 1.32× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 4,710.4 | 6,064.5 | 1.29× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,375.0 | 11,917.0 | 1.27× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,625.0 | 12,125.0 | 1.26× slower |
| log **NumPy wins** | 1,024 elements | 3,246.5 | 4,070.8 | 1.25× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,125.0 | 11,333.0 | 1.24× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,416.5 | 11,500.0 | 1.22× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,375.0 | 11,333.0 | 1.21× slower |
| sin **NumPy wins** | 1,024 elements | 2,774.2 | 3,329.1 | 1.20× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 4,752.1 | 5,687.5 | 1.20× slower |
| cos **NumPy wins** | 1,024 elements | 2,852.4 | 3,407.6 | 1.19× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,625.0 | 11,417.0 | 1.19× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,125.0 | 11,958.5 | 1.18× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, reversed | 708.0 | 833.0 | 1.18× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 5,200.0 | 6,062.5 | 1.17× slower |
| log2 **NumPy wins** | 1,024 elements | 3,302.3 | 3,846.5 | 1.16× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,333.0 | 11,958.0 | 1.16× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,333.5 | 11,917.0 | 1.15× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,121.9 | 5,906.7 | 1.15× slower |
| log10 **NumPy wins** | 1,024 elements | 3,577.5 | 4,077.1 | 1.14× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 4,533.3 | 5,116.7 | 1.13× slower |
| expm1 **NumPy wins** | 1,024 elements | 3,231.5 | 3,599.6 | 1.11× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 4,708.4 | 5,195.8 | 1.10× slower |
| Output reuse: arcsinh **NumPy wins** | 8 × 3, float64 | 416.7 | 458.3 | 1.10× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 316.7 | 345.9 | 1.09× slower |
| 2D sin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 458.0 | 500.0 | 1.09× slower |
| 2D cos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 459.0 | 500.0 | 1.09× slower |
| 2D tan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 541.0 | 1.08× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.0 | 584.0 | 1.08× slower |
| 2D sinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.0 | 583.0 | 1.08× slower |
| 2D log2 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.0 | 583.0 | 1.08× slower |
| Output reuse: log10 **NumPy wins** | 8 × 3, float64 | 320.9 | 345.8 | 1.08× slower |
| 2D log10 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 542.0 | 583.0 | 1.08× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 22,083.0 | 23,209.0 | 1.05× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, transposed-strided | 2,625.0 | 2,750.0 | 1.05× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,106.2 | 8,487.5 | 1.05× slower |
| sinh **NumPy wins** | 1,024 elements | 3,494.6 | 3,658.1 | 1.05× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 22,250.0 | 23,250.0 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 917.0 | 958.0 | 1.04× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,292.0 | 12,833.0 | 1.04× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,833.0 | 12,312.5 | 1.04× slower |
| Output reuse: log2 **NumPy wins** | 8 × 3, float64 | 316.6 | 329.2 | 1.04× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 329.2 | 341.7 | 1.04× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 10,683.4 | 11,058.4 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 60.4 | 62.3 | 1.03× slower |
| Output reuse: expm1 **NumPy wins** | 8 × 3, float64 | 316.7 | 325.0 | 1.03× slower |
| Output reuse: sinh **NumPy wins** | 8 × 3, float64 | 320.9 | 329.2 | 1.03× slower |
| arcsinh **NumPy wins** | 1,024 elements | 7,265.0 | 7,403.3 | 1.02× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,084.0 | 12,292.0 | 1.02× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 2,667.0 | 2,708.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 60.0 | 60.8 | 1.01× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 1,729.5 | 1,750.0 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,675.6 | 7,754.2 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,675.9 | 7,754.0 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 59.8 | 60.4 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 61.5 | 62.1 | 1.01× slower |
| sin out **NumPy wins** | 512 elements | 1,775.0 | 1,791.7 | 1.01× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,708.0 | 12,812.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 38.0 | 38.1 | 1.00× slower |
| 2D expm1 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.0 | 542.0 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 38.1 | 38.1 | same speed |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 583.0 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,020.8 | 9,966.6 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,491.7 | 5,441.7 | 1.01× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.9 | 341.7 | 1.01× faster |
| Array protocol: reversed | 3 int64 elements | 202.0 | 199.2 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,108.3 | 11,870.9 | 1.02× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,820.9 | 5,612.5 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 9,458.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 12,812.5 | 1.04× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,709.0 | 8,333.0 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 9,209.0 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,667.0 | 8,292.0 | 1.05× faster |
| tan | 1,024 elements | 3,564.2 | 3,408.4 | 1.05× faster |
| arctan | 1,024 elements | 3,981.3 | 3,776.5 | 1.05× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 5,870.8 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 215.0 | 202.1 | 1.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 12,750.0 | 1.07× faster |
| arccos | 1,024 elements | 4,176.0 | 3,912.1 | 1.07× faster |
| Output reuse: minimum | 512 × 3, float64 | 972.9 | 904.2 | 1.08× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 542.0 | 1.08× faster |
| Output reuse: maximum | 512 × 3, float64 | 975.0 | 904.2 | 1.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,827.1 | 7,241.7 | 1.08× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,304.1 | 3,037.5 | 1.09× faster |
| Output reuse: arcsin | 8 × 3, float64 | 358.3 | 329.2 | 1.09× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,468.8 | 3,183.3 | 1.09× faster |
| Array method: tolist | 3 elements | 110.6 | 101.4 | 1.09× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,584.0 | 1.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 645.5 | 584.0 | 1.11× faster |
| Array method: tolist | 1,024 elements | 12,094.6 | 10,928.3 | 1.11× faster |
| divmod | 1,024 elements | 5,272.0 | 4,757.8 | 1.11× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 9,458.0 | 1.12× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 279.2 | 1.12× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 279.1 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,460.6 | 46,773.8 | 1.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 1,875.0 | 1.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 2,084.0 | 1.14× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 5,845.8 | 1.14× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 295.8 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 67,136.0 | 58,796.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,726.9 | 51,372.3 | 1.14× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,250.0 | 11,583.0 | 1.14× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,500.0 | 1,308.3 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,437.5 | 2,125.0 | 1.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,479.5 | 8,250.0 | 1.15× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 11,667.0 | 1.15× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,166.0 | 7,917.0 | 1.16× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 7,917.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,246.0 | 1,071.3 | 1.16× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 279.2 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,731.7 | 38,331.5 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 2,125.0 | 1.18× faster |
| hypot | 1,024 elements | 2,274.8 | 1,929.0 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,379.2 | 2,860.4 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,293.8 | 5,325.0 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Array method: transpose | 1,024 elements | 152.3 | 128.7 | 1.18× faster |
| log1p | 1,024 elements | 4,662.1 | 3,932.3 | 1.19× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,691.7 | 7,320.8 | 1.19× faster |
| floor divide | 1,024 elements | 5,142.4 | 4,328.2 | 1.19× faster |
| vecdot | 1,024 elements | 639.2 | 537.5 | 1.19× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 645.5 | 542.0 | 1.19× faster |
| Array method: transpose | 3 elements | 152.3 | 127.7 | 1.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.0 | 1,917.0 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,291.0 | 1,916.0 | 1.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,145.5 | 958.0 | 1.20× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.6 | 348.0 | 1.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 2,084.0 | 1.20× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 345.9 | 1.20× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 89.6 | 1.21× faster |
| Output reuse: stack | 512 × 3, float64 | 6,139.5 | 5,062.5 | 1.21× faster |
| random.seed | seed value | 1,513.1 | 1,247.1 | 1.21× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,754.2 | 7,212.5 | 1.21× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,125.0 | 8,333.0 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,762.5 | 5,550.0 | 1.22× faster |
| arctan2 | 1,024 elements | 6,899.9 | 5,631.3 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,744.6 | 1,413.5 | 1.23× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.4 | 87.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 171.0 | 137.1 | 1.25× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 937.5 | 750.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 608.4 | 1.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,937.5 | 7,916.5 | 1.26× faster |
| Array method: ravel | 3 elements | 98.1 | 77.8 | 1.26× faster |
| Array method: ravel | 1,024 elements | 98.1 | 77.8 | 1.26× faster |
| Output reuse: square | 512 × 3, float64 | 441.6 | 350.0 | 1.26× faster |
| fromiter | 1,024 elements | 11,802.3 | 9,311.7 | 1.27× faster |
| zeros | 1,024 elements | 239.2 | 188.4 | 1.27× faster |
| arcsin | 1,024 elements | 4,505.8 | 3,544.4 | 1.27× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,062.5 | 833.0 | 1.28× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,362.5 | 1,066.7 | 1.28× faster |
| Arguments: fromiter count | 512 Python integers | 6,110.4 | 4,783.4 | 1.28× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,766.7 | 5,270.9 | 1.28× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 133.7 | 103.1 | 1.30× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.5 | 541.0 | 1.31× faster |
| mod | 1,024 elements | 5,285.3 | 4,034.8 | 1.31× faster |
| remainder | 1,024 elements | 5,284.9 | 4,034.4 | 1.31× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 4,187.5 | 1.31× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.8 | 300.0 | 1.32× faster |
| Array method: reshape | 1,024 elements | 142.9 | 108.1 | 1.32× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 191.7 | 1.33× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 204.2 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,584.0 | 7,916.5 | 1.34× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,668.7 | 11,706.3 | 1.34× faster |
| squeeze | 1 × 3 | 193.3 | 144.2 | 1.34× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,689.6 | 11,633.3 | 1.35× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 1,791.0 | 1.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,750.0 | 1.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,750.0 | 1.36× faster |
| concatenate | 3 elements | 399.2 | 294.0 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,889.6 | 11,702.0 | 1.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,437.5 | 1,791.5 | 1.36× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,183.3 | 866.7 | 1.37× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 823.0 | 600.0 | 1.37× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,292.0 | 3,125.0 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,477.5 | 1,074.7 | 1.37× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.6 | 320.8 | 1.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 1,750.0 | 1.38× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 542.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 542.0 | 1.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 820.8 | 591.7 | 1.39× faster |
| Output reuse: floor | 512 × 3, float64 | 439.5 | 316.7 | 1.39× faster |
| right shift | 1,024 elements | 486.5 | 350.4 | 1.39× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.5 | 2,125.0 | 1.39× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 316.7 | 1.39× faster |
| left shift | 1,024 elements | 461.9 | 330.5 | 1.40× faster |
| float64 | scalar 1,024 | 86.5 | 61.7 | 1.40× faster |
| float64 | scalar 3 | 86.3 | 61.5 | 1.40× faster |
| concatenate | 1,024 elements | 704.6 | 501.7 | 1.40× faster |
| integer minimum | 1,024 elements, int64 | 507.1 | 359.3 | 1.41× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,125.0 | 1.41× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 6,333.0 | 1.41× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.5 | 500.0 | 1.42× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 2,145.5 | 1.42× faster |
| integer maximum | 1,024 elements, int64 | 506.5 | 357.0 | 1.42× faster |
| Output reuse: logical not | 512 × 3, float64 | 804.1 | 566.6 | 1.42× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 6,334.0 | 1.42× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,055.5 | 1,444.7 | 1.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,750.0 | 3,333.0 | 1.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,041.0 | 6,334.0 | 1.43× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,041.0 | 6,333.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.5 | 2,042.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 583.0 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 833.5 | 583.0 | 1.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 3,312.5 | 1.43× faster |
| true divide | 1,024 elements | 477.7 | 332.3 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.5 | 2,042.0 | 1.45× faster |
| empty | 1,024 elements | 145.1 | 100.1 | 1.45× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 2,125.0 | 1.45× faster |
| divide | 1,024 elements | 483.2 | 332.3 | 1.45× faster |
| Output reuse: logical not | 8 × 3, float64 | 266.6 | 183.3 | 1.45× faster |
| operator.right shift | 1,024 elements | 500.3 | 343.9 | 1.45× faster |
| Output reuse: round | 512 × 3, float64 | 814.6 | 558.3 | 1.46× faster |
| Output reuse: divmod | 8 × 3, float64 | 833.3 | 570.9 | 1.46× faster |
| operator.left shift | 1,024 elements | 476.8 | 323.8 | 1.47× faster |
| nvarray | 1,024 elements | 239.8 | 162.3 | 1.48× faster |
| Output reuse: invert | 512 × 3, int64 | 425.0 | 287.5 | 1.48× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 562.5 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,594.8 | 1,073.9 | 1.49× faster |
| integer floor divide | 1,024 elements, int64 | 1,604.7 | 1,078.5 | 1.49× faster |
| atleast 1d | 3 elements | 162.3 | 109.0 | 1.49× faster |
| atleast 1d | 1,024 elements | 163.1 | 109.4 | 1.49× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 289.6 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 583.5 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 500.0 | 1.50× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 250.0 | 1.50× faster |
| sqrt | 1,024 elements | 596.0 | 396.5 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 250.0 | 166.0 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,725.0 | 2,470.9 | 1.51× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 687.5 | 1.51× faster |
| Arguments: transpose axes | 512 × 3, float64 | 333.3 | 220.8 | 1.51× faster |
| logical xor | 1,024 elements | 975.2 | 645.5 | 1.51× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 179.2 | 1.51× faster |
| frombuffer.writable | 3 elements | 142.9 | 94.4 | 1.51× faster |
| Output reuse: abs | 512 × 3, float64 | 441.7 | 291.7 | 1.51× faster |
| sqrt out | 512 elements | 429.2 | 283.4 | 1.51× faster |
| Array method: reshape | 3 elements | 142.9 | 94.3 | 1.52× faster |
| frombuffer.writable | 1,024 elements | 142.7 | 94.0 | 1.52× faster |
| flip | 3 elements | 267.3 | 174.8 | 1.53× faster |
| repeat | 1,024 elements | 1,253.1 | 819.4 | 1.53× faster |
| integer divmod | 1,024 elements, int64 | 2,229.5 | 1,457.8 | 1.53× faster |
| operator.divmod | 1,024 elements | 2,242.5 | 1,464.3 | 1.53× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 293.7 | 1.53× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 542.0 | 1.54× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.3 | 216.7 | 1.54× faster |
| flip | 1,024 elements | 268.1 | 174.2 | 1.54× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 541.0 | 1.54× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 541.0 | 1.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 6,333.0 | 1.55× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 6,333.0 | 1.55× faster |
| Arguments: fromiter count | 8 Python integers | 441.6 | 285.5 | 1.55× faster |
| maximum | 1,024 elements | 496.9 | 320.7 | 1.55× faster |
| iterable | 3 elements | 91.9 | 59.2 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| prod | 1,024 elements | 2,157.1 | 1,385.0 | 1.56× faster |
| iterable | 1,024 elements | 92.3 | 59.2 | 1.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 2,084.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,084.0 | 1,333.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,770.5 | 1,770.5 | 1.56× faster |
| subtract | 1,024 elements | 449.9 | 286.6 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,750.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,750.0 | 1.57× faster |
| minimum | 1,024 elements | 496.8 | 315.9 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,083.0 | 1,958.5 | 1.57× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,270.5 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,542.0 | 2,250.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,542.0 | 2,250.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,292.0 | 2,083.0 | 1.58× faster |
| Output reuse: trunc | 8 × 3, float64 | 258.3 | 162.5 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 1,333.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,791.0 | 1,750.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,875.0 | 1.60× faster |
| sin out | 8 elements | 266.7 | 166.6 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,145.5 | 1,958.0 | 1.61× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 906.2 | 562.5 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 1,833.0 | 1.61× faster |
| Output reuse: power | 8 × 3, float64 | 579.2 | 358.4 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 541.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 541.0 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 1,915.3 | 1,183.7 | 1.62× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 3,395.5 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,833.5 | 1.64× faster |
| isnan | 1,024 elements | 387.7 | 236.2 | 1.64× faster |
| add | 1,024 elements | 455.4 | 277.3 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,416.0 | 6,334.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,416.0 | 6,334.0 | 1.64× faster |
| isinf | 1,024 elements | 387.9 | 235.6 | 1.65× faster |
| var | 1,024 elements | 5,173.3 | 3,138.7 | 1.65× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 417.0 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 683.4 | 414.5 | 1.65× faster |
| Array method: copy | 1,024 elements | 336.6 | 203.9 | 1.65× faster |
| pow | 3 elements | 273.1 | 165.3 | 1.65× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 895.5 | 542.0 | 1.65× faster |
| power | 3 elements | 273.3 | 165.2 | 1.65× faster |
| array | 3 elements | 224.2 | 135.5 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,562.5 | 2,750.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 1,833.5 | 1.66× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,125.0 | 1,279.2 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 150.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 834.0 | 500.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 250.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,792.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,792.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,792.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,541.0 | 2,708.5 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,541.0 | 2,708.5 | 1.68× faster |
| Array method: flatten | 1,024 elements | 337.7 | 201.1 | 1.68× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 645.8 | 383.4 | 1.68× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 645.9 | 383.3 | 1.69× faster |
| square | 3 elements | 236.9 | 140.4 | 1.69× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 648.0 | 383.3 | 1.69× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 917.0 | 542.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.0 | 2,708.5 | 1.69× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,195.8 | 1,295.9 | 1.69× faster |
| Output reuse: abs | 8 × 3, float64 | 254.2 | 150.0 | 1.69× faster |
| zeros | 3 elements | 126.2 | 74.4 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 417.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 417.0 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 417.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 416.5 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 417.0 | 1.70× faster |
| empty | 3 elements | 119.9 | 70.5 | 1.70× faster |
| var | 3 elements | 4,400.0 | 2,585.6 | 1.70× faster |
| nvarray | 3 elements | 128.0 | 75.2 | 1.70× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 154.2 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,542.0 | 2,667.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 416.0 | 1.70× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 254.2 | 1.70× faster |
| square | 1,024 elements | 409.0 | 239.8 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 854.5 | 500.0 | 1.71× faster |
| multiply | 1,024 elements | 469.3 | 274.5 | 1.71× faster |
| ndim | 3 elements | 120.4 | 70.4 | 1.71× faster |
| ndim | 1,024 elements | 120.2 | 70.2 | 1.71× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 145.9 | 1.71× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,847.9 | 1,078.2 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,584.0 | 2,667.0 | 1.72× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 150.0 | 1.72× faster |
| Output reuse: positive | 8 × 3, float64 | 258.4 | 150.0 | 1.72× faster |
| diagonal | 1 × 3 | 401.2 | 232.7 | 1.72× faster |
| fromiter | 3 elements | 349.4 | 202.5 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,646.0 | 5,583.0 | 1.73× faster |
| diagonal | 32 × 32 | 403.1 | 233.1 | 1.73× faster |
| frombuffer | 1,024 elements | 160.0 | 92.5 | 1.73× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,542.0 | 2,625.0 | 1.73× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 735.4 | 425.0 | 1.73× faster |
| frombuffer | 3 elements | 160.2 | 92.5 | 1.73× faster |
| sqrt out | 8 elements | 245.8 | 141.7 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,395.5 | 5,395.5 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 167.0 | 1.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,729.5 | 5,583.0 | 1.74× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 145.8 | 1.74× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 145.8 | 1.74× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 417.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| integer remainder | 1,024 elements, int64 | 1,836.9 | 1,048.9 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,417.0 | 5,375.0 | 1.75× faster |
| Output reuse: signbit | 8 × 3, float64 | 252.0 | 143.8 | 1.75× faster |
| around.decimals | 1,024 elements | 1,953.5 | 1,114.6 | 1.75× faster |
| integer mod | 1,024 elements, int64 | 1,837.6 | 1,048.4 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 166.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 166.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 291.0 | 166.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 291.0 | 166.0 | 1.75× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.7 | 308.4 | 1.76× faster |
| Output reuse: isnan | 8 × 3, float64 | 256.3 | 145.8 | 1.76× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 141.7 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,645.5 | 2,625.0 | 1.77× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 145.9 | 1.77× faster |
| trunc | 1,024 elements | 407.7 | 230.2 | 1.77× faster |
| arange | 1,024 elements | 426.7 | 240.9 | 1.77× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 145.8 | 1.77× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| trunc | 3 elements | 237.1 | 133.5 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,979.2 | 5,616.7 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| Output reuse: right shift | 512 × 3, int64 | 645.9 | 362.5 | 1.78× faster |
| interp | 1,024 elements | 4,942.9 | 2,774.0 | 1.78× faster |
| round.decimals | 1,024 elements | 1,991.3 | 1,116.7 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| where(condition): 1d | 8 elements | 260.4 | 145.9 | 1.78× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,720.9 | 17,156.3 | 1.79× faster |
| array split | 1,024 elements | 3,492.3 | 1,950.2 | 1.79× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 895.5 | 500.0 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,114.7 | 1,735.7 | 1.79× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 416.5 | 1.80× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,254.2 | 695.9 | 1.80× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.1 | 362.5 | 1.80× faster |
| linalg.norm | 1,024 elements | 819.0 | 452.2 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 1,792.0 | 1.81× faster |
| Arguments: take clip | 8 × 3, float64 | 741.7 | 408.4 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 183.3 | 1.82× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 191.6 | 1.83× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,279.2 | 17,120.8 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,209.0 | 1,209.0 | 1.83× faster |
| Output reuse: floor divide | 8 × 3, float64 | 529.2 | 289.6 | 1.83× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.5 | 1,208.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,229.5 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 375.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 375.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 375.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 375.0 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,250.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.5 | 1,750.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| logical not | 1,024 elements | 644.8 | 350.7 | 1.84× faster |
| Output reuse: add | 512 × 3, float64 | 597.9 | 325.0 | 1.84× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,543.7 | 837.5 | 1.84× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 417.0 | 1.85× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 770.5 | 417.0 | 1.85× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 816.7 | 441.6 | 1.85× faster |
| Output reuse: fmin | 512 × 3, float64 | 816.7 | 441.6 | 1.85× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 416.0 | 1.85× faster |
| Array method: copy | 3 elements | 169.7 | 91.6 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,708.5 | 1.85× faster |
| Array method: flatten | 3 elements | 176.1 | 94.8 | 1.86× faster |
| fmin | 1,024 elements | 507.5 | 273.1 | 1.86× faster |
| fmax | 1,024 elements | 507.1 | 272.5 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,187.5 | 1,708.0 | 1.87× faster |
| isfinite | 1,024 elements | 383.5 | 205.4 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.5 | 1,917.0 | 1.87× faster |
| Output reuse: fabs | 8 × 3, float64 | 273.0 | 145.8 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,146.0 | 5,416.0 | 1.87× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 312.5 | 166.6 | 1.88× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 312.5 | 166.6 | 1.88× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| remainder | 3 elements | 269.5 | 143.6 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,500.0 | 5,583.5 | 1.88× faster |
| mod | 3 elements | 270.4 | 143.6 | 1.88× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 825.0 | 437.5 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| Output reuse: take | 8 × 3, float64 | 1,025.0 | 541.7 | 1.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.5 | 1,166.5 | 1.89× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 316.7 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,542.0 | 5,562.5 | 1.90× faster |
| Output reuse: remainder | 8 × 3, float64 | 529.2 | 279.2 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 417.0 | 1.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 417.0 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 417.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,208.0 | 5,375.0 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 417.0 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 417.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,667.0 | 1.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 416.5 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 416.5 | 1.90× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 468.8 | 245.8 | 1.91× faster |
| Output reuse: multiply | 512 × 3, float64 | 604.2 | 316.7 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 958.0 | 500.0 | 1.92× faster |
| integer add | 1,024 elements, int64 | 448.4 | 233.3 | 1.92× faster |
| split | 1,024 elements | 3,851.9 | 2,003.8 | 1.92× faster |
| floor | 1,024 elements | 409.9 | 212.9 | 1.93× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 2,334.0 | 1.93× faster |
| atleast 2d | 1,024 elements | 307.9 | 159.6 | 1.93× faster |
| fmin.different | 1,024 elements | 483.5 | 250.4 | 1.93× faster |
| bitwise or | 1,024 elements | 448.0 | 232.0 | 1.93× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.9 | 243.7 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,625.0 | 1,875.0 | 1.93× faster |
| ceil | 1,024 elements | 412.9 | 213.5 | 1.93× faster |
| atleast 2d | 3 elements | 309.4 | 159.8 | 1.94× faster |
| bitwise xor | 1,024 elements | 449.2 | 231.3 | 1.94× faster |
| integer subtract | 1,024 elements, int64 | 447.4 | 230.1 | 1.94× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 375.0 | 1.95× faster |
| bitwise and | 1,024 elements | 449.8 | 231.2 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 840.5 | 431.5 | 1.95× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.8 | 241.7 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,625.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,667.0 | 1.95× faster |
| rint | 1,024 elements | 407.3 | 208.7 | 1.95× faster |
| size | 3 elements | 144.2 | 73.7 | 1.96× faster |
| normalize | 1,024 elements | 1,469.5 | 749.2 | 1.96× faster |
| size | 1,024 elements | 144.8 | 73.8 | 1.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,714.6 | 17,160.4 | 1.96× faster |
| Output reuse: concatenate | 8 × 3, float64 | 575.0 | 291.7 | 1.97× faster |
| Arguments: empty like shape | 512 × 3, float64 | 308.3 | 156.3 | 1.97× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,959.0 | 1,500.0 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,584.0 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,625.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 1,667.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,791.0 | 1.98× faster |
| arange | 3 elements | 257.3 | 130.0 | 1.98× faster |
| subtract | 3 elements | 257.2 | 129.9 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| add | 3 elements | 257.7 | 130.1 | 1.98× faster |
| bincount | 3 elements | 239.2 | 120.4 | 1.99× faster |
| multiply | 3 elements | 257.6 | 129.6 | 1.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,479.5 | 1,750.0 | 1.99× faster |
| Arguments: take wrap | 8 × 3, float64 | 762.5 | 383.3 | 1.99× faster |
| copy | 1,024 elements | 442.3 | 221.5 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| array split | 3 elements | 3,043.5 | 1,523.1 | 2.00× faster |
| empty like | 3 elements | 183.3 | 91.7 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,042.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,584.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,584.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 1,792.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 395.5 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.5 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 834.0 | 417.0 | 2.00× faster |
| invert | 1,024 elements | 408.5 | 204.2 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,917.0 | 1,958.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 395.5 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.5 | 1,041.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| where(condition): 2d | 512 × 2 | 4,433.3 | 2,210.5 | 2.01× faster |
| copysign | 3 elements | 259.0 | 129.0 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,729.0 | 5,833.5 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,708.5 | 5,812.5 | 2.01× faster |
| interp.periodic | 1,024 elements | 22,207.3 | 11,019.8 | 2.02× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,202.1 | 1,091.6 | 2.02× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,709.0 | 2,333.0 | 2.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 1,979.5 | 2.02× faster |
| integer multiply | 1,024 elements, int64 | 723.0 | 357.1 | 2.02× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,479.5 | 2.03× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.8 | 281.3 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,333.0 | 5,583.0 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,333.5 | 5,583.0 | 2.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 1,187.5 | 2.03× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,645.5 | 1,791.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,209.0 | 1,083.5 | 2.04× faster |
| fmin | 3 elements | 268.3 | 131.5 | 2.04× faster |
| integer less | 1,024 elements, int64 | 432.7 | 212.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 462.4 | 226.4 | 2.04× faster |
| arcsinh | 3 elements | 252.3 | 123.5 | 2.04× faster |
| integer less equal | 1,024 elements, int64 | 433.5 | 212.1 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,687.5 | 2,292.0 | 2.05× faster |
| bitwise not | 1,024 elements | 402.5 | 196.8 | 2.05× faster |
| integer absolute | 1,024 elements, int64 | 410.3 | 200.6 | 2.05× faster |
| integer equal | 1,024 elements, int64 | 433.7 | 212.0 | 2.05× faster |
| fmax | 3 elements | 268.1 | 131.0 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,771.0 | 5,750.0 | 2.05× faster |
| signbit | 1,024 elements | 355.2 | 173.5 | 2.05× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 463.1 | 226.2 | 2.05× faster |
| fabs | 3 elements | 236.0 | 115.2 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,354.0 | 5,542.0 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 833.0 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,619.0 | 788.1 | 2.05× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 770.5 | 375.0 | 2.05× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 770.5 | 375.0 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,729.5 | 5,708.5 | 2.05× faster |
| abs | 1,024 elements | 407.0 | 198.0 | 2.06× faster |
| integer abs | 1,024 elements, int64 | 405.0 | 196.6 | 2.06× faster |
| integer operator.subtract | 1,024 elements, int64 | 460.8 | 223.5 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,520.5 | 5,583.5 | 2.06× faster |
| nanmin | 1,024 elements, finite/NaN | 1,629.2 | 789.2 | 2.06× faster |
| integer not equal | 1,024 elements, int64 | 438.8 | 212.5 | 2.06× faster |
| integer operator.add | 1,024 elements, int64 | 465.4 | 225.0 | 2.07× faster |
| operator.xor | 1,024 elements | 464.4 | 224.5 | 2.07× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,104.5 | 1,500.0 | 2.07× faster |
| integer greater | 1,024 elements, int64 | 439.8 | 212.3 | 2.07× faster |
| integer positive | 1,024 elements, int64 | 403.7 | 194.5 | 2.08× faster |
| integer greater equal | 1,024 elements, int64 | 440.3 | 212.0 | 2.08× faster |
| bitwise invert | 1,024 elements | 403.3 | 194.1 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 2,829.7 | 1,361.6 | 2.08× faster |
| degrees | 3 elements | 229.9 | 110.6 | 2.08× faster |
| Arguments: index range | 512 × 3, float64 | 16,835.4 | 8,093.7 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.5 | 1,000.0 | 2.08× faster |
| rad2deg | 3 elements | 230.8 | 110.4 | 2.09× faster |
| integer negative | 1,024 elements, int64 | 403.1 | 192.8 | 2.09× faster |
| absolute | 1,024 elements | 416.9 | 199.3 | 2.09× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,791.0 | 2.09× faster |
| floor divide | 3 elements | 267.4 | 127.4 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 833.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,729.0 | 2,250.0 | 2.10× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.2 | 358.3 | 2.10× faster |
| logical or | 3 elements | 259.8 | 123.4 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 833.0 | 395.5 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.0 | 375.0 | 2.11× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,667.0 | 2,208.0 | 2.11× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 608.4 | 287.5 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,292.0 | 1,083.0 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,729.5 | 5,542.0 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 227.8 | 107.6 | 2.12× faster |
| split | 3 elements | 3,368.5 | 1,588.5 | 2.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 1,041.0 | 2.12× faster |
| arcsin | 3 elements | 245.2 | 115.6 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,333.5 | 5,333.0 | 2.13× faster |
| integer operator.multiply | 1,024 elements, int64 | 737.8 | 347.1 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,227.1 | 1,987.5 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.5 | 333.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 958.5 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,729.0 | 5,500.0 | 2.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,437.5 | 5,354.5 | 2.14× faster |
| radians | 3 elements | 230.9 | 108.0 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 979.5 | 458.0 | 2.14× faster |
| deg2rad | 3 elements | 231.0 | 108.0 | 2.14× faster |
| integer operator.equal | 1,024 elements, int64 | 448.2 | 209.5 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,854.5 | 5,541.0 | 2.14× faster |
| logical xor | 3 elements | 257.8 | 120.4 | 2.14× faster |
| negative | 1,024 elements | 417.6 | 194.9 | 2.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 448.8 | 209.4 | 2.14× faster |
| integer operator.less | 1,024 elements, int64 | 448.9 | 209.3 | 2.14× faster |
| 3D vector subtraction | pre-existing rows | 269.2 | 125.3 | 2.15× faster |
| Array method: astype | 3 elements | 213.4 | 99.3 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,375.0 | 5,292.0 | 2.15× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 358.4 | 166.7 | 2.15× faster |
| Output reuse: left shift | 8 × 3, int64 | 466.7 | 216.7 | 2.15× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.7 | 216.6 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,334.0 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,416.5 | 5,292.0 | 2.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,808.4 | 837.5 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 791.0 | 2.16× faster |
| log2 | 3 elements | 239.4 | 110.8 | 2.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 1,041.0 | 2.16× faster |
| 2D vector subtraction | pre-existing rows | 267.0 | 123.5 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,750.0 | 5,417.0 | 2.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,004.1 | 462.5 | 2.17× faster |
| log1p | 3 elements | 245.8 | 113.1 | 2.17× faster |
| 3D vector component-wise multiplication | pre-existing rows | 273.4 | 125.5 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| integer operator.not equal | 1,024 elements, int64 | 457.7 | 209.8 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| integer operator.greater equal | 1,024 elements, int64 | 457.2 | 209.3 | 2.18× faster |
| arctan | 3 elements | 241.7 | 110.6 | 2.19× faster |
| 3D vector addition | pre-existing rows | 273.1 | 124.9 | 2.19× faster |
| integer operator.greater | 1,024 elements, int64 | 458.7 | 209.2 | 2.19× faster |
| log10 | 3 elements | 241.5 | 109.8 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| integer operator.absolute | 1,024 elements, int64 | 416.6 | 189.0 | 2.20× faster |
| integer operator.invert | 1,024 elements, int64 | 414.5 | 188.0 | 2.20× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 1,209.0 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 208.0 | 2.21× faster |
| rint | 3 elements | 234.2 | 106.0 | 2.21× faster |
| sign | 1,024 elements | 994.6 | 449.7 | 2.21× faster |
| 2D vector addition | pre-existing rows | 272.1 | 122.7 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.5 | 1,334.0 | 2.22× faster |
| log | 3 elements | 239.0 | 107.7 | 2.22× faster |
| 2D vector component-wise multiplication | pre-existing rows | 271.9 | 122.4 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 750.0 | 2.22× faster |
| sinh | 3 elements | 239.6 | 107.5 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,917.0 | 4,000.0 | 2.23× faster |
| Array method: max | 1,024 elements | 469.1 | 210.4 | 2.23× faster |
| squeeze | 1 × 16 × 64 | 202.1 | 90.6 | 2.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 1,083.0 | 2.23× faster |
| integer operator.positive | 1,024 elements, int64 | 412.8 | 185.0 | 2.23× faster |
| unique | 1,024 elements | 13,712.5 | 6,138.3 | 2.23× faster |
| expm1 | 3 elements | 238.8 | 106.7 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,542.0 | 3,812.5 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,334.0 | 1,041.0 | 2.24× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 1,020.5 | 2.24× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| Array method: min | 1,024 elements | 469.5 | 208.8 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.5 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 750.0 | 333.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 562.5 | 250.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 562.5 | 250.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| integer operator.negative | 1,024 elements, int64 | 417.6 | 185.5 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.8 | 197.9 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.0 | 1,292.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 1,292.0 | 2.26× faster |
| empty like | 1,024 elements | 209.0 | 92.5 | 2.26× faster |
| exp | 3 elements | 238.3 | 105.4 | 2.26× faster |
| Output reuse: var | 512 × 3, float64 | 12,931.3 | 5,716.7 | 2.26× faster |
| fmin.different | 3 elements | 244.8 | 108.1 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,917.0 | 3,937.5 | 2.26× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,087.6 | 918.7 | 2.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.5 | 916.5 | 2.27× faster |
| logical and | 1,024 elements | 1,063.5 | 467.2 | 2.28× faster |
| Array method: all | 1,024 elements | 1,062.4 | 466.6 | 2.28× faster |
| operator.divmod | 3 elements | 608.0 | 266.7 | 2.28× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 290.8 | 127.5 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,667.0 | 3,792.0 | 2.29× faster |
| Output reuse: divide | 8 × 3, float64 | 400.0 | 175.0 | 2.29× faster |
| divide | 3 elements | 249.7 | 109.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 1,000.0 | 2.29× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,250.0 | 8,823.0 | 2.30× faster |
| true divide | 3 elements | 251.1 | 109.1 | 2.30× faster |
| vstack | 1,024 elements | 1,476.7 | 640.2 | 2.31× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 770.5 | 334.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.5 | 1,208.0 | 2.31× faster |
| Output reuse: vecdot | 8 × 3, float64 | 587.5 | 254.2 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 770.5 | 333.0 | 2.31× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 1,042.0 | 2.32× faster |
| squared distance | 1,024 elements | 981.6 | 423.2 | 2.32× faster |
| shape | 3 elements | 136.9 | 59.0 | 2.32× faster |
| shape | 1,024 elements | 136.9 | 59.0 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 1,166.5 | 2.32× faster |
| integer true divide | 1,024 elements, int64 | 1,583.1 | 680.6 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,812.5 | 1,208.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| integer divide | 1,024 elements, int64 | 1,588.7 | 680.6 | 2.33× faster |
| Arguments: var correction | 512 × 3, float64 | 13,016.7 | 5,566.6 | 2.34× faster |
| Output reuse: std | 512 × 3, float64 | 13,400.1 | 5,724.9 | 2.34× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 170.8 | 2.34× faster |
| Output reuse: maximum | 8 × 3, float64 | 410.4 | 175.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 1,208.0 | 2.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,110.4 | 5,587.5 | 2.35× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 979.5 | 417.0 | 2.35× faster |
| integer divmod | 3 elements, int64 | 597.1 | 253.4 | 2.36× faster |
| Output reuse: minimum | 8 × 3, float64 | 412.5 | 175.0 | 2.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,973.0 | 5,502.1 | 2.36× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,750.0 | 1,166.0 | 2.36× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 2,292.0 | 2.36× faster |
| arctan2 | 3 elements | 265.5 | 112.3 | 2.36× faster |
| Output reuse: multiply | 8 × 3, float64 | 404.2 | 170.8 | 2.37× faster |
| signbit | 3 elements | 231.7 | 97.9 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 395.5 | 167.0 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,145.5 | 1,750.0 | 2.37× faster |
| integer power | 3 elements, int64 | 253.0 | 106.8 | 2.37× faster |
| maximum | 3 elements | 260.0 | 109.7 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 334.0 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,895.5 | 3,750.0 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 1,791.0 | 2.37× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,588.2 | 669.0 | 2.37× faster |
| minimum | 3 elements | 260.3 | 109.5 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 1,208.0 | 2.38× faster |
| Arguments: tobytes order | 8 × 3, float64 | 258.3 | 108.4 | 2.38× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,033.3 | 433.4 | 2.38× faster |
| integer pow | 3 elements, int64 | 254.0 | 106.5 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,187.5 | 1,750.0 | 2.39× faster |
| copy | 3 elements | 280.8 | 117.1 | 2.40× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,254.1 | 522.9 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,917.0 | 3,708.5 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 1,750.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,625.0 | 3,583.0 | 2.41× faster |
| isnan | 3 elements | 239.0 | 99.0 | 2.41× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 1,000.0 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,625.0 | 1,083.5 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,583.5 | 3,541.0 | 2.42× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.1 | 166.7 | 2.42× faster |
| Arguments: std correction | 512 × 3, float64 | 13,508.3 | 5,554.1 | 2.43× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,041.0 | 1,250.0 | 2.43× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,570.8 | 5,577.0 | 2.43× faster |
| arccos | 3 elements | 236.1 | 96.9 | 2.44× faster |
| Arguments: astype dtype | 8 × 3, float64 | 243.7 | 100.0 | 2.44× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,439.6 | 5,512.5 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 333.0 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 812.5 | 333.0 | 2.44× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 600.0 | 245.8 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,583.0 | 1,875.0 | 2.44× faster |
| isinf | 3 elements | 239.6 | 97.9 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| transpose | 1 × 3 | 237.5 | 96.5 | 2.46× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,408.3 | 570.8 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| transpose | 16 × 64 | 237.9 | 96.3 | 2.47× faster |
| tan | 3 elements | 236.5 | 95.7 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 833.5 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,541.0 | 1,833.0 | 2.48× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,042.0 | 2.48× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,041.0 | 2.48× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 1,041.0 | 2.48× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 1,041.0 | 2.48× faster |
| Arguments: interp period | 512 elements | 9,422.9 | 3,791.7 | 2.49× faster |
| cos | 3 elements | 235.9 | 94.8 | 2.49× faster |
| unravel index | 3 elements | 466.5 | 187.3 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| sin | 3 elements | 235.9 | 94.7 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 334.0 | 2.49× faster |
| where(condition): 1d | 512 elements | 1,091.7 | 437.5 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 417.0 | 2.50× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,462.5 | 585.5 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,604.0 | 1,042.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,542.0 | 1,417.0 | 2.50× faster |
| unique: return counts | 512 elements | 7,510.4 | 3,004.2 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 333.5 | 2.50× faster |
| integer negative | 3 elements, int64 | 227.6 | 91.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,959.0 | 2,375.0 | 2.51× faster |
| sign | 3 elements | 237.2 | 94.4 | 2.51× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.2 | 160.5 | 2.52× faster |
| column stack | 1,024 elements | 1,875.4 | 744.2 | 2.52× faster |
| integer abs | 3 elements, int64 | 229.7 | 91.0 | 2.52× faster |
| Output reuse: clip | 512 × 3, float64 | 2,262.5 | 895.8 | 2.53× faster |
| isfinite | 3 elements | 248.1 | 98.1 | 2.53× faster |
| integer mod | 3 elements, int64 | 253.7 | 100.3 | 2.53× faster |
| integer remainder | 3 elements, int64 | 254.0 | 100.4 | 2.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,166.5 | 1,250.0 | 2.53× faster |
| integer floor divide | 3 elements, int64 | 254.1 | 100.3 | 2.53× faster |
| floor | 3 elements | 232.6 | 91.8 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 312.5 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,167.0 | 2.53× faster |
| ceil | 3 elements | 234.0 | 92.2 | 2.54× faster |
| integer add | 3 elements, int64 | 252.3 | 99.3 | 2.54× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.8 | 145.9 | 2.54× faster |
| Output reuse: round | 8 × 3, float64 | 625.0 | 245.8 | 2.54× faster |
| integer positive | 3 elements, int64 | 229.3 | 90.0 | 2.55× faster |
| Arguments: reshape copy | 512 × 3, float64 | 935.5 | 366.7 | 2.55× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.2 | 158.4 | 2.55× faster |
| right shift | 3 elements | 253.0 | 99.1 | 2.55× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.2 | 158.3 | 2.55× faster |
| integer multiply | 3 elements, int64 | 253.3 | 99.2 | 2.55× faster |
| logical and | 3 elements | 261.0 | 102.2 | 2.55× faster |
| count nonzero | 3 elements | 166.7 | 65.2 | 2.56× faster |
| hypot | 3 elements | 256.2 | 100.1 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,041.0 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,883.3 | 2,679.2 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,604.5 | 1,791.0 | 2.57× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 875.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,500.0 | 5,250.0 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| bitwise or | 3 elements | 253.8 | 98.6 | 2.57× faster |
| left shift | 3 elements | 255.2 | 99.0 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 1,042.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,542.0 | 5,250.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 1,041.5 | 2.58× faster |
| integer absolute | 3 elements, int64 | 233.3 | 90.4 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 1,041.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 1,041.0 | 2.58× faster |
| integer not equal | 3 elements, int64 | 255.2 | 98.8 | 2.58× faster |
| bitwise xor | 3 elements | 254.2 | 98.4 | 2.58× faster |
| integer subtract | 3 elements, int64 | 252.3 | 97.6 | 2.59× faster |
| integer less equal | 3 elements, int64 | 255.7 | 98.9 | 2.59× faster |
| nonzero | 3 elements | 336.7 | 130.2 | 2.59× faster |
| integer less | 3 elements, int64 | 255.8 | 98.9 | 2.59× faster |
| bitwise and | 3 elements | 254.7 | 98.4 | 2.59× faster |
| integer greater equal | 3 elements, int64 | 256.6 | 99.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,542.0 | 1,750.0 | 2.60× faster |
| integer greater | 3 elements, int64 | 256.0 | 98.6 | 2.60× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,042.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,166.0 | 833.0 | 2.60× faster |
| positive | 3 elements | 234.6 | 90.2 | 2.60× faster |
| 3D vector component-wise division | pre-existing rows | 263.5 | 101.0 | 2.61× faster |
| integer maximum | 3 elements, int64 | 252.3 | 96.7 | 2.61× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.3 | 156.3 | 2.61× faster |
| bitwise not | 3 elements | 231.6 | 88.6 | 2.61× faster |
| less | 3 elements | 262.2 | 100.3 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,291.5 | 5,083.0 | 2.61× faster |
| greater equal | 3 elements | 262.8 | 100.5 | 2.61× faster |
| invert | 3 elements | 231.2 | 88.4 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,187.5 | 5,041.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 334.0 | 2.62× faster |
| not equal | 3 elements | 262.3 | 100.0 | 2.62× faster |
| equal | 3 elements | 262.2 | 99.9 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 1,000.0 | 2.62× faster |
| bitwise invert | 3 elements | 232.5 | 88.5 | 2.63× faster |
| result type | 1,024 elements | 134.3 | 51.1 | 2.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,125.0 | 2.63× faster |
| greater | 3 elements | 263.0 | 100.0 | 2.63× faster |
| result type | 3 elements | 134.4 | 51.1 | 2.63× faster |
| less equal | 3 elements | 263.1 | 100.0 | 2.63× faster |
| isscalar | 3 elements | 467.5 | 177.3 | 2.64× faster |
| integer minimum | 3 elements, int64 | 254.5 | 96.5 | 2.64× faster |
| Output reuse: mean | 512 × 3, float64 | 5,260.4 | 1,991.6 | 2.64× faster |
| unravel index | 1,024 elements | 1,879.6 | 710.8 | 2.64× faster |
| integer equal | 3 elements, int64 | 261.7 | 98.6 | 2.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,083.0 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,084.0 | 2,291.5 | 2.66× faster |
| isscalar | 1,024 elements | 469.2 | 176.7 | 2.66× faster |
| bincount | 1,024 elements | 1,563.3 | 587.7 | 2.66× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,334.0 | 875.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| 2D vector component-wise division | pre-existing rows | 262.6 | 98.3 | 2.67× faster |
| count nonzero | 1,024 elements | 511.7 | 191.5 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,125.0 | 2,292.0 | 2.67× faster |
| searchsorted | 1,024 elements | 8,115.2 | 3,032.9 | 2.68× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 154.1 | 2.68× faster |
| copysign | 1,024 elements | 704.0 | 262.3 | 2.68× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 295.9 | 2.69× faster |
| logical not | 3 elements | 239.4 | 89.0 | 2.69× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,917.0 | 1,083.0 | 2.69× faster |
| integer operator.power | 3 elements, int64 | 266.2 | 98.8 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,541.5 | 5,000.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,500.0 | 4,979.5 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,822.9 | 670.9 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,083.0 | 4,812.5 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,083.5 | 4,812.5 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.4 | 150.0 | 2.72× faster |
| reshape | 1,024 elements | 409.6 | 150.4 | 2.72× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,708.3 | 625.0 | 2.73× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 387.5 | 141.7 | 2.73× faster |
| Array method: sum | 1,024 elements | 572.4 | 208.9 | 2.74× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 916.0 | 334.0 | 2.74× faster |
| abs | 3 elements | 234.7 | 85.5 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 334.0 | 2.75× faster |
| negative | 3 elements | 235.7 | 85.8 | 2.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,706.2 | 620.9 | 2.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 687.5 | 250.0 | 2.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 150.0 | 2.75× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 150.0 | 2.75× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 150.0 | 2.75× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 150.0 | 2.75× faster |
| absolute | 3 elements | 235.9 | 85.6 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,250.0 | 4,792.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,250.0 | 4,791.0 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,083.0 | 2.77× faster |
| Arguments: tobytes order | 512 × 3, float64 | 877.1 | 316.6 | 2.77× faster |
| sqrt | 3 elements | 230.5 | 83.2 | 2.77× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,212.5 | 437.5 | 2.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,895.5 | 1,042.0 | 2.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 341.6 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,895.5 | 1,041.0 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 812.5 | 292.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 812.5 | 292.0 | 2.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 812.5 | 292.0 | 2.78× faster |
| 3D vector absolute value | pre-existing rows | 233.1 | 83.7 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 209.0 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 209.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,209.0 | 791.5 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 791.0 | 2.79× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 1,000.0 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 1,000.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.5 | 791.0 | 2.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 812.5 | 291.0 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 291.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,917.0 | 4,625.0 | 2.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,146.0 | 1,125.0 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| diag | 32 elements | 925.0 | 329.6 | 2.81× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 937.5 | 333.0 | 2.82× faster |
| vstack | 3 elements | 1,162.7 | 412.9 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,917.0 | 4,584.0 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 235.3 | 83.3 | 2.82× faster |
| integer operator.equal | 3 elements, int64 | 270.9 | 95.9 | 2.82× faster |
| integer operator.less | 3 elements, int64 | 271.8 | 96.2 | 2.83× faster |
| integer operator.greater equal | 3 elements, int64 | 271.9 | 96.2 | 2.83× faster |
| integer operator.less equal | 3 elements, int64 | 271.1 | 95.9 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 271.3 | 95.9 | 2.83× faster |
| integer power | 1,024 elements, int64 | 1,817.1 | 642.3 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 1,000.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 1,000.0 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,062.5 | 375.0 | 2.83× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,004.2 | 354.2 | 2.84× faster |
| Output reuse: stack | 8 × 3, float64 | 1,512.5 | 533.4 | 2.84× faster |
| operator.floordiv | 3 elements | 271.4 | 95.6 | 2.84× faster |
| integer operator.power | 1,024 elements, int64 | 1,827.0 | 643.3 | 2.84× faster |
| column stack | 3 elements | 1,091.2 | 384.2 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 792.0 | 2.84× faster |
| Arguments: bincount weights | 512 elements | 1,625.0 | 570.9 | 2.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 979.5 | 2.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 979.5 | 2.85× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,033.3 | 362.5 | 2.85× faster |
| integer operator.greater | 3 elements, int64 | 272.6 | 95.6 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 291.5 | 2.86× faster |
| round.decimals | 3 elements | 1,419.2 | 496.3 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 291.0 | 2.86× faster |
| integer pow | 1,024 elements, int64 | 1,818.9 | 635.1 | 2.86× faster |
| around.decimals | 3 elements | 1,424.0 | 496.3 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 812.5 | 2.87× faster |
| Arguments: searchsorted right | 512 elements | 664.6 | 231.3 | 2.87× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 333.0 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,187.0 | 4,583.0 | 2.88× faster |
| integer operator.remainder | 3 elements, int64 | 264.6 | 91.9 | 2.88× faster |
| diff | 1,024 elements | 1,325.4 | 460.2 | 2.88× faster |
| bool | scalar 3 | 162.3 | 56.3 | 2.88× faster |
| bool | scalar 1,024 | 162.7 | 56.3 | 2.89× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.5 | 979.5 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 792.0 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.0 | 2.90× faster |
| integer operator.positive | 3 elements, int64 | 241.4 | 83.3 | 2.90× faster |
| integer operator.bitwise or | 3 elements, int64 | 270.5 | 93.3 | 2.90× faster |
| operator.right shift | 3 elements | 268.6 | 92.6 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,208.0 | 4,541.5 | 2.91× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| integer operator.negative | 3 elements, int64 | 240.9 | 82.8 | 2.91× faster |
| Array method: astype | 1,024 elements | 653.7 | 224.5 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.5 | 2.91× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,420.9 | 487.5 | 2.91× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.4 | 93.0 | 2.92× faster |
| operator.xor | 3 elements | 272.6 | 93.4 | 2.92× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 239.8 | 82.1 | 2.92× faster |
| operator.left shift | 3 elements | 270.4 | 92.3 | 2.93× faster |
| integer operator.invert | 3 elements, int64 | 242.3 | 82.5 | 2.94× faster |
| 2D vector unary plus | pre-existing rows | 242.7 | 82.6 | 2.94× faster |
| 3D vector unary plus | pre-existing rows | 244.1 | 83.0 | 2.94× faster |
| matmul | 1,024 elements | 656.8 | 223.2 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,895.5 | 4,375.0 | 2.95× faster |
| stack | 1,024 elements | 1,582.1 | 536.2 | 2.95× faster |
| integer operator.multiply | 3 elements, int64 | 270.3 | 91.5 | 2.95× faster |
| distance | 1,024 elements | 1,303.1 | 441.0 | 2.95× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 739.5 | 250.0 | 2.96× faster |
| fliplr | 3 elements | 229.2 | 77.3 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,979.5 | 4,375.0 | 2.97× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,847.1 | 6,685.8 | 2.97× faster |
| dot | 1,024 elements | 503.6 | 169.6 | 2.97× faster |
| integer operator.subtract | 3 elements, int64 | 269.2 | 90.6 | 2.97× faster |
| fliplr | 1,024 elements | 229.8 | 77.3 | 2.97× faster |
| integer operator.absolute | 3 elements, int64 | 242.0 | 81.4 | 2.97× faster |
| take | 1,024 elements | 2,890.2 | 970.8 | 2.98× faster |
| Arguments: index range | 8 × 3, float64 | 1,258.4 | 420.9 | 2.99× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| broadcast arrays | 1,024 elements | 772.5 | 257.7 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,083.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place left shift | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| broadcast arrays | 3 elements | 776.2 | 258.3 | 3.01× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,584.0 | 3,187.5 | 3.01× faster |
| array | 1,024 elements | 20,040.8 | 6,663.6 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| integer operator.add | 3 elements, int64 | 273.5 | 90.6 | 3.02× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,271.0 | 1,083.0 | 3.02× faster |
| determinant | 32 × 32 | 4,823.4 | 1,592.3 | 3.03× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,750.0 | 1,566.7 | 3.03× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,917.0 | 3,270.5 | 3.03× faster |
| reshape | 3 elements | 417.7 | 137.7 | 3.03× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,504.1 | 495.8 | 3.03× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.0 | 1,000.0 | 3.04× faster |
| linalg.det | 32 × 32 | 4,844.7 | 1,592.3 | 3.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,037.5 | 3,954.2 | 3.04× faster |
| Array protocol: iter | 1,024 int64 elements | 20,105.6 | 6,604.4 | 3.04× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,917.0 | 3,250.0 | 3.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,641.7 | 537.5 | 3.05× faster |
| Arguments: reshape copy | 8 × 3, float64 | 687.5 | 225.0 | 3.06× faster |
| Array method: max | 3 elements | 375.0 | 122.6 | 3.06× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,145.5 | 3.06× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,660.4 | 541.7 | 3.07× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 958.0 | 312.5 | 3.07× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 52,512.5 | 17,120.8 | 3.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 625.0 | 3.07× faster |
| random.rand | 3 elements | 349.2 | 113.5 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 270.5 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,209.0 | 1,041.5 | 3.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 500.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,542.0 | 500.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,416.5 | 459.0 | 3.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,667.0 | 1,187.5 | 3.09× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,825.0 | 589.6 | 3.10× faster |
| Array method: prod | 3 elements | 438.3 | 141.5 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 834.0 | 3.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,062.5 | 3.10× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,208.5 | 3.10× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,104.0 | 1,000.0 | 3.10× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,104.5 | 1,000.0 | 3.10× faster |
| sort | 3 elements, non-monotonic | 521.3 | 167.1 | 3.12× faster |
| inner | 1,024 elements | 610.4 | 195.4 | 3.12× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 959.0 | 3.13× faster |
| Array method: min | 3 elements | 375.6 | 119.8 | 3.14× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 954.1 | 304.2 | 3.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,354.5 | 750.0 | 3.14× faster |
| diag | 3 elements | 664.8 | 211.7 | 3.14× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,162.5 | 687.5 | 3.15× faster |
| less equal | 1,024 elements | 671.9 | 213.6 | 3.15× faster |
| greater | 1,024 elements | 673.3 | 214.0 | 3.15× faster |
| not equal | 1,024 elements | 673.2 | 213.9 | 3.15× faster |
| equal | 1,024 elements | 673.0 | 213.7 | 3.15× faster |
| less | 1,024 elements | 672.4 | 213.5 | 3.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,020.5 | 959.0 | 3.15× faster |
| array equiv | 3 elements | 948.3 | 300.8 | 3.15× faster |
| greater equal | 1,024 elements | 674.4 | 213.9 | 3.15× faster |
| hstack | 1,024 elements | 1,159.1 | 367.6 | 3.15× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,220.8 | 704.1 | 3.15× faster |
| Arguments: unique equal nan | 512 elements | 7,479.1 | 2,370.8 | 3.15× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,270.8 | 1,987.5 | 3.16× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,000.0 | 316.6 | 3.16× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,709.0 | 541.0 | 3.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| eye | 32 × 32 | 1,001.0 | 316.7 | 3.16× faster |
| Output reuse: clip | 8 × 3, float64 | 1,212.5 | 383.4 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 791.5 | 250.0 | 3.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| Arguments: full like shape | 512 × 3, float64 | 979.1 | 308.3 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.0 | 459.0 | 3.18× faster |
| positive | 1,024 elements | 633.3 | 199.3 | 3.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 834.0 | 3.20× faster |
| frombuffer.offset | 1,024 elements | 324.0 | 101.2 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 479.5 | 3.22× faster |
| flatnonzero | 3 elements | 586.0 | 181.7 | 3.23× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,166.6 | 670.8 | 3.23× faster |
| 3D vector negation | pre-existing rows | 244.5 | 75.6 | 3.23× faster |
| Arguments: ones like shape | 512 × 3, float64 | 970.9 | 300.0 | 3.24× faster |
| moveaxis | 16 × 64 | 1,547.9 | 477.7 | 3.24× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,108.3 | 341.7 | 3.24× faster |
| moveaxis | 1 × 3 | 1,553.7 | 478.3 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,625.0 | 500.0 | 3.25× faster |
| squared length | 1,024 elements | 523.4 | 160.8 | 3.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 959.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,541.0 | 1,083.0 | 3.27× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,270.5 | 1,000.0 | 3.27× faster |
| 2D vector negation | pre-existing rows | 244.8 | 74.8 | 3.27× faster |
| frombuffer.offset | 3 elements | 323.8 | 98.5 | 3.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 583.0 | 3.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,166.7 | 1,570.8 | 3.29× faster |
| cumprod | 1,024 elements | 4,507.4 | 1,367.1 | 3.30× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,166.5 | 959.0 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 14,093.7 | 4,266.9 | 3.30× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,041.5 | 3.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,041.5 | 3.32× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,041.0 | 3.32× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,041.0 | 3.32× faster |
| array equal | 3 elements | 781.0 | 235.0 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,183.3 | 354.1 | 3.34× faster |
| Output reuse: argmax | 8 × 3, float64 | 627.1 | 187.5 | 3.34× faster |
| nonzero | 1,024 elements | 2,387.5 | 713.7 | 3.35× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,691.7 | 804.2 | 3.35× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,625.0 | 1,083.0 | 3.35× faster |
| Array protocol: iter | 3 int64 elements | 427.0 | 127.5 | 3.35× faster |
| Output reuse: argmin | 8 × 3, float64 | 622.9 | 185.5 | 3.36× faster |
| all | 1,024 elements | 1,455.6 | 433.0 | 3.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,041.0 | 3.36× faster |
| Output reuse: not equal | 512 × 3, float64 | 966.7 | 287.5 | 3.36× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,729.2 | 1,404.2 | 3.37× faster |
| rollaxis | 1 × 3 | 388.7 | 115.4 | 3.37× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,125.0 | 333.4 | 3.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,041.0 | 604.5 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 542.0 | 3.38× faster |
| rollaxis | 16 × 64 | 389.4 | 115.0 | 3.39× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 562.5 | 166.0 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 958.0 | 3.39× faster |
| array equiv | 1,024 elements | 1,407.7 | 414.8 | 3.39× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 625.0 | 3.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,916.5 | 562.5 | 3.41× faster |
| int64 | scalar 3 | 187.7 | 55.0 | 3.41× faster |
| ix  | 1,024 elements | 1,312.5 | 384.4 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,833.0 | 1,708.0 | 3.42× faster |
| int64 | scalar 1,024 | 187.9 | 55.0 | 3.42× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,225.0 | 1,529.1 | 3.42× faster |
| intp | scalar 3 | 188.1 | 55.0 | 3.42× faster |
| intp | scalar 1,024 | 188.1 | 55.0 | 3.42× faster |
| logical or | 1,024 elements | 1,064.6 | 311.2 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,083.0 | 1,770.5 | 3.44× faster |
| flatnonzero | 1,024 elements | 2,629.2 | 764.6 | 3.44× faster |
| operator.matmul | 1,024 elements | 677.3 | 196.9 | 3.44× faster |
| eye | 2 × 2 | 693.3 | 201.3 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,666.0 | 3.45× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,229.2 | 645.8 | 3.45× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 1,000.0 | 3.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,000.0 | 3.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,000.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 542.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 542.0 | 3.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 541.5 | 3.46× faster |
| in-place power | 3 elements | 291.0 | 84.0 | 3.46× faster |
| full | 1,024 elements | 644.6 | 186.0 | 3.47× faster |
| trace | 32 × 32 | 700.8 | 201.0 | 3.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,250.0 | 1,792.0 | 3.49× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,895.5 | 542.0 | 3.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 275.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,041.0 | 583.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,833.0 | 1,666.0 | 3.50× faster |
| Arguments: index tuple | 8 × 3, float64 | 950.0 | 270.8 | 3.51× faster |
| Output reuse: greater | 512 × 3, float64 | 966.6 | 275.0 | 3.51× faster |
| Array method: any | 3 elements | 723.1 | 205.4 | 3.52× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,533.3 | 435.4 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,166.0 | 1,750.0 | 3.52× faster |
| ix  | 3 elements | 1,295.8 | 367.3 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,125.0 | 1,729.5 | 3.54× faster |
| divmod | 3 elements | 611.7 | 172.7 | 3.54× faster |
| Arguments: index tuple | 512 × 3, float64 | 945.9 | 266.7 | 3.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,104.5 | 1,437.5 | 3.55× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.7 | 279.1 | 3.55× faster |
| Output reuse: less | 512 × 3, float64 | 970.9 | 273.0 | 3.56× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 1,041.0 | 3.56× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.6 | 270.9 | 3.57× faster |
| Output reuse: equal | 512 × 3, float64 | 968.8 | 270.9 | 3.58× faster |
| diff | 3 elements | 1,135.6 | 317.3 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,125.0 | 1,709.0 | 3.58× faster |
| meshgrid | two 32-element vectors | 6,457.5 | 1,799.4 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,542.0 | 1,542.0 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.0 | 1,041.0 | 3.60× faster |
| array equal | 1,024 elements | 1,259.0 | 349.2 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 542.0 | 3.61× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,866.7 | 6,604.1 | 3.61× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,168.8 | 1,983.4 | 3.61× faster |
| where | 1,024 elements | 1,047.1 | 289.7 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,729.0 | 1,584.0 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 1,417.0 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 541.5 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 541.0 | 3.62× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,183.4 | 1,983.4 | 3.62× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,902.1 | 6,574.9 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 583.5 | 3.64× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,768.8 | 1,308.3 | 3.65× faster |
| full like | 1,024 elements | 748.3 | 205.2 | 3.65× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,541.5 | 1,791.0 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,479.5 | 1,500.0 | 3.65× faster |
| Arguments: astype dtype | 512 × 3, float64 | 883.3 | 241.7 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,208.0 | 3.66× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,667.0 | 1,000.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 500.0 | 3.67× faster |
| Output reuse: amax | 512 × 3, float64 | 6,654.2 | 1,812.5 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,812.5 | 1,583.0 | 3.67× faster |
| trace | 1 × 3 | 686.3 | 186.7 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,833.0 | 1,584.0 | 3.68× faster |
| ones | 1,024 elements | 701.3 | 190.3 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,458.5 | 1,750.0 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,679.2 | 454.1 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,854.0 | 1,583.0 | 3.70× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 1,000.0 | 3.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 1,000.0 | 3.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,854.5 | 500.0 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,417.0 | 1,458.5 | 3.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,381.3 | 6,562.5 | 3.72× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,827.0 | 491.7 | 3.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 750.0 | 3.72× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,431.2 | 6,539.6 | 3.74× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,479.5 | 1,729.5 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 417.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,416.5 | 1,708.5 | 3.76× faster |
| identity | 32 × 32 | 1,250.0 | 332.3 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,812.5 | 1,542.0 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,458.0 | 3.77× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,097.9 | 1,875.0 | 3.79× faster |
| take | 3 elements | 592.5 | 156.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,584.0 | 417.0 | 3.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,106.2 | 6,608.3 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,500.0 | 3.83× faster |
| Output reuse: prod | 512 × 3, float64 | 3,845.9 | 1,002.1 | 3.84× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,322.9 | 6,589.6 | 3.84× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,291.6 | 6,575.0 | 3.85× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,487.5 | 1,425.0 | 3.85× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,500.0 | 1,420.9 | 3.87× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 1,042.0 | 3.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 1,042.0 | 3.88× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,500.0 | 6,570.8 | 3.88× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,568.7 | 404.2 | 3.88× faster |
| isneginf | 1,024 elements | 1,139.8 | 293.3 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,187.5 | 1,583.0 | 3.91× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 458.0 | 3.91× faster |
| around | 1,024 elements | 791.9 | 202.3 | 3.91× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,958.0 | 500.0 | 3.92× faster |
| stack | 3 elements | 1,246.6 | 316.0 | 3.94× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,295.9 | 835.4 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,250.0 | 1,583.5 | 3.95× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 514.7 | 130.3 | 3.95× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,285.4 | 831.3 | 3.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,770.5 | 1,458.0 | 3.96× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,813.0 | 458.0 | 3.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,270.5 | 1,583.5 | 3.96× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,125.0 | 1,041.0 | 3.96× faster |
| ravel multi index | 3 elements | 604.8 | 152.5 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,166.5 | 1,542.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,166.0 | 1,041.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 333.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 333.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 333.0 | 4.01× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 583.0 | 145.5 | 4.01× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,808.4 | 700.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 666.5 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.8 | 191.7 | 4.02× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 520.9 | 129.5 | 4.02× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,187.5 | 1,041.0 | 4.02× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 454.4 | 112.5 | 4.04× faster |
| expand dims | 1,024 elements | 937.1 | 231.9 | 4.04× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,650.0 | 408.3 | 4.04× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.2 | 124.8 | 4.05× faster |
| 2D vector addition | indexed row, tuple as left operand | 522.7 | 129.1 | 4.05× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,648.0 | 406.2 | 4.06× faster |
| broadcast shapes | 3 elements | 760.2 | 187.1 | 4.06× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,118.7 | 275.0 | 4.07× faster |
| expand dims | 3 elements | 943.5 | 231.9 | 4.07× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 515.7 | 126.0 | 4.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 458.0 | 4.09× faster |
| round | 1,024 elements | 792.1 | 193.4 | 4.10× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 538.5 | 130.9 | 4.11× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 521.1 | 126.3 | 4.13× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 333.0 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.0 | 625.0 | 4.13× faster |
| broadcast shapes | 1,024 elements | 772.7 | 186.7 | 4.14× faster |
| 2D vector addition | indexed row, tuple as right operand | 522.2 | 125.8 | 4.15× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 543.8 | 130.9 | 4.15× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,542.0 | 1,334.0 | 4.15× faster |
| Arguments: take clip | 512 × 3, float64 | 4,466.7 | 1,075.0 | 4.16× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,541.0 | 1,333.0 | 4.16× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,604.5 | 625.0 | 4.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,093.7 | 502.1 | 4.17× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,164.6 | 279.2 | 4.17× faster |
| integer divide | 3 elements, int64 | 535.7 | 128.3 | 4.18× faster |
| 3D vector addition | indexed row, tuple as left operand | 545.5 | 130.6 | 4.18× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,150.0 | 275.0 | 4.18× faster |
| cumsum | 1,024 elements | 4,454.4 | 1,065.0 | 4.18× faster |
| argmax | 1,024 elements | 1,300.0 | 310.6 | 4.19× faster |
| Output reuse: take | 512 × 3, float64 | 3,891.7 | 929.2 | 4.19× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 527.1 | 125.5 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 612.5 | 145.8 | 4.20× faster |
| Arguments: searchsorted right | 8 elements | 647.9 | 154.1 | 4.20× faster |
| Arguments: ones like shape | 8 × 3, float64 | 808.3 | 191.6 | 4.22× faster |
| identity | 2 × 2 | 926.5 | 219.6 | 4.22× faster |
| integer true divide | 3 elements, int64 | 541.9 | 128.4 | 4.22× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 709.0 | 167.0 | 4.25× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 787.5 | 185.4 | 4.25× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 510.6 | 120.1 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 333.0 | 4.25× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 539.7 | 126.9 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.5 | 333.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| ptp | 1,024 elements | 1,505.0 | 353.3 | 4.26× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,385.4 | 325.0 | 4.26× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,072.9 | 485.4 | 4.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,250.0 | 1,458.5 | 4.29× faster |
| Array method: mean | 1,024 elements | 1,375.8 | 320.0 | 4.30× faster |
| 3D vector addition | indexed row, tuple as right operand | 544.8 | 126.5 | 4.31× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 544.4 | 126.4 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,029.2 | 468.8 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| interp.unordered | 3 elements | 506.0 | 116.7 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 125.0 | 4.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 604.5 | 4.34× faster |
| Array method: sum | 3 elements | 384.6 | 88.3 | 4.36× faster |
| broadcast to | 3 elements | 1,404.2 | 321.7 | 4.36× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 334.0 | 4.37× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 534.7 | 122.2 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,187.5 | 954.1 | 4.39× faster |
| broadcast to | 1,024 elements | 1,413.1 | 321.5 | 4.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 917.0 | 4.41× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,095.8 | 475.0 | 4.41× faster |
| Arguments: full like shape | 8 × 3, float64 | 829.2 | 187.5 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,291.5 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,583.0 | 583.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| interp | 3 elements | 507.7 | 113.8 | 4.46× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,950.0 | 1,104.1 | 4.48× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,312.5 | 291.0 | 4.51× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,542.0 | 562.5 | 4.52× faster |
| vecdot | 3 elements | 473.3 | 104.6 | 4.52× faster |
| integer operator.true divide | 3 elements, int64 | 538.7 | 118.6 | 4.54× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,083.0 | 458.0 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,520.5 | 333.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.5 | 292.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 583.5 | 4.57× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,352.1 | 295.8 | 4.57× faster |
| 2D vector subtraction | existing row, tuple as right operand | 444.4 | 97.2 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 291.5 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 291.5 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.0 | 291.0 | 4.58× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,291.0 | 500.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 145.5 | 4.58× faster |
| meshgrid | two 3-element vectors | 5,867.9 | 1,277.7 | 4.59× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.5 | 750.0 | 4.61× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 334.0 | 4.61× faster |
| zeros like: dtype=int | 512 elements | 808.4 | 175.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,566.7 | 337.5 | 4.64× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,354.5 | 291.5 | 4.65× faster |
| zeros like | 1,024 elements | 798.0 | 171.6 | 4.65× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 583.0 | 125.0 | 4.66× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,916.5 | 625.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 562.5 | 4.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 750.0 | 4.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 375.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,437.5 | 520.5 | 4.68× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 450.4 | 96.1 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,542.0 | 542.0 | 4.69× faster |
| ones like | 1,024 elements | 878.3 | 186.9 | 4.70× faster |
| full | 3 elements | 482.1 | 102.5 | 4.70× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,841.6 | 1,454.1 | 4.71× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,245.9 | 477.1 | 4.71× faster |
| indices | 32 × 32 | 2,086.0 | 443.1 | 4.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.5 | 416.0 | 4.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,375.0 | 292.0 | 4.71× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 447.9 | 94.9 | 4.72× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,104.2 | 445.8 | 4.72× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,583.3 | 545.9 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.0 | 167.0 | 4.74× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,584.0 | 334.0 | 4.74× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| zeros like: dtype=float | 512 elements | 812.5 | 170.9 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.5 | 333.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D vector subtraction | existing row, tuple as left operand | 447.5 | 93.9 | 4.77× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 436.3 | 91.5 | 4.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 917.0 | 4.77× faster |
| matmul | 3 elements | 513.6 | 107.6 | 4.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,187.5 | 458.0 | 4.78× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,677.0 | 6,835.5 | 4.78× faster |
| in-place right shift | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,395.5 | 917.0 | 4.79× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 625.0 | 4.80× faster |
| 2D vector addition | existing row, tuple as right operand | 449.8 | 93.7 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,604.5 | 541.5 | 4.81× faster |
| where | 3 elements | 530.7 | 110.2 | 4.82× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,604.5 | 333.0 | 4.82× faster |
| 2D vector addition | existing row, tuple as left operand | 451.7 | 93.7 | 4.82× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,416.0 | 500.0 | 4.83× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 474.5 | 98.1 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,887.5 | 595.9 | 4.85× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,889.5 | 595.8 | 4.85× faster |
| full like | 3 elements | 586.9 | 121.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,502.0 | 1,133.4 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.0 | 291.5 | 4.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.5 | 583.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,520.5 | 312.5 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 3D vector subtraction | existing row, tuple as left operand | 472.0 | 96.3 | 4.90× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.0 | 542.0 | 4.92× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 312.5 | 4.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,541.5 | 312.5 | 4.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.5 | 312.5 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,542.0 | 312.5 | 4.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 439.0 | 88.9 | 4.94× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 461.1 | 93.1 | 4.95× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 395.5 | 4.95× faster |
| Output reuse: logical xor | 8 × 3, float64 | 929.2 | 187.5 | 4.96× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,895.5 | 584.0 | 4.96× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,862.5 | 979.2 | 4.97× faster |
| repeat | 3 elements | 559.2 | 112.5 | 4.97× faster |
| 3D vector subtraction | existing row, tuple as right operand | 469.8 | 94.5 | 4.97× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,750.0 | 1,958.0 | 4.98× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,341.6 | 670.9 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,459.0 | 292.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,562.5 | 312.5 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,125.0 | 625.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,187.5 | 437.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 541.0 | 5.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 471.7 | 94.2 | 5.01× faster |
| sum | 1,024 elements | 1,049.6 | 209.6 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| Output reuse: logical and | 8 × 3, float64 | 939.6 | 187.5 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| 3D vector addition | existing row, tuple as left operand | 475.4 | 94.7 | 5.02× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,241.7 | 445.8 | 5.03× faster |
| std | 1,024 elements | 5,448.5 | 1,082.7 | 5.03× faster |
| 3D vector addition | existing row, tuple as right operand | 472.7 | 93.8 | 5.04× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,764.6 | 350.0 | 5.04× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,666.6 | 5,870.8 | 5.05× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,583.0 | 312.5 | 5.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.5 | 584.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.0 | 291.0 | 5.08× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,806.2 | 550.0 | 5.10× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 463.6 | 90.7 | 5.11× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,500.0 | 292.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,500.0 | 291.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 458.5 | 5.18× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,641.7 | 316.6 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 458.0 | 5.19× faster |
| integer operator.matmul | 3 elements, int64 | 494.5 | 95.3 | 5.19× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,216.7 | 5,814.5 | 5.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 625.0 | 5.20× faster |
| rad2deg | 1,024 elements | 1,273.7 | 244.8 | 5.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,000.0 | 1,917.0 | 5.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,791.5 | 917.0 | 5.23× faster |
| amax | 1,024 elements | 918.3 | 175.7 | 5.23× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 270.5 | 5.23× faster |
| clip | 1,024 elements | 1,874.0 | 357.9 | 5.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,417.0 | 270.5 | 5.24× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,510.4 | 287.5 | 5.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,416.5 | 459.0 | 5.26× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,417.0 | 458.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D vector cross product | pre-existing rows | 303.1 | 57.4 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| amin | 1,024 elements | 922.0 | 174.4 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 291.0 | 5.30× faster |
| degrees | 1,024 elements | 1,273.5 | 239.9 | 5.31× faster |
| zeros like: dtype=bool | 512 elements | 754.2 | 141.6 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,334.0 | 250.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 125.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 125.0 | 5.34× faster |
| zeros like: dtype=float | 8 elements | 712.5 | 133.3 | 5.35× faster |
| zeros like: dtype=bool | 8 elements | 712.5 | 133.3 | 5.35× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,856.3 | 533.3 | 5.36× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 291.5 | 5.36× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,608.4 | 1,045.8 | 5.36× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,791.5 | 334.0 | 5.36× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 291.0 | 5.37× faster |
| Array method: all | 3 elements | 645.5 | 120.1 | 5.37× faster |
| zeros like: dtype=int | 8 elements | 716.6 | 133.3 | 5.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,389.5 | 443.7 | 5.39× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.0 | 750.0 | 5.39× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.0 | 541.0 | 5.39× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 541.0 | 5.39× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,709.0 | 500.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| Array method: any | 1,024 elements | 1,119.0 | 206.0 | 5.43× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,522.9 | 279.1 | 5.46× faster |
| interp.unordered | 1,024 elements | 52,022.3 | 9,506.9 | 5.47× faster |
| linspace: dtype=float64 | 512 samples | 3,031.3 | 552.1 | 5.49× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,750.5 | 500.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,208.0 | 583.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,209.0 | 583.0 | 5.50× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,537.5 | 279.2 | 5.51× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.7 | 320.8 | 5.51× faster |
| Output reuse: logical or | 8 × 3, float64 | 945.8 | 170.8 | 5.54× faster |
| Output reuse: isneginf | 8 × 3, float64 | 820.8 | 147.9 | 5.55× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,104.5 | 917.0 | 5.57× faster |
| ravel multi index | 1,024 elements | 3,639.2 | 651.3 | 5.59× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 917.0 | 5.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.5 | 417.0 | 5.60× faster |
| Output reuse: sum | 8 × 3, float64 | 1,191.7 | 212.5 | 5.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,041.0 | 541.0 | 5.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,041.0 | 541.0 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 459.0 | 5.63× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,708.0 | 833.0 | 5.65× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 708.0 | 125.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,402.1 | 775.0 | 5.68× faster |
| Output reuse: amin | 512 × 3, float64 | 6,660.4 | 1,162.5 | 5.73× faster |
| argmax | 3 elements | 610.8 | 106.0 | 5.76× faster |
| deg2rad | 1,024 elements | 1,273.4 | 220.4 | 5.78× faster |
| radians | 1,024 elements | 1,274.1 | 220.5 | 5.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 604.5 | 5.79× faster |
| tile | 1,024 elements | 1,861.5 | 319.8 | 5.82× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,208.4 | 379.1 | 5.83× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,417.0 | 583.5 | 5.86× faster |
| fabs | 1,024 elements | 1,286.2 | 219.4 | 5.86× faster |
| Array method: mean | 3 elements | 1,177.9 | 200.6 | 5.87× faster |
| Output reuse: prod | 8 × 3, float64 | 1,150.0 | 195.8 | 5.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,458.0 | 417.0 | 5.89× faster |
| searchsorted | 3 elements | 575.0 | 96.9 | 5.93× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| argmin | 3 elements | 609.2 | 102.3 | 5.96× faster |
| inner | 3 elements | 467.1 | 78.3 | 5.97× faster |
| argwhere | 1,024 elements | 3,781.1 | 633.5 | 5.97× faster |
| operator.matmul | 3 elements | 517.9 | 86.3 | 6.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,514.5 | 416.7 | 6.03× faster |
| hstack | 3 elements | 832.1 | 137.7 | 6.04× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,520.5 | 417.0 | 6.04× faster |
| unique: return index | 512 elements | 13,735.5 | 2,264.6 | 6.07× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,768.8 | 291.6 | 6.07× faster |
| linspace: dtype=int64 | 512 samples | 3,773.0 | 620.8 | 6.08× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,408.4 | 395.8 | 6.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.5 | 375.0 | 6.11× faster |
| Output reuse: amax | 8 × 3, float64 | 1,250.0 | 204.2 | 6.12× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 945.9 | 154.2 | 6.13× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,175.0 | 354.2 | 6.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,312.5 | 375.0 | 6.17× faster |
| around | 3 elements | 621.5 | 99.6 | 6.24× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,562.5 | 250.0 | 6.25× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,108.4 | 177.0 | 6.26× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,333.3 | 529.2 | 6.30× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,895.5 | 458.0 | 6.32× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,583.0 | 250.0 | 6.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,167.0 | 500.0 | 6.33× faster |
| Output reuse: amin | 8 × 3, float64 | 1,233.3 | 193.8 | 6.36× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 458.0 | 6.37× faster |
| Output reuse: all | 8 × 3, float64 | 1,170.8 | 183.3 | 6.39× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,650.0 | 258.3 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.0 | 417.0 | 6.39× faster |
| Output reuse: any | 8 × 3, float64 | 1,172.9 | 183.3 | 6.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,333.0 | 833.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 416.0 | 6.41× faster |
| argsort | 3 elements, non-monotonic | 752.5 | 117.1 | 6.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.5 | 458.0 | 6.46× faster |
| unique: return index | 8 elements | 2,612.5 | 404.2 | 6.46× faster |
| mean | 1,024 elements | 1,574.8 | 242.9 | 6.48× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,709.0 | 416.0 | 6.51× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 458.0 | 6.55× faster |
| diagflat | 32 elements | 2,528.1 | 384.0 | 6.58× faster |
| dot | 3 elements | 364.2 | 55.2 | 6.60× faster |
| 3D vector dot product | pre-existing rows | 364.3 | 55.2 | 6.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 416.0 | 6.61× faster |
| 2D vector dot product | pre-existing rows | 363.6 | 54.5 | 6.67× faster |
| ones | 3 elements | 542.4 | 80.9 | 6.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,958.0 | 292.0 | 6.71× faster |
| Output reuse: all | 512 × 3, float64 | 4,512.5 | 670.8 | 6.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 208.5 | 6.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,450.0 | 358.3 | 6.84× faster |
| Arguments: unique options | 512 elements | 20,200.0 | 2,952.1 | 6.84× faster |
| round | 3 elements | 590.9 | 85.2 | 6.94× faster |
| 3D vector squared length | pre-existing rows | 381.7 | 54.8 | 6.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| squared length | 3 elements | 382.5 | 54.7 | 6.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.5 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,042.0 | 292.0 | 6.99× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.5 | 417.0 | 6.99× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 417.0 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.5 | 208.0 | 7.01× faster |
| ones like | 3 elements | 707.5 | 100.2 | 7.06× faster |
| 2D vector squared length | pre-existing rows | 381.5 | 53.9 | 7.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 458.0 | 7.10× faster |
| isclose | 1,024 elements | 9,651.9 | 1,359.8 | 7.10× faster |
| linspace: dtype=bool | 512 samples | 3,435.4 | 483.3 | 7.11× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,083.0 | 292.0 | 7.13× faster |
| linspace: dtype=int64 | 8 samples | 3,033.3 | 425.0 | 7.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,292.0 | 458.0 | 7.19× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,292.0 | 458.0 | 7.19× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.5 | 7.19× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,729.5 | 1,625.0 | 7.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,333.0 | 459.0 | 7.26× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,775.0 | 1,758.3 | 7.27× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,520.5 | 209.0 | 7.28× faster |
| argmin | 1,024 elements | 1,301.5 | 177.5 | 7.33× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,041.7 | 141.7 | 7.35× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,542.0 | 209.0 | 7.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,581.3 | 1,695.9 | 7.42× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,445.8 | 329.1 | 7.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,587.5 | 1,691.7 | 7.44× faster |
| linspace: dtype=float64 | 8 samples | 2,606.3 | 350.0 | 7.45× faster |
| allclose | 1,024 elements | 10,626.0 | 1,424.2 | 7.46× faster |
| outer | 3 elements | 1,086.5 | 144.8 | 7.50× faster |
| ptp | 3 elements | 1,317.3 | 174.8 | 7.54× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 51,168.7 | 6,783.3 | 7.54× faster |
| vector norm: ord=1, axis=0 | 8 elements | 952.1 | 125.0 | 7.62× faster |
| isposinf | 1,024 elements | 1,468.5 | 192.7 | 7.62× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,500.0 | 195.9 | 7.66× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,125.0 | 145.8 | 7.72× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,833.3 | 2,685.4 | 7.76× faster |
| Arguments: interp period | 8 elements | 5,389.6 | 693.8 | 7.77× faster |
| Array protocol: contains | 1,024 int64 elements | 1,167.6 | 149.4 | 7.82× faster |
| nansum | 1,024 elements, finite/NaN | 4,128.5 | 528.1 | 7.82× faster |
| random.uniform | 3 elements | 1,072.7 | 136.5 | 7.86× faster |
| cumsum | 3 elements | 857.5 | 109.0 | 7.87× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,641.6 | 208.3 | 7.88× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,652.1 | 208.4 | 7.93× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| prod | 3 elements | 837.5 | 104.0 | 8.05× faster |
| linspace: retstep=True | 512 samples | 2,860.4 | 354.2 | 8.08× faster |
| outer | 1,024 elements | 8,675.2 | 1,074.0 | 8.08× faster |
| squared distance | 3 elements | 622.8 | 77.0 | 8.09× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,687.5 | 208.0 | 8.11× faster |
| 3D vector squared distance | pre-existing rows | 625.6 | 77.0 | 8.12× faster |
| zeros like | 3 elements | 634.0 | 77.7 | 8.16× faster |
| Output reuse: any | 512 × 3, float64 | 4,189.6 | 512.5 | 8.17× faster |
| linspace: endpoint=False | 512 samples | 2,675.0 | 325.0 | 8.23× faster |
| linspace: dtype=bool | 8 samples | 2,787.5 | 337.5 | 8.26× faster |
| cross | 1,024 × 3 | 14,866.7 | 1,788.2 | 8.31× faster |
| isneginf | 3 elements | 797.5 | 95.8 | 8.32× faster |
| cumprod | 3 elements | 822.1 | 98.4 | 8.35× faster |
| linspace: retstep=True | 8 samples | 2,445.8 | 291.7 | 8.38× faster |
| 2D vector squared distance | pre-existing rows | 624.4 | 74.3 | 8.40× faster |
| diagflat | 3 elements | 2,223.8 | 264.6 | 8.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,166.0 | 375.0 | 8.44× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,091.7 | 129.2 | 8.45× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,233.3 | 145.8 | 8.46× faster |
| indices | 2 × 2 | 1,496.7 | 176.9 | 8.46× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,187.5 | 375.0 | 8.50× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,708.0 | 1,375.0 | 8.51× faster |
| linspace: endpoint=False | 8 samples | 2,250.0 | 258.3 | 8.71× faster |
| any | 3 elements | 1,097.7 | 124.4 | 8.82× faster |
| Arguments: index memoryview | 8 × 3, float64 | 966.7 | 108.4 | 8.92× faster |
| 3D vector distance | pre-existing rows | 945.3 | 103.3 | 9.15× faster |
| interp.periodic | 3 elements | 5,352.7 | 578.3 | 9.26× faster |
| distance | 3 elements | 954.9 | 103.1 | 9.26× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,206.2 | 129.2 | 9.34× faster |
| amax | 3 elements | 823.8 | 87.7 | 9.39× faster |
| 2D vector distance | pre-existing rows | 942.6 | 100.2 | 9.41× faster |
| linspace | 1,024 elements | 2,991.6 | 316.6 | 9.45× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,154.2 | 225.0 | 9.57× faster |
| sum | 3 elements | 852.4 | 88.9 | 9.59× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,416.0 | 250.0 | 9.66× faster |
| clip | 3 elements | 1,153.9 | 119.4 | 9.66× faster |
| amin | 3 elements | 824.0 | 85.2 | 9.67× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,179.2 | 225.0 | 9.69× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,816.7 | 185.5 | 9.79× faster |
| roll | 1,024 elements | 3,492.7 | 354.2 | 9.86× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,167.0 | 625.0 | 9.87× faster |
| Output reuse: mean | 8 × 3, float64 | 2,104.2 | 212.5 | 9.90× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,708.4 | 164.6 | 10.38× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,391.7 | 708.3 | 10.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,125.0 | 583.0 | 10.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,125.0 | 583.0 | 10.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,125.0 | 583.0 | 10.51× faster |
| random.randint | 3 elements | 2,189.8 | 206.5 | 10.60× faster |
| isposinf | 3 elements | 1,014.0 | 95.6 | 10.61× faster |
| 3D vector length (norm) | pre-existing rows | 677.7 | 61.7 | 10.98× faster |
| linalg.norm | 3 elements | 678.7 | 61.7 | 11.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,417.0 | 583.0 | 11.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,479.5 | 584.0 | 11.10× faster |
| mean | 3 elements | 1,357.7 | 122.3 | 11.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 584.0 | 11.13× faster |
| 2D vector length (norm) | pre-existing rows | 677.3 | 60.7 | 11.16× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,520.5 | 583.0 | 11.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 209.0 | 11.36× faster |
| nansum | 3 elements, finite/NaN | 2,094.6 | 180.2 | 11.62× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,054.2 | 1,270.8 | 11.85× faster |
| any | 1,024 elements | 1,484.2 | 124.4 | 11.93× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,587.5 | 212.5 | 12.18× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,487.5 | 120.8 | 12.31× faster |
| Output reuse: var | 8 × 3, float64 | 5,058.3 | 408.3 | 12.39× faster |
| unique: return counts | 8 elements | 4,441.7 | 354.2 | 12.54× faster |
| all | 3 elements | 1,073.5 | 84.9 | 12.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,812.5 | 458.0 | 12.69× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,333.3 | 183.4 | 12.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,833.5 | 458.0 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,854.5 | 458.0 | 12.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,333.0 | 416.5 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,875.0 | 458.0 | 12.83× faster |
| roll | 3 elements | 3,311.3 | 255.6 | 12.96× faster |
| Output reuse: std | 8 × 3, float64 | 5,350.0 | 408.4 | 13.10× faster |
| linalg.det | 3 × 3 | 1,447.4 | 110.4 | 13.11× faster |
| determinant | 3 × 3 | 1,453.8 | 110.4 | 13.17× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,633.4 | 570.8 | 13.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,146.0 | 458.0 | 13.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,229.5 | 458.0 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,249.5 | 458.0 | 13.65× faster |
| argwhere | 3 elements | 1,267.1 | 91.5 | 13.85× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,850.0 | 133.4 | 13.87× faster |
| Arguments: unique equal nan | 8 elements | 4,397.9 | 316.7 | 13.89× faster |
| normalize | 3 elements | 1,079.5 | 77.2 | 13.98× faster |
| tile | 3 elements | 1,614.6 | 115.2 | 14.02× faster |
| linspace | 3 elements | 2,297.1 | 163.6 | 14.04× faster |
| 3D vector normalization | pre-existing rows | 1,111.8 | 76.4 | 14.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,125.0 | 417.0 | 14.69× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,837.6 | 462.5 | 14.78× faster |
| 2D vector normalization | pre-existing rows | 1,110.5 | 74.9 | 14.83× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,959.0 | 333.5 | 14.87× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,979.5 | 333.0 | 14.95× faster |
| Arguments: unique options | 8 elements | 7,683.4 | 510.4 | 15.05× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,233.3 | 341.6 | 15.32× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,777.1 | 825.0 | 15.49× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,079.2 | 1,725.0 | 15.70× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,583.5 | 354.5 | 15.75× faster |
| Arguments: var correction | 8 × 3, float64 | 5,162.5 | 327.1 | 15.78× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,452.1 | 1,706.2 | 16.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,396.0 | 334.0 | 16.16× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,070.8 | 312.5 | 16.23× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,437.5 | 334.0 | 16.28× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,458.0 | 334.0 | 16.34× faster |
| nanmin | 3 elements, finite/NaN | 1,505.4 | 92.1 | 16.35× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,872.9 | 1,700.0 | 16.40× faster |
| nanmax | 3 elements, finite/NaN | 1,505.6 | 91.2 | 16.51× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,966.6 | 1,679.2 | 16.65× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,797.9 | 1,662.5 | 16.72× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,520.9 | 325.0 | 16.99× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,393.7 | 312.5 | 17.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 333.0 | 17.27× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,791.0 | 334.0 | 17.34× faster |
| Arguments: std correction | 8 × 3, float64 | 5,472.9 | 314.5 | 17.40× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,662.5 | 1,454.2 | 17.65× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,868.7 | 1,439.6 | 17.97× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,368.7 | 712.5 | 18.76× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,860.4 | 1,429.2 | 18.79× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,952.1 | 1,412.5 | 19.08× faster |
| Array protocol: contains | 3 int64 elements | 973.0 | 50.5 | 19.27× faster |
| unique | 3 elements | 3,791.0 | 185.9 | 20.39× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,983.7 | 1,525.6 | 24.90× faster |
| std | 3 elements | 4,692.1 | 169.8 | 27.63× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,983.3 | 575.0 | 27.80× faster |
| unique: axis=0, return index | 8 × 2 | 13,091.6 | 445.8 | 29.37× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,268.8 | 612.5 | 29.83× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,989.6 | 5,406.2 | 31.81× faster |
| unique: axis=0, return counts | 512 × 2 | 126,416.7 | 3,964.5 | 31.89× faster |
| unique: axis=0, return counts | 8 × 2 | 14,875.0 | 454.2 | 32.75× faster |
| isclose | 3 elements | 7,371.3 | 213.3 | 34.56× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,606.3 | 4,012.5 | 35.29× faster |
| unique: axis=0, return index | 512 × 2 | 134,272.9 | 3,435.4 | 39.09× faster |
| allclose | 3 elements | 8,292.5 | 122.3 | 67.80× faster |
| cross | 3 elements | 9,524.6 | 81.3 | 117.15× faster |
| 3D vector cross product | pre-existing rows | 9,542.8 | 81.4 | 117.23× faster |
| Array protocol: repr | 3 int64 elements | 10,007.3 | 81.5 | 122.79× faster |
| coplanar | 4 points | 11,805.8 | 49.2 | 239.96× faster |
| coplanar | 1,024 points | 697,628.3 | 1,081.3 | 645.18× faster |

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

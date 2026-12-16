# nvarray full benchmark (arm64, darwin)

**2026-12-16 00:10 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1923/1997**
Median nvarray vs NumPy: **2.77× faster** · Average nvarray vs NumPy: **4.42× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, contiguous | 2,666.0 | 5,250.0 | 1.97× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 875.0 | 1.75× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,760.4 | 5,877.1 | 1.56× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,417.0 | 11,542.0 | 1.56× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 3,500.0 | 5,250.0 | 1.50× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,667.0 | 11,500.0 | 1.50× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,520.5 | 11,250.0 | 1.50× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, reversed | 3,542.0 | 5,229.5 | 1.48× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,791.5 | 11,250.0 | 1.44× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 3,766.7 | 5,120.8 | 1.36× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.2 | 412.5 | 1.36× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 3,768.7 | 5,004.2 | 1.33× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,604.5 | 12,666.0 | 1.32× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 4,708.4 | 5,950.0 | 1.26× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,125.0 | 11,520.5 | 1.26× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,375.0 | 11,708.0 | 1.25× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,416.0 | 11,645.5 | 1.24× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, reversed | 708.0 | 875.0 | 1.24× slower |
| log **NumPy wins** | 1,024 elements | 3,246.0 | 3,999.0 | 1.23× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,375.0 | 11,500.0 | 1.23× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 4,750.0 | 5,735.4 | 1.21× slower |
| sin **NumPy wins** | 1,024 elements | 2,772.6 | 3,334.1 | 1.20× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,709.0 | 11,645.5 | 1.20× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,125.0 | 12,125.0 | 1.20× slower |
| cos **NumPy wins** | 1,024 elements | 2,849.1 | 3,410.9 | 1.20× slower |
| log2 **NumPy wins** | 1,024 elements | 3,239.2 | 3,857.5 | 1.19× slower |
| 2D sin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 458.0 | 541.0 | 1.18× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,375.0 | 12,125.0 | 1.17× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,089.8 | 5,918.3 | 1.16× slower |
| 2D log2 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 542.0 | 625.0 | 1.15× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 5,195.9 | 5,950.0 | 1.15× slower |
| 2D cos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 458.5 | 520.5 | 1.14× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 4,527.1 | 5,125.0 | 1.13× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,354.5 | 11,708.0 | 1.13× slower |
| log10 **NumPy wins** | 1,024 elements | 3,571.9 | 3,996.9 | 1.12× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 4,702.1 | 5,204.2 | 1.11× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 312.5 | 345.8 | 1.11× slower |
| Output reuse: arcsinh **NumPy wins** | 8 × 3, float64 | 412.5 | 454.2 | 1.10× slower |
| exp **NumPy wins** | 1,024 elements | 2,750.6 | 2,992.3 | 1.09× slower |
| expm1 **NumPy wins** | 1,024 elements | 3,232.1 | 3,498.1 | 1.08× slower |
| 2D sinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.0 | 583.0 | 1.08× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 542.0 | 583.5 | 1.08× slower |
| sinh **NumPy wins** | 1,024 elements | 3,434.0 | 3,660.2 | 1.07× slower |
| Output reuse: log10 **NumPy wins** | 8 × 3, float64 | 320.8 | 341.7 | 1.07× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,968.8 | 4,212.5 | 1.06× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 22,084.0 | 23,417.0 | 1.06× slower |
| Output reuse: log2 **NumPy wins** | 8 × 3, float64 | 312.5 | 331.2 | 1.06× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,292.0 | 13,020.5 | 1.06× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,875.0 | 12,520.5 | 1.05× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 22,292.0 | 23,395.5 | 1.05× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, transposed-strided | 2,625.0 | 2,750.0 | 1.05× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,106.2 | 8,479.2 | 1.05× slower |
| 2D arcsinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 917.0 | 958.0 | 1.04× slower |
| 2D tan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 520.5 | 1.04× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 10,668.8 | 11,087.5 | 1.04× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,125.0 | 12,500.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 58.5 | 60.2 | 1.03× slower |
| Output reuse: expm1 **NumPy wins** | 8 × 3, float64 | 312.5 | 320.9 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 58.7 | 60.2 | 1.03× slower |
| Output reuse: sinh **NumPy wins** | 8 × 3, float64 | 320.9 | 329.1 | 1.03× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 2,667.0 | 2,729.5 | 1.02× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,709.0 | 13,000.0 | 1.02× slower |
| arcsinh **NumPy wins** | 1,024 elements | 7,260.2 | 7,402.3 | 1.02× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 8,208.5 | 8,354.5 | 1.02× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 333.3 | 337.5 | 1.01× slower |
| sin out **NumPy wins** | 512 elements | 1,775.0 | 1,795.8 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,672.5 | 7,752.9 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,675.1 | 7,753.6 | 1.01× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 8,458.5 | 8,541.0 | 1.01× slower |
| 2D expm1 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.0 | 542.0 | 1.00× slower |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 583.0 | 583.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| ascontiguousarray | 1,024 elements | 59.4 | 59.4 | same speed |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 583.5 | 1.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 583.0 | 1.00× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,475.0 | 5,448.0 | 1.00× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 343.8 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.7 | 9,958.3 | 1.01× faster |
| ascontiguousarray | 3 elements | 59.8 | 59.2 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,104.1 | 11,929.2 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 210.6 | 207.5 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.5 | 12,979.0 | 1.03× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,304.1 | 3,191.7 | 1.04× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,833.4 | 5,616.7 | 1.04× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,458.3 | 3,329.2 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,834.0 | 9,458.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 9,250.0 | 1.04× faster |
| tan | 1,024 elements | 3,562.1 | 3,415.1 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,604.5 | 13,000.0 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.5 | 8,292.0 | 1.05× faster |
| arctan | 1,024 elements | 3,980.4 | 3,774.6 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,708.0 | 8,250.0 | 1.06× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,223.0 | 5,870.9 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 209.5 | 197.3 | 1.06× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 325.0 | 1.06× faster |
| arccos | 1,024 elements | 4,171.2 | 3,910.7 | 1.07× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 583.0 | 1.07× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.8 | 900.0 | 1.08× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.8 | 893.7 | 1.09× faster |
| Output reuse: sin | 8 × 3, float64 | 308.4 | 283.3 | 1.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,729.5 | 1,583.0 | 1.09× faster |
| Array method: tolist | 3 elements | 111.6 | 101.9 | 1.10× faster |
| Array method: tobytes | 3 elements | 84.5 | 76.8 | 1.10× faster |
| divmod | 1,024 elements | 5,250.2 | 4,761.3 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,051.7 | 10,903.8 | 1.11× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,843.8 | 7,068.8 | 1.11× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 279.2 | 1.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,625.0 | 9,458.0 | 1.12× faster |
| arctan2 | 1,024 elements | 6,827.1 | 6,075.8 | 1.12× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,250.0 | 11,791.5 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,384.2 | 46,560.4 | 1.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,541.5 | 1.14× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.4 | 5,862.5 | 1.14× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,792.0 | 3,333.0 | 1.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 8,333.0 | 1.14× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 584.0 | 1.14× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 295.8 | 1.14× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.5 | 11,770.5 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,617.1 | 51,248.8 | 1.14× faster |
| log1p | 1,024 elements | 4,495.0 | 3,925.2 | 1.15× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,683.5 | 58,217.5 | 1.15× faster |
| Output reuse: tan | 8 × 3, float64 | 320.8 | 279.2 | 1.15× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,791.0 | 3,292.0 | 1.15× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 7,917.0 | 1.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,167.0 | 1,875.0 | 1.16× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 7,916.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,246.1 | 1,076.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,437.5 | 2,104.5 | 1.16× faster |
| hypot | 1,024 elements | 2,274.9 | 1,961.7 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,546.7 | 38,253.7 | 1.16× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,516.6 | 1,298.0 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 1,917.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,459.0 | 2,084.0 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,300.0 | 5,320.8 | 1.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,375.0 | 2,850.0 | 1.18× faster |
| Array method: transpose | 3 elements | 155.4 | 131.2 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.4 | 7,329.1 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,479.5 | 2,083.5 | 1.19× faster |
| Array method: transpose | 1,024 elements | 157.7 | 132.1 | 1.19× faster |
| floor divide | 1,024 elements | 5,159.0 | 4,312.9 | 1.20× faster |
| vecdot | 1,024 elements | 622.3 | 520.2 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,520.5 | 2,104.5 | 1.20× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 7,216.6 | 1.21× faster |
| random.seed | seed value | 1,483.8 | 1,223.3 | 1.21× faster |
| Output reuse: stack | 512 × 3, float64 | 6,129.2 | 5,041.6 | 1.22× faster |
| Output reuse: isinf | 512 × 3, float64 | 420.9 | 345.8 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.5 | 1,916.5 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.5 | 958.0 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,756.2 | 5,545.8 | 1.22× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.6 | 341.7 | 1.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,125.0 | 8,292.0 | 1.22× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.3 | 612.5 | 1.24× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 958.0 | 770.5 | 1.24× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 7,917.0 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,753.5 | 1,397.5 | 1.25× faster |
| Array method: ravel | 3 elements | 98.7 | 78.6 | 1.26× faster |
| Array method: ravel | 1,024 elements | 98.7 | 78.6 | 1.26× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.4 | 87.5 | 1.26× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 345.8 | 1.27× faster |
| fromiter | 1,024 elements | 11,804.2 | 9,321.2 | 1.27× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,354.1 | 1,066.7 | 1.27× faster |
| arcsin | 1,024 elements | 4,507.1 | 3,544.2 | 1.27× faster |
| Arguments: fromiter count | 512 Python integers | 6,100.0 | 4,779.1 | 1.28× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,752.0 | 5,270.9 | 1.28× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 583.0 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.6 | 132.3 | 1.29× faster |
| mod | 1,024 elements | 5,137.0 | 3,960.2 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.3 | 101.0 | 1.30× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,083.0 | 833.0 | 1.30× faster |
| Array method: reshape | 1,024 elements | 144.4 | 110.1 | 1.31× faster |
| remainder | 1,024 elements | 5,234.6 | 3,981.8 | 1.31× faster |
| concatenate | 3 elements | 381.5 | 289.0 | 1.32× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 191.6 | 1.33× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 4,145.5 | 1.33× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.9 | 204.1 | 1.33× faster |
| zeros | 1,024 elements | 232.5 | 175.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,381.2 | 11,541.7 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 500.0 | 1.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,416.7 | 11,537.5 | 1.34× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,591.6 | 11,662.5 | 1.34× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,625.0 | 7,917.0 | 1.34× faster |
| squeeze | 1 × 3 | 195.2 | 143.8 | 1.36× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,179.2 | 862.5 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,478.6 | 1,080.1 | 1.37× faster |
| Output reuse: isfinite | 512 × 3, float64 | 406.3 | 295.9 | 1.37× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 812.5 | 591.7 | 1.37× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,292.0 | 3,125.0 | 1.37× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 810.5 | 587.5 | 1.38× faster |
| concatenate | 1,024 elements | 681.7 | 493.8 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,417.0 | 1,750.0 | 1.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,417.0 | 1,750.0 | 1.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,750.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 542.0 | 1.38× faster |
| Output reuse: logical not | 512 × 3, float64 | 793.7 | 570.8 | 1.39× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,437.5 | 1,750.0 | 1.39× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.6 | 316.6 | 1.39× faster |
| left shift | 1,024 elements | 460.8 | 329.5 | 1.40× faster |
| right shift | 1,024 elements | 488.3 | 348.8 | 1.40× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 312.5 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,458.0 | 1,750.0 | 1.40× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,917.0 | 6,333.0 | 1.41× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.4 | 183.4 | 1.41× faster |
| float64 | scalar 1,024 | 87.3 | 61.9 | 1.41× faster |
| Output reuse: floor | 512 × 3, float64 | 441.6 | 312.5 | 1.41× faster |
| float64 | scalar 3 | 87.5 | 61.9 | 1.41× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.5 | 6,333.0 | 1.41× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,979.5 | 6,333.0 | 1.42× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,312.5 | 1.43× faster |
| integer maximum | 1,024 elements, int64 | 508.2 | 356.4 | 1.43× faster |
| integer minimum | 1,024 elements, int64 | 508.5 | 356.6 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 583.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 583.0 | 1.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 2,125.0 | 1.43× faster |
| Output reuse: round | 512 × 3, float64 | 797.9 | 556.2 | 1.43× faster |
| true divide | 1,024 elements | 479.0 | 333.0 | 1.44× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,062.5 | 2,125.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 2,042.0 | 1.45× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 2,125.0 | 1.45× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,084.0 | 2,125.0 | 1.45× faster |
| operator.left shift | 1,024 elements | 474.0 | 326.2 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,043.4 | 1,405.4 | 1.45× faster |
| operator.right shift | 1,024 elements | 504.8 | 346.4 | 1.46× faster |
| divide | 1,024 elements | 485.5 | 332.6 | 1.46× faster |
| Output reuse: divmod | 8 × 3, float64 | 825.0 | 562.5 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,042.0 | 1.47× faster |
| frombuffer.writable | 3 elements | 139.8 | 94.4 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,599.3 | 1,079.5 | 1.48× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 834.0 | 562.5 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,568.1 | 1,054.5 | 1.49× faster |
| atleast 1d | 3 elements | 161.0 | 108.1 | 1.49× faster |
| atleast 1d | 1,024 elements | 161.7 | 108.1 | 1.50× faster |
| nvarray | 1,024 elements | 237.0 | 158.2 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 584.0 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,714.6 | 2,479.2 | 1.50× faster |
| frombuffer.writable | 1,024 elements | 141.5 | 94.4 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 500.0 | 1.50× faster |
| sqrt out | 512 elements | 425.0 | 283.3 | 1.50× faster |
| sqrt | 1,024 elements | 595.0 | 395.3 | 1.51× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 287.5 | 1.51× faster |
| Array method: reshape | 3 elements | 144.1 | 95.5 | 1.51× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 687.5 | 1.51× faster |
| logical xor | 1,024 elements | 976.2 | 644.9 | 1.51× faster |
| Output reuse: abs | 512 × 3, float64 | 441.7 | 291.7 | 1.51× faster |
| Output reuse: negative | 512 × 3, float64 | 441.7 | 291.6 | 1.51× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 216.6 | 1.52× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 216.6 | 1.52× faster |
| flip | 1,024 elements | 272.1 | 177.5 | 1.53× faster |
| flip | 3 elements | 272.1 | 177.3 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.0 | 2,250.0 | 1.54× faster |
| Output reuse: invert | 512 × 3, int64 | 429.2 | 279.2 | 1.54× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 541.0 | 1.54× faster |
| operator.divmod | 1,024 elements | 2,198.3 | 1,423.4 | 1.54× faster |
| repeat | 1,024 elements | 1,272.1 | 823.1 | 1.55× faster |
| integer divmod | 1,024 elements, int64 | 2,224.1 | 1,438.9 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,542.0 | 2,291.0 | 1.55× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 6,333.0 | 1.55× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 6,312.5 | 1.55× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 241.7 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| subtract | 1,024 elements | 451.6 | 290.2 | 1.56× faster |
| maximum | 1,024 elements | 498.5 | 320.3 | 1.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 2,083.0 | 1.56× faster |
| Output reuse: radians | 8 × 3, float64 | 266.7 | 170.9 | 1.56× faster |
| sin out | 8 elements | 266.6 | 170.8 | 1.56× faster |
| Arguments: fromiter count | 8 Python integers | 439.6 | 281.2 | 1.56× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,521.0 | 3,520.5 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,645.5 | 2,958.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,084.0 | 1,958.0 | 1.58× faster |
| multiply | 1,024 elements | 456.9 | 289.3 | 1.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,291.5 | 2,083.0 | 1.58× faster |
| add | 1,024 elements | 458.0 | 289.8 | 1.58× faster |
| minimum | 1,024 elements | 498.7 | 315.2 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 566.7 | 1.59× faster |
| prod | 1,024 elements | 2,157.9 | 1,357.3 | 1.59× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,583.0 | 2,250.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 1,333.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,792.0 | 1,750.0 | 1.60× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,250.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,833.0 | 1,770.5 | 1.60× faster |
| empty | 1,024 elements | 145.4 | 90.8 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 416.5 | 1.60× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 158.3 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,812.5 | 1,750.0 | 1.61× faster |
| Array protocol: unpickle | 3 int64 elements | 1,891.1 | 1,170.1 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,166.0 | 1,958.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 541.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 541.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,312.5 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,833.5 | 1,750.0 | 1.62× faster |
| var | 1,024 elements | 5,140.6 | 3,174.0 | 1.62× faster |
| iterable | 1,024 elements | 96.7 | 59.4 | 1.63× faster |
| Output reuse: power | 8 × 3, float64 | 583.3 | 358.3 | 1.63× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 270.5 | 166.0 | 1.63× faster |
| iterable | 3 elements | 96.5 | 59.2 | 1.63× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,416.5 | 6,375.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,833.0 | 1.64× faster |
| isinf | 1,024 elements | 381.9 | 232.3 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,416.5 | 6,333.5 | 1.64× faster |
| isnan | 1,024 elements | 383.3 | 232.5 | 1.65× faster |
| random.randint | 1,024 elements | 8,505.8 | 5,158.3 | 1.65× faster |
| nvarray | 3 elements | 122.9 | 74.5 | 1.65× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 479.5 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 683.3 | 412.5 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.0 | 1,833.5 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,042.0 | 1,833.5 | 1.66× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,102.1 | 1,266.7 | 1.66× faster |
| zeros | 3 elements | 125.4 | 75.5 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.5 | 500.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 250.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 250.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 250.0 | 1.67× faster |
| array | 3 elements | 223.2 | 133.8 | 1.67× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 648.0 | 387.5 | 1.67× faster |
| var | 3 elements | 4,403.3 | 2,631.5 | 1.67× faster |
| square | 3 elements | 230.6 | 137.7 | 1.67× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 387.5 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,083.0 | 1,833.5 | 1.68× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 648.0 | 383.4 | 1.69× faster |
| empty | 3 elements | 119.5 | 70.7 | 1.69× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,177.0 | 1,287.5 | 1.69× faster |
| frombuffer | 1,024 elements | 157.5 | 93.1 | 1.69× faster |
| frombuffer | 3 elements | 157.3 | 92.9 | 1.69× faster |
| square | 1,024 elements | 398.7 | 235.2 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 417.0 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 417.0 | 1.70× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 722.9 | 425.0 | 1.70× faster |
| pow | 3 elements | 275.9 | 162.2 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 416.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,688.0 | 2,750.0 | 1.70× faster |
| sqrt out | 8 elements | 241.7 | 141.7 | 1.71× faster |
| Array method: copy | 1,024 elements | 344.1 | 201.3 | 1.71× faster |
| integer mod | 1,024 elements, int64 | 1,825.3 | 1,065.5 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,750.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.0 | 1,770.5 | 1.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 375.0 | 1.72× faster |
| integer remainder | 1,024 elements, int64 | 1,839.2 | 1,064.1 | 1.73× faster |
| Array method: flatten | 1,024 elements | 344.3 | 199.0 | 1.73× faster |
| power | 3 elements | 276.1 | 159.4 | 1.73× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,042.1 | 1,753.8 | 1.73× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 143.8 | 1.74× faster |
| around.decimals | 1,024 elements | 1,934.0 | 1,111.5 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,375.0 | 5,375.0 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,375.0 | 5,375.0 | 1.74× faster |
| trunc | 3 elements | 235.8 | 135.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 291.0 | 166.5 | 1.75× faster |
| ndim | 3 elements | 123.1 | 70.4 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 150.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 166.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 166.5 | 1.75× faster |
| trunc | 1,024 elements | 407.5 | 232.1 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.5 | 166.0 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.5 | 166.0 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,750.0 | 5,542.0 | 1.76× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 156.3 | 1.76× faster |
| ndim | 1,024 elements | 124.4 | 70.6 | 1.76× faster |
| round.decimals | 1,024 elements | 1,955.0 | 1,109.2 | 1.76× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 245.8 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,771.0 | 5,542.0 | 1.76× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 141.7 | 1.76× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 145.8 | 1.77× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,252.1 | 704.1 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.6 | 304.1 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,041.6 | 5,618.7 | 1.79× faster |
| Output reuse: right shift | 512 × 3, int64 | 647.9 | 362.5 | 1.79× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,848.0 | 1,033.5 | 1.79× faster |
| interp | 1,024 elements | 4,869.0 | 2,721.0 | 1.79× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 141.7 | 1.79× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 141.6 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,562.5 | 2,541.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 417.0 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 417.0 | 1.80× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,852.1 | 17,152.1 | 1.80× faster |
| Output reuse: positive | 8 × 3, float64 | 262.5 | 145.8 | 1.80× faster |
| Arguments: take clip | 8 × 3, float64 | 735.5 | 408.4 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| fromiter | 3 elements | 360.6 | 199.4 | 1.81× faster |
| arange | 1,024 elements | 417.9 | 230.5 | 1.81× faster |
| logical not | 1,024 elements | 637.1 | 351.2 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,687.5 | 2,583.0 | 1.81× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.4 | 183.4 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 645.5 | 354.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,708.0 | 2,583.5 | 1.82× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 141.7 | 1.82× faster |
| Array method: flatten | 3 elements | 175.6 | 96.3 | 1.82× faster |
| linalg.norm | 1,024 elements | 827.2 | 453.4 | 1.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.2 | 358.4 | 1.83× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 287.5 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 916.0 | 500.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 375.0 | 1.83× faster |
| Array method: copy | 3 elements | 171.6 | 93.1 | 1.84× faster |
| fmin | 1,024 elements | 506.2 | 274.2 | 1.85× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 770.5 | 417.0 | 1.85× faster |
| isfinite | 1,024 elements | 375.0 | 202.5 | 1.85× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 416.0 | 1.85× faster |
| where(condition): 1d | 8 elements | 262.5 | 141.7 | 1.85× faster |
| fmax | 1,024 elements | 510.0 | 275.2 | 1.85× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 818.8 | 441.7 | 1.85× faster |
| diagonal | 32 × 32 | 402.5 | 216.7 | 1.86× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.8 | 441.7 | 1.86× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.8 | 441.7 | 1.86× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.9 | 441.6 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,520.5 | 5,625.0 | 1.87× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,450.0 | 16,793.8 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 133.4 | 1.87× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 133.4 | 1.87× faster |
| Arguments: bincount weights | 8 elements | 352.1 | 187.5 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 137.5 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,550.0 | 825.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.4 | 137.5 | 1.88× faster |
| diagonal | 1 × 3 | 405.2 | 215.4 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 354.5 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 354.5 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,625.0 | 2,458.0 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,125.0 | 5,354.5 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,209.0 | 1,167.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,396.0 | 1,792.0 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.0 | 417.0 | 1.90× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.9 | 247.9 | 1.90× faster |
| floor | 1,024 elements | 404.6 | 212.9 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 416.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 459.0 | 1.91× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 458.0 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,520.5 | 5,500.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,125.0 | 5,292.0 | 1.91× faster |
| ceil | 1,024 elements | 406.5 | 212.4 | 1.91× faster |
| mod | 3 elements | 276.9 | 144.5 | 1.92× faster |
| Output reuse: add | 512 × 3, float64 | 604.1 | 314.6 | 1.92× faster |
| Output reuse: take | 8 × 3, float64 | 1,025.0 | 533.3 | 1.92× faster |
| fmin.different | 1,024 elements | 482.1 | 250.8 | 1.92× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 472.9 | 245.9 | 1.92× faster |
| Output reuse: remainder | 8 × 3, float64 | 537.5 | 279.1 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,125.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,167.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,584.0 | 2,375.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,750.0 | 2,458.0 | 1.93× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 475.0 | 245.8 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,792.0 | 2,479.5 | 1.93× faster |
| Output reuse: subtract | 512 × 3, float64 | 604.2 | 312.5 | 1.93× faster |
| Output reuse: multiply | 512 × 3, float64 | 604.2 | 312.5 | 1.93× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,520.5 | 2,334.0 | 1.94× faster |
| atleast 2d | 1,024 elements | 304.6 | 157.1 | 1.94× faster |
| arange | 3 elements | 257.1 | 132.6 | 1.94× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 354.5 | 1.94× faster |
| integer add | 1,024 elements, int64 | 452.0 | 233.0 | 1.94× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 375.0 | 1.95× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 375.0 | 1.95× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 375.0 | 1.95× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 308.3 | 158.4 | 1.95× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 308.3 | 158.3 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 839.8 | 431.2 | 1.95× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 395.5 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 1,792.0 | 1.95× faster |
| bitwise or | 1,024 elements | 450.2 | 230.3 | 1.95× faster |
| rint | 1,024 elements | 406.9 | 207.9 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,042.0 | 1.96× faster |
| atleast 2d | 3 elements | 306.2 | 156.2 | 1.96× faster |
| bitwise and | 1,024 elements | 450.9 | 230.0 | 1.96× faster |
| Arguments: take wrap | 8 × 3, float64 | 752.0 | 383.4 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,209.0 | 1,125.0 | 1.96× faster |
| subtract | 3 elements | 258.5 | 131.6 | 1.96× faster |
| bitwise xor | 1,024 elements | 451.6 | 229.6 | 1.97× faster |
| size | 3 elements | 145.6 | 74.0 | 1.97× faster |
| bincount | 3 elements | 235.0 | 119.4 | 1.97× faster |
| multiply | 3 elements | 254.5 | 129.3 | 1.97× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.8 | 137.5 | 1.97× faster |
| size | 1,024 elements | 145.2 | 73.7 | 1.97× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.1 | 154.2 | 1.97× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,604.5 | 2,334.0 | 1.97× faster |
| empty like | 3 elements | 178.1 | 90.2 | 1.97× faster |
| integer subtract | 1,024 elements, int64 | 451.4 | 228.6 | 1.97× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,918.7 | 17,154.1 | 1.98× faster |
| add | 3 elements | 260.6 | 131.7 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,084.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| normalize | 1,024 elements | 1,473.9 | 744.1 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,395.5 | 5,750.0 | 1.98× faster |
| remainder | 3 elements | 276.9 | 139.5 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,312.5 | 1,667.0 | 1.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,562.5 | 1,792.0 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,437.5 | 5,750.0 | 1.99× faster |
| fabs | 3 elements | 230.6 | 115.8 | 1.99× faster |
| bitwise not | 1,024 elements | 398.0 | 199.7 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,875.0 | 5,958.0 | 1.99× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 958.5 | 479.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,333.5 | 1,667.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,125.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 395.5 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 395.5 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 416.0 | 208.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,916.5 | 5,958.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,583.0 | 1,791.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 1,041.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 395.5 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| interp.periodic | 1,024 elements | 21,696.0 | 10,820.8 | 2.01× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,854.0 | 2,416.5 | 2.01× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,854.0 | 2,416.0 | 2.01× faster |
| copysign | 3 elements | 257.7 | 128.1 | 2.01× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,020.5 | 1,500.0 | 2.01× faster |
| copy | 1,024 elements | 441.3 | 219.0 | 2.02× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.9 | 283.3 | 2.02× faster |
| fmax | 3 elements | 268.1 | 132.9 | 2.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,041.0 | 2,000.0 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 1,917.0 | 2.02× faster |
| arcsinh | 3 elements | 249.4 | 123.3 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,542.0 | 1,750.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.5 | 1,500.0 | 2.03× faster |
| fmin | 3 elements | 266.7 | 131.5 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 575.0 | 283.3 | 2.03× faster |
| integer equal | 1,024 elements, int64 | 431.1 | 212.2 | 2.03× faster |
| integer less | 1,024 elements, int64 | 431.0 | 212.0 | 2.03× faster |
| integer greater equal | 1,024 elements, int64 | 430.9 | 211.9 | 2.03× faster |
| nanmin | 1,024 elements, finite/NaN | 1,606.9 | 790.2 | 2.03× faster |
| invert | 1,024 elements | 406.8 | 200.0 | 2.03× faster |
| bitwise invert | 1,024 elements | 400.4 | 196.8 | 2.03× faster |
| integer less equal | 1,024 elements, int64 | 431.4 | 211.9 | 2.04× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 463.7 | 227.4 | 2.04× faster |
| nanmax | 1,024 elements, finite/NaN | 1,610.2 | 788.3 | 2.04× faster |
| integer not equal | 1,024 elements, int64 | 436.7 | 213.7 | 2.04× faster |
| integer greater | 1,024 elements, int64 | 434.6 | 212.3 | 2.05× faster |
| integer operator.add | 1,024 elements, int64 | 464.2 | 226.7 | 2.05× faster |
| integer multiply | 1,024 elements, int64 | 725.5 | 353.7 | 2.05× faster |
| integer operator.subtract | 1,024 elements, int64 | 460.0 | 224.1 | 2.05× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,241.6 | 1,091.7 | 2.05× faster |
| operator.xor | 1,024 elements | 464.7 | 226.3 | 2.05× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 463.6 | 225.7 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,459.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,604.5 | 1,750.0 | 2.06× faster |
| absolute | 1,024 elements | 410.4 | 199.1 | 2.06× faster |
| signbit | 1,024 elements | 352.1 | 170.8 | 2.06× faster |
| integer positive | 1,024 elements, int64 | 405.9 | 196.8 | 2.06× faster |
| negative | 1,024 elements | 408.0 | 197.7 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 1,875.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,375.0 | 5,500.0 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,167.0 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 2,862.4 | 1,381.4 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,792.0 | 5,687.5 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,084.0 | 1,000.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.0 | 1,459.0 | 2.08× faster |
| logical xor | 3 elements | 259.7 | 124.5 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 958.0 | 459.0 | 2.09× faster |
| integer negative | 1,024 elements, int64 | 403.5 | 193.3 | 2.09× faster |
| degrees | 3 elements | 230.1 | 110.2 | 2.09× faster |
| rad2deg | 3 elements | 230.1 | 110.1 | 2.09× faster |
| arcsin | 3 elements | 239.6 | 114.6 | 2.09× faster |
| Array method: astype | 3 elements | 210.7 | 100.6 | 2.09× faster |
| integer absolute | 1,024 elements, int64 | 410.1 | 195.4 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,667.0 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 833.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 833.0 | 2.10× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 595.8 | 283.3 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| integer operator.less equal | 1,024 elements, int64 | 444.9 | 210.8 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| integer operator.less | 1,024 elements, int64 | 447.5 | 212.0 | 2.11× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 375.0 | 2.11× faster |
| radians | 3 elements | 229.8 | 108.6 | 2.12× faster |
| integer operator.multiply | 1,024 elements, int64 | 739.4 | 349.1 | 2.12× faster |
| deg2rad | 3 elements | 229.9 | 108.5 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 229.6 | 108.2 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.5 | 2.12× faster |
| Arguments: index range | 512 × 3, float64 | 16,839.6 | 7,929.2 | 2.12× faster |
| where(condition): 2d | 512 × 2 | 4,435.4 | 2,087.5 | 2.12× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.2 | 166.7 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,459.0 | 1,625.0 | 2.13× faster |
| integer operator.equal | 1,024 elements, int64 | 447.7 | 210.3 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 709.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.2 | 354.2 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| floor divide | 3 elements | 269.7 | 126.4 | 2.13× faster |
| integer abs | 1,024 elements, int64 | 407.4 | 190.9 | 2.13× faster |
| log1p | 3 elements | 240.2 | 112.1 | 2.14× faster |
| integer operator.greater equal | 1,024 elements, int64 | 451.5 | 210.4 | 2.15× faster |
| logical or | 3 elements | 263.1 | 122.5 | 2.15× faster |
| Output reuse: sum | 512 × 3, float64 | 4,256.3 | 1,979.2 | 2.15× faster |
| integer operator.greater | 1,024 elements, int64 | 452.7 | 210.4 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,625.0 | 2.15× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,800.0 | 835.4 | 2.15× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.7 | 216.6 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,417.0 | 5,292.0 | 2.16× faster |
| integer operator.invert | 1,024 elements, int64 | 412.8 | 191.3 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,875.0 | 5,500.0 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 791.5 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,000.0 | 4,167.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 1,041.0 | 2.16× faster |
| 3D vector subtraction | pre-existing rows | 273.6 | 126.4 | 2.16× faster |
| rint | 3 elements | 231.0 | 106.7 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,458.0 | 5,292.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,791.0 | 1,750.0 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,917.0 | 5,500.0 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,833.0 | 5,459.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,625.0 | 3,979.0 | 2.17× faster |
| abs | 1,024 elements | 430.0 | 198.2 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 5,292.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,084.0 | 959.0 | 2.17× faster |
| 2D vector subtraction | pre-existing rows | 271.5 | 124.9 | 2.17× faster |
| integer operator.not equal | 1,024 elements, int64 | 458.5 | 210.9 | 2.17× faster |
| 3D vector addition | pre-existing rows | 275.7 | 126.5 | 2.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,271.0 | 1,958.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,000.0 | 4,125.0 | 2.18× faster |
| Output reuse: left shift | 8 × 3, int64 | 472.9 | 216.7 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,584.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,583.0 | 2.19× faster |
| sign | 1,024 elements | 978.6 | 447.2 | 2.19× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 729.5 | 333.0 | 2.19× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 729.5 | 333.0 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 209.0 | 2.20× faster |
| log | 3 elements | 238.5 | 108.5 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 417.0 | 2.20× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.1 | 125.0 | 2.20× faster |
| expm1 | 3 elements | 239.6 | 108.7 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.5 | 208.0 | 2.20× faster |
| log10 | 3 elements | 238.3 | 108.1 | 2.20× faster |
| arctan | 3 elements | 240.8 | 109.2 | 2.21× faster |
| sinh | 3 elements | 235.6 | 106.7 | 2.21× faster |
| integer operator.positive | 1,024 elements, int64 | 419.9 | 190.1 | 2.21× faster |
| log2 | 3 elements | 233.7 | 105.8 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,584.0 | 2.21× faster |
| 2D vector addition | pre-existing rows | 274.9 | 124.4 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,958.0 | 1,333.5 | 2.22× faster |
| fmin.different | 3 elements | 242.7 | 109.4 | 2.22× faster |
| Output reuse: vecdot | 8 × 3, float64 | 591.7 | 266.7 | 2.22× faster |
| 2D vector component-wise multiplication | pre-existing rows | 274.0 | 123.4 | 2.22× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 282.9 | 127.3 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,020.5 | 459.0 | 2.22× faster |
| integer operator.absolute | 1,024 elements, int64 | 414.9 | 186.5 | 2.22× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,270.5 | 1,020.5 | 2.22× faster |
| squeeze | 1 × 16 × 64 | 202.7 | 91.0 | 2.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,229.5 | 1,000.0 | 2.23× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,004.2 | 450.0 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,750.0 | 5,250.0 | 2.24× faster |
| exp | 3 elements | 237.1 | 105.8 | 2.24× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| Array method: max | 1,024 elements | 472.5 | 210.3 | 2.25× faster |
| Array method: min | 1,024 elements | 473.4 | 210.7 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,334.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.5 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 562.5 | 250.0 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,812.5 | 5,250.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| empty like | 1,024 elements | 206.5 | 91.7 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| unique | 1,024 elements | 13,500.0 | 5,978.9 | 2.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,542.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,458.0 | 5,042.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,458.5 | 5,042.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 1,291.5 | 2.27× faster |
| logical and | 1,024 elements | 1,061.9 | 466.6 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.5 | 750.0 | 2.28× faster |
| integer operator.negative | 1,024 elements, int64 | 419.1 | 183.6 | 2.28× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,204.1 | 8,833.3 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,958.0 | 1,291.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 1,000.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 1,000.0 | 2.29× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,106.2 | 916.7 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,625.0 | 3,750.0 | 2.30× faster |
| squared distance | 1,024 elements | 976.3 | 424.3 | 2.30× faster |
| shape | 1,024 elements | 136.7 | 59.4 | 2.30× faster |
| divide | 3 elements | 252.5 | 109.7 | 2.30× faster |
| true divide | 3 elements | 252.9 | 109.7 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 770.5 | 334.0 | 2.31× faster |
| operator.divmod | 3 elements | 609.4 | 264.1 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 333.5 | 2.31× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 333.0 | 2.31× faster |
| Array method: all | 1,024 elements | 1,062.7 | 459.2 | 2.31× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 1,042.0 | 2.32× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,042.0 | 2.32× faster |
| Output reuse: var | 512 × 3, float64 | 13,133.4 | 5,658.3 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,709.0 | 1,166.5 | 2.32× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,333.0 | 1,000.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,500.0 | 2.33× faster |
| integer true divide | 1,024 elements, int64 | 1,586.6 | 679.9 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.5 | 250.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,334.0 | 1,000.0 | 2.33× faster |
| signbit | 3 elements | 226.3 | 96.9 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,729.5 | 1,167.0 | 2.34× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,583.5 | 1,958.0 | 2.34× faster |
| integer divide | 1,024 elements, int64 | 1,592.4 | 680.1 | 2.34× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.5 | 1,208.0 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,542.0 | 1,083.5 | 2.35× faster |
| integer divmod | 3 elements, int64 | 598.9 | 255.0 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 354.5 | 2.35× faster |
| copy | 3 elements | 280.6 | 119.4 | 2.35× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,062.5 | 875.0 | 2.36× faster |
| vstack | 1,024 elements | 1,467.5 | 622.5 | 2.36× faster |
| in-place power | 1,024 elements | 687.5 | 291.5 | 2.36× faster |
| Arguments: var correction | 512 × 3, float64 | 13,160.4 | 5,566.7 | 2.36× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,222.9 | 5,587.5 | 2.37× faster |
| sin | 3 elements | 235.4 | 99.3 | 2.37× faster |
| shape | 3 elements | 139.2 | 58.7 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 1,791.0 | 2.37× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,437.5 | 2,291.0 | 2.37× faster |
| Output reuse: divide | 8 × 3, float64 | 395.9 | 166.7 | 2.37× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.5 | 333.0 | 2.38× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.8 | 187.5 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| Output reuse: std | 512 × 3, float64 | 13,577.1 | 5,704.1 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,667.0 | 1,959.0 | 2.38× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,100.0 | 5,497.9 | 2.38× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,599.5 | 670.0 | 2.39× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.4 | 170.8 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 209.0 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 209.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,167.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,895.5 | 1,208.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 166.7 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,209.0 | 1,750.0 | 2.41× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,258.3 | 522.9 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 1,125.0 | 2.41× faster |
| arctan2 | 3 elements | 268.3 | 111.2 | 2.41× faster |
| isnan | 3 elements | 233.5 | 96.7 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,958.5 | 3,708.0 | 2.42× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 1,000.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,625.0 | 5,625.0 | 2.42× faster |
| isinf | 3 elements | 233.5 | 96.3 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,542.0 | 5,583.5 | 2.43× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.2 | 166.6 | 2.43× faster |
| integer pow | 3 elements, int64 | 255.0 | 105.1 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.0 | 1,167.0 | 2.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,250.0 | 1,750.0 | 2.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 1,750.0 | 2.43× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,033.3 | 425.0 | 2.43× faster |
| maximum | 3 elements | 262.3 | 107.8 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,187.5 | 5,416.5 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 812.5 | 333.5 | 2.44× faster |
| Output reuse: multiply | 8 × 3, float64 | 406.3 | 166.6 | 2.44× faster |
| Arguments: std correction | 512 × 3, float64 | 13,616.7 | 5,566.6 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,666.5 | 3,541.0 | 2.45× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,691.7 | 5,587.5 | 2.45× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.3 | 166.6 | 2.45× faster |
| integer power | 3 elements, int64 | 255.9 | 104.4 | 2.45× faster |
| minimum | 3 elements | 263.5 | 107.4 | 2.45× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,393.8 | 566.7 | 2.46× faster |
| arccos | 3 elements | 235.0 | 95.5 | 2.46× faster |
| unravel index | 3 elements | 469.4 | 190.6 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,625.0 | 3,500.0 | 2.46× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.9 | 241.6 | 2.47× faster |
| Output reuse: round | 8 × 3, float64 | 616.7 | 250.0 | 2.47× faster |
| isfinite | 3 elements | 238.3 | 96.5 | 2.47× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,593.7 | 5,502.1 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,062.5 | 3,667.0 | 2.47× faster |
| Arguments: interp period | 512 elements | 9,406.2 | 3,793.7 | 2.48× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 1,042.0 | 2.48× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.3 | 164.6 | 2.48× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,041.0 | 2.48× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.1 | 162.5 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 334.0 | 2.49× faster |
| cos | 3 elements | 234.7 | 94.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 333.5 | 2.50× faster |
| tan | 3 elements | 236.3 | 94.6 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 625.0 | 250.0 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.8 | 108.3 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 833.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,542.0 | 1,416.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,542.0 | 1,416.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 834.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 333.0 | 2.50× faster |
| transpose | 1 × 3 | 242.9 | 96.9 | 2.51× faster |
| Output reuse: clip | 512 × 3, float64 | 2,220.9 | 885.4 | 2.51× faster |
| transpose | 16 × 64 | 243.1 | 96.9 | 2.51× faster |
| ceil | 3 elements | 231.9 | 92.4 | 2.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,041.5 | 1,209.0 | 2.52× faster |
| column stack | 1,024 elements | 1,866.3 | 741.7 | 2.52× faster |
| nonzero | 3 elements | 339.8 | 135.0 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,625.0 | 1,042.0 | 2.52× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,625.0 | 1,042.0 | 2.52× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,625.0 | 1,042.0 | 2.52× faster |
| logical and | 3 elements | 262.0 | 104.0 | 2.52× faster |
| Arguments: reshape copy | 512 × 3, float64 | 914.6 | 362.5 | 2.52× faster |
| count nonzero | 3 elements | 166.3 | 65.8 | 2.53× faster |
| unique: return counts | 512 elements | 7,545.9 | 2,979.1 | 2.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 312.5 | 2.53× faster |
| floor | 3 elements | 233.9 | 92.1 | 2.54× faster |
| integer floor divide | 3 elements, int64 | 255.1 | 100.1 | 2.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,125.0 | 833.0 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,062.5 | 2,375.0 | 2.55× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.2 | 158.3 | 2.55× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.2 | 158.3 | 2.55× faster |
| integer absolute | 3 elements, int64 | 229.8 | 89.9 | 2.56× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,841.7 | 2,675.0 | 2.56× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.8 | 575.0 | 2.56× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 95.9 | 2.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 854.5 | 333.0 | 2.57× faster |
| where(condition): 1d | 512 elements | 1,091.7 | 425.0 | 2.57× faster |
| sign | 3 elements | 236.7 | 92.1 | 2.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,167.0 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,292.0 | 5,167.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.0 | 2.58× faster |
| integer abs | 3 elements, int64 | 230.7 | 89.5 | 2.58× faster |
| integer positive | 3 elements, int64 | 232.3 | 90.1 | 2.58× faster |
| integer remainder | 3 elements, int64 | 255.4 | 99.0 | 2.58× faster |
| hypot | 3 elements | 257.6 | 99.6 | 2.59× faster |
| integer mod | 3 elements, int64 | 255.6 | 98.8 | 2.59× faster |
| integer not equal | 3 elements, int64 | 255.8 | 98.8 | 2.59× faster |
| integer equal | 3 elements, int64 | 255.9 | 98.8 | 2.59× faster |
| isscalar | 1,024 elements | 468.8 | 180.8 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| right shift | 3 elements | 250.5 | 96.5 | 2.60× faster |
| integer less | 3 elements, int64 | 256.7 | 98.8 | 2.60× faster |
| integer multiply | 3 elements, int64 | 255.2 | 98.2 | 2.60× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,041.0 | 2.60× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,041.0 | 2.60× faster |
| integer less equal | 3 elements, int64 | 256.8 | 98.7 | 2.60× faster |
| bitwise invert | 3 elements | 230.4 | 88.5 | 2.60× faster |
| invert | 3 elements | 229.0 | 87.9 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,666.0 | 1,791.0 | 2.61× faster |
| integer greater equal | 3 elements, int64 | 257.7 | 98.9 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 208.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,562.5 | 1,750.0 | 2.61× faster |
| integer greater | 3 elements, int64 | 258.0 | 98.9 | 2.61× faster |
| positive | 3 elements | 233.7 | 89.5 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,500.0 | 5,166.0 | 2.61× faster |
| integer negative | 3 elements, int64 | 230.0 | 88.0 | 2.61× faster |
| bincount | 1,024 elements | 1,552.3 | 592.9 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,291.0 | 875.0 | 2.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,291.5 | 875.0 | 2.62× faster |
| result type | 3 elements | 134.1 | 51.2 | 2.62× faster |
| integer add | 3 elements, int64 | 257.3 | 98.2 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,166.0 | 1,208.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,542.0 | 5,166.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 333.5 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 1,000.0 | 2.62× faster |
| result type | 1,024 elements | 134.5 | 51.2 | 2.63× faster |
| isscalar | 3 elements | 469.0 | 178.3 | 2.63× faster |
| bitwise not | 3 elements | 231.6 | 88.0 | 2.63× faster |
| bitwise or | 3 elements | 255.2 | 96.8 | 2.64× faster |
| bitwise xor | 3 elements | 255.0 | 96.6 | 2.64× faster |
| logical not | 3 elements | 233.8 | 88.4 | 2.64× faster |
| integer operator.power | 3 elements, int64 | 264.3 | 99.9 | 2.65× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 375.0 | 141.7 | 2.65× faster |
| not equal | 3 elements | 260.7 | 98.5 | 2.65× faster |
| left shift | 3 elements | 257.0 | 97.1 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,125.0 | 4,958.0 | 2.65× faster |
| bitwise and | 3 elements | 257.0 | 96.9 | 2.65× faster |
| unravel index | 1,024 elements | 1,886.0 | 711.0 | 2.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,083.0 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.5 | 2,291.0 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,333.0 | 5,020.5 | 2.66× faster |
| count nonzero | 1,024 elements | 511.7 | 192.5 | 2.66× faster |
| copysign | 1,024 elements | 703.5 | 264.4 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.0 | 250.0 | 2.66× faster |
| 3D vector component-wise division | pre-existing rows | 268.9 | 100.9 | 2.67× faster |
| integer subtract | 3 elements, int64 | 255.9 | 96.0 | 2.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,000.0 | 375.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| greater equal | 3 elements | 264.5 | 99.1 | 2.67× faster |
| greater | 3 elements | 265.0 | 99.1 | 2.67× faster |
| equal | 3 elements | 264.2 | 98.8 | 2.67× faster |
| less equal | 3 elements | 264.4 | 98.8 | 2.68× faster |
| less | 3 elements | 264.2 | 98.7 | 2.68× faster |
| Output reuse: mean | 512 × 3, float64 | 5,300.0 | 1,979.2 | 2.68× faster |
| searchsorted | 1,024 elements | 8,129.0 | 3,035.4 | 2.68× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.5 | 1,104.5 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,208.0 | 4,917.0 | 2.69× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 1,000.0 | 2.69× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 1,000.0 | 2.69× faster |
| integer maximum | 3 elements, int64 | 254.4 | 94.4 | 2.69× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,084.0 | 2,250.0 | 2.70× faster |
| 2D vector component-wise division | pre-existing rows | 266.1 | 98.3 | 2.71× faster |
| reshape | 1,024 elements | 410.2 | 151.5 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,000.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,000.0 | 2.71× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.5 | 1,000.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| integer minimum | 3 elements, int64 | 255.6 | 93.8 | 2.72× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 291.7 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,729.0 | 1,000.0 | 2.73× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,827.1 | 668.7 | 2.73× faster |
| operator.floordiv | 3 elements | 264.4 | 96.2 | 2.75× faster |
| Array method: sum | 1,024 elements | 576.9 | 209.7 | 2.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,979.5 | 1,083.0 | 2.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,693.7 | 614.6 | 2.76× faster |
| Arguments: tobytes order | 512 × 3, float64 | 866.7 | 314.5 | 2.76× faster |
| 3D vector absolute value | pre-existing rows | 235.2 | 85.3 | 2.76× faster |
| sqrt | 3 elements | 226.3 | 82.0 | 2.76× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.9 | 341.7 | 2.77× faster |
| abs | 3 elements | 235.4 | 84.9 | 2.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,700.0 | 612.5 | 2.78× faster |
| negative | 3 elements | 234.7 | 84.5 | 2.78× faster |
| column stack | 3 elements | 1,066.5 | 383.8 | 2.78× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,204.2 | 433.3 | 2.78× faster |
| integer operator.remainder | 3 elements, int64 | 264.9 | 95.3 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 812.5 | 292.0 | 2.78× faster |
| around.decimals | 3 elements | 1,403.5 | 504.2 | 2.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,167.0 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,208.0 | 792.0 | 2.79× faster |
| integer operator.greater equal | 3 elements, int64 | 271.3 | 97.2 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 1,000.0 | 2.79× faster |
| Output reuse: copysign | 8 × 3, float64 | 395.9 | 141.7 | 2.79× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 395.8 | 141.6 | 2.80× faster |
| integer pow | 1,024 elements, int64 | 1,815.9 | 649.6 | 2.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 208.5 | 2.80× faster |
| integer power | 1,024 elements, int64 | 1,815.6 | 649.0 | 2.80× faster |
| integer operator.less | 3 elements, int64 | 272.0 | 97.2 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,917.0 | 1,042.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,917.0 | 1,042.0 | 2.80× faster |
| integer operator.not equal | 3 elements, int64 | 271.5 | 96.9 | 2.80× faster |
| 2D vector absolute value | pre-existing rows | 237.1 | 84.6 | 2.80× faster |
| absolute | 3 elements | 234.8 | 83.7 | 2.81× faster |
| integer operator.less equal | 3 elements, int64 | 267.0 | 95.1 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,395.5 | 4,771.0 | 2.81× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 208.0 | 2.81× faster |
| round.decimals | 3 elements | 1,417.9 | 505.0 | 2.81× faster |
| diff | 1,024 elements | 1,321.5 | 470.6 | 2.81× faster |
| vstack | 3 elements | 1,126.7 | 401.0 | 2.81× faster |
| operator.xor | 3 elements | 267.0 | 94.7 | 2.82× faster |
| stack | 1,024 elements | 1,567.2 | 555.8 | 2.82× faster |
| operator.right shift | 3 elements | 268.2 | 95.1 | 2.82× faster |
| integer operator.greater | 3 elements, int64 | 272.5 | 96.6 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 1,000.0 | 2.83× faster |
| Arguments: bincount weights | 512 elements | 1,629.2 | 575.0 | 2.83× faster |
| diag | 32 elements | 923.3 | 325.0 | 2.84× faster |
| Output reuse: greater | 8 × 3, float64 | 414.6 | 145.8 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 791.0 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 791.0 | 2.84× faster |
| integer operator.equal | 3 elements, int64 | 275.7 | 96.9 | 2.85× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 995.9 | 350.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,042.0 | 4,583.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,042.0 | 4,583.0 | 2.85× faster |
| operator.left shift | 3 elements | 269.6 | 94.7 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 979.5 | 2.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 979.5 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.5 | 292.0 | 2.85× faster |
| Output reuse: equal | 8 × 3, float64 | 416.7 | 145.9 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| integer operator.power | 1,024 elements, int64 | 1,827.0 | 636.4 | 2.87× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,000.0 | 2.88× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 958.0 | 333.0 | 2.88× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,416.6 | 491.7 | 2.88× faster |
| Array method: astype | 1,024 elements | 655.8 | 227.2 | 2.89× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 237.1 | 82.1 | 2.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 1,125.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 750.0 | 2.89× faster |
| bool | scalar 1,024 | 166.9 | 57.7 | 2.89× faster |
| integer operator.bitwise and | 3 elements, int64 | 272.5 | 94.2 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,291.0 | 791.0 | 2.90× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,039.5 | 358.3 | 2.90× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 959.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 959.0 | 2.91× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 141.7 | 2.91× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 141.7 | 2.91× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 141.7 | 2.91× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 141.7 | 2.91× faster |
| integer operator.invert | 3 elements, int64 | 241.9 | 83.0 | 2.91× faster |
| bool | scalar 3 | 166.5 | 57.1 | 2.92× faster |
| Output reuse: stack | 8 × 3, float64 | 1,508.4 | 516.7 | 2.92× faster |
| integer operator.positive | 3 elements, int64 | 244.1 | 83.5 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,291.5 | 4,541.0 | 2.93× faster |
| integer operator.negative | 3 elements, int64 | 241.3 | 82.4 | 2.93× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 916.0 | 312.5 | 2.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,541.0 | 1,208.0 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,812.5 | 959.0 | 2.93× faster |
| 2D vector unary plus | pre-existing rows | 244.5 | 83.3 | 2.94× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,937.5 | 1,000.0 | 2.94× faster |
| 3D vector unary plus | pre-existing rows | 245.6 | 83.6 | 2.94× faster |
| integer operator.bitwise or | 3 elements, int64 | 271.9 | 92.5 | 2.94× faster |
| matmul | 1,024 elements | 654.3 | 222.5 | 2.94× faster |
| integer operator.multiply | 3 elements, int64 | 272.9 | 92.8 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,375.0 | 4,542.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 792.0 | 2.95× faster |
| integer operator.subtract | 3 elements, int64 | 268.4 | 91.0 | 2.95× faster |
| distance | 1,024 elements | 1,304.0 | 440.6 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,979.5 | 4,375.0 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,895.5 | 4,334.0 | 2.98× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,855.8 | 6,671.8 | 2.98× faster |
| integer operator.add | 3 elements, int64 | 273.0 | 91.7 | 2.98× faster |
| dot | 1,024 elements | 505.8 | 169.5 | 2.98× faster |
| integer operator.absolute | 3 elements, int64 | 241.9 | 81.0 | 2.99× faster |
| Arguments: index range | 8 × 3, float64 | 1,258.3 | 420.8 | 2.99× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 741.7 | 248.0 | 2.99× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,483.4 | 495.9 | 2.99× faster |
| fliplr | 3 elements | 231.3 | 77.3 | 2.99× faster |
| fliplr | 1,024 elements | 231.3 | 77.3 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 950.0 | 316.7 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| array | 1,024 elements | 20,031.2 | 6,667.2 | 3.00× faster |
| random.rand | 3 elements | 346.2 | 115.2 | 3.01× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.0 | 3.01× faster |
| take | 1,024 elements | 2,894.8 | 961.9 | 3.01× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,583.0 | 3,167.0 | 3.03× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,712.5 | 1,556.2 | 3.03× faster |
| Arguments: ones like shape | 512 × 3, float64 | 972.9 | 320.8 | 3.03× faster |
| determinant | 32 × 32 | 4,831.1 | 1,592.9 | 3.03× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,925.0 | 17,112.5 | 3.03× faster |
| Arguments: searchsorted right | 512 elements | 670.8 | 220.8 | 3.04× faster |
| Array protocol: iter | 1,024 int64 elements | 20,109.4 | 6,598.7 | 3.05× faster |
| reshape | 3 elements | 421.0 | 138.1 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,416.0 | 792.0 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,075.0 | 3,954.2 | 3.05× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,808.4 | 591.7 | 3.06× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,188.0 | 1,042.0 | 3.06× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.0 | 3,250.0 | 3.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.0 | 1,125.0 | 3.07× faster |
| Array method: max | 3 elements | 379.2 | 123.2 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.5 | 1,000.0 | 3.08× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,662.5 | 537.5 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| linalg.det | 32 × 32 | 4,846.0 | 1,564.5 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 834.0 | 3.10× faster |
| broadcast arrays | 1,024 elements | 762.7 | 246.0 | 3.10× faster |
| in-place right shift | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,958.0 | 3,208.5 | 3.10× faster |
| Array method: min | 3 elements | 380.4 | 122.5 | 3.11× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,650.0 | 529.2 | 3.12× faster |
| broadcast arrays | 3 elements | 765.4 | 245.4 | 3.12× faster |
| inner | 1,024 elements | 613.5 | 196.5 | 3.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 333.0 | 3.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 292.0 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 292.0 | 3.14× faster |
| sort | 3 elements, non-monotonic | 526.9 | 167.7 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,667.0 | 1,167.0 | 3.14× faster |
| Array method: prod | 3 elements | 440.0 | 140.0 | 3.14× faster |
| Arguments: unique equal nan | 512 elements | 7,431.3 | 2,362.5 | 3.15× faster |
| array equiv | 3 elements | 936.0 | 297.3 | 3.15× faster |
| diag | 3 elements | 668.7 | 212.3 | 3.15× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,179.1 | 691.7 | 3.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| Arguments: reshape copy | 8 × 3, float64 | 697.9 | 220.9 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| not equal | 1,024 elements | 673.2 | 212.5 | 3.17× faster |
| less | 1,024 elements | 672.5 | 212.1 | 3.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 959.0 | 3.17× faster |
| flatnonzero | 3 elements | 586.9 | 185.0 | 3.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.0 | 459.0 | 3.18× faster |
| less equal | 1,024 elements | 674.5 | 212.2 | 3.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,312.5 | 1,042.0 | 3.18× faster |
| greater | 1,024 elements | 675.2 | 212.2 | 3.18× faster |
| equal | 1,024 elements | 674.5 | 211.9 | 3.18× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,166.7 | 679.1 | 3.19× faster |
| greater equal | 1,024 elements | 677.6 | 212.3 | 3.19× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 958.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 208.5 | 3.20× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,325.0 | 1,977.1 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 987.5 | 308.3 | 3.20× faster |
| eye | 32 × 32 | 978.5 | 305.4 | 3.20× faster |
| Arguments: full like shape | 512 × 3, float64 | 975.0 | 304.2 | 3.21× faster |
| positive | 1,024 elements | 633.1 | 197.2 | 3.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,235.4 | 695.9 | 3.21× faster |
| hstack | 1,024 elements | 1,145.4 | 355.9 | 3.22× faster |
| Output reuse: clip | 8 × 3, float64 | 1,208.4 | 375.0 | 3.22× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,641.7 | 816.7 | 3.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 541.0 | 3.23× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 167.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 167.0 | 3.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 834.0 | 3.25× faster |
| 3D vector negation | pre-existing rows | 247.1 | 76.1 | 3.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,791.0 | 1,167.0 | 3.25× faster |
| squared length | 1,024 elements | 520.8 | 160.1 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 541.5 | 166.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| frombuffer.offset | 1,024 elements | 322.7 | 98.8 | 3.27× faster |
| frombuffer.offset | 3 elements | 322.5 | 98.5 | 3.27× faster |
| 2D vector negation | pre-existing rows | 247.1 | 75.4 | 3.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,916.0 | 584.0 | 3.28× faster |
| cumprod | 1,024 elements | 4,397.8 | 1,340.1 | 3.28× faster |
| moveaxis | 1 × 3 | 1,566.9 | 476.2 | 3.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,292.0 | 1,000.0 | 3.29× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,125.0 | 341.7 | 3.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,170.8 | 1,566.7 | 3.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 604.5 | 3.31× faster |
| moveaxis | 16 × 64 | 1,576.2 | 475.0 | 3.32× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,041.5 | 3.32× faster |
| Array protocol: repr | 1,024 int64 elements | 14,158.3 | 4,262.3 | 3.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,041.0 | 3.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 1,042.0 | 3.34× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 1,041.5 | 3.34× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,354.0 | 1,000.0 | 3.35× faster |
| array equal | 3 elements | 760.4 | 226.7 | 3.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.0 | 583.0 | 3.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,042.0 | 3.36× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,041.0 | 3.36× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,202.1 | 654.2 | 3.37× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,704.1 | 1,395.8 | 3.37× faster |
| Arguments: index tuple | 512 × 3, float64 | 945.9 | 279.2 | 3.39× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,604.5 | 1,062.5 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 958.0 | 3.39× faster |
| rollaxis | 1 × 3 | 392.5 | 115.6 | 3.40× faster |
| rollaxis | 16 × 64 | 391.9 | 115.4 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 709.0 | 208.5 | 3.40× faster |
| Arguments: index tuple | 8 × 3, float64 | 950.0 | 279.2 | 3.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 459.0 | 3.40× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,191.6 | 350.0 | 3.40× faster |
| Array protocol: iter | 3 int64 elements | 428.2 | 125.7 | 3.41× faster |
| full | 1,024 elements | 629.0 | 184.4 | 3.41× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,216.6 | 1,529.2 | 3.41× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,854.5 | 542.0 | 3.42× faster |
| ix  | 1,024 elements | 1,297.9 | 378.9 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 583.0 | 3.43× faster |
| operator.matmul | 1,024 elements | 651.9 | 189.8 | 3.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 459.0 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 459.0 | 3.45× faster |
| array equiv | 1,024 elements | 1,420.6 | 411.9 | 3.45× faster |
| all | 1,024 elements | 1,471.9 | 426.5 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,583.0 | 458.0 | 3.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,729.0 | 500.0 | 3.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,000.0 | 3.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,000.0 | 3.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,000.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 542.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 541.5 | 3.46× faster |
| diff | 3 elements | 1,120.2 | 323.3 | 3.46× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,156.3 | 333.4 | 3.47× faster |
| logical or | 1,024 elements | 1,062.9 | 306.3 | 3.47× faster |
| intp | scalar 3 | 191.7 | 55.2 | 3.47× faster |
| int64 | scalar 1,024 | 191.9 | 55.2 | 3.48× faster |
| int64 | scalar 3 | 191.5 | 55.0 | 3.48× faster |
| Output reuse: not equal | 512 × 3, float64 | 979.2 | 281.2 | 3.48× faster |
| eye | 2 × 2 | 681.2 | 195.4 | 3.49× faster |
| trace | 32 × 32 | 703.5 | 201.3 | 3.49× faster |
| intp | scalar 1,024 | 192.3 | 55.0 | 3.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,896.0 | 541.0 | 3.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,333.5 | 1,792.0 | 3.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,916.0 | 542.0 | 3.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.0 | 542.0 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,125.0 | 1,729.5 | 3.54× faster |
| Array method: any | 3 elements | 725.0 | 204.6 | 3.54× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.7 | 279.1 | 3.55× faster |
| ix  | 3 elements | 1,293.8 | 363.5 | 3.56× faster |
| Output reuse: argmax | 8 × 3, float64 | 623.0 | 175.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,791.5 | 1,625.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,812.5 | 1,625.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,667.0 | 1,583.0 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,125.0 | 1,708.5 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 209.0 | 3.59× faster |
| divmod | 3 elements | 609.8 | 169.9 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,084.0 | 1,416.0 | 3.59× faster |
| Arguments: astype dtype | 512 × 3, float64 | 870.9 | 241.7 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,708.0 | 1,583.0 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.5 | 542.0 | 3.61× faster |
| full like | 1,024 elements | 735.4 | 203.5 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,729.1 | 1,308.3 | 3.61× faster |
| Output reuse: argmin | 8 × 3, float64 | 633.3 | 175.0 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,125.0 | 1,416.0 | 3.62× faster |
| Output reuse: greater | 512 × 3, float64 | 966.7 | 266.7 | 3.62× faster |
| where | 1,024 elements | 1,049.6 | 289.2 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,208.5 | 1,708.5 | 3.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,529.2 | 420.8 | 3.63× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,458.0 | 1,500.0 | 3.64× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,204.2 | 1,975.0 | 3.65× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,208.3 | 1,975.0 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,208.0 | 3.66× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,210.4 | 6,614.6 | 3.66× faster |
| Output reuse: amax | 512 × 3, float64 | 6,654.1 | 1,808.3 | 3.68× faster |
| Output reuse: less equal | 512 × 3, float64 | 966.7 | 262.5 | 3.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,145.5 | 1,667.0 | 3.69× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,687.5 | 1,000.0 | 3.69× faster |
| array equal | 1,024 elements | 1,262.5 | 342.3 | 3.69× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,845.8 | 500.0 | 3.69× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,260.4 | 6,568.7 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| Output reuse: equal | 512 × 3, float64 | 970.8 | 262.5 | 3.70× faster |
| Output reuse: less | 512 × 3, float64 | 970.8 | 262.5 | 3.70× faster |
| Output reuse: greater equal | 512 × 3, float64 | 970.8 | 262.5 | 3.70× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 1,000.0 | 3.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 1,000.0 | 3.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,708.0 | 1,000.0 | 3.71× faster |
| trace | 1 × 3 | 695.4 | 187.5 | 3.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,709.0 | 1,000.0 | 3.71× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,167.0 | 584.0 | 3.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 750.0 | 3.72× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 1,000.0 | 3.73× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,562.5 | 417.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 417.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.0 | 1,000.0 | 3.75× faster |
| meshgrid | two 32-element vectors | 6,347.5 | 1,691.5 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,709.0 | 1,520.5 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,791.5 | 1,541.0 | 3.76× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,754.1 | 6,566.7 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,458.0 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,833.5 | 1,542.0 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,833.0 | 1,541.0 | 3.79× faster |
| take | 3 elements | 594.8 | 157.1 | 3.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,895.5 | 500.0 | 3.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,895.5 | 500.0 | 3.79× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,079.2 | 1,866.7 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,375.0 | 1,416.5 | 3.79× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,856.3 | 6,545.8 | 3.80× faster |
| identity | 32 × 32 | 1,234.6 | 324.8 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,709.0 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| round | 1,024 elements | 767.1 | 200.9 | 3.82× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 979.5 | 3.83× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,700.0 | 443.8 | 3.83× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,366.7 | 6,610.4 | 3.84× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,562.5 | 1,708.0 | 3.84× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,604.5 | 417.0 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,583.0 | 1,709.0 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,583.5 | 1,709.0 | 3.85× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,452.1 | 1,412.5 | 3.86× faster |
| Output reuse: prod | 512 × 3, float64 | 3,837.5 | 991.7 | 3.87× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,518.8 | 6,579.2 | 3.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.5 | 1,041.0 | 3.88× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,489.6 | 1,412.5 | 3.89× faster |
| around | 1,024 elements | 780.0 | 200.0 | 3.90× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,683.3 | 6,583.3 | 3.90× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 959.0 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 500.0 | 3.92× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,218.7 | 820.9 | 3.92× faster |
| isneginf | 1,024 elements | 1,139.8 | 290.6 | 3.92× faster |
| stack | 3 elements | 1,247.4 | 317.8 | 3.93× faster |
| ones | 1,024 elements | 703.3 | 178.8 | 3.93× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,870.9 | 6,575.0 | 3.93× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 787.5 | 200.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,416.5 | 1,375.0 | 3.94× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 506.7 | 128.4 | 3.95× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,579.2 | 400.0 | 3.95× faster |
| ravel multi index | 3 elements | 602.3 | 152.5 | 3.95× faster |
| expand dims | 3 elements | 918.8 | 232.3 | 3.96× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,264.6 | 825.0 | 3.96× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,979.5 | 500.0 | 3.96× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 500.0 | 3.96× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,709.0 | 1,437.5 | 3.97× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,816.6 | 708.4 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 333.5 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 583.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 833.0 | 208.0 | 4.00× faster |
| expand dims | 1,024 elements | 928.5 | 231.7 | 4.01× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 453.2 | 113.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 666.0 | 166.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 543.7 | 134.9 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,229.5 | 1,542.0 | 4.04× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,112.5 | 275.0 | 4.05× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 519.8 | 128.2 | 4.05× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,641.6 | 404.1 | 4.06× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,354.0 | 333.0 | 4.07× faster |
| Arguments: ones like shape | 8 × 3, float64 | 814.6 | 200.0 | 4.07× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,208.0 | 1,520.5 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,125.0 | 1,500.0 | 4.08× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 522.8 | 127.9 | 4.09× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 523.4 | 128.0 | 4.09× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 521.1 | 127.2 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,229.5 | 1,520.5 | 4.10× faster |
| broadcast shapes | 3 elements | 764.0 | 186.2 | 4.10× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 532.2 | 129.7 | 4.10× faster |
| 2D vector addition | indexed row, tuple as right operand | 524.6 | 127.8 | 4.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,396.0 | 4.12× faster |
| 2D vector addition | indexed row, tuple as left operand | 526.5 | 127.8 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,375.0 | 333.0 | 4.13× faster |
| Arguments: searchsorted right | 8 elements | 654.1 | 158.3 | 4.13× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 545.6 | 130.9 | 4.17× faster |
| Output reuse: take | 512 × 3, float64 | 3,900.0 | 935.4 | 4.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,035.4 | 487.5 | 4.18× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 547.7 | 131.1 | 4.18× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 546.8 | 130.8 | 4.18× faster |
| 3D vector addition | indexed row, tuple as left operand | 547.1 | 130.8 | 4.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,916.0 | 458.0 | 4.18× faster |
| 3D vector addition | indexed row, tuple as right operand | 547.2 | 130.7 | 4.19× faster |
| argmax | 1,024 elements | 1,298.3 | 310.0 | 4.19× faster |
| Arguments: take clip | 512 × 3, float64 | 4,452.1 | 1,062.5 | 4.19× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,395.5 | 333.0 | 4.19× faster |
| broadcast shapes | 1,024 elements | 784.0 | 186.9 | 4.19× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,679.1 | 400.0 | 4.20× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,145.8 | 272.9 | 4.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,118.7 | 504.2 | 4.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,437.5 | 1,291.0 | 4.21× faster |
| integer true divide | 3 elements, int64 | 533.7 | 126.4 | 4.22× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 141.7 | 4.23× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 777.1 | 183.4 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,131.3 | 266.7 | 4.24× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 517.7 | 121.7 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| ptp | 1,024 elements | 1,474.8 | 346.5 | 4.26× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,437.5 | 1,042.0 | 4.26× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,437.5 | 1,041.0 | 4.26× faster |
| cumsum | 1,024 elements | 4,469.0 | 1,045.6 | 4.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.0 | 458.0 | 4.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,250.0 | 1,458.0 | 4.29× faster |
| Array method: sum | 3 elements | 382.9 | 89.2 | 4.29× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 417.0 | 4.30× faster |
| integer divide | 3 elements, int64 | 542.7 | 126.1 | 4.30× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,408.4 | 327.1 | 4.31× faster |
| Array method: mean | 1,024 elements | 1,395.0 | 321.7 | 4.34× faster |
| identity | 2 × 2 | 912.1 | 210.0 | 4.34× faster |
| interp.unordered | 3 elements | 500.2 | 115.0 | 4.35× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 539.4 | 123.9 | 4.35× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,458.5 | 1,250.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,583.5 | 1,042.0 | 4.40× faster |
| Arguments: full like shape | 8 × 3, float64 | 829.1 | 187.5 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.0 | 583.0 | 4.43× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,087.5 | 470.8 | 4.43× faster |
| array split | 1,024 elements | 3,525.2 | 794.6 | 4.44× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,666.0 | 375.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,083.0 | 917.0 | 4.45× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,229.5 | 500.0 | 4.46× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,277.1 | 950.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,312.5 | 291.0 | 4.51× faster |
| interp | 3 elements | 504.0 | 111.7 | 4.51× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,645.5 | 583.0 | 4.54× faster |
| broadcast to | 1,024 elements | 1,382.5 | 304.6 | 4.54× faster |
| broadcast to | 3 elements | 1,381.3 | 303.3 | 4.55× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,708.5 | 375.0 | 4.56× faster |
| split | 1,024 elements | 3,857.5 | 846.0 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.5 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,334.0 | 292.0 | 4.57× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,989.6 | 1,091.7 | 4.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,114.6 | 462.5 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 583.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,667.0 | 583.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 666.5 | 145.5 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.5 | 291.0 | 4.58× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,791.0 | 1,042.0 | 4.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,437.5 | 312.5 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,687.5 | 583.0 | 4.61× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 441.2 | 95.7 | 4.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.5 | 750.0 | 4.61× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,354.5 | 292.0 | 4.64× faster |
| array split | 3 elements | 3,051.5 | 655.8 | 4.65× faster |
| ones like | 1,024 elements | 856.2 | 184.0 | 4.65× faster |
| integer operator.true divide | 3 elements, int64 | 553.6 | 118.7 | 4.66× faster |
| indices | 32 × 32 | 2,072.5 | 444.0 | 4.67× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,381.2 | 295.9 | 4.67× faster |
| full | 3 elements | 470.6 | 100.8 | 4.67× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,237.5 | 479.2 | 4.67× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,552.0 | 545.9 | 4.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,818.7 | 1,458.3 | 4.68× faster |
| zeros like | 1,024 elements | 798.6 | 170.5 | 4.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,541.5 | 542.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| where | 3 elements | 513.1 | 108.9 | 4.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,375.0 | 291.5 | 4.72× faster |
| split | 3 elements | 3,344.2 | 708.8 | 4.72× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,114.6 | 447.9 | 4.72× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 625.0 | 4.73× faster |
| 2D vector subtraction | existing row, tuple as left operand | 451.5 | 95.1 | 4.75× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,564.6 | 329.2 | 4.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 416.0 | 4.76× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 917.0 | 4.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 917.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 541.0 | 4.77× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 452.1 | 94.6 | 4.78× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| 2D vector addition | existing row, tuple as left operand | 453.2 | 94.8 | 4.78× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| full like | 3 elements | 578.8 | 120.4 | 4.81× faster |
| matmul | 3 elements | 515.9 | 107.3 | 4.81× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 33,037.5 | 6,870.9 | 4.81× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 465.3 | 96.7 | 4.81× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,208.5 | 458.0 | 4.82× faster |
| meshgrid | two 3-element vectors | 5,798.8 | 1,201.7 | 4.83× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,862.5 | 1,004.2 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| vecdot | 3 elements | 470.6 | 97.1 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,625.0 | 541.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 541.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.0 | 583.0 | 4.86× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 959.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D vector subtraction | existing row, tuple as right operand | 450.1 | 92.4 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,645.5 | 541.0 | 4.89× faster |
| nonzero | 1,024 elements | 2,391.0 | 488.3 | 4.90× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 450.5 | 92.0 | 4.90× faster |
| flatnonzero | 1,024 elements | 2,644.0 | 539.8 | 4.90× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,877.1 | 585.5 | 4.91× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,458.0 | 500.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 584.0 | 4.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 270.5 | 4.93× faster |
| 3D vector subtraction | existing row, tuple as left operand | 475.8 | 96.5 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 583.0 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,542.0 | 312.5 | 4.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 476.3 | 96.5 | 4.94× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,879.2 | 583.3 | 4.94× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 709.0 | 4.94× faster |
| 3D vector addition | existing row, tuple as left operand | 476.4 | 96.5 | 4.94× faster |
| zeros like: dtype=float | 512 elements | 823.0 | 166.7 | 4.94× faster |
| std | 1,024 elements | 5,359.6 | 1,085.2 | 4.94× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 291.0 | 4.94× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 444.3 | 89.9 | 4.94× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,318.7 | 670.9 | 4.95× faster |
| zeros like: dtype=int | 512 elements | 825.0 | 166.7 | 4.95× faster |
| 2D vector addition | existing row, tuple as right operand | 452.0 | 91.2 | 4.96× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,708.0 | 542.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,459.0 | 292.0 | 5.00× faster |
| sum | 1,024 elements | 1,050.9 | 210.2 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 583.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.5 | 291.5 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.5 | 541.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| repeat | 3 elements | 569.8 | 113.5 | 5.02× faster |
| 3D vector subtraction | existing row, tuple as right operand | 474.3 | 94.2 | 5.04× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,479.0 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,827.1 | 556.2 | 5.08× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,000.0 | 1,958.0 | 5.11× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,960.5 | 5,854.1 | 5.12× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 475.4 | 92.8 | 5.12× faster |
| 3D vector addition | existing row, tuple as right operand | 475.6 | 92.7 | 5.13× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,833.0 | 1,916.0 | 5.13× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,250.0 | 437.5 | 5.14× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 469.1 | 91.2 | 5.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,145.5 | 417.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,762.5 | 341.7 | 5.16× faster |
| degrees | 1,024 elements | 1,272.8 | 246.3 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 250.0 | 5.17× faster |
| integer operator.matmul | 3 elements, int64 | 492.9 | 95.2 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 458.0 | 5.19× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 417.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| Output reuse: logical xor | 8 × 3, float64 | 933.4 | 179.2 | 5.21× faster |
| amax | 1,024 elements | 912.0 | 174.7 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,959.0 | 375.0 | 5.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,792.0 | 917.0 | 5.23× faster |
| clip | 1,024 elements | 1,882.6 | 360.1 | 5.23× faster |
| amin | 1,024 elements | 910.7 | 174.1 | 5.23× faster |
| Output reuse: logical and | 8 × 3, float64 | 937.5 | 179.2 | 5.23× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| rad2deg | 1,024 elements | 1,272.7 | 242.7 | 5.24× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,660.4 | 316.6 | 5.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 333.0 | 5.26× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,614.6 | 5,812.5 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,416.5 | 458.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,417.0 | 458.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,645.5 | 500.0 | 5.29× faster |
| 2D vector cross product | pre-existing rows | 304.4 | 57.5 | 5.29× faster |
| Array method: all | 3 elements | 633.3 | 119.6 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,827.1 | 533.3 | 5.30× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 250.0 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 500.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,334.0 | 250.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 125.0 | 5.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 584.0 | 5.35× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,495.8 | 279.2 | 5.36× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,562.5 | 291.5 | 5.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,125.0 | 583.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,458.0 | 458.0 | 5.37× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,591.7 | 1,037.5 | 5.39× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 270.5 | 5.39× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.5 | 270.5 | 5.39× faster |
| zeros like: dtype=int | 8 elements | 718.8 | 133.3 | 5.39× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,508.4 | 279.1 | 5.40× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,354.5 | 250.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,584.0 | 292.0 | 5.42× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,375.0 | 437.5 | 5.43× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,522.9 | 279.2 | 5.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 458.0 | 5.46× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| Array method: any | 1,024 elements | 1,124.4 | 204.0 | 5.51× faster |
| interp.unordered | 1,024 elements | 52,022.7 | 9,385.4 | 5.54× faster |
| zeros like: dtype=float | 8 elements | 716.7 | 129.2 | 5.55× faster |
| zeros like: dtype=bool | 8 elements | 716.7 | 129.2 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,615.4 | 651.7 | 5.55× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,333.0 | 958.5 | 5.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,625.0 | 292.0 | 5.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.0 | 500.0 | 5.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 917.0 | 5.59× faster |
| zeros like: dtype=bool | 512 elements | 768.8 | 137.5 | 5.59× faster |
| radians | 1,024 elements | 1,272.6 | 226.9 | 5.61× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,146.0 | 917.0 | 5.61× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 312.5 | 5.64× faster |
| linspace: dtype=float64 | 512 samples | 3,012.5 | 533.3 | 5.65× faster |
| Output reuse: logical or | 8 × 3, float64 | 941.6 | 166.6 | 5.65× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,417.0 | 250.0 | 5.67× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,410.4 | 777.1 | 5.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,375.0 | 417.0 | 5.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,062.5 | 709.0 | 5.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 458.0 | 5.73× faster |
| Output reuse: amin | 512 × 3, float64 | 6,652.1 | 1,154.2 | 5.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 562.5 | 5.78× faster |
| fabs | 1,024 elements | 1,260.8 | 217.7 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,416.0 | 417.0 | 5.79× faster |
| Output reuse: sum | 8 × 3, float64 | 1,160.4 | 200.0 | 5.80× faster |
| argmin | 3 elements | 611.2 | 105.2 | 5.81× faster |
| deg2rad | 1,024 elements | 1,272.6 | 218.4 | 5.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 500.0 | 5.83× faster |
| tile | 1,024 elements | 1,895.2 | 323.7 | 5.85× faster |
| Array method: mean | 3 elements | 1,189.4 | 202.9 | 5.86× faster |
| argmax | 3 elements | 609.6 | 103.8 | 5.87× faster |
| searchsorted | 3 elements | 572.9 | 96.9 | 5.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,708.0 | 458.0 | 5.91× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 500.0 | 5.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,208.0 | 542.0 | 5.92× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,083.5 | 520.5 | 5.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,458.0 | 583.0 | 5.93× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place left shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| argwhere | 1,024 elements | 3,734.2 | 627.0 | 5.96× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,104.0 | 520.5 | 5.96× faster |
| inner | 3 elements | 469.6 | 78.5 | 5.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 417.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,191.7 | 364.6 | 6.01× faster |
| in-place bitwise xor | 3 elements | 500.0 | 83.0 | 6.02× faster |
| in-place right shift | 3 elements | 500.0 | 83.0 | 6.02× faster |
| unique: return index | 512 elements | 13,689.6 | 2,266.6 | 6.04× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,270.5 | 375.0 | 6.05× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,541.0 | 584.0 | 6.06× faster |
| operator.matmul | 3 elements | 517.1 | 85.2 | 6.07× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,393.7 | 393.8 | 6.08× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,179.2 | 358.3 | 6.08× faster |
| Output reuse: isneginf | 8 × 3, float64 | 814.6 | 133.4 | 6.11× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,547.9 | 416.7 | 6.11× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 947.9 | 154.2 | 6.15× faster |
| hstack | 3 elements | 829.1 | 134.6 | 6.16× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 250.0 | 6.17× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| around | 3 elements | 611.0 | 99.0 | 6.17× faster |
| linspace: dtype=int64 | 512 samples | 3,783.3 | 612.5 | 6.18× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,085.5 | 175.0 | 6.20× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 283.3 | 6.24× faster |
| argsort | 3 elements, non-monotonic | 733.1 | 117.3 | 6.25× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,337.5 | 533.4 | 6.26× faster |
| Output reuse: prod | 8 × 3, float64 | 1,152.1 | 183.3 | 6.29× faster |
| Output reuse: amax | 8 × 3, float64 | 1,245.8 | 195.8 | 6.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,917.0 | 458.0 | 6.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.5 | 416.0 | 6.41× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.5 | 458.0 | 6.46× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,679.2 | 258.3 | 6.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 416.0 | 6.51× faster |
| mean | 1,024 elements | 1,586.0 | 242.5 | 6.54× faster |
| unique: return index | 8 elements | 2,616.7 | 400.0 | 6.54× faster |
| 3D vector dot product | pre-existing rows | 362.5 | 55.3 | 6.56× faster |
| dot | 3 elements | 363.2 | 55.2 | 6.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 416.0 | 6.61× faster |
| 2D vector dot product | pre-existing rows | 361.0 | 54.5 | 6.62× faster |
| Output reuse: any | 8 × 3, float64 | 1,164.6 | 175.0 | 6.65× faster |
| ones | 3 elements | 538.4 | 80.8 | 6.66× faster |
| Output reuse: amin | 8 × 3, float64 | 1,248.0 | 185.4 | 6.73× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| Output reuse: all | 512 × 3, float64 | 4,493.7 | 662.5 | 6.78× faster |
| diagflat | 32 elements | 2,546.7 | 374.8 | 6.79× faster |
| Output reuse: all | 8 × 3, float64 | 1,162.5 | 170.9 | 6.80× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 334.0 | 6.86× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 291.0 | 6.87× faster |
| Arguments: unique options | 512 elements | 20,341.7 | 2,952.1 | 6.89× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,437.5 | 208.0 | 6.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,167.0 | 458.0 | 6.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,458.0 | 500.0 | 6.92× faster |
| round | 3 elements | 586.8 | 84.4 | 6.95× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,916.0 | 417.0 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,042.0 | 292.0 | 6.99× faster |
| ones like | 3 elements | 695.8 | 99.4 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.5 | 416.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 416.0 | 7.06× faster |
| 2D vector squared length | pre-existing rows | 375.9 | 53.1 | 7.08× faster |
| isclose | 1,024 elements | 9,649.6 | 1,362.9 | 7.08× faster |
| squared length | 3 elements | 380.4 | 53.6 | 7.10× faster |
| linspace: dtype=int64 | 8 samples | 2,987.5 | 420.8 | 7.10× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,083.0 | 292.0 | 7.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,270.5 | 458.0 | 7.14× faster |
| argmin | 1,024 elements | 1,292.3 | 180.8 | 7.15× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,612.5 | 1,762.5 | 7.16× faster |
| 3D vector squared length | pre-existing rows | 384.8 | 53.7 | 7.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,291.0 | 458.0 | 7.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.5 | 7.19× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| linspace: dtype=bool | 512 samples | 3,416.7 | 472.9 | 7.22× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,358.4 | 1,700.0 | 7.27× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.5 | 375.0 | 7.28× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,352.1 | 1,695.8 | 7.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.5 | 417.0 | 7.29× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,470.8 | 337.5 | 7.32× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,495.9 | 6,862.5 | 7.36× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,709.0 | 1,584.0 | 7.39× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 208.0 | 7.41× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,250.0 | 437.5 | 7.43× faster |
| outer | 3 elements | 1,069.8 | 144.0 | 7.43× faster |
| ptp | 3 elements | 1,279.0 | 172.1 | 7.43× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,450.0 | 329.2 | 7.44× faster |
| allclose | 1,024 elements | 10,625.2 | 1,426.0 | 7.45× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 187.5 | 7.56× faster |
| linspace: dtype=float64 | 8 samples | 2,591.6 | 341.7 | 7.58× faster |
| cumsum | 3 elements | 842.9 | 110.8 | 7.61× faster |
| vector norm: ord=1, axis=0 | 8 elements | 939.6 | 122.9 | 7.65× faster |
| Arguments: interp period | 8 elements | 5,381.2 | 700.0 | 7.69× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,042.0 | 395.5 | 7.69× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,025.0 | 2,718.7 | 7.73× faster |
| random.uniform | 3 elements | 1,060.8 | 137.1 | 7.74× faster |
| isposinf | 1,024 elements | 1,477.5 | 190.6 | 7.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,162.1 | 149.1 | 7.79× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,043.7 | 133.4 | 7.82× faster |
| nansum | 1,024 elements, finite/NaN | 4,108.7 | 522.7 | 7.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,479.5 | 187.5 | 7.89× faster |
| outer | 1,024 elements | 8,503.5 | 1,061.2 | 8.01× faster |
| 3D vector squared distance | pre-existing rows | 617.6 | 76.9 | 8.03× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.8 | 120.8 | 8.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,187.5 | 395.5 | 8.06× faster |
| zeros like | 3 elements | 628.7 | 78.0 | 8.06× faster |
| linspace: retstep=True | 512 samples | 2,835.4 | 350.0 | 8.10× faster |
| squared distance | 3 elements | 625.7 | 77.1 | 8.12× faster |
| prod | 3 elements | 842.9 | 101.7 | 8.29× faster |
| linspace: endpoint=False | 512 samples | 2,625.0 | 316.7 | 8.29× faster |
| Output reuse: any | 512 × 3, float64 | 4,181.2 | 504.2 | 8.29× faster |
| isneginf | 3 elements | 784.6 | 94.4 | 8.31× faster |
| cross | 1,024 × 3 | 14,954.4 | 1,795.9 | 8.33× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,675.0 | 200.0 | 8.38× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,222.9 | 145.8 | 8.39× faster |
| indices | 2 × 2 | 1,489.2 | 177.5 | 8.39× faster |
| any | 3 elements | 1,075.0 | 127.9 | 8.41× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,485.4 | 650.0 | 8.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,167.0 | 375.0 | 8.45× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,091.7 | 129.2 | 8.45× faster |
| diagflat | 3 elements | 2,230.0 | 263.3 | 8.47× faster |
| linspace: dtype=bool | 8 samples | 2,760.4 | 325.0 | 8.49× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,708.0 | 1,375.0 | 8.51× faster |
| 2D vector squared distance | pre-existing rows | 633.9 | 74.2 | 8.54× faster |
| cumprod | 3 elements | 807.1 | 94.4 | 8.55× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,679.1 | 195.9 | 8.57× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,158.3 | 133.4 | 8.68× faster |
| linspace: retstep=True | 8 samples | 2,416.6 | 275.0 | 8.79× faster |
| linspace: endpoint=False | 8 samples | 2,214.5 | 245.9 | 9.01× faster |
| interp.periodic | 3 elements | 5,191.5 | 576.0 | 9.01× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,191.7 | 131.3 | 9.08× faster |
| distance | 3 elements | 958.3 | 103.4 | 9.27× faster |
| 3D vector distance | pre-existing rows | 963.9 | 103.1 | 9.35× faster |
| amax | 3 elements | 808.0 | 86.4 | 9.35× faster |
| clip | 3 elements | 1,136.1 | 121.0 | 9.39× faster |
| linspace | 1,024 elements | 2,991.0 | 315.7 | 9.47× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,158.3 | 225.0 | 9.59× faster |
| 2D vector distance | pre-existing rows | 961.5 | 100.2 | 9.60× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,164.6 | 225.0 | 9.62× faster |
| amin | 3 elements | 820.4 | 85.1 | 9.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,437.5 | 250.0 | 9.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,104.5 | 625.0 | 9.77× faster |
| sum | 3 elements | 868.5 | 88.9 | 9.77× faster |
| roll | 1,024 elements | 3,420.6 | 342.7 | 9.98× faster |
| Output reuse: mean | 8 × 3, float64 | 2,056.3 | 204.1 | 10.07× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,208.0 | 604.5 | 10.27× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,800.0 | 175.0 | 10.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,729.0 | 167.0 | 10.35× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,639.6 | 158.3 | 10.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,104.0 | 584.0 | 10.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,104.5 | 583.5 | 10.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,541.5 | 625.0 | 10.47× faster |
| isposinf | 3 elements | 994.4 | 94.2 | 10.56× faster |
| 3D vector length (norm) | pre-existing rows | 673.7 | 62.3 | 10.81× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,364.6 | 679.2 | 10.84× faster |
| random.randint | 3 elements | 2,183.1 | 200.2 | 10.90× faster |
| 2D vector length (norm) | pre-existing rows | 673.4 | 61.3 | 10.99× faster |
| linalg.norm | 3 elements | 684.4 | 62.3 | 10.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,459.0 | 583.0 | 11.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,479.5 | 583.0 | 11.11× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,542.0 | 583.0 | 11.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,354.5 | 208.0 | 11.32× faster |
| mean | 3 elements | 1,389.0 | 121.0 | 11.48× faster |
| nansum | 3 elements, finite/NaN | 2,072.1 | 180.2 | 11.50× faster |
| any | 1,024 elements | 1,478.1 | 127.7 | 11.57× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,022.9 | 1,241.7 | 12.10× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,489.6 | 120.8 | 12.33× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,556.3 | 204.2 | 12.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,771.0 | 458.0 | 12.60× faster |
| all | 3 elements | 1,067.7 | 84.7 | 12.61× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,792.0 | 458.0 | 12.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,792.0 | 458.0 | 12.65× faster |
| unique: return counts | 8 elements | 4,452.1 | 350.0 | 12.72× faster |
| Output reuse: var | 8 × 3, float64 | 5,056.2 | 395.8 | 12.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,854.5 | 458.0 | 12.78× faster |
| determinant | 3 × 3 | 1,426.9 | 110.4 | 12.92× faster |
| roll | 3 elements | 3,227.5 | 245.8 | 13.13× faster |
| linalg.det | 3 × 3 | 1,458.0 | 110.4 | 13.21× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,337.5 | 175.0 | 13.36× faster |
| Output reuse: std | 8 × 3, float64 | 5,333.3 | 395.9 | 13.47× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,702.1 | 566.6 | 13.59× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,229.5 | 458.0 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,250.0 | 458.0 | 13.65× faster |
| argwhere | 3 elements | 1,260.0 | 91.9 | 13.71× faster |
| tile | 3 elements | 1,622.9 | 116.9 | 13.88× faster |
| Arguments: unique equal nan | 8 elements | 4,368.8 | 312.5 | 13.98× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,864.6 | 133.3 | 13.99× faster |
| normalize | 3 elements | 1,084.7 | 77.4 | 14.01× faster |
| linspace | 3 elements | 2,286.9 | 160.9 | 14.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,354.5 | 375.0 | 14.28× faster |
| 3D vector normalization | pre-existing rows | 1,116.1 | 77.4 | 14.42× faster |
| 2D vector normalization | pre-existing rows | 1,118.5 | 75.7 | 14.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,187.5 | 417.0 | 14.84× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,000.0 | 333.0 | 15.02× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,312.5 | 417.0 | 15.14× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,042.0 | 333.0 | 15.14× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,810.4 | 445.8 | 15.28× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,437.5 | 354.5 | 15.34× faster |
| Arguments: unique options | 8 elements | 7,608.3 | 495.8 | 15.35× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,127.1 | 329.2 | 15.57× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,768.7 | 816.7 | 15.63× faster |
| Arguments: var correction | 8 × 3, float64 | 5,070.9 | 316.7 | 16.01× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,416.5 | 333.5 | 16.24× faster |
| nanmin | 3 elements, finite/NaN | 1,513.3 | 92.7 | 16.32× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,985.4 | 1,712.5 | 16.34× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,993.7 | 1,712.5 | 16.35× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,500.0 | 333.0 | 16.52× faster |
| nanmax | 3 elements, finite/NaN | 1,507.9 | 91.0 | 16.57× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,983.4 | 1,687.5 | 16.58× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,052.1 | 304.1 | 16.61× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,246.9 | 1,640.0 | 16.61× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,239.7 | 1,679.2 | 16.82× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,625.0 | 333.0 | 16.89× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,435.4 | 316.7 | 17.16× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 333.0 | 17.27× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,771.0 | 333.0 | 17.33× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,466.6 | 1,445.8 | 17.61× faster |
| Arguments: std correction | 8 × 3, float64 | 5,379.2 | 302.0 | 17.81× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,389.6 | 300.0 | 17.97× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,110.5 | 1,441.7 | 18.11× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,191.7 | 1,420.8 | 18.43× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,768.8 | 1,412.5 | 18.95× faster |
| Array protocol: contains | 3 int64 elements | 961.2 | 50.5 | 19.03× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,402.1 | 687.5 | 19.49× faster |
| unique | 3 elements | 3,709.0 | 184.9 | 20.06× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,900.0 | 583.3 | 27.26× faster |
| std | 3 elements | 4,596.5 | 168.5 | 27.28× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,265.0 | 1,291.9 | 28.85× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,181.3 | 610.5 | 29.78× faster |
| unique: axis=0, return index | 8 × 2 | 13,079.1 | 437.5 | 29.90× faster |
| unique: axis=0, return counts | 512 × 2 | 125,895.8 | 3,945.9 | 31.91× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,156.2 | 5,393.7 | 31.92× faster |
| unique: axis=0, return counts | 8 × 2 | 14,800.0 | 445.8 | 33.20× faster |
| isclose | 3 elements | 7,371.5 | 214.6 | 34.35× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,112.5 | 4,025.0 | 35.06× faster |
| unique: axis=0, return index | 512 × 2 | 133,772.9 | 3,408.3 | 39.25× faster |
| allclose | 3 elements | 8,272.9 | 124.0 | 66.72× faster |
| 3D vector cross product | pre-existing rows | 9,547.6 | 82.0 | 116.43× faster |
| cross | 3 elements | 9,548.2 | 81.9 | 116.58× faster |
| Array protocol: repr | 3 int64 elements | 10,104.4 | 81.5 | 123.98× faster |
| coplanar | 4 points | 11,576.5 | 48.3 | 239.68× faster |
| coplanar | 1,024 points | 691,833.8 | 1,082.1 | 639.34× faster |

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

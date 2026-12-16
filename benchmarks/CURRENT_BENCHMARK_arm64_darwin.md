# nvarray full benchmark (arm64, darwin)

**2026-12-15 19:20 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1922/1997**
Median nvarray vs NumPy: **2.74× faster** · Average nvarray vs NumPy: **4.38× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 8,062.0 | 19,541.5 | 2.42× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 8,292.0 | 19,625.0 | 2.37× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,968.8 | 9,089.6 | 2.29× slower |
| exp **NumPy wins** | 1,024 elements | 2,697.5 | 5,984.6 | 2.22× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, contiguous | 2,583.0 | 5,125.0 | 1.98× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,294.2 | 14,386.5 | 1.73× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 833.0 | 1.67× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 3,104.5 | 5,166.0 | 1.66× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, reversed | 3,145.5 | 5,146.0 | 1.64× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,771.9 | 5,898.5 | 1.56× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,375.0 | 11,333.0 | 1.54× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,666.5 | 11,417.0 | 1.49× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,375.0 | 10,937.5 | 1.48× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,625.0 | 10,833.0 | 1.42× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.2 | 414.6 | 1.36× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 3,770.8 | 5,104.2 | 1.35× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 3,770.8 | 4,987.5 | 1.32× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 4,708.3 | 6,062.5 | 1.29× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,375.0 | 11,937.5 | 1.27× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,604.5 | 12,208.5 | 1.27× slower |
| log **NumPy wins** | 1,024 elements | 3,185.0 | 3,997.7 | 1.26× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,125.0 | 11,375.0 | 1.25× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,250.0 | 11,500.0 | 1.24× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,375.0 | 11,354.5 | 1.21× slower |
| sin **NumPy wins** | 1,024 elements | 2,771.3 | 3,327.1 | 1.20× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 4,750.0 | 5,683.4 | 1.20× slower |
| cos **NumPy wins** | 1,024 elements | 2,850.0 | 3,407.1 | 1.20× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,625.0 | 11,500.0 | 1.19× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,917.0 | 11,833.0 | 1.19× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, reversed | 708.5 | 833.0 | 1.18× slower |
| random.uniform **NumPy wins** | 1,024 elements | 4,997.9 | 5,827.1 | 1.17× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 5,200.0 | 6,062.5 | 1.17× slower |
| log2 **NumPy wins** | 1,024 elements | 3,238.8 | 3,742.9 | 1.16× slower |
| log10 **NumPy wins** | 1,024 elements | 3,533.5 | 4,073.5 | 1.15× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,167.0 | 11,709.0 | 1.15× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,166.5 | 11,667.0 | 1.15× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 4,527.0 | 5,106.2 | 1.13× slower |
| 2D sinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 562.5 | 1.12× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 4,704.2 | 5,191.7 | 1.10× slower |
| expm1 **NumPy wins** | 1,024 elements | 3,170.4 | 3,496.9 | 1.10× slower |
| Output reuse: arcsinh **NumPy wins** | 8 × 3, float64 | 412.5 | 454.1 | 1.10× slower |
| 2D sin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 459.0 | 500.0 | 1.09× slower |
| 2D cos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 459.0 | 500.0 | 1.09× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 314.6 | 341.7 | 1.09× slower |
| 2D expm1 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 542.0 | 1.08× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.0 | 583.0 | 1.08× slower |
| 2D log2 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 542.0 | 583.0 | 1.08× slower |
| 2D log10 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 542.0 | 583.0 | 1.08× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, transposed-strided | 2,542.0 | 2,708.0 | 1.07× slower |
| Output reuse: log10 **NumPy wins** | 8 × 3, float64 | 320.9 | 341.7 | 1.06× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 21,708.0 | 22,833.5 | 1.05× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,292.0 | 12,875.0 | 1.05× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,110.4 | 8,475.0 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 21,875.0 | 22,833.0 | 1.04× slower |
| sinh **NumPy wins** | 1,024 elements | 3,450.6 | 3,590.6 | 1.04× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,625.0 | 12,083.0 | 1.04× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 10,670.8 | 11,058.4 | 1.04× slower |
| Output reuse: log2 **NumPy wins** | 8 × 3, float64 | 316.7 | 327.1 | 1.03× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 2,583.0 | 2,667.0 | 1.03× slower |
| Output reuse: expm1 **NumPy wins** | 8 × 3, float64 | 312.5 | 320.9 | 1.03× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 1,667.0 | 1,708.0 | 1.02× slower |
| arcsinh **NumPy wins** | 1,024 elements | 7,126.5 | 7,269.2 | 1.02× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,875.0 | 12,104.5 | 1.02× slower |
| Output reuse: sinh **NumPy wins** | 8 × 3, float64 | 325.0 | 329.1 | 1.01× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 333.3 | 337.5 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,681.3 | 7,772.6 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,682.1 | 7,772.8 | 1.01× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,708.0 | 12,833.0 | 1.01× slower |
| sin out **NumPy wins** | 512 elements | 1,775.0 | 1,783.3 | 1.00× slower |
| asarray **NumPy wins** | 1,024 elements | 58.3 | 58.5 | 1.00× slower |
| 2D arcsinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 916.5 | 917.0 | 1.00× slower |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 583.0 | 583.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| ascontiguousarray | 3 elements | 59.4 | 59.4 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 10,018.8 | 9,954.2 | 1.01× faster |
| ascontiguousarray | 1,024 elements | 59.6 | 59.2 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,481.3 | 5,437.5 | 1.01× faster |
| asarray | 3 elements | 59.0 | 58.5 | 1.01× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 341.7 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 11,868.7 | 1.02× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.0 | 562.5 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 12,854.5 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 9,250.0 | 1.04× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 520.5 | 500.0 | 1.04× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,843.8 | 5,608.3 | 1.04× faster |
| tan | 1,024 elements | 3,563.6 | 3,409.0 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 205.7 | 196.7 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 217.4 | 207.6 | 1.05× faster |
| Output reuse: arcsin | 8 × 3, float64 | 341.7 | 325.0 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,750.5 | 9,270.5 | 1.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,666.5 | 1,583.0 | 1.05× faster |
| arctan | 1,024 elements | 3,906.0 | 3,704.6 | 1.05× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 5,862.5 | 1.06× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,583.0 | 8,083.0 | 1.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.5 | 12,770.5 | 1.06× faster |
| arccos | 1,024 elements | 4,172.9 | 3,911.5 | 1.07× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 8,125.0 | 1.07× faster |
| Output reuse: minimum | 512 × 3, float64 | 966.7 | 891.7 | 1.08× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,300.0 | 3,041.7 | 1.08× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.8 | 891.7 | 1.09× faster |
| Array method: tolist | 3 elements | 110.3 | 101.1 | 1.09× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,487.5 | 3,187.5 | 1.09× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,395.5 | 9,459.0 | 1.10× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,972.9 | 7,231.2 | 1.10× faster |
| Array method: tolist | 1,024 elements | 11,845.8 | 10,729.2 | 1.10× faster |
| divmod | 1,024 elements | 5,245.4 | 4,737.7 | 1.11× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 279.2 | 1.12× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 279.2 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,292.0 | 2,042.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,790.4 | 46,086.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 65,317.9 | 57,551.2 | 1.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,083.0 | 1,834.0 | 1.14× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.0 | 11,604.5 | 1.14× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 5,850.0 | 1.14× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 295.8 | 1.14× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 583.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 57,953.5 | 50,652.3 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 2,062.5 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,937.5 | 7,750.0 | 1.15× faster |
| Output reuse: tan | 8 × 3, float64 | 323.0 | 279.2 | 1.16× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,375.0 | 8,084.0 | 1.16× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 7,750.0 | 1.16× faster |
| hypot | 1,024 elements | 2,278.0 | 1,961.5 | 1.16× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 11,583.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 2,042.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 2,042.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,248.9 | 1,072.8 | 1.16× faster |
| log1p | 1,024 elements | 4,496.5 | 3,861.2 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,223.5 | 37,890.0 | 1.17× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,520.8 | 1,295.8 | 1.17× faster |
| Array method: transpose | 1,024 elements | 150.4 | 128.1 | 1.17× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,125.0 | 958.0 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,209.0 | 1,875.0 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Array method: transpose | 3 elements | 147.5 | 124.8 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,175.0 | 5,220.9 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,681.3 | 7,322.9 | 1.19× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,383.3 | 2,850.0 | 1.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,250.0 | 1,875.0 | 1.20× faster |
| random.seed | seed value | 1,483.3 | 1,227.7 | 1.21× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,745.9 | 7,208.3 | 1.21× faster |
| floor divide | 1,024 elements | 5,166.2 | 4,247.6 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,622.9 | 5,441.7 | 1.22× faster |
| Output reuse: stack | 512 × 3, float64 | 6,150.0 | 5,045.8 | 1.22× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 916.0 | 750.0 | 1.22× faster |
| arctan2 | 1,024 elements | 6,878.9 | 5,630.9 | 1.22× faster |
| vecdot | 1,024 elements | 620.0 | 507.3 | 1.22× faster |
| Array method: prod | 1,024 elements | 1,714.2 | 1,391.9 | 1.23× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 337.5 | 1.23× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 337.5 | 1.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,042.0 | 8,125.0 | 1.24× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: ravel | 3 elements | 97.2 | 77.8 | 1.25× faster |
| Array method: ravel | 1,024 elements | 97.2 | 77.8 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 608.3 | 1.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 7,770.5 | 1.25× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 347.9 | 1.26× faster |
| fromiter | 1,024 elements | 11,810.4 | 9,320.6 | 1.27× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,331.3 | 1,050.0 | 1.27× faster |
| arcsin | 1,024 elements | 4,427.9 | 3,482.1 | 1.27× faster |
| Arguments: fromiter count | 512 Python integers | 6,108.3 | 4,779.2 | 1.28× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,754.2 | 5,266.7 | 1.28× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,020.5 | 792.0 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 169.4 | 130.6 | 1.30× faster |
| concatenate | 3 elements | 384.4 | 296.3 | 1.30× faster |
| mod | 1,024 elements | 5,226.6 | 4,003.0 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 114.5 | 87.5 | 1.31× faster |
| remainder | 1,024 elements | 5,230.5 | 3,959.9 | 1.32× faster |
| Array method: reshape | 1,024 elements | 144.4 | 109.0 | 1.32× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.9 | 204.1 | 1.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 1,750.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 1,750.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,416.0 | 4,042.0 | 1.34× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,275.0 | 11,318.7 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,358.3 | 11,350.0 | 1.35× faster |
| Output reuse: square | 8 × 3, float64 | 254.1 | 187.5 | 1.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 1,750.0 | 1.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 1,750.0 | 1.36× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 808.3 | 593.7 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,547.9 | 11,395.9 | 1.36× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 136.0 | 99.6 | 1.37× faster |
| zeros | 1,024 elements | 237.8 | 173.7 | 1.37× faster |
| squeeze | 1 × 3 | 189.2 | 138.1 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,477.1 | 1,076.0 | 1.37× faster |
| float64 | scalar 1,024 | 85.0 | 61.7 | 1.38× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,250.0 | 3,083.0 | 1.38× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 542.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 542.0 | 1.38× faster |
| concatenate | 1,024 elements | 676.0 | 487.7 | 1.39× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,175.0 | 845.9 | 1.39× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,709.0 | 1.39× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 816.7 | 587.5 | 1.39× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 2,083.5 | 1.40× faster |
| Output reuse: isfinite | 512 × 3, float64 | 408.4 | 291.6 | 1.40× faster |
| left shift | 1,024 elements | 462.2 | 328.6 | 1.41× faster |
| float64 | scalar 3 | 84.8 | 60.2 | 1.41× faster |
| Output reuse: logical not | 512 × 3, float64 | 800.0 | 566.6 | 1.41× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,791.0 | 6,208.5 | 1.42× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,792.0 | 6,208.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,833.0 | 2,000.0 | 1.42× faster |
| right shift | 1,024 elements | 493.7 | 348.5 | 1.42× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 308.3 | 1.42× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 2,083.0 | 1.42× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 2,083.0 | 1.42× faster |
| integer maximum | 1,024 elements, int64 | 508.4 | 357.7 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 507.4 | 356.0 | 1.43× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,083.5 | 7,770.5 | 1.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,667.0 | 3,270.5 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 583.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.5 | 583.0 | 1.43× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,770.5 | 6,125.0 | 1.43× faster |
| Output reuse: floor | 512 × 3, float64 | 441.6 | 308.3 | 1.43× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,833.0 | 6,166.5 | 1.43× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 2,062.5 | 1.43× faster |
| Output reuse: ceil | 512 × 3, float64 | 439.6 | 306.2 | 1.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,667.0 | 3,250.0 | 1.44× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 520.5 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 2,042.0 | 1.45× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 181.2 | 1.45× faster |
| Output reuse: round | 512 × 3, float64 | 812.5 | 558.3 | 1.46× faster |
| true divide | 1,024 elements | 486.4 | 333.8 | 1.46× faster |
| divide | 1,024 elements | 486.5 | 333.7 | 1.46× faster |
| operator.left shift | 1,024 elements | 474.9 | 324.9 | 1.46× faster |
| operator.right shift | 1,024 elements | 504.1 | 344.8 | 1.46× faster |
| Output reuse: divmod | 8 × 3, float64 | 825.0 | 562.5 | 1.47× faster |
| frombuffer.writable | 1,024 elements | 138.5 | 94.4 | 1.47× faster |
| frombuffer.writable | 3 elements | 138.3 | 94.2 | 1.47× faster |
| nvarray | 1,024 elements | 238.9 | 162.6 | 1.47× faster |
| atleast 1d | 1,024 elements | 158.5 | 107.7 | 1.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,574.7 | 1,058.7 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,733.4 | 2,495.8 | 1.50× faster |
| atleast 1d | 3 elements | 158.5 | 105.8 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 584.0 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,070.5 | 1,380.8 | 1.50× faster |
| logical xor | 1,024 elements | 969.8 | 644.4 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 166.0 | 1.51× faster |
| operator.floordiv | 1,024 elements | 1,588.7 | 1,054.0 | 1.51× faster |
| sqrt | 1,024 elements | 597.0 | 393.4 | 1.52× faster |
| Array method: reshape | 3 elements | 144.4 | 94.9 | 1.52× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,666.0 | 1,750.0 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,666.5 | 1,750.0 | 1.52× faster |
| flip | 1,024 elements | 263.3 | 172.7 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,375.0 | 2,209.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,375.0 | 2,208.0 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,708.5 | 1,770.5 | 1.53× faster |
| sqrt out | 512 elements | 420.9 | 275.0 | 1.53× faster |
| flip | 3 elements | 264.6 | 172.7 | 1.53× faster |
| Output reuse: negative | 512 × 3, float64 | 441.7 | 287.5 | 1.54× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 833.0 | 542.0 | 1.54× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 675.0 | 1.54× faster |
| repeat | 1,024 elements | 1,239.6 | 805.8 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 541.0 | 1.54× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,583.5 | 6,208.0 | 1.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,708.0 | 1,750.0 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 175.0 | 1.55× faster |
| Output reuse: invert | 512 × 3, int64 | 429.2 | 277.1 | 1.55× faster |
| Output reuse: abs | 512 × 3, float64 | 445.8 | 287.5 | 1.55× faster |
| operator.divmod | 1,024 elements | 2,224.8 | 1,432.4 | 1.55× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,375.0 | 3,458.0 | 1.55× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,625.0 | 6,187.5 | 1.56× faster |
| in-place mod | 1,024 elements | 2,042.0 | 1,312.5 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,437.5 | 2,208.5 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,437.5 | 2,208.5 | 1.56× faster |
| prod | 1,024 elements | 2,113.8 | 1,357.3 | 1.56× faster |
| maximum | 1,024 elements | 500.8 | 320.6 | 1.56× faster |
| integer divmod | 1,024 elements, int64 | 2,216.7 | 1,418.6 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,020.5 | 1,292.0 | 1.56× faster |
| Arguments: fromiter count | 8 Python integers | 443.7 | 283.3 | 1.57× faster |
| Output reuse: rint | 512 × 3, float64 | 437.5 | 279.2 | 1.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,167.0 | 2,020.5 | 1.57× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.3 | 212.5 | 1.57× faster |
| Arguments: transpose axes | 512 × 3, float64 | 333.3 | 212.5 | 1.57× faster |
| subtract | 1,024 elements | 457.2 | 289.6 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,042.0 | 1,292.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,167.0 | 2,000.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| Output reuse: signbit | 512 × 3, float64 | 383.3 | 241.7 | 1.59× faster |
| minimum | 1,024 elements | 501.2 | 316.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,042.0 | 1,916.5 | 1.59× faster |
| iterable | 3 elements | 94.0 | 59.2 | 1.59× faster |
| multiply | 1,024 elements | 459.1 | 287.7 | 1.60× faster |
| add | 1,024 elements | 459.2 | 287.6 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 416.5 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 416.0 | 1.60× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 158.3 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,083.0 | 1,917.0 | 1.61× faster |
| empty | 1,024 elements | 145.0 | 89.8 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,895.5 | 1,792.0 | 1.62× faster |
| isinf | 1,024 elements | 380.2 | 235.2 | 1.62× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 270.5 | 167.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 500.0 | 1.62× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 904.2 | 556.3 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,916.5 | 1,792.0 | 1.63× faster |
| nvarray | 3 elements | 122.7 | 75.3 | 1.63× faster |
| isnan | 1,024 elements | 379.2 | 232.1 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,833.0 | 1.64× faster |
| iterable | 1,024 elements | 96.7 | 59.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 1,750.0 | 1.64× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,100.0 | 1,275.0 | 1.65× faster |
| Output reuse: power | 8 × 3, float64 | 583.4 | 354.2 | 1.65× faster |
| square | 3 elements | 231.5 | 140.2 | 1.65× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 416.0 | 1.65× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 416.0 | 1.65× faster |
| var | 1,024 elements | 5,067.3 | 3,062.3 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,291.0 | 6,208.5 | 1.66× faster |
| zeros | 3 elements | 123.6 | 74.5 | 1.66× faster |
| empty | 3 elements | 117.4 | 70.6 | 1.66× faster |
| array | 3 elements | 222.6 | 133.8 | 1.66× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 375.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,917.0 | 1,750.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,458.0 | 2,666.5 | 1.67× faster |
| pow | 3 elements | 274.5 | 164.0 | 1.67× faster |
| power | 3 elements | 274.4 | 163.9 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,145.5 | 5,459.0 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 681.2 | 406.3 | 1.68× faster |
| Array method: flatten | 1,024 elements | 337.5 | 201.3 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 1,896.5 | 1,130.3 | 1.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 1,750.0 | 1.68× faster |
| frombuffer | 1,024 elements | 156.3 | 93.1 | 1.68× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,154.1 | 1,281.3 | 1.68× faster |
| frombuffer | 3 elements | 156.3 | 92.9 | 1.68× faster |
| square | 1,024 elements | 396.2 | 235.4 | 1.68× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 395.5 | 1.69× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 650.0 | 385.4 | 1.69× faster |
| Array method: copy | 1,024 elements | 336.4 | 199.4 | 1.69× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 383.3 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 417.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,458.0 | 2,625.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 416.0 | 1.70× faster |
| Output reuse: sum | 512 × 3, float64 | 4,193.8 | 2,462.5 | 1.70× faster |
| sin out | 8 elements | 266.7 | 156.2 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,917.0 | 1,708.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 854.5 | 500.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,417.0 | 2,584.0 | 1.71× faster |
| var | 3 elements | 4,355.0 | 2,542.1 | 1.71× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 650.0 | 379.2 | 1.71× faster |
| ndim | 3 elements | 120.0 | 70.0 | 1.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,583.5 | 5,583.0 | 1.72× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 645.5 | 375.0 | 1.72× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,687.5 | 17,791.6 | 1.72× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 459.0 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,292.0 | 5,375.0 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,583.5 | 5,542.0 | 1.73× faster |
| ndim | 1,024 elements | 121.7 | 70.2 | 1.73× faster |
| integer mod | 1,024 elements, int64 | 1,794.9 | 1,033.8 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,417.0 | 2,541.5 | 1.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,792.0 | 6,208.0 | 1.74× faster |
| integer remainder | 1,024 elements, int64 | 1,799.5 | 1,034.3 | 1.74× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 733.3 | 420.8 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.5 | 167.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 291.0 | 166.5 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.6 | 308.3 | 1.76× faster |
| around.decimals | 1,024 elements | 1,922.3 | 1,092.9 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 166.0 | 1.76× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,125.0 | 1,208.0 | 1.76× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,691.6 | 17,416.7 | 1.76× faster |
| trunc | 1,024 elements | 399.6 | 226.5 | 1.76× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,983.3 | 5,658.3 | 1.76× faster |
| fromiter | 3 elements | 354.0 | 200.0 | 1.77× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 459.0 | 1.77× faster |
| trunc | 3 elements | 232.1 | 131.0 | 1.77× faster |
| round.decimals | 1,024 elements | 1,932.7 | 1,089.2 | 1.77× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,258.3 | 708.3 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,818.0 | 1,021.3 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| interp | 1,024 elements | 4,862.5 | 2,723.5 | 1.79× faster |
| where(condition): 2d | 8 × 2 | 425.0 | 237.5 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,062.5 | 1,709.0 | 1.79× faster |
| Output reuse: abs | 8 × 3, float64 | 254.2 | 141.7 | 1.79× faster |
| Output reuse: negative | 8 × 3, float64 | 254.2 | 141.7 | 1.79× faster |
| Output reuse: right shift | 512 × 3, int64 | 654.1 | 364.5 | 1.79× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 417.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.5 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.5 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,140.3 | 1,743.5 | 1.80× faster |
| linalg.norm | 1,024 elements | 814.8 | 452.1 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 416.0 | 1.80× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 331.2 | 183.4 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,166.5 | 1,750.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,375.0 | 2,417.0 | 1.81× faster |
| Arguments: take clip | 8 × 3, float64 | 739.6 | 408.3 | 1.81× faster |
| Output reuse: left shift | 512 × 3, int64 | 658.3 | 362.5 | 1.82× faster |
| isfinite | 1,024 elements | 368.3 | 202.7 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,167.0 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,166.5 | 5,583.0 | 1.82× faster |
| logical not | 1,024 elements | 639.3 | 350.9 | 1.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,833.0 | 5,395.5 | 1.82× faster |
| Output reuse: positive | 8 × 3, float64 | 258.4 | 141.7 | 1.82× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 287.5 | 1.83× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 287.5 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,125.0 | 1,708.0 | 1.83× faster |
| Array method: flatten | 3 elements | 174.4 | 95.3 | 1.83× faster |
| Output reuse: sqrt | 8 × 3, float64 | 252.0 | 137.5 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 687.5 | 375.0 | 1.83× faster |
| sqrt out | 8 elements | 237.5 | 129.2 | 1.84× faster |
| Array method: copy | 3 elements | 169.9 | 92.2 | 1.84× faster |
| Arguments: bincount weights | 8 elements | 345.9 | 187.5 | 1.84× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 770.5 | 417.0 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,896.0 | 5,354.5 | 1.85× faster |
| where(condition): 1d | 8 elements | 254.2 | 137.5 | 1.85× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 141.7 | 1.85× faster |
| fmax | 1,024 elements | 495.2 | 267.3 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,166.5 | 1,709.0 | 1.85× faster |
| fmin | 1,024 elements | 497.9 | 268.3 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,417.0 | 2,375.0 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 854.5 | 459.0 | 1.86× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,537.5 | 825.0 | 1.86× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,042.0 | 2,167.0 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,416.5 | 5,583.0 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 1,875.0 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 816.7 | 437.5 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 816.7 | 437.5 | 1.87× faster |
| diagonal | 32 × 32 | 402.5 | 215.6 | 1.87× faster |
| arange | 1,024 elements | 420.7 | 225.3 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.9 | 439.6 | 1.87× faster |
| remainder | 3 elements | 270.1 | 144.5 | 1.87× faster |
| mod | 3 elements | 270.2 | 144.4 | 1.87× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 625.0 | 334.0 | 1.87× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 334.0 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 818.7 | 437.5 | 1.87× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 133.4 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 133.3 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 133.3 | 1.88× faster |
| diagonal | 1 × 3 | 404.8 | 215.4 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,166.5 | 1,145.5 | 1.89× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,041.7 | 17,460.4 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,416.0 | 2,333.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,083.0 | 1,625.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,083.0 | 1,625.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,208.0 | 1,687.5 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 416.0 | 1.90× faster |
| ceil | 1,024 elements | 403.3 | 211.8 | 1.90× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.1 | 133.3 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 459.0 | 1.91× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| Output reuse: multiply | 512 × 3, float64 | 600.0 | 314.6 | 1.91× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 472.9 | 247.9 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 458.5 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,375.0 | 2,292.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 1,833.0 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 458.0 | 1.91× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,956.2 | 17,754.2 | 1.91× faster |
| floor | 1,024 elements | 405.5 | 212.0 | 1.91× faster |
| rint | 1,024 elements | 391.7 | 204.2 | 1.92× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 312.5 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.5 | 1,125.0 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,208.5 | 1,666.0 | 1.93× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,416.5 | 2,292.0 | 1.93× faster |
| fmin.different | 1,024 elements | 471.3 | 244.4 | 1.93× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 475.0 | 245.8 | 1.93× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 334.0 | 1.93× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 645.5 | 334.0 | 1.93× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.4 | 133.4 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 133.3 | 1.94× faster |
| empty like | 3 elements | 177.7 | 91.7 | 1.94× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 645.5 | 333.0 | 1.94× faster |
| size | 3 elements | 142.7 | 73.5 | 1.94× faster |
| integer add | 1,024 elements, int64 | 449.9 | 231.7 | 1.94× faster |
| atleast 2d | 1,024 elements | 301.7 | 155.2 | 1.94× faster |
| atleast 2d | 3 elements | 303.1 | 155.8 | 1.95× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 154.2 | 1.95× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 308.4 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,084.0 | 1,584.0 | 1.95× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.8 | 241.7 | 1.95× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 395.5 | 1.95× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 395.5 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,084.0 | 1,583.0 | 1.95× faster |
| multiply | 3 elements | 256.0 | 131.4 | 1.95× faster |
| add | 3 elements | 256.0 | 131.3 | 1.95× faster |
| Output reuse: take | 8 × 3, float64 | 1,025.0 | 525.0 | 1.95× faster |
| integer subtract | 1,024 elements, int64 | 447.2 | 228.9 | 1.95× faster |
| Output reuse: var | 512 × 3, float64 | 12,927.1 | 6,608.4 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,959.0 | 1,000.0 | 1.96× faster |
| subtract | 3 elements | 258.6 | 131.7 | 1.96× faster |
| bitwise and | 1,024 elements | 450.5 | 229.3 | 1.96× faster |
| normalize | 1,024 elements | 1,460.3 | 742.8 | 1.97× faster |
| Output reuse: isfinite | 8 × 3, float64 | 262.5 | 133.3 | 1.97× faster |
| bincount | 3 elements | 231.5 | 117.5 | 1.97× faster |
| bitwise xor | 1,024 elements | 450.5 | 228.6 | 1.97× faster |
| integer operator.matmul | 1,024 elements, int64 | 842.5 | 427.0 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,583.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,375.0 | 1,708.5 | 1.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,458.0 | 1,750.0 | 1.98× faster |
| size | 1,024 elements | 146.3 | 74.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,042.0 | 2,042.0 | 1.98× faster |
| fabs | 3 elements | 231.2 | 116.5 | 1.98× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,895.5 | 1,458.0 | 1.99× faster |
| bitwise or | 1,024 elements | 454.5 | 228.8 | 1.99× faster |
| fmin | 3 elements | 262.5 | 132.1 | 1.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,396.0 | 1,708.0 | 1.99× faster |
| Arguments: var correction | 512 × 3, float64 | 12,970.9 | 6,518.7 | 1.99× faster |
| fmax | 3 elements | 261.7 | 131.5 | 1.99× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 334.0 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 209.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 334.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 354.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,091.6 | 6,550.0 | 2.00× faster |
| interp.periodic | 1,024 elements | 21,623.7 | 10,816.9 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,083.0 | 2,042.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 312.5 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 187.5 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,084.0 | 1,542.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 416.0 | 208.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 145.5 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 1,458.0 | 2.00× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,925.0 | 6,458.3 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 333.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 333.0 | 2.00× faster |
| copysign | 3 elements | 252.7 | 126.2 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| Output reuse: std | 512 × 3, float64 | 13,393.7 | 6,677.1 | 2.01× faster |
| arcsinh | 3 elements | 247.5 | 123.3 | 2.01× faster |
| Output reuse: concatenate | 8 × 3, float64 | 568.8 | 283.3 | 2.01× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,854.0 | 1,916.5 | 2.01× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,520.5 | 1,750.0 | 2.01× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 327.1 | 162.5 | 2.01× faster |
| where(condition): 2d | 512 × 2 | 4,356.3 | 2,162.5 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,583.5 | 5,750.0 | 2.01× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,937.5 | 1,458.0 | 2.01× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.8 | 283.3 | 2.01× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,542.0 | 2,250.0 | 2.02× faster |
| bitwise invert | 1,024 elements | 398.0 | 197.1 | 2.02× faster |
| degrees | 3 elements | 229.2 | 113.5 | 2.02× faster |
| Arguments: take wrap | 8 × 3, float64 | 758.3 | 375.0 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,687.5 | 833.0 | 2.03× faster |
| signbit | 1,024 elements | 349.2 | 172.3 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,958.0 | 1,459.0 | 2.03× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.9 | 133.4 | 2.03× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,708.0 | 1,333.0 | 2.03× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,896.0 | 1,917.0 | 2.03× faster |
| Array method: astype | 3 elements | 206.5 | 101.6 | 2.03× faster |
| arcsin | 3 elements | 240.6 | 118.3 | 2.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,167.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,208.0 | 1,084.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,583.5 | 2,250.0 | 2.04× faster |
| copy | 1,024 elements | 443.1 | 217.3 | 2.04× faster |
| integer less equal | 1,024 elements, int64 | 429.5 | 210.5 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,562.5 | 5,666.5 | 2.04× faster |
| bitwise not | 1,024 elements | 404.5 | 198.2 | 2.04× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,185.4 | 1,070.8 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,041.0 | 1,000.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,208.0 | 5,479.5 | 2.05× faster |
| integer less | 1,024 elements, int64 | 430.5 | 210.4 | 2.05× faster |
| integer multiply | 1,024 elements, int64 | 723.4 | 353.5 | 2.05× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 325.0 | 158.4 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,625.0 | 792.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,167.0 | 5,437.5 | 2.05× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 375.0 | 2.05× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 770.5 | 375.0 | 2.05× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 375.0 | 2.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,620.4 | 788.3 | 2.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,622.1 | 788.1 | 2.06× faster |
| rad2deg | 3 elements | 229.7 | 111.6 | 2.06× faster |
| integer equal | 1,024 elements, int64 | 433.7 | 210.5 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.0 | 1,375.0 | 2.06× faster |
| invert | 1,024 elements | 402.6 | 195.3 | 2.06× faster |
| Arguments: std correction | 512 × 3, float64 | 13,420.8 | 6,508.3 | 2.06× faster |
| abs | 1,024 elements | 405.5 | 196.6 | 2.06× faster |
| arange | 3 elements | 258.5 | 125.2 | 2.06× faster |
| absolute | 1,024 elements | 404.1 | 195.7 | 2.06× faster |
| Array protocol: pickle | 3 int64 elements | 2,821.6 | 1,364.6 | 2.07× faster |
| integer greater equal | 1,024 elements, int64 | 435.5 | 210.4 | 2.07× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,543.8 | 6,541.6 | 2.07× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 468.2 | 226.1 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,542.0 | 1,708.0 | 2.07× faster |
| integer greater | 1,024 elements, int64 | 436.6 | 210.4 | 2.08× faster |
| deg2rad | 3 elements | 229.3 | 110.5 | 2.08× faster |
| integer operator.add | 1,024 elements, int64 | 467.9 | 225.3 | 2.08× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,406.2 | 6,454.1 | 2.08× faster |
| integer operator.subtract | 1,024 elements, int64 | 463.6 | 222.8 | 2.08× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 468.0 | 224.9 | 2.08× faster |
| operator.xor | 1,024 elements | 469.7 | 225.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 958.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 958.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 958.0 | 2.09× faster |
| negative | 1,024 elements | 410.4 | 196.1 | 2.09× faster |
| floor divide | 3 elements | 270.3 | 129.1 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 458.0 | 2.09× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| integer negative | 1,024 elements, int64 | 404.5 | 192.2 | 2.10× faster |
| integer not equal | 1,024 elements, int64 | 444.6 | 211.2 | 2.11× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,583.5 | 5,500.0 | 2.11× faster |
| radians | 3 elements | 229.7 | 109.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,708.5 | 4,125.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| integer positive | 1,024 elements, int64 | 415.6 | 196.7 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 354.5 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 354.5 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 354.5 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,583.0 | 2,166.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,208.0 | 1,042.0 | 2.12× faster |
| integer operator.multiply | 1,024 elements, int64 | 740.8 | 348.9 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.0 | 108.2 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 709.0 | 333.5 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 709.0 | 333.0 | 2.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 709.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 958.5 | 2.13× faster |
| Output reuse: mean | 512 × 3, float64 | 5,247.9 | 2,462.5 | 2.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,104.5 | 5,208.0 | 2.13× faster |
| integer abs | 1,024 elements, int64 | 403.0 | 189.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,625.0 | 2,166.0 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,167.0 | 5,229.5 | 2.14× faster |
| integer operator.less | 1,024 elements, int64 | 449.3 | 210.3 | 2.14× faster |
| 3D vector subtraction | pre-existing rows | 271.8 | 127.2 | 2.14× faster |
| integer absolute | 1,024 elements, int64 | 406.1 | 189.9 | 2.14× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 356.3 | 166.6 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,583.0 | 5,416.0 | 2.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,229.5 | 1,042.0 | 2.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 449.8 | 210.2 | 2.14× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 750.0 | 350.0 | 2.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,145.5 | 1,000.0 | 2.15× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 600.0 | 279.2 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,209.0 | 5,208.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 1,354.5 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,584.0 | 5,375.0 | 2.16× faster |
| log1p | 3 elements | 237.1 | 110.0 | 2.16× faster |
| logical or | 3 elements | 259.7 | 120.4 | 2.16× faster |
| integer operator.greater equal | 1,024 elements, int64 | 453.7 | 210.2 | 2.16× faster |
| log2 | 3 elements | 238.3 | 110.4 | 2.16× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,687.5 | 1,708.0 | 2.16× faster |
| integer operator.equal | 1,024 elements, int64 | 453.8 | 210.1 | 2.16× faster |
| arctan | 3 elements | 236.2 | 109.2 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,542.0 | 5,333.5 | 2.16× faster |
| integer operator.greater | 1,024 elements, int64 | 454.7 | 210.1 | 2.16× faster |
| logical xor | 3 elements | 256.9 | 118.7 | 2.16× faster |
| 2D vector subtraction | pre-existing rows | 271.2 | 125.3 | 2.16× faster |
| log | 3 elements | 233.7 | 107.9 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,625.0 | 750.0 | 2.17× faster |
| 3D vector component-wise multiplication | pre-existing rows | 276.3 | 127.4 | 2.17× faster |
| Arguments: index range | 512 × 3, float64 | 17,143.7 | 7,904.2 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,208.5 | 5,167.0 | 2.17× faster |
| 3D vector addition | pre-existing rows | 276.4 | 126.8 | 2.18× faster |
| Output reuse: right shift | 8 × 3, int64 | 472.9 | 216.7 | 2.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,791.7 | 820.8 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| log10 | 3 elements | 234.8 | 107.5 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,750.0 | 4,000.0 | 2.19× faster |
| sinh | 3 elements | 235.6 | 107.7 | 2.19× faster |
| integer operator.not equal | 1,024 elements, int64 | 461.5 | 210.8 | 2.19× faster |
| 2D vector component-wise multiplication | pre-existing rows | 274.1 | 125.2 | 2.19× faster |
| sign | 1,024 elements | 979.7 | 447.1 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.0 | 1,292.0 | 2.19× faster |
| Output reuse: left shift | 8 × 3, int64 | 475.0 | 216.6 | 2.19× faster |
| integer operator.positive | 1,024 elements, int64 | 413.4 | 188.5 | 2.19× faster |
| expm1 | 3 elements | 233.7 | 106.5 | 2.19× faster |
| rint | 3 elements | 228.3 | 104.0 | 2.20× faster |
| 2D vector addition | pre-existing rows | 274.8 | 125.1 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,375.0 | 3,812.5 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 292.0 | 2.21× faster |
| fmin.different | 3 elements | 238.1 | 107.5 | 2.21× faster |
| exp | 3 elements | 231.5 | 104.2 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 750.0 | 2.22× faster |
| integer operator.invert | 1,024 elements, int64 | 419.0 | 188.5 | 2.22× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 283.1 | 127.3 | 2.22× faster |
| Array method: max | 1,024 elements | 466.7 | 209.6 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,458.5 | 3,792.0 | 2.23× faster |
| unique | 1,024 elements | 13,362.1 | 5,987.8 | 2.23× faster |
| empty like | 1,024 elements | 204.2 | 91.3 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 197.5 | 88.3 | 2.24× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,333.0 | 1,041.0 | 2.24× faster |
| Array method: min | 1,024 elements | 467.3 | 208.2 | 2.24× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,625.0 | 1,167.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,500.0 | 5,104.5 | 2.25× faster |
| divide | 3 elements | 252.0 | 111.8 | 2.25× faster |
| Output reuse: vecdot | 8 × 3, float64 | 591.7 | 262.5 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,208.0 | 979.5 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 1,292.0 | 2.26× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,166.0 | 959.0 | 2.26× faster |
| logical and | 1,024 elements | 1,054.6 | 466.8 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,396.0 | 5,041.5 | 2.26× faster |
| integer operator.absolute | 1,024 elements, int64 | 417.3 | 184.6 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,208.5 | 4,958.0 | 2.26× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.0 | 312.5 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,583.0 | 5,104.5 | 2.27× faster |
| true divide | 3 elements | 252.6 | 111.2 | 2.27× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,045.8 | 900.0 | 2.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 1,334.0 | 2.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 292.0 | 2.28× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,108.4 | 8,808.3 | 2.28× faster |
| integer operator.negative | 1,024 elements, int64 | 419.6 | 183.8 | 2.28× faster |
| shape | 3 elements | 135.2 | 59.2 | 2.28× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,000.0 | 875.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.0 | 291.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 1,000.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,292.0 | 1,000.0 | 2.29× faster |
| shape | 1,024 elements | 135.4 | 59.0 | 2.29× faster |
| operator.divmod | 3 elements | 613.0 | 267.1 | 2.30× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,208.0 | 959.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 416.5 | 2.30× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,012.5 | 437.5 | 2.31× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 395.5 | 2.32× faster |
| Array method: all | 1,024 elements | 1,067.4 | 459.2 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| maximum | 3 elements | 258.0 | 110.6 | 2.33× faster |
| vstack | 1,024 elements | 1,449.6 | 621.3 | 2.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,084.0 | 1,750.0 | 2.33× faster |
| integer divide | 1,024 elements, int64 | 1,588.0 | 679.5 | 2.34× faster |
| integer true divide | 1,024 elements, int64 | 1,588.3 | 679.6 | 2.34× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.5 | 1,167.0 | 2.34× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.5 | 1,167.0 | 2.34× faster |
| signbit | 3 elements | 226.7 | 96.7 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,792.0 | 3,750.0 | 2.34× faster |
| Output reuse: divide | 8 × 3, float64 | 391.7 | 166.7 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,062.5 | 2.35× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,354.5 | 1,000.0 | 2.35× faster |
| Output reuse: hypot | 8 × 3, float64 | 441.7 | 187.5 | 2.36× faster |
| integer divmod | 3 elements, int64 | 596.2 | 252.8 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,750.0 | 3,708.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,458.0 | 3,584.0 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 229.5 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 229.5 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,417.0 | 3,562.5 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 395.5 | 167.0 | 2.37× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,667.0 | 1,125.0 | 2.37× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,667.0 | 1,125.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 334.0 | 2.37× faster |
| arctan2 | 3 elements | 266.5 | 112.1 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.0 | 2.38× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,592.6 | 669.1 | 2.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,187.5 | 917.0 | 2.39× faster |
| squared distance | 1,024 elements | 984.5 | 412.6 | 2.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,083.0 | 1,709.0 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 209.0 | 2.39× faster |
| in-place floor divide | 3 elements | 500.0 | 209.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 1,167.0 | 2.39× faster |
| isinf | 3 elements | 234.0 | 97.7 | 2.40× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,243.8 | 518.8 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 208.5 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 166.7 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 312.5 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 312.5 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 312.5 | 2.40× faster |
| minimum | 3 elements | 263.1 | 109.6 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| copy | 3 elements | 281.5 | 116.9 | 2.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,125.0 | 1,709.0 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,333.5 | 2,209.0 | 2.41× faster |
| isnan | 3 elements | 234.0 | 96.9 | 2.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 1,708.0 | 2.42× faster |
| isfinite | 3 elements | 233.7 | 96.7 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 604.5 | 250.0 | 2.42× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 708.5 | 292.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 1,167.0 | 2.43× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,391.7 | 573.0 | 2.43× faster |
| in-place power | 1,024 elements | 708.0 | 291.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 812.5 | 333.0 | 2.44× faster |
| Arguments: tobytes order | 8 × 3, float64 | 264.6 | 108.3 | 2.44× faster |
| integer pow | 3 elements, int64 | 255.5 | 104.4 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.0 | 833.0 | 2.45× faster |
| Arguments: interp period | 512 elements | 9,316.6 | 3,793.7 | 2.46× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 593.7 | 241.7 | 2.46× faster |
| left shift | 3 elements | 255.3 | 103.8 | 2.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 812.5 | 2.46× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 162.5 | 2.46× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 162.5 | 2.46× faster |
| integer power | 3 elements, int64 | 255.3 | 103.6 | 2.46× faster |
| Output reuse: round | 8 × 3, float64 | 616.7 | 250.0 | 2.47× faster |
| transpose | 1 × 3 | 232.9 | 94.4 | 2.47× faster |
| count nonzero | 3 elements | 166.9 | 67.5 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,437.5 | 1,792.0 | 2.48× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 959.0 | 2.48× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,167.0 | 875.0 | 2.48× faster |
| cos | 3 elements | 235.1 | 94.9 | 2.48× faster |
| transpose | 16 × 64 | 234.0 | 94.4 | 2.48× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,022.9 | 412.5 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,396.0 | 1,770.5 | 2.48× faster |
| tan | 3 elements | 235.5 | 94.8 | 2.48× faster |
| sin | 3 elements | 230.3 | 92.7 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,520.5 | 1,416.0 | 2.49× faster |
| unravel index | 3 elements | 457.1 | 183.5 | 2.49× faster |
| arccos | 3 elements | 234.4 | 93.9 | 2.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,916.0 | 1,167.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 833.5 | 333.0 | 2.50× faster |
| column stack | 1,024 elements | 1,834.0 | 731.7 | 2.51× faster |
| floor | 3 elements | 232.7 | 92.7 | 2.51× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.3 | 162.5 | 2.51× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.3 | 162.5 | 2.51× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.4 | 162.5 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,458.0 | 1,375.0 | 2.51× faster |
| integer negative | 3 elements, int64 | 230.4 | 91.6 | 2.52× faster |
| hypot | 3 elements | 257.4 | 102.2 | 2.52× faster |
| Arguments: astype dtype | 8 × 3, float64 | 241.7 | 95.9 | 2.52× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,520.5 | 1,000.0 | 2.52× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,521.0 | 1,000.0 | 2.52× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,462.5 | 579.2 | 2.53× faster |
| logical and | 3 elements | 259.6 | 102.7 | 2.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,167.0 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,208.0 | 5,208.5 | 2.54× faster |
| unique: return counts | 512 elements | 7,418.8 | 2,925.0 | 2.54× faster |
| Output reuse: clip | 512 × 3, float64 | 2,237.5 | 879.2 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,937.5 | 2,333.0 | 2.55× faster |
| integer floor divide | 3 elements, int64 | 254.3 | 99.9 | 2.55× faster |
| ceil | 3 elements | 233.4 | 91.6 | 2.55× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.2 | 158.3 | 2.55× faster |
| integer positive | 3 elements, int64 | 233.4 | 91.2 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 1,000.0 | 2.56× faster |
| integer add | 3 elements, int64 | 250.9 | 97.8 | 2.57× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,983.4 | 2,720.8 | 2.57× faster |
| bitwise and | 3 elements | 252.6 | 98.4 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 292.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 291.5 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.5 | 2.57× faster |
| integer remainder | 3 elements, int64 | 254.9 | 98.9 | 2.58× faster |
| bitwise invert | 3 elements | 228.1 | 88.5 | 2.58× faster |
| integer mod | 3 elements, int64 | 254.4 | 98.6 | 2.58× faster |
| nonzero | 3 elements | 337.1 | 130.6 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,229.5 | 5,125.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,584.0 | 1,000.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,584.0 | 1,000.0 | 2.58× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,584.0 | 1,000.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,584.0 | 1,000.0 | 2.58× faster |
| sign | 3 elements | 236.3 | 91.4 | 2.59× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 854.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,416.5 | 1,708.0 | 2.59× faster |
| where(condition): 1d | 512 elements | 1,066.7 | 412.5 | 2.59× faster |
| Arguments: reshape copy | 512 × 3, float64 | 937.5 | 362.5 | 2.59× faster |
| integer absolute | 3 elements, int64 | 230.2 | 89.0 | 2.59× faster |
| 3D vector component-wise division | pre-existing rows | 266.6 | 103.0 | 2.59× faster |
| positive | 3 elements | 233.9 | 90.3 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 541.5 | 209.0 | 2.59× faster |
| result type | 3 elements | 132.5 | 51.1 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| integer abs | 3 elements, int64 | 231.0 | 88.9 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 208.5 | 2.60× faster |
| integer multiply | 3 elements, int64 | 254.3 | 97.8 | 2.60× faster |
| integer less | 3 elements, int64 | 255.0 | 97.8 | 2.61× faster |
| bincount | 1,024 elements | 1,518.7 | 581.5 | 2.61× faster |
| bitwise xor | 3 elements | 255.9 | 97.9 | 2.61× faster |
| greater | 3 elements | 257.2 | 98.3 | 2.62× faster |
| integer greater equal | 3 elements, int64 | 256.1 | 97.8 | 2.62× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.1 | 154.2 | 2.62× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.2 | 154.2 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,000.0 | 4,958.5 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 1,000.0 | 2.62× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 1,000.0 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 1,000.0 | 2.62× faster |
| bitwise not | 3 elements | 232.9 | 88.7 | 2.63× faster |
| bitwise or | 3 elements | 257.9 | 98.2 | 2.63× faster |
| integer equal | 3 elements, int64 | 256.6 | 97.7 | 2.63× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 139.6 | 2.63× faster |
| right shift | 3 elements | 254.8 | 97.0 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 333.0 | 2.63× faster |
| result type | 1,024 elements | 134.4 | 51.1 | 2.63× faster |
| isscalar | 1,024 elements | 469.4 | 178.3 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,083.5 | 791.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,708.0 | 2.63× faster |
| invert | 3 elements | 232.4 | 88.2 | 2.63× faster |
| integer greater | 3 elements, int64 | 257.4 | 97.6 | 2.64× faster |
| integer less equal | 3 elements, int64 | 257.3 | 97.5 | 2.64× faster |
| 2D vector component-wise division | pre-existing rows | 265.2 | 100.4 | 2.64× faster |
| integer subtract | 3 elements, int64 | 254.3 | 96.1 | 2.65× faster |
| integer not equal | 3 elements, int64 | 258.2 | 97.5 | 2.65× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 708.0 | 2.65× faster |
| unravel index | 1,024 elements | 1,849.0 | 697.5 | 2.65× faster |
| count nonzero | 1,024 elements | 512.1 | 193.1 | 2.65× faster |
| copysign | 1,024 elements | 691.0 | 260.4 | 2.65× faster |
| isscalar | 3 elements | 470.0 | 177.1 | 2.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,083.0 | 2.65× faster |
| integer maximum | 3 elements, int64 | 254.6 | 95.9 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,021.0 | 4,895.5 | 2.66× faster |
| integer minimum | 3 elements, int64 | 255.2 | 95.9 | 2.66× faster |
| not equal | 3 elements | 261.6 | 98.3 | 2.66× faster |
| greater equal | 3 elements | 262.6 | 98.6 | 2.66× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 1,000.0 | 2.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,000.0 | 375.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,916.5 | 4,833.0 | 2.67× faster |
| searchsorted | 1,024 elements | 7,959.2 | 2,976.5 | 2.67× faster |
| integer operator.power | 3 elements, int64 | 268.0 | 100.2 | 2.67× faster |
| reshape | 1,024 elements | 408.1 | 152.5 | 2.68× faster |
| equal | 3 elements | 263.8 | 98.5 | 2.68× faster |
| less | 3 elements | 263.8 | 98.4 | 2.68× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,800.0 | 670.9 | 2.68× faster |
| less equal | 3 elements | 264.1 | 98.3 | 2.69× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,683.4 | 625.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,583.0 | 958.5 | 2.69× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,959.0 | 2,209.0 | 2.70× faster |
| logical not | 3 elements | 239.1 | 88.5 | 2.70× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 383.3 | 141.7 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,000.0 | 2,209.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 291.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 291.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.0 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,166.0 | 4,834.0 | 2.72× faster |
| sqrt | 3 elements | 222.6 | 81.6 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,875.0 | 4,708.0 | 2.73× faster |
| Array method: sum | 1,024 elements | 571.6 | 209.0 | 2.73× faster |
| 3D vector absolute value | pre-existing rows | 234.0 | 85.5 | 2.74× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 959.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,354.5 | 4,875.0 | 2.74× faster |
| diff | 1,024 elements | 1,315.8 | 478.5 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,000.0 | 2.75× faster |
| negative | 3 elements | 233.5 | 84.8 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,083.0 | 4,750.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| column stack | 3 elements | 1,043.3 | 377.5 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,020.5 | 4,708.0 | 2.77× faster |
| diag | 32 elements | 910.4 | 329.0 | 2.77× faster |
| 2D vector absolute value | pre-existing rows | 235.1 | 84.9 | 2.77× faster |
| vstack | 3 elements | 1,114.2 | 401.5 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,625.0 | 4,542.0 | 2.78× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,895.5 | 1,041.0 | 2.78× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 958.5 | 2.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,683.3 | 604.2 | 2.79× faster |
| operator.floordiv | 3 elements | 268.7 | 96.4 | 2.79× faster |
| abs | 3 elements | 234.8 | 84.2 | 2.79× faster |
| absolute | 3 elements | 234.6 | 84.1 | 2.79× faster |
| integer operator.greater equal | 3 elements, int64 | 272.6 | 97.7 | 2.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 1,000.0 | 2.79× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,792.0 | 1,000.0 | 2.79× faster |
| Output reuse: copysign | 8 × 3, float64 | 395.9 | 141.6 | 2.80× faster |
| integer operator.less | 3 elements, int64 | 273.4 | 97.7 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 312.5 | 2.80× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.8 | 337.5 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,687.5 | 958.0 | 2.81× faster |
| integer operator.less equal | 3 elements, int64 | 273.3 | 97.4 | 2.81× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 283.3 | 2.81× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,812.5 | 1,000.0 | 2.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,229.5 | 792.0 | 2.82× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,208.3 | 429.2 | 2.82× faster |
| integer operator.greater | 3 elements, int64 | 273.7 | 97.1 | 2.82× faster |
| integer operator.not equal | 3 elements, int64 | 274.6 | 97.4 | 2.82× faster |
| integer power | 1,024 elements, int64 | 1,782.0 | 631.9 | 2.82× faster |
| integer pow | 1,024 elements, int64 | 1,780.6 | 631.1 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,708.0 | 4,500.0 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,709.0 | 958.5 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,708.0 | 958.0 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,708.5 | 958.0 | 2.83× faster |
| bool | scalar 1,024 | 157.3 | 55.6 | 2.83× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 145.8 | 2.83× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 750.0 | 2.83× faster |
| bool | scalar 3 | 156.0 | 55.0 | 2.84× faster |
| integer operator.equal | 3 elements, int64 | 277.2 | 97.4 | 2.85× faster |
| Arguments: tobytes order | 512 × 3, float64 | 895.9 | 314.6 | 2.85× faster |
| Arguments: bincount weights | 512 elements | 1,627.1 | 570.8 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| integer operator.positive | 3 elements, int64 | 242.5 | 85.0 | 2.85× faster |
| 3D vector unary plus | pre-existing rows | 243.6 | 85.2 | 2.86× faster |
| 2D vector unary plus | pre-existing rows | 242.5 | 84.8 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 291.0 | 2.86× faster |
| integer operator.remainder | 3 elements, int64 | 265.5 | 92.6 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,271.0 | 792.0 | 2.87× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,004.2 | 350.0 | 2.87× faster |
| stack | 1,024 elements | 1,590.0 | 554.1 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.0 | 2.87× faster |
| matmul | 1,024 elements | 653.6 | 227.6 | 2.87× faster |
| integer operator.bitwise and | 3 elements, int64 | 273.4 | 95.2 | 2.87× faster |
| integer operator.power | 1,024 elements, int64 | 1,794.7 | 623.7 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,479.5 | 1,208.0 | 2.88× faster |
| integer operator.negative | 3 elements, int64 | 240.1 | 83.3 | 2.88× faster |
| Output reuse: not equal | 8 × 3, float64 | 408.4 | 141.6 | 2.88× faster |
| Output reuse: less | 8 × 3, float64 | 408.4 | 141.6 | 2.88× faster |
| distance | 1,024 elements | 1,311.8 | 454.8 | 2.88× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.5 | 750.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,167.0 | 750.0 | 2.89× faster |
| fliplr | 1,024 elements | 225.4 | 77.9 | 2.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,292.0 | 791.5 | 2.90× faster |
| Array method: astype | 1,024 elements | 646.4 | 223.2 | 2.90× faster |
| integer operator.subtract | 3 elements, int64 | 269.1 | 92.8 | 2.90× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,033.4 | 356.2 | 2.90× faster |
| round.decimals | 3 elements | 1,420.4 | 488.8 | 2.91× faster |
| integer operator.invert | 3 elements, int64 | 242.7 | 83.5 | 2.91× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 141.7 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 959.0 | 2.91× faster |
| operator.right shift | 3 elements | 271.1 | 93.1 | 2.91× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 141.6 | 2.91× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 141.6 | 2.91× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,433.3 | 491.7 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,458.0 | 2.92× faster |
| integer operator.bitwise or | 3 elements, int64 | 274.2 | 94.0 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 791.0 | 271.0 | 2.92× faster |
| integer operator.multiply | 3 elements, int64 | 273.2 | 93.4 | 2.93× faster |
| around.decimals | 3 elements | 1,401.3 | 479.0 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,958.5 | 4,417.0 | 2.93× faster |
| Arguments: searchsorted right | 512 elements | 660.5 | 225.0 | 2.94× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,620.4 | 6,682.2 | 2.94× faster |
| integer operator.add | 3 elements, int64 | 272.8 | 92.8 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 750.0 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,584.0 | 4,270.5 | 2.95× faster |
| integer operator.absolute | 3 elements, int64 | 241.5 | 81.9 | 2.95× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 737.5 | 250.0 | 2.95× faster |
| operator.left shift | 3 elements | 274.2 | 92.7 | 2.96× faster |
| Arguments: index range | 8 × 3, float64 | 1,275.0 | 429.1 | 2.97× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 947.9 | 318.8 | 2.97× faster |
| Arguments: full like shape | 512 × 3, float64 | 979.2 | 329.1 | 2.98× faster |
| Output reuse: stack | 8 × 3, float64 | 1,550.0 | 520.9 | 2.98× faster |
| in-place power | 3 elements | 250.0 | 84.0 | 2.98× faster |
| fliplr | 3 elements | 225.0 | 75.6 | 2.98× faster |
| Array protocol: iter | 1,024 int64 elements | 19,906.7 | 6,686.8 | 2.98× faster |
| random.rand | 3 elements | 342.5 | 115.0 | 2.98× faster |
| operator.xor | 3 elements | 276.2 | 92.7 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,666.0 | 4,250.0 | 2.98× faster |
| dot | 1,024 elements | 506.5 | 169.6 | 2.99× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,502.1 | 502.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 291.0 | 3.01× faster |
| array | 1,024 elements | 20,036.0 | 6,660.9 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 246.9 | 81.9 | 3.01× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,396.0 | 1,125.0 | 3.02× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,812.5 | 600.0 | 3.02× faster |
| reshape | 3 elements | 417.9 | 138.3 | 3.02× faster |
| Arguments: reshape copy | 8 × 3, float64 | 683.3 | 225.0 | 3.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,037.5 | 3,962.5 | 3.04× faster |
| take | 1,024 elements | 2,848.5 | 937.5 | 3.04× faster |
| Arguments: ones like shape | 512 × 3, float64 | 962.5 | 316.6 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,166.5 | 1,041.0 | 3.04× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,650.0 | 541.6 | 3.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,395.5 | 458.0 | 3.05× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,779.1 | 1,564.6 | 3.05× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,437.5 | 3,083.0 | 3.06× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,833.0 | 3,208.0 | 3.07× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,660.4 | 541.6 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,458.0 | 3,083.0 | 3.07× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 896.0 | 292.0 | 3.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,583.5 | 1,167.0 | 3.07× faster |
| determinant | 32 × 32 | 4,831.3 | 1,570.9 | 3.08× faster |
| Array method: max | 3 elements | 373.4 | 121.3 | 3.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,208.0 | 1,041.0 | 3.08× faster |
| broadcast arrays | 1,024 elements | 766.9 | 248.3 | 3.09× faster |
| linalg.det | 32 × 32 | 4,853.5 | 1,570.7 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,416.0 | 458.0 | 3.09× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,812.5 | 3,167.0 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 833.0 | 3.10× faster |
| sort | 3 elements, non-monotonic | 510.0 | 164.2 | 3.11× faster |
| diag | 3 elements | 662.3 | 213.1 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,333.5 | 750.0 | 3.11× faster |
| Array method: min | 3 elements | 374.5 | 120.3 | 3.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,041.0 | 334.0 | 3.12× faster |
| eye | 32 × 32 | 976.5 | 312.7 | 3.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,125.0 | 1,000.0 | 3.12× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 958.0 | 3.13× faster |
| broadcast arrays | 3 elements | 776.0 | 247.7 | 3.13× faster |
| hstack | 1,024 elements | 1,157.7 | 369.1 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 916.0 | 292.0 | 3.14× faster |
| Array method: prod | 3 elements | 429.6 | 136.7 | 3.14× faster |
| int64 | scalar 1,024 | 179.6 | 57.1 | 3.15× faster |
| Arguments: unique equal nan | 512 elements | 7,466.6 | 2,370.8 | 3.15× faster |
| array equiv | 3 elements | 923.1 | 292.9 | 3.15× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,218.8 | 1,972.9 | 3.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,020.5 | 958.0 | 3.15× faster |
| not equal | 1,024 elements | 667.5 | 211.7 | 3.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,708.0 | 541.0 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.5 | 1,042.0 | 3.16× faster |
| greater equal | 1,024 elements | 667.9 | 211.2 | 3.16× faster |
| greater | 1,024 elements | 667.7 | 211.1 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 500.0 | 3.17× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,167.0 | 1,000.0 | 3.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| less | 1,024 elements | 668.5 | 210.9 | 3.17× faster |
| less equal | 1,024 elements | 669.7 | 211.2 | 3.17× faster |
| 3D vector negation | pre-existing rows | 244.2 | 77.0 | 3.17× faster |
| equal | 1,024 elements | 670.0 | 211.2 | 3.17× faster |
| int64 | scalar 3 | 179.4 | 56.5 | 3.18× faster |
| 2D vector negation | pre-existing rows | 244.0 | 76.8 | 3.18× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,167.0 | 3.18× faster |
| inner | 1,024 elements | 601.0 | 189.0 | 3.18× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,127.0 | 668.7 | 3.18× faster |
| flatnonzero | 3 elements | 585.4 | 183.7 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 208.5 | 3.19× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 985.4 | 308.3 | 3.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,185.5 | 683.3 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 833.5 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| frombuffer.offset | 1,024 elements | 316.7 | 98.8 | 3.21× faster |
| in-place bitwise or | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 937.5 | 292.0 | 3.21× faster |
| positive | 1,024 elements | 632.5 | 196.7 | 3.22× faster |
| frombuffer.offset | 3 elements | 317.3 | 98.5 | 3.22× faster |
| intp | scalar 1,024 | 178.7 | 55.4 | 3.23× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,118.8 | 345.8 | 3.24× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,133.4 | 658.3 | 3.24× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,677.0 | 825.0 | 3.24× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,625.0 | 500.0 | 3.25× faster |
| squared length | 1,024 elements | 521.1 | 160.1 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.5 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.5 | 3.26× faster |
| intp | scalar 3 | 178.5 | 54.8 | 3.26× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.0 | 1,125.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 541.5 | 166.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 459.0 | 3.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 1,042.0 | 3.28× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 958.0 | 292.0 | 3.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,917.0 | 583.5 | 3.29× faster |
| Output reuse: clip | 8 × 3, float64 | 1,218.8 | 370.9 | 3.29× faster |
| cumprod | 1,024 elements | 4,410.5 | 1,340.3 | 3.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,158.3 | 1,564.6 | 3.30× faster |
| moveaxis | 1 × 3 | 1,529.8 | 463.1 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,166.5 | 958.5 | 3.30× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,792.0 | 542.0 | 3.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,041.0 | 3.32× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 833.0 | 250.0 | 3.33× faster |
| moveaxis | 16 × 64 | 1,543.3 | 462.3 | 3.34× faster |
| nonzero | 1,024 elements | 2,389.8 | 715.0 | 3.34× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,042.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 459.0 | 3.36× faster |
| Array protocol: iter | 3 int64 elements | 420.3 | 125.1 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,542.0 | 458.5 | 3.36× faster |
| rollaxis | 1 × 3 | 381.7 | 113.1 | 3.37× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 1,000.0 | 3.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 1,000.0 | 3.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 1,000.0 | 3.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 1,000.0 | 3.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 1,000.0 | 3.38× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,112.5 | 329.2 | 3.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 542.0 | 3.38× faster |
| all | 1,024 elements | 1,461.9 | 431.3 | 3.39× faster |
| rollaxis | 16 × 64 | 382.1 | 112.7 | 3.39× faster |
| logical or | 1,024 elements | 1,035.5 | 305.3 | 3.39× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,741.7 | 1,397.9 | 3.39× faster |
| array equal | 3 elements | 766.5 | 225.8 | 3.39× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,189.6 | 350.0 | 3.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,214.6 | 1,533.4 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 709.0 | 208.0 | 3.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,250.0 | 1,833.0 | 3.41× faster |
| full | 1,024 elements | 628.1 | 184.2 | 3.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,271.0 | 959.0 | 3.41× faster |
| Array protocol: repr | 1,024 int64 elements | 14,279.6 | 4,183.1 | 3.41× faster |
| array equiv | 1,024 elements | 1,387.1 | 406.0 | 3.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 1,000.0 | 3.42× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,854.5 | 542.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,854.5 | 542.0 | 3.42× faster |
| flatnonzero | 1,024 elements | 2,631.0 | 767.5 | 3.43× faster |
| ix  | 1,024 elements | 1,293.5 | 376.5 | 3.44× faster |
| trace | 32 × 32 | 687.3 | 199.2 | 3.45× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,312.5 | 959.0 | 3.45× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 458.0 | 3.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,000.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 541.0 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,708.0 | 1,645.5 | 3.47× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,172.9 | 625.0 | 3.48× faster |
| eye | 2 × 2 | 676.0 | 194.0 | 3.48× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,416.0 | 979.5 | 3.49× faster |
| operator.matmul | 1,024 elements | 661.0 | 189.2 | 3.49× faster |
| diff | 3 elements | 1,128.3 | 322.5 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,042.0 | 583.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 729.5 | 208.0 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,708.0 | 3.51× faster |
| Output reuse: not equal | 512 × 3, float64 | 966.6 | 275.0 | 3.51× faster |
| Array method: any | 3 elements | 712.5 | 202.3 | 3.52× faster |
| Arguments: index tuple | 512 × 3, float64 | 954.2 | 270.8 | 3.52× faster |
| array equal | 1,024 elements | 1,219.4 | 345.4 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,959.0 | 1,687.5 | 3.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,771.0 | 500.0 | 3.54× faster |
| Output reuse: argmin | 8 × 3, float64 | 620.9 | 175.0 | 3.55× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.7 | 279.2 | 3.55× faster |
| full like | 1,024 elements | 731.0 | 205.6 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,958.0 | 1,666.5 | 3.58× faster |
| ix  | 3 elements | 1,290.5 | 360.4 | 3.58× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.5 | 1,041.5 | 3.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,791.5 | 500.0 | 3.58× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 500.0 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,333.0 | 1,208.0 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,979.5 | 1,667.0 | 3.59× faster |
| divmod | 3 elements | 616.6 | 171.7 | 3.59× faster |
| meshgrid | two 32-element vectors | 6,278.3 | 1,747.3 | 3.59× faster |
| Arguments: index tuple | 8 × 3, float64 | 958.3 | 266.7 | 3.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 417.0 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,625.0 | 1,562.5 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,708.0 | 1,583.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,562.5 | 1,541.5 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 542.0 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 542.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,354.5 | 1,479.5 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 541.0 | 3.62× faster |
| Output reuse: greater | 512 × 3, float64 | 966.7 | 266.7 | 3.62× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,812.5 | 500.0 | 3.62× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,745.8 | 1,308.3 | 3.63× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,291.5 | 1,458.0 | 3.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,479.5 | 958.0 | 3.63× faster |
| Output reuse: argmax | 8 × 3, float64 | 620.8 | 170.8 | 3.63× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,166.7 | 1,970.9 | 3.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,000.0 | 1,375.0 | 3.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,000.0 | 1,375.0 | 3.64× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,514.6 | 6,464.6 | 3.64× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,170.8 | 1,970.8 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 583.5 | 3.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,991.7 | 6,573.0 | 3.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,508.4 | 412.5 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.0 | 500.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,833.0 | 500.0 | 3.67× faster |
| Output reuse: less | 512 × 3, float64 | 962.5 | 262.5 | 3.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 125.0 | 3.67× faster |
| trace | 1 × 3 | 684.0 | 186.0 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,667.0 | 1,541.0 | 3.68× faster |
| Arguments: astype dtype | 512 × 3, float64 | 875.0 | 237.5 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,656.2 | 1,804.2 | 3.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,688.0 | 1,541.0 | 3.69× faster |
| where | 1,024 elements | 1,061.3 | 287.1 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 770.5 | 208.0 | 3.70× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.5 | 1,000.0 | 3.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,968.8 | 6,454.2 | 3.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 750.0 | 3.72× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 258.4 | 3.72× faster |
| Output reuse: equal | 512 × 3, float64 | 964.6 | 258.3 | 3.73× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,043.7 | 1,883.4 | 3.74× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.7 | 258.4 | 3.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,625.0 | 1,500.0 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,333.0 | 1,687.5 | 3.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,064.6 | 6,406.3 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,354.0 | 1,687.5 | 3.77× faster |
| identity | 32 × 32 | 1,206.0 | 320.0 | 3.77× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,022.9 | 6,604.2 | 3.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,895.5 | 500.0 | 3.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,660.4 | 437.5 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,333.0 | 1,666.5 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,333.0 | 1,666.5 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,709.0 | 1,500.0 | 3.81× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 494.8 | 129.7 | 3.81× faster |
| take | 3 elements | 578.1 | 151.3 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 458.0 | 3.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,667.0 | 958.0 | 3.83× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,225.0 | 6,583.4 | 3.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,833.0 | 1,000.0 | 3.83× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,885.4 | 6,462.5 | 3.85× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,464.5 | 1,418.8 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,458.5 | 1,416.5 | 3.85× faster |
| Output reuse: prod | 512 × 3, float64 | 3,829.2 | 991.6 | 3.86× faster |
| isneginf | 1,024 elements | 1,118.5 | 289.4 | 3.86× faster |
| stack | 3 elements | 1,245.3 | 322.0 | 3.87× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,191.7 | 825.0 | 3.87× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 333.0 | 3.88× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,116.7 | 287.5 | 3.88× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,518.8 | 1,420.8 | 3.88× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 959.0 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,354.5 | 1,375.0 | 3.89× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 505.2 | 129.7 | 3.90× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,200.0 | 820.8 | 3.90× faster |
| expand dims | 3 elements | 892.1 | 228.7 | 3.90× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 458.0 | 3.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,708.0 | 1,458.0 | 3.91× faster |
| expand dims | 1,024 elements | 901.7 | 229.4 | 3.93× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 511.0 | 129.6 | 3.94× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,543.7 | 6,472.9 | 3.95× faster |
| 2D vector addition | indexed row, tuple as left operand | 513.0 | 129.6 | 3.96× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,958.5 | 1,000.0 | 3.96× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,125.0 | 1,042.0 | 3.96× faster |
| ones | 1,024 elements | 710.4 | 178.8 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,042.0 | 1,520.5 | 3.97× faster |
| Arguments: searchsorted right | 8 elements | 645.8 | 162.5 | 3.97× faster |
| around | 1,024 elements | 784.6 | 196.9 | 3.98× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 444.9 | 111.4 | 3.99× faster |
| ravel multi index | 3 elements | 588.1 | 147.1 | 4.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,666.5 | 1,417.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 666.0 | 166.5 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 666.0 | 166.5 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 333.0 | 4.01× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,839.5 | 708.3 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 666.0 | 166.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 666.0 | 166.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 666.0 | 166.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,612.5 | 400.0 | 4.03× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 517.2 | 128.2 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,062.5 | 1,500.0 | 4.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,062.5 | 1,500.0 | 4.04× faster |
| round | 1,024 elements | 769.5 | 189.9 | 4.05× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,589.6 | 391.7 | 4.06× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,625.0 | 400.0 | 4.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,125.0 | 1,500.0 | 4.08× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 528.1 | 128.1 | 4.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,125.0 | 1,000.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 333.0 | 4.13× faster |
| 2D vector addition | indexed row, tuple as right operand | 514.1 | 124.4 | 4.13× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 515.9 | 124.5 | 4.14× faster |
| argmax | 1,024 elements | 1,267.3 | 305.8 | 4.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,062.5 | 1,458.0 | 4.16× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 533.2 | 128.1 | 4.16× faster |
| integer true divide | 3 elements, int64 | 526.6 | 126.5 | 4.16× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 781.2 | 187.5 | 4.17× faster |
| cumsum | 1,024 elements | 4,361.9 | 1,045.4 | 4.17× faster |
| broadcast shapes | 3 elements | 780.4 | 186.9 | 4.18× faster |
| 3D vector addition | indexed row, tuple as left operand | 535.3 | 128.1 | 4.18× faster |
| broadcast shapes | 1,024 elements | 780.4 | 186.5 | 4.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 458.0 | 4.19× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 521.4 | 124.4 | 4.19× faster |
| Arguments: ones like shape | 8 × 3, float64 | 804.2 | 191.6 | 4.20× faster |
| Arguments: take clip | 512 × 3, float64 | 4,470.8 | 1,064.5 | 4.20× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 787.5 | 187.5 | 4.20× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 511.0 | 121.6 | 4.20× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,229.5 | 1,000.0 | 4.23× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,291.5 | 1,250.0 | 4.23× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.0 | 333.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 333.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 166.5 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.5 | 333.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.5 | 333.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| Array method: sum | 3 elements | 379.7 | 89.2 | 4.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,333.0 | 1,250.0 | 4.27× faster |
| integer divide | 3 elements, int64 | 540.3 | 126.6 | 4.27× faster |
| ptp | 1,024 elements | 1,476.2 | 345.8 | 4.27× faster |
| Output reuse: take | 512 × 3, float64 | 3,906.3 | 914.6 | 4.27× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 540.1 | 126.4 | 4.27× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,604.0 | 375.0 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 583.5 | 4.28× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,291.5 | 1,000.0 | 4.29× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,395.8 | 325.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 291.0 | 4.30× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 291.0 | 4.30× faster |
| identity | 2 × 2 | 895.8 | 208.5 | 4.30× faster |
| interp.unordered | 3 elements | 497.1 | 115.4 | 4.31× faster |
| Array method: mean | 1,024 elements | 1,352.1 | 313.8 | 4.31× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,185.4 | 275.0 | 4.31× faster |
| interp | 3 elements | 500.2 | 116.0 | 4.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,958.0 | 917.0 | 4.32× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,147.9 | 960.4 | 4.32× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.8 | 479.2 | 4.32× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,170.8 | 270.9 | 4.32× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 545.0 | 126.1 | 4.32× faster |
| Arguments: full like shape | 8 × 3, float64 | 812.5 | 187.5 | 4.33× faster |
| 3D vector addition | indexed row, tuple as right operand | 547.8 | 126.2 | 4.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,541.0 | 584.0 | 4.35× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 537.9 | 123.6 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,542.0 | 584.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,542.0 | 584.0 | 4.35× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,037.5 | 466.7 | 4.37× faster |
| array split | 1,024 elements | 3,517.9 | 805.4 | 4.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 604.2 | 137.5 | 4.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,312.5 | 979.5 | 4.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,583.5 | 583.5 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,292.0 | 291.5 | 4.43× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,104.2 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,292.0 | 291.0 | 4.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,020.8 | 454.2 | 4.45× faster |
| broadcast to | 3 elements | 1,366.9 | 305.6 | 4.47× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,479.0 | 1,000.0 | 4.48× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,812.5 | 625.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| split | 1,024 elements | 3,846.7 | 854.2 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 166.0 | 4.52× faster |
| broadcast to | 1,024 elements | 1,389.0 | 306.9 | 4.53× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,416.5 | 312.5 | 4.53× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 312.5 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,458.5 | 542.0 | 4.54× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,954.1 | 1,091.7 | 4.54× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 429.3 | 94.1 | 4.56× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,333.5 | 292.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,521.0 | 333.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,334.0 | 292.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,334.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,479.5 | 542.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| integer operator.true divide | 3 elements, int64 | 546.4 | 118.8 | 4.60× faster |
| array split | 3 elements | 3,032.1 | 659.2 | 4.60× faster |
| ones like | 1,024 elements | 851.3 | 184.8 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 541.5 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,500.0 | 541.5 | 4.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 541.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 541.0 | 4.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,370.8 | 295.9 | 4.63× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,354.0 | 292.0 | 4.64× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,354.5 | 292.0 | 4.64× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,112.5 | 454.2 | 4.65× faster |
| indices | 32 × 32 | 2,028.1 | 435.6 | 4.66× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,520.5 | 541.0 | 4.66× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 312.5 | 4.67× faster |
| matmul | 3 elements | 514.0 | 109.9 | 4.68× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,292.0 | 917.0 | 4.68× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,566.7 | 548.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,541.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,542.0 | 542.0 | 4.69× faster |
| full | 3 elements | 471.0 | 100.4 | 4.69× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,708.0 | 1,000.0 | 4.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,816.7 | 1,445.9 | 4.71× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,260.4 | 479.2 | 4.72× faster |
| 2D vector subtraction | existing row, tuple as left operand | 439.0 | 93.0 | 4.72× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,562.5 | 542.0 | 4.73× faster |
| meshgrid | two 3-element vectors | 5,821.2 | 1,230.6 | 4.73× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 312.5 | 4.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 442.9 | 93.1 | 4.76× faster |
| full like | 3 elements | 575.8 | 121.0 | 4.76× faster |
| where | 3 elements | 511.0 | 107.3 | 4.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 708.0 | 4.77× faster |
| split | 3 elements | 3,326.9 | 697.1 | 4.77× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 453.3 | 94.8 | 4.78× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,554.2 | 325.0 | 4.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,583.0 | 958.0 | 4.78× faster |
| in-place bitwise and | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,395.5 | 500.0 | 4.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,292.0 | 895.5 | 4.79× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,395.5 | 291.0 | 4.80× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,445.9 | 1,135.5 | 4.80× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,073.0 | 6,670.8 | 4.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,208.0 | 459.0 | 4.81× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,075.0 | 431.3 | 4.81× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,708.0 | 354.5 | 4.82× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,416.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| zeros like | 1,024 elements | 799.6 | 164.8 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 437.5 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 291.5 | 4.86× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 440.2 | 90.6 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,417.0 | 291.5 | 4.86× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 432.7 | 89.0 | 4.86× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,864.6 | 1,000.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,333.0 | 479.5 | 4.87× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,006.2 | 6,783.4 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.5 | 291.0 | 4.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,645.5 | 541.5 | 4.89× faster |
| 3D vector subtraction | existing row, tuple as left operand | 464.0 | 94.8 | 4.89× faster |
| 2D vector addition | existing row, tuple as right operand | 442.4 | 90.3 | 4.90× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,041.0 | 416.0 | 4.91× faster |
| vecdot | 3 elements | 458.3 | 93.3 | 4.91× faster |
| 2D vector subtraction | existing row, tuple as right operand | 446.0 | 90.7 | 4.92× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 291.5 | 4.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,437.5 | 291.5 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 583.0 | 4.93× faster |
| 3D vector addition | existing row, tuple as left operand | 467.4 | 94.7 | 4.94× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,879.1 | 583.3 | 4.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 709.0 | 4.94× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 467.0 | 94.6 | 4.94× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,881.2 | 583.3 | 4.94× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| 2D vector addition | existing row, tuple as left operand | 459.0 | 92.8 | 4.95× faster |
| zeros like: dtype=float | 512 elements | 808.3 | 162.5 | 4.97× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,125.0 | 5,845.9 | 4.98× faster |
| zeros like: dtype=int | 512 elements | 820.8 | 164.6 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 463.3 | 92.5 | 5.01× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,781.3 | 554.1 | 5.02× faster |
| std | 1,024 elements | 5,345.6 | 1,063.1 | 5.03× faster |
| repeat | 3 elements | 557.3 | 110.4 | 5.05× faster |
| sum | 1,024 elements | 1,060.3 | 209.5 | 5.06× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 3D vector addition | existing row, tuple as right operand | 465.5 | 91.8 | 5.07× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,270.5 | 250.0 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,479.0 | 291.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,333.0 | 459.0 | 5.08× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 417.0 | 5.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,334.0 | 458.0 | 5.10× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,562.5 | 1,875.0 | 5.10× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,254.2 | 441.7 | 5.10× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,125.0 | 416.0 | 5.11× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 465.0 | 90.9 | 5.12× faster |
| integer operator.matmul | 3 elements, int64 | 495.5 | 96.7 | 5.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,708.0 | 333.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,629.2 | 316.7 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 473.0 | 91.7 | 5.16× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 645.5 | 125.0 | 5.16× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,583.0 | 500.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,291.5 | 250.0 | 5.17× faster |
| degrees | 1,024 elements | 1,272.0 | 246.1 | 5.17× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.7 | 341.7 | 5.17× faster |
| rad2deg | 1,024 elements | 1,272.1 | 245.6 | 5.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,020.5 | 583.0 | 5.18× faster |
| Output reuse: logical and | 8 × 3, float64 | 929.2 | 179.1 | 5.19× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 584.0 | 5.21× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 29,741.6 | 5,708.3 | 5.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,959.0 | 375.0 | 5.22× faster |
| amax | 1,024 elements | 917.6 | 175.4 | 5.23× faster |
| Output reuse: logical xor | 8 × 3, float64 | 937.5 | 179.1 | 5.23× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.0 | 270.5 | 5.23× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,312.5 | 250.0 | 5.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.5 | 562.5 | 5.26× faster |
| clip | 1,024 elements | 1,879.8 | 357.3 | 5.26× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,833.3 | 537.5 | 5.27× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 291.5 | 5.29× faster |
| amin | 1,024 elements | 918.8 | 173.8 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D vector cross product | pre-existing rows | 303.3 | 57.2 | 5.30× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,833.5 | 1,854.5 | 5.30× faster |
| Array method: all | 3 elements | 640.1 | 120.4 | 5.32× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 666.0 | 125.0 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 500.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,334.0 | 250.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 125.0 | 5.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,125.0 | 584.0 | 5.35× faster |
| zeros like: dtype=bool | 512 elements | 737.5 | 137.5 | 5.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,687.5 | 500.0 | 5.38× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 541.5 | 5.39× faster |
| zeros like: dtype=bool | 8 elements | 695.9 | 129.2 | 5.39× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,518.7 | 281.3 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,354.5 | 250.0 | 5.42× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,612.5 | 1,033.4 | 5.43× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,518.7 | 279.2 | 5.44× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,270.5 | 417.0 | 5.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,479.5 | 270.5 | 5.47× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,508.4 | 275.0 | 5.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,292.0 | 417.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,292.0 | 417.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,042.0 | 916.0 | 5.50× faster |
| zeros like: dtype=float | 8 elements | 712.5 | 129.2 | 5.51× faster |
| Array method: any | 1,024 elements | 1,114.6 | 202.1 | 5.52× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.6 | 318.7 | 5.54× faster |
| zeros like: dtype=int | 8 elements | 716.6 | 129.2 | 5.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,542.0 | 458.0 | 5.55× faster |
| linspace: dtype=float64 | 512 samples | 2,947.9 | 529.1 | 5.57× faster |
| ravel multi index | 1,024 elements | 3,551.2 | 636.2 | 5.58× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,792.0 | 500.0 | 5.58× faster |
| interp.unordered | 1,024 elements | 52,022.3 | 9,300.8 | 5.59× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,372.9 | 420.8 | 5.64× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,417.0 | 250.0 | 5.67× faster |
| Output reuse: sum | 8 × 3, float64 | 1,183.3 | 208.3 | 5.68× faster |
| deg2rad | 1,024 elements | 1,272.4 | 223.9 | 5.68× faster |
| radians | 1,024 elements | 1,271.6 | 223.7 | 5.68× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,083.0 | 541.5 | 5.69× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,408.3 | 772.9 | 5.70× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 437.5 | 5.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,333.5 | 583.0 | 5.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,250.0 | 916.5 | 5.73× faster |
| Output reuse: logical or | 8 × 3, float64 | 931.2 | 162.5 | 5.73× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,068.7 | 533.3 | 5.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,000.0 | 520.5 | 5.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,125.0 | 542.0 | 5.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,375.0 | 584.0 | 5.78× faster |
| Output reuse: amin | 512 × 3, float64 | 6,648.0 | 1,150.0 | 5.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,416.5 | 417.0 | 5.79× faster |
| argwhere | 1,024 elements | 3,744.2 | 644.1 | 5.81× faster |
| fabs | 1,024 elements | 1,261.9 | 216.9 | 5.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,437.5 | 417.0 | 5.85× faster |
| argmax | 3 elements | 598.3 | 102.1 | 5.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,937.5 | 500.0 | 5.88× faster |
| Array method: mean | 3 elements | 1,150.0 | 195.6 | 5.88× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,209.0 | 375.0 | 5.89× faster |
| searchsorted | 3 elements | 556.9 | 94.4 | 5.90× faster |
| tile | 1,024 elements | 1,867.9 | 316.5 | 5.90× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,204.1 | 372.9 | 5.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,187.5 | 875.0 | 5.93× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place left shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,383.4 | 400.0 | 5.96× faster |
| in-place bitwise or | 3 elements | 500.0 | 83.5 | 5.99× faster |
| argmin | 3 elements | 610.4 | 101.7 | 6.00× faster |
| allclose | 1,024 elements | 10,593.5 | 1,750.2 | 6.05× faster |
| operator.matmul | 3 elements | 504.8 | 83.3 | 6.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,292.0 | 708.0 | 6.06× faster |
| Output reuse: isneginf | 8 × 3, float64 | 808.4 | 133.3 | 6.06× faster |
| linspace: dtype=int64 | 512 samples | 3,660.5 | 602.1 | 6.08× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,133.3 | 350.0 | 6.10× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,520.8 | 412.5 | 6.11× faster |
| inner | 3 elements | 460.0 | 75.2 | 6.12× faster |
| unique: return index | 512 elements | 13,668.8 | 2,233.3 | 6.12× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,100.0 | 179.2 | 6.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,812.5 | 458.0 | 6.14× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,916.5 | 958.0 | 6.18× faster |
| hstack | 3 elements | 826.2 | 133.6 | 6.18× faster |
| around | 3 elements | 608.1 | 97.7 | 6.22× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 937.5 | 150.0 | 6.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,125.0 | 500.0 | 6.25× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,650.0 | 262.5 | 6.29× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 279.2 | 6.33× faster |
| mean | 1,024 elements | 1,537.1 | 240.4 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 417.0 | 6.40× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 208.0 | 6.41× faster |
| Output reuse: prod | 8 × 3, float64 | 1,154.2 | 179.2 | 6.44× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,958.0 | 458.0 | 6.46× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.5 | 417.0 | 6.50× faster |
| Output reuse: amax | 8 × 3, float64 | 1,245.8 | 191.7 | 6.50× faster |
| argsort | 3 elements, non-monotonic | 738.1 | 113.5 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,354.0 | 208.0 | 6.51× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| dot | 3 elements | 363.3 | 55.2 | 6.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,020.5 | 458.0 | 6.59× faster |
| unique: return index | 8 elements | 2,627.0 | 397.9 | 6.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 416.0 | 6.61× faster |
| ones | 3 elements | 541.4 | 81.8 | 6.62× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,395.5 | 208.0 | 6.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,395.5 | 208.0 | 6.71× faster |
| 3D vector dot product | pre-existing rows | 363.9 | 54.2 | 6.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,250.0 | 333.5 | 6.75× faster |
| 2D vector dot product | pre-existing rows | 363.8 | 53.6 | 6.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.5 | 6.80× faster |
| diagflat | 32 elements | 2,552.9 | 374.8 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: all | 512 × 3, float64 | 4,479.2 | 656.3 | 6.82× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 292.0 | 6.85× faster |
| ones like | 3 elements | 692.3 | 100.6 | 6.88× faster |
| Arguments: unique options | 512 elements | 20,252.1 | 2,933.4 | 6.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,167.0 | 458.0 | 6.91× faster |
| round | 3 elements | 590.2 | 85.1 | 6.94× faster |
| Output reuse: all | 8 × 3, float64 | 1,185.4 | 170.8 | 6.94× faster |
| Output reuse: amin | 8 × 3, float64 | 1,245.8 | 179.2 | 6.95× faster |
| Output reuse: any | 8 × 3, float64 | 1,191.7 | 170.9 | 6.97× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,041.0 | 292.0 | 6.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 208.0 | 7.01× faster |
| isclose | 1,024 elements | 9,458.8 | 1,342.1 | 7.05× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,229.5 | 458.0 | 7.05× faster |
| linspace: dtype=int64 | 8 samples | 2,933.3 | 414.6 | 7.08× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,479.0 | 208.0 | 7.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 416.0 | 7.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,666.5 | 375.0 | 7.11× faster |
| squared length | 3 elements | 381.4 | 53.6 | 7.12× faster |
| linspace: dtype=bool | 512 samples | 3,325.0 | 466.7 | 7.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,083.0 | 292.0 | 7.13× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,412.5 | 337.5 | 7.15× faster |
| 3D vector squared length | pre-existing rows | 384.0 | 53.7 | 7.15× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,834.0 | 395.5 | 7.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,292.0 | 459.0 | 7.17× faster |
| argmin | 1,024 elements | 1,269.2 | 176.9 | 7.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,466.6 | 337.5 | 7.31× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,862.5 | 1,758.3 | 7.32× faster |
| 2D vector squared length | pre-existing rows | 382.0 | 52.1 | 7.33× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,625.0 | 1,583.0 | 7.34× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,083.0 | 417.0 | 7.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.5 | 417.0 | 7.39× faster |
| linspace: dtype=float64 | 8 samples | 2,529.2 | 341.7 | 7.40× faster |
| outer | 3 elements | 1,050.4 | 141.7 | 7.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,358.4 | 1,658.4 | 7.45× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,366.7 | 1,656.3 | 7.47× faster |
| ptp | 3 elements | 1,280.2 | 171.3 | 7.47× faster |
| cumsum | 3 elements | 825.6 | 109.4 | 7.55× faster |
| Arguments: interp period | 8 elements | 5,372.9 | 704.2 | 7.63× faster |
| isposinf | 1,024 elements | 1,450.2 | 189.6 | 7.65× faster |
| random.uniform | 3 elements | 1,037.9 | 135.6 | 7.65× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,633.3 | 2,666.7 | 7.74× faster |
| Array protocol: contains | 1,024 int64 elements | 1,153.3 | 149.0 | 7.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,916.5 | 375.0 | 7.78× faster |
| nansum | 1,024 elements, finite/NaN | 4,069.0 | 523.1 | 7.78× faster |
| vector norm: ord=1, axis=0 | 8 elements | 941.7 | 120.9 | 7.79× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,527.0 | 195.8 | 7.80× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,047.9 | 133.3 | 7.86× faster |
| Arguments: index memoryview | 8 × 3, float64 | 975.0 | 120.8 | 8.07× faster |
| outer | 1,024 elements | 8,498.7 | 1,051.3 | 8.08× faster |
| isneginf | 3 elements | 766.0 | 94.6 | 8.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,042.0 | 375.0 | 8.11× faster |
| squared distance | 3 elements | 623.4 | 76.7 | 8.13× faster |
| zeros like | 3 elements | 632.4 | 77.7 | 8.14× faster |
| prod | 3 elements | 824.4 | 101.2 | 8.15× faster |
| linspace: retstep=True | 512 samples | 2,781.2 | 337.5 | 8.24× faster |
| linspace: endpoint=False | 512 samples | 2,591.7 | 312.5 | 8.29× faster |
| 3D vector squared distance | pre-existing rows | 624.7 | 75.2 | 8.31× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,629.2 | 195.8 | 8.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 375.0 | 8.33× faster |
| Output reuse: any | 512 × 3, float64 | 4,168.8 | 500.0 | 8.34× faster |
| cross | 1,024 × 3 | 14,921.9 | 1,788.9 | 8.34× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,114.6 | 133.4 | 8.36× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,645.8 | 195.9 | 8.40× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,089.6 | 129.2 | 8.43× faster |
| indices | 2 × 2 | 1,470.0 | 174.2 | 8.44× faster |
| linspace: dtype=bool | 8 samples | 2,712.5 | 320.9 | 8.45× faster |
| diagflat | 3 elements | 2,251.7 | 266.2 | 8.46× faster |
| any | 3 elements | 1,076.2 | 126.9 | 8.48× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,229.2 | 143.8 | 8.55× faster |
| 2D vector squared distance | pre-existing rows | 621.0 | 72.6 | 8.55× faster |
| cumprod | 3 elements | 813.6 | 94.4 | 8.62× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,500.0 | 1,333.5 | 8.62× faster |
| linspace: retstep=True | 8 samples | 2,370.8 | 270.9 | 8.75× faster |
| linspace: endpoint=False | 8 samples | 2,170.8 | 245.9 | 8.83× faster |
| interp.periodic | 3 elements | 5,180.6 | 569.0 | 9.10× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,212.5 | 129.2 | 9.38× faster |
| distance | 3 elements | 964.3 | 102.5 | 9.41× faster |
| 3D vector distance | pre-existing rows | 966.2 | 102.6 | 9.42× faster |
| sum | 3 elements | 854.5 | 89.9 | 9.51× faster |
| linspace | 1,024 elements | 2,997.6 | 315.1 | 9.51× faster |
| amax | 3 elements | 824.1 | 86.4 | 9.54× faster |
| 2D vector distance | pre-existing rows | 959.6 | 99.7 | 9.62× faster |
| amin | 3 elements | 822.2 | 85.1 | 9.66× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,133.3 | 220.8 | 9.66× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,118.7 | 216.7 | 9.78× faster |
| clip | 3 elements | 1,158.5 | 117.5 | 9.86× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,652.1 | 166.6 | 9.92× faster |
| Output reuse: mean | 8 × 3, float64 | 2,072.9 | 208.3 | 9.95× faster |
| roll | 1,024 elements | 3,434.2 | 342.9 | 10.02× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,688.0 | 167.0 | 10.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,979.5 | 583.0 | 10.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,000.0 | 584.0 | 10.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,021.0 | 583.0 | 10.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,083.0 | 584.0 | 10.42× faster |
| isposinf | 3 elements | 990.4 | 94.4 | 10.49× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,812.5 | 170.9 | 10.61× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,320.8 | 683.3 | 10.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,334.0 | 583.0 | 10.86× faster |
| linalg.norm | 3 elements | 675.3 | 62.0 | 10.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,375.0 | 583.0 | 10.93× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,395.5 | 583.0 | 10.97× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,395.5 | 583.0 | 10.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 208.0 | 11.02× faster |
| random.randint | 3 elements | 2,125.4 | 192.5 | 11.04× faster |
| mean | 3 elements | 1,338.1 | 121.0 | 11.06× faster |
| 3D vector length (norm) | pre-existing rows | 677.9 | 60.8 | 11.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,333.5 | 208.0 | 11.22× faster |
| 2D vector length (norm) | pre-existing rows | 676.3 | 59.9 | 11.29× faster |
| nansum | 3 elements, finite/NaN | 2,072.7 | 180.4 | 11.49× faster |
| any | 1,024 elements | 1,456.2 | 126.5 | 11.51× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,825.0 | 1,245.8 | 11.90× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,460.4 | 120.8 | 12.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,708.5 | 458.0 | 12.46× faster |
| Output reuse: var | 8 × 3, float64 | 5,043.8 | 404.2 | 12.48× faster |
| all | 3 elements | 1,061.8 | 84.9 | 12.51× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,729.5 | 458.0 | 12.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,771.0 | 459.0 | 12.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,250.0 | 416.0 | 12.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,791.5 | 458.0 | 12.65× faster |
| unique: return counts | 8 elements | 4,358.3 | 341.6 | 12.76× faster |
| determinant | 3 × 3 | 1,415.5 | 110.9 | 12.76× faster |
| linalg.det | 3 × 3 | 1,436.9 | 110.9 | 12.96× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,581.3 | 197.9 | 13.04× faster |
| roll | 3 elements | 3,226.5 | 246.5 | 13.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,042.0 | 458.0 | 13.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,042.0 | 458.0 | 13.19× faster |
| Output reuse: std | 8 × 3, float64 | 5,333.3 | 404.2 | 13.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,062.5 | 458.0 | 13.24× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,329.2 | 175.0 | 13.31× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,502.1 | 554.2 | 13.54× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,208.5 | 458.0 | 13.56× faster |
| argwhere | 3 elements | 1,265.4 | 93.2 | 13.58× faster |
| tile | 3 elements | 1,607.7 | 116.7 | 13.78× faster |
| linspace | 3 elements | 2,282.2 | 163.3 | 13.98× faster |
| normalize | 3 elements | 1,079.2 | 76.8 | 14.05× faster |
| Arguments: unique equal nan | 8 elements | 4,410.4 | 312.5 | 14.11× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,831.2 | 129.2 | 14.17× faster |
| 3D vector normalization | pre-existing rows | 1,101.2 | 76.4 | 14.41× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,137.5 | 1,870.8 | 14.51× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,833.5 | 333.0 | 14.52× faster |
| 2D vector normalization | pre-existing rows | 1,099.6 | 75.5 | 14.56× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,208.4 | 354.1 | 14.71× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,777.1 | 1,875.0 | 14.81× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,443.8 | 1,850.0 | 14.83× faster |
| Arguments: unique options | 8 elements | 7,633.4 | 512.5 | 14.89× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,083.3 | 1,860.4 | 15.10× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,735.4 | 441.6 | 15.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,229.5 | 334.0 | 15.66× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,772.9 | 812.5 | 15.72× faster |
| Arguments: var correction | 8 × 3, float64 | 5,141.7 | 325.0 | 15.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,312.0 | 333.0 | 15.95× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,208.3 | 1,575.0 | 16.01× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,354.0 | 333.5 | 16.05× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,935.5 | 1,608.3 | 16.13× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,417.0 | 333.0 | 16.27× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,087.5 | 312.5 | 16.28× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,520.9 | 337.5 | 16.36× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,833.0 | 292.0 | 16.55× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,267.1 | 1,644.8 | 16.58× faster |
| nanmax | 3 elements, finite/NaN | 1,519.8 | 90.8 | 16.74× faster |
| nanmin | 3 elements, finite/NaN | 1,517.3 | 90.6 | 16.75× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,258.4 | 1,562.5 | 16.81× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,604.5 | 333.0 | 16.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,625.0 | 333.0 | 16.89× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,279.2 | 1,550.0 | 16.95× faster |
| Arguments: std correction | 8 × 3, float64 | 5,412.5 | 312.5 | 17.32× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,383.3 | 310.5 | 17.34× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,170.8 | 714.6 | 18.43× faster |
| Array protocol: contains | 3 int64 elements | 939.2 | 50.7 | 18.52× faster |
| unique | 3 elements | 3,875.0 | 185.8 | 20.86× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,885.4 | 610.4 | 26.02× faster |
| std | 3 elements | 4,603.3 | 172.9 | 26.62× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,166.2 | 1,290.0 | 28.81× faster |
| unique: axis=0, return index | 8 × 2 | 12,743.7 | 431.3 | 29.55× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,085.4 | 604.2 | 29.93× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,464.6 | 5,420.9 | 31.63× faster |
| unique: axis=0, return counts | 512 × 2 | 125,895.9 | 3,945.8 | 31.91× faster |
| unique: axis=0, return counts | 8 × 2 | 14,727.1 | 445.9 | 33.03× faster |
| isclose | 3 elements | 7,217.7 | 211.3 | 34.16× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 140,968.8 | 3,941.6 | 35.76× faster |
| unique: axis=0, return index | 512 × 2 | 131,248.0 | 3,414.5 | 38.44× faster |
| allclose | 3 elements | 8,275.2 | 122.7 | 67.44× faster |
| 3D vector cross product | pre-existing rows | 9,565.1 | 83.0 | 115.24× faster |
| cross | 3 elements | 9,601.8 | 81.2 | 118.25× faster |
| Array protocol: repr | 3 int64 elements | 10,178.3 | 81.5 | 124.89× faster |
| coplanar | 4 points | 11,438.8 | 48.1 | 237.81× faster |
| coplanar | 1,024 points | 688,554.6 | 1,082.7 | 635.96× faster |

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

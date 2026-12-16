# nvarray full benchmark (arm64, darwin)

**2026-12-15 17:35 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1919/1997**
Median nvarray vs NumPy: **2.73× faster** · Average nvarray vs NumPy: **4.40× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 8,208.0 | 19,833.5 | 2.42× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 8,729.0 | 20,500.0 | 2.35× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,964.6 | 9,089.5 | 2.29× slower |
| exp **NumPy wins** | 1,024 elements | 2,755.2 | 6,099.4 | 2.21× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, contiguous | 2,625.0 | 5,250.0 | 2.00× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 479.5 | 854.5 | 1.78× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,463.5 | 14,932.5 | 1.76× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, reversed | 3,187.5 | 5,250.0 | 1.65× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 3,250.0 | 5,250.0 | 1.62× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,774.8 | 5,871.0 | 1.56× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,375.0 | 11,458.0 | 1.55× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,500.0 | 11,125.0 | 1.48× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,625.0 | 11,292.0 | 1.48× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,750.0 | 11,083.0 | 1.43× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.2 | 412.5 | 1.36× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 3,770.9 | 5,106.3 | 1.35× slower |
| unique with inverse indices **NumPy wins** | 512 elements, float64, reversed | 11,667.0 | 15,708.0 | 1.35× slower |
| unique with inverse indices **NumPy wins** | 512 elements, float64, contiguous | 11,729.0 | 15,666.5 | 1.34× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 3,770.8 | 4,985.5 | 1.32× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 4,708.3 | 6,054.2 | 1.29× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,375.0 | 11,917.0 | 1.27× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,583.5 | 12,125.0 | 1.27× slower |
| log **NumPy wins** | 1,024 elements | 3,252.5 | 4,074.0 | 1.25× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,125.0 | 11,333.0 | 1.24× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,375.0 | 11,333.0 | 1.21× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,937.5 | 11,979.0 | 1.21× slower |
| sin **NumPy wins** | 1,024 elements | 2,770.5 | 3,327.8 | 1.20× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 4,750.0 | 5,691.6 | 1.20× slower |
| cos **NumPy wins** | 1,024 elements | 2,847.2 | 3,409.5 | 1.20× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,625.0 | 11,458.0 | 1.19× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,125.0 | 12,042.0 | 1.19× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, reversed | 709.0 | 833.0 | 1.17× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 583.0 | 1.17× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 5,195.9 | 6,058.3 | 1.17× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,116.5 | 5,908.7 | 1.15× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,334.0 | 11,917.0 | 1.15× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,354.5 | 11,937.5 | 1.15× slower |
| log2 **NumPy wins** | 1,024 elements | 3,306.7 | 3,811.9 | 1.15× slower |
| log10 **NumPy wins** | 1,024 elements | 3,577.3 | 4,071.0 | 1.14× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 4,529.2 | 5,104.2 | 1.13× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 4,700.0 | 5,195.8 | 1.11× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 22,458.0 | 24,750.0 | 1.10× slower |
| 2D sin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 458.0 | 500.0 | 1.09× slower |
| 2D cos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 458.0 | 500.0 | 1.09× slower |
| Output reuse: arcsinh **NumPy wins** | 8 × 3, float64 | 412.5 | 450.0 | 1.09× slower |
| expm1 **NumPy wins** | 1,024 elements | 3,237.9 | 3,494.6 | 1.08× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 316.7 | 341.7 | 1.08× slower |
| 2D sinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.0 | 583.0 | 1.08× slower |
| 2D log2 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.0 | 583.0 | 1.08× slower |
| 2D log10 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 542.0 | 583.0 | 1.08× slower |
| Output reuse: log10 **NumPy wins** | 8 × 3, float64 | 323.0 | 341.7 | 1.06× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,854.5 | 12,520.5 | 1.06× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, transposed-strided | 2,625.0 | 2,750.0 | 1.05× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,100.0 | 8,481.3 | 1.05× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,292.0 | 12,854.5 | 1.05× slower |
| sinh **NumPy wins** | 1,024 elements | 3,501.9 | 3,658.5 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 22,312.5 | 23,250.0 | 1.04× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 1,667.0 | 1,729.0 | 1.04× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 10,670.8 | 11,052.1 | 1.04× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 2,625.0 | 2,709.0 | 1.03× slower |
| Output reuse: log2 **NumPy wins** | 8 × 3, float64 | 316.7 | 325.0 | 1.03× slower |
| arcsinh **NumPy wins** | 1,024 elements | 7,268.7 | 7,408.1 | 1.02× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,104.5 | 12,333.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 58.3 | 59.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.3 | 59.0 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 58.5 | 59.2 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,670.3 | 7,754.5 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,671.3 | 7,754.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 59.0 | 1.01× slower |
| sin out **NumPy wins** | 512 elements | 1,770.8 | 1,783.3 | 1.01× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,729.0 | 12,812.5 | 1.01× slower |
| 2D expm1 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.0 | 542.0 | 1.00× slower |
| 2D arcsinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 958.0 | 959.0 | 1.00× slower |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: expm1 | 8 × 3, float64 | 320.8 | 320.8 | same speed |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 325.0 | same speed |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 583.5 | 583.0 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,020.8 | 9,956.2 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,584.0 | 13,479.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,483.3 | 5,437.5 | 1.01× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 341.7 | 1.01× faster |
| Output reuse: arctan | 8 × 3, float64 | 341.6 | 337.5 | 1.01× faster |
| Array protocol: reversed | 3 int64 elements | 201.6 | 198.9 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,102.0 | 11,870.8 | 1.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 9,458.0 | 1.04× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,847.9 | 5,620.8 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 9,250.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 217.3 | 208.1 | 1.04× faster |
| tan | 1,024 elements | 3,562.8 | 3,410.2 | 1.04× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 8,292.0 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,709.0 | 8,292.0 | 1.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,625.0 | 1.05× faster |
| arctan | 1,024 elements | 3,987.1 | 3,771.9 | 1.06× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 5,862.5 | 1.06× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 325.0 | 1.06× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 625.0 | 1.07× faster |
| arccos | 1,024 elements | 4,172.8 | 3,915.0 | 1.07× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 542.0 | 1.08× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,300.0 | 3,041.6 | 1.08× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,468.8 | 3,183.3 | 1.09× faster |
| Array method: tolist | 3 elements | 110.3 | 101.1 | 1.09× faster |
| Output reuse: maximum | 512 × 3, float64 | 975.0 | 891.7 | 1.09× faster |
| Output reuse: minimum | 512 × 3, float64 | 983.3 | 891.7 | 1.10× faster |
| Array method: tolist | 1,024 elements | 11,865.0 | 10,714.2 | 1.11× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,854.2 | 7,062.5 | 1.11× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,584.0 | 9,500.0 | 1.11× faster |
| divmod | 1,024 elements | 5,278.4 | 4,734.5 | 1.11× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 279.1 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,334.0 | 2,083.5 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,841.5 | 47,130.0 | 1.12× faster |
| Output reuse: sin | 8 × 3, float64 | 310.5 | 275.0 | 1.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,145.5 | 1,895.5 | 1.13× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,541.5 | 12,812.5 | 1.13× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,250.0 | 11,645.5 | 1.14× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.4 | 5,850.0 | 1.14× faster |
| Array method: transpose | 3 elements | 152.9 | 134.2 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 2,083.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,807.1 | 51,511.3 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 67,274.2 | 58,793.1 | 1.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 8,292.0 | 1.15× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,792.0 | 3,292.0 | 1.15× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 8,979.0 | 7,792.0 | 1.15× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 7,916.5 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 2,125.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,459.0 | 2,125.0 | 1.16× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,504.2 | 1,295.8 | 1.16× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,479.5 | 11,584.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,249.6 | 1,072.1 | 1.17× faster |
| log1p | 1,024 elements | 4,586.9 | 3,932.3 | 1.17× faster |
| Output reuse: tan | 8 × 3, float64 | 323.0 | 275.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 152.1 | 129.2 | 1.18× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 45,382.3 | 38,533.5 | 1.18× faster |
| hypot | 1,024 elements | 2,272.0 | 1,927.4 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,295.9 | 5,314.5 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,685.5 | 7,329.2 | 1.19× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,379.2 | 2,850.0 | 1.19× faster |
| Output reuse: arccos | 8 × 3, float64 | 345.9 | 291.7 | 1.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,250.0 | 1,875.0 | 1.20× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 958.0 | 791.5 | 1.21× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 7,208.4 | 1.21× faster |
| random.seed | seed value | 1,514.0 | 1,246.5 | 1.21× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.5 | 959.0 | 1.22× faster |
| arctan2 | 1,024 elements | 6,853.9 | 5,630.6 | 1.22× faster |
| Output reuse: stack | 512 × 3, float64 | 6,150.0 | 5,039.5 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,770.8 | 5,545.9 | 1.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,125.0 | 8,292.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,291.5 | 1,875.0 | 1.22× faster |
| floor divide | 1,024 elements | 5,190.8 | 4,246.2 | 1.22× faster |
| Array method: prod | 1,024 elements | 1,752.1 | 1,428.8 | 1.23× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 337.5 | 1.23× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 337.5 | 1.23× faster |
| Array method: ravel | 3 elements | 96.5 | 77.8 | 1.24× faster |
| Array method: ravel | 1,024 elements | 96.6 | 77.8 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.4 | 608.3 | 1.25× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 833.0 | 1.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 7,895.5 | 1.26× faster |
| vecdot | 1,024 elements | 640.4 | 508.3 | 1.26× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,354.2 | 1,070.8 | 1.26× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 345.8 | 1.27× faster |
| fromiter | 1,024 elements | 11,808.3 | 9,311.2 | 1.27× faster |
| arcsin | 1,024 elements | 4,512.5 | 3,546.5 | 1.27× faster |
| Arguments: fromiter count | 512 Python integers | 6,120.8 | 4,779.2 | 1.28× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,754.2 | 5,266.7 | 1.28× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.7 | 101.7 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.2 | 135.2 | 1.30× faster |
| remainder | 1,024 elements | 5,235.7 | 4,037.8 | 1.30× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 208.3 | 1.30× faster |
| Arguments: astype copy | 512 × 3, float64 | 114.6 | 87.5 | 1.31× faster |
| Array method: reshape | 1,024 elements | 141.6 | 108.1 | 1.31× faster |
| zeros | 1,024 elements | 236.7 | 180.6 | 1.31× faster |
| mod | 1,024 elements | 5,224.7 | 3,970.5 | 1.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,437.5 | 7,917.0 | 1.32× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 4,125.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,683.3 | 11,716.7 | 1.34× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 189.5 | 1.34× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,354.5 | 1,750.0 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,685.4 | 11,627.1 | 1.35× faster |
| concatenate | 3 elements | 389.0 | 287.9 | 1.35× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 791.0 | 583.0 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,933.4 | 11,700.0 | 1.36× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,185.4 | 864.6 | 1.37× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 291.6 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,476.6 | 1,075.7 | 1.37× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 812.5 | 591.7 | 1.37× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,292.0 | 3,125.0 | 1.37× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 816.7 | 591.7 | 1.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.5 | 1,750.0 | 1.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.5 | 1,750.0 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,417.0 | 1,750.0 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 1,750.0 | 1.38× faster |
| squeeze | 1 × 3 | 197.1 | 141.5 | 1.39× faster |
| concatenate | 1,024 elements | 699.2 | 500.6 | 1.40× faster |
| float64 | scalar 3 | 86.5 | 61.7 | 1.40× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,917.0 | 6,333.0 | 1.41× faster |
| float64 | scalar 1,024 | 86.7 | 61.5 | 1.41× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,125.0 | 1.41× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.8 | 562.5 | 1.41× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.5 | 500.0 | 1.42× faster |
| left shift | 1,024 elements | 467.5 | 329.4 | 1.42× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 6,333.5 | 1.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,333.0 | 1.42× faster |
| right shift | 1,024 elements | 497.1 | 349.5 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 509.0 | 357.5 | 1.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,750.0 | 3,334.0 | 1.42× faster |
| integer maximum | 1,024 elements, int64 | 507.9 | 356.1 | 1.43× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,062.5 | 2,145.5 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 583.0 | 1.43× faster |
| atleast 1d | 3 elements | 158.3 | 110.6 | 1.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.5 | 2,125.0 | 1.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 2,125.0 | 1.43× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 6,250.0 | 1.43× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 304.2 | 1.44× faster |
| atleast 1d | 1,024 elements | 158.5 | 110.2 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 2,042.0 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,066.3 | 1,435.5 | 1.44× faster |
| nvarray | 1,024 elements | 236.1 | 163.5 | 1.44× faster |
| Output reuse: divmod | 8 × 3, float64 | 827.1 | 570.8 | 1.45× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.6 | 304.2 | 1.45× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.3 | 229.2 | 1.45× faster |
| divide | 1,024 elements | 483.1 | 332.0 | 1.46× faster |
| Arguments: transpose axes | 512 × 3, float64 | 333.4 | 229.1 | 1.46× faster |
| true divide | 1,024 elements | 483.6 | 332.2 | 1.46× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 791.0 | 542.0 | 1.46× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 179.2 | 1.46× faster |
| Output reuse: round | 512 × 3, float64 | 812.5 | 554.2 | 1.47× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 917.0 | 625.0 | 1.47× faster |
| operator.right shift | 1,024 elements | 506.2 | 344.0 | 1.47× faster |
| Output reuse: trunc | 512 × 3, float64 | 454.2 | 308.3 | 1.47× faster |
| operator.left shift | 1,024 elements | 479.4 | 324.2 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,605.6 | 1,078.3 | 1.49× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 167.0 | 1.50× faster |
| Array method: reshape | 3 elements | 141.5 | 94.4 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 500.0 | 1.50× faster |
| logical xor | 1,024 elements | 949.5 | 633.0 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,725.0 | 2,479.1 | 1.50× faster |
| sqrt | 1,024 elements | 595.7 | 396.0 | 1.50× faster |
| frombuffer.writable | 3 elements | 142.5 | 94.6 | 1.51× faster |
| frombuffer.writable | 1,024 elements | 142.5 | 94.6 | 1.51× faster |
| operator.floordiv | 1,024 elements | 1,622.2 | 1,074.3 | 1.51× faster |
| sqrt out | 512 elements | 425.0 | 279.2 | 1.52× faster |
| in-place mod | 1,024 elements | 2,041.0 | 1,333.0 | 1.53× faster |
| maximum | 1,024 elements | 495.2 | 323.0 | 1.53× faster |
| Output reuse: negative | 512 × 3, float64 | 441.7 | 287.5 | 1.54× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 542.0 | 1.54× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 675.0 | 1.54× faster |
| operator.divmod | 1,024 elements | 2,249.7 | 1,459.5 | 1.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,771.0 | 6,333.5 | 1.54× faster |
| flip | 3 elements | 271.3 | 175.8 | 1.54× faster |
| Output reuse: abs | 512 × 3, float64 | 443.8 | 287.5 | 1.54× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,604.5 | 6,208.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 1,750.0 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 175.0 | 1.55× faster |
| repeat | 1,024 elements | 1,270.2 | 820.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,229.0 | 2,083.0 | 1.55× faster |
| flip | 1,024 elements | 272.1 | 175.4 | 1.55× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 279.2 | 1.55× faster |
| integer divmod | 1,024 elements, int64 | 2,243.6 | 1,445.4 | 1.55× faster |
| Output reuse: invert | 512 × 3, int64 | 433.4 | 279.1 | 1.55× faster |
| minimum | 1,024 elements | 492.4 | 316.7 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| prod | 1,024 elements | 2,152.7 | 1,383.3 | 1.56× faster |
| subtract | 1,024 elements | 453.9 | 291.6 | 1.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 2,084.0 | 1.56× faster |
| iterable | 3 elements | 92.7 | 59.2 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,750.0 | 1.57× faster |
| Arguments: fromiter count | 8 Python integers | 439.6 | 279.1 | 1.58× faster |
| iterable | 1,024 elements | 93.5 | 59.2 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,770.5 | 1,750.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| array | 3 elements | 221.3 | 139.6 | 1.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 2,042.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,583.5 | 2,250.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 1,333.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.0 | 1,750.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 1,958.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 379.2 | 237.5 | 1.60× faster |
| multiply | 1,024 elements | 464.6 | 290.7 | 1.60× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 906.2 | 566.6 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 417.0 | 1.60× faster |
| empty | 1,024 elements | 142.2 | 88.8 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 416.5 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 416.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 416.0 | 1.60× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 158.3 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.0 | 1,292.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 1,937.5 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 1,833.0 | 1.61× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| Array protocol: unpickle | 3 int64 elements | 1,853.7 | 1,147.4 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 541.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 541.0 | 1.62× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,459.0 | 3,375.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 500.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,979.5 | 1,833.0 | 1.63× faster |
| nvarray | 3 elements | 122.4 | 75.3 | 1.63× faster |
| add | 1,024 elements | 461.8 | 283.1 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,833.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,833.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,395.5 | 6,333.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,520.5 | 2,750.0 | 1.64× faster |
| zeros | 3 elements | 122.3 | 74.3 | 1.65× faster |
| Output reuse: power | 8 × 3, float64 | 583.3 | 354.2 | 1.65× faster |
| Array method: flatten | 1,024 elements | 333.6 | 202.5 | 1.65× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,114.5 | 1,283.3 | 1.65× faster |
| isinf | 1,024 elements | 390.8 | 237.1 | 1.65× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 417.0 | 1.65× faster |
| pow | 3 elements | 272.4 | 165.1 | 1.65× faster |
| power | 3 elements | 272.0 | 164.8 | 1.65× faster |
| empty | 3 elements | 116.9 | 70.8 | 1.65× faster |
| var | 1,024 elements | 5,216.9 | 3,156.5 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,479.5 | 2,709.0 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,375.0 | 6,250.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 1,791.0 | 1.66× faster |
| isnan | 1,024 elements | 392.7 | 236.0 | 1.66× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 645.9 | 387.5 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 834.0 | 500.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 834.0 | 500.0 | 1.67× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 650.0 | 387.5 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,667.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 1,750.0 | 1.69× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,162.5 | 1,279.2 | 1.69× faster |
| Output reuse: divide | 512 × 3, float64 | 683.4 | 404.2 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,750.0 | 1.69× faster |
| square | 3 elements | 237.5 | 140.2 | 1.69× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 650.0 | 383.3 | 1.70× faster |
| var | 3 elements | 4,441.5 | 2,616.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 417.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 417.0 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,417.0 | 5,541.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 416.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 416.5 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,541.0 | 2,666.5 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,542.0 | 2,666.5 | 1.70× faster |
| sin out | 8 elements | 262.5 | 154.1 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,375.0 | 5,500.0 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,770.5 | 5,708.0 | 1.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,750.0 | 5,687.5 | 1.71× faster |
| ndim | 3 elements | 120.0 | 70.0 | 1.71× faster |
| ndim | 1,024 elements | 120.0 | 70.0 | 1.71× faster |
| frombuffer | 3 elements | 160.2 | 93.3 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.0 | 2,667.0 | 1.72× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,842.8 | 1,072.2 | 1.72× faster |
| Array method: copy | 1,024 elements | 341.7 | 198.1 | 1.72× faster |
| frombuffer | 1,024 elements | 160.4 | 92.7 | 1.73× faster |
| square | 1,024 elements | 414.0 | 238.1 | 1.74× faster |
| integer mod | 1,024 elements, int64 | 1,835.4 | 1,051.0 | 1.75× faster |
| integer remainder | 1,024 elements, int64 | 1,834.9 | 1,049.6 | 1.75× faster |
| diagonal | 32 × 32 | 405.8 | 232.1 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 166.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,604.5 | 2,625.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 166.0 | 1.76× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 156.3 | 1.76× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 625.0 | 354.5 | 1.76× faster |
| fromiter | 3 elements | 347.9 | 196.9 | 1.77× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 729.2 | 412.5 | 1.77× faster |
| diagonal | 1 × 3 | 406.3 | 229.6 | 1.77× faster |
| Output reuse: positive | 8 × 3, float64 | 258.3 | 145.8 | 1.77× faster |
| Output reuse: right shift | 512 × 3, int64 | 650.0 | 366.7 | 1.77× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 375.0 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 243.8 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 375.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,254.1 | 704.1 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,054.2 | 5,637.5 | 1.78× faster |
| interp | 1,024 elements | 4,856.7 | 2,719.0 | 1.79× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,648.0 | 17,139.6 | 1.79× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 395.5 | 1.79× faster |
| linalg.norm | 1,024 elements | 811.9 | 453.5 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,209.0 | 1,792.0 | 1.79× faster |
| Arguments: take clip | 8 × 3, float64 | 733.3 | 408.4 | 1.80× faster |
| trunc | 3 elements | 239.0 | 133.1 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 417.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 417.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| logical not | 1,024 elements | 631.5 | 350.4 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.0 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.0 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 416.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 416.0 | 1.80× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.1 | 362.5 | 1.80× faster |
| array split | 1,024 elements | 3,513.7 | 1,945.2 | 1.81× faster |
| Output reuse: negative | 8 × 3, float64 | 256.3 | 141.6 | 1.81× faster |
| round.decimals | 1,024 elements | 2,007.7 | 1,108.7 | 1.81× faster |
| trunc | 1,024 elements | 415.8 | 229.4 | 1.81× faster |
| sqrt out | 8 elements | 241.7 | 133.3 | 1.81× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 183.4 | 1.82× faster |
| around.decimals | 1,024 elements | 2,009.4 | 1,105.4 | 1.82× faster |
| isfinite | 1,024 elements | 377.7 | 207.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,708.0 | 2,584.0 | 1.82× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 287.5 | 1.83× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,341.6 | 17,104.1 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 375.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 687.5 | 375.0 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,250.0 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,084.0 | 5,500.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,209.0 | 1,750.0 | 1.83× faster |
| arange | 1,024 elements | 427.0 | 232.7 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,250.0 | 5,583.0 | 1.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,104.5 | 5,500.0 | 1.84× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 543.8 | 295.8 | 1.84× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 135.4 | 1.85× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 770.5 | 417.0 | 1.85× faster |
| Output reuse: abs | 8 × 3, float64 | 254.2 | 137.5 | 1.85× faster |
| Array method: copy | 3 elements | 169.0 | 91.3 | 1.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 771.0 | 416.5 | 1.85× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 416.0 | 1.85× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 770.5 | 416.0 | 1.85× faster |
| Array method: flatten | 3 elements | 175.6 | 94.8 | 1.85× faster |
| where(condition): 1d | 8 elements | 262.5 | 141.7 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,437.5 | 5,625.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.5 | 1,167.0 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,184.7 | 1,712.4 | 1.86× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 187.5 | 1.87× faster |
| ceil | 1,024 elements | 400.8 | 214.7 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 1,916.0 | 1.87× faster |
| mod | 3 elements | 268.6 | 143.6 | 1.87× faster |
| remainder | 3 elements | 268.4 | 143.3 | 1.87× faster |
| fmin | 1,024 elements | 512.5 | 273.5 | 1.87× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 133.4 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,125.0 | 1,667.0 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| fmax | 1,024 elements | 511.7 | 272.7 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 354.5 | 1.88× faster |
| Output reuse: take | 8 × 3, float64 | 1,027.0 | 545.9 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 266.6 | 141.7 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 354.5 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,545.9 | 820.9 | 1.88× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.9 | 250.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,146.0 | 1,667.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| floor | 1,024 elements | 404.6 | 214.1 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 316.7 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 395.5 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 395.5 | 1.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 395.5 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,166.0 | 1,667.0 | 1.90× faster |
| Output reuse: invert | 8 × 3, int64 | 254.1 | 133.4 | 1.90× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 1,875.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 318.7 | 166.6 | 1.91× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.9 | 245.9 | 1.92× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.8 | 245.8 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 958.0 | 500.0 | 1.92× faster |
| Output reuse: remainder | 8 × 3, float64 | 529.2 | 275.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,125.0 | 1.93× faster |
| atleast 2d | 1,024 elements | 302.7 | 157.1 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,167.0 | 1.93× faster |
| rint | 1,024 elements | 402.7 | 208.7 | 1.93× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,520.5 | 2,334.0 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 131.2 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 133.3 | 1.94× faster |
| split | 1,024 elements | 3,881.0 | 2,002.7 | 1.94× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 333.0 | 1.94× faster |
| atleast 2d | 3 elements | 304.6 | 156.9 | 1.94× faster |
| integer add | 1,024 elements, int64 | 453.8 | 233.6 | 1.94× faster |
| Output reuse: multiply | 512 × 3, float64 | 604.1 | 310.5 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 841.4 | 432.1 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,667.0 | 1.95× faster |
| Output reuse: signbit | 8 × 3, float64 | 252.0 | 129.2 | 1.95× faster |
| fmin.different | 1,024 elements | 487.3 | 249.8 | 1.95× faster |
| bitwise and | 1,024 elements | 450.5 | 230.5 | 1.95× faster |
| bitwise or | 1,024 elements | 451.5 | 230.9 | 1.96× faster |
| size | 3 elements | 144.2 | 73.7 | 1.96× faster |
| normalize | 1,024 elements | 1,465.5 | 748.2 | 1.96× faster |
| size | 1,024 elements | 144.4 | 73.7 | 1.96× faster |
| Output reuse: add | 512 × 3, float64 | 612.5 | 312.5 | 1.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,708.4 | 17,137.5 | 1.97× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 131.2 | 1.97× faster |
| copysign | 3 elements | 259.2 | 131.5 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,417.0 | 5,792.0 | 1.97× faster |
| integer subtract | 1,024 elements, int64 | 453.2 | 229.8 | 1.97× faster |
| subtract | 3 elements | 255.0 | 129.3 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,584.0 | 1.97× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 312.5 | 158.3 | 1.97× faster |
| add | 3 elements | 257.5 | 130.4 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 1,667.0 | 1.97× faster |
| interp.periodic | 1,024 elements | 22,148.7 | 11,213.1 | 1.98× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,958.0 | 2,000.0 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,062.5 | 1,042.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,083.5 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,083.5 | 1.98× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,229.5 | 1,125.0 | 1.98× faster |
| bitwise xor | 1,024 elements | 457.6 | 230.7 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,375.0 | 5,729.5 | 1.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,979.5 | 1,500.0 | 1.99× faster |
| Arguments: take wrap | 8 × 3, float64 | 762.5 | 383.3 | 1.99× faster |
| bincount | 3 elements | 235.8 | 118.3 | 1.99× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 334.0 | 1.99× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 334.0 | 1.99× faster |
| multiply | 3 elements | 256.6 | 128.6 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 334.0 | 2.00× faster |
| integer abs | 1,024 elements, int64 | 408.3 | 204.5 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 354.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 308.3 | 154.2 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,375.0 | 5,687.5 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 416.0 | 208.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 834.0 | 417.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,166.5 | 1,583.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,166.5 | 1,583.0 | 2.00× faster |
| abs | 1,024 elements | 408.0 | 203.7 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| degrees | 3 elements | 226.5 | 112.9 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,541.5 | 5,750.0 | 2.01× faster |
| integer absolute | 1,024 elements, int64 | 404.9 | 201.7 | 2.01× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,937.5 | 1,458.5 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,417.0 | 5,667.0 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,417.0 | 5,667.0 | 2.01× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.8 | 283.3 | 2.01× faster |
| where(condition): 2d | 512 × 2 | 4,441.7 | 2,204.1 | 2.02× faster |
| empty like | 3 elements | 181.2 | 89.8 | 2.02× faster |
| arcsinh | 3 elements | 253.3 | 125.4 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 1,000.0 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,062.5 | 1,020.5 | 2.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,958.0 | 1,958.0 | 2.02× faster |
| absolute | 1,024 elements | 410.1 | 202.8 | 2.02× faster |
| array split | 3 elements | 3,067.7 | 1,516.5 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,541.0 | 1,750.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,750.0 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,812.5 | 5,833.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,729.0 | 5,791.5 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,208.0 | 1,584.0 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,583.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 1,500.0 | 2.03× faster |
| fabs | 3 elements | 237.1 | 116.9 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 1,458.0 | 2.03× faster |
| fmin | 3 elements | 268.5 | 132.3 | 2.03× faster |
| nanmin | 1,024 elements, finite/NaN | 1,603.1 | 789.0 | 2.03× faster |
| fmax | 3 elements | 269.4 | 132.5 | 2.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,167.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,667.0 | 2,292.0 | 2.04× faster |
| negative | 1,024 elements | 407.5 | 200.1 | 2.04× faster |
| invert | 1,024 elements | 400.2 | 196.5 | 2.04× faster |
| integer equal | 1,024 elements, int64 | 431.5 | 211.8 | 2.04× faster |
| arange | 3 elements | 257.8 | 126.4 | 2.04× faster |
| integer positive | 1,024 elements, int64 | 401.3 | 196.6 | 2.04× faster |
| integer less | 1,024 elements, int64 | 433.0 | 212.1 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| rad2deg | 3 elements | 228.4 | 111.8 | 2.04× faster |
| integer negative | 1,024 elements, int64 | 408.2 | 199.7 | 2.04× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.8 | 279.2 | 2.04× faster |
| integer less equal | 1,024 elements, int64 | 433.7 | 212.1 | 2.04× faster |
| Arguments: index range | 512 × 3, float64 | 16,835.4 | 8,231.3 | 2.05× faster |
| integer greater | 1,024 elements, int64 | 435.0 | 212.3 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,616.3 | 788.5 | 2.05× faster |
| integer greater equal | 1,024 elements, int64 | 435.1 | 212.2 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.5 | 833.0 | 2.05× faster |
| integer multiply | 1,024 elements, int64 | 727.4 | 354.6 | 2.05× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,237.5 | 1,089.6 | 2.05× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 770.5 | 375.0 | 2.05× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 375.0 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,625.0 | 2,250.0 | 2.06× faster |
| deg2rad | 3 elements | 226.7 | 110.2 | 2.06× faster |
| bitwise invert | 1,024 elements | 416.9 | 202.2 | 2.06× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 133.3 | 2.06× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 467.4 | 226.0 | 2.07× faster |
| radians | 3 elements | 229.0 | 110.6 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 468.9 | 226.3 | 2.07× faster |
| integer not equal | 1,024 elements, int64 | 440.9 | 212.7 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,729.5 | 834.0 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,084.0 | 2.08× faster |
| integer operator.add | 1,024 elements, int64 | 466.6 | 224.7 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.5 | 2.08× faster |
| copy | 1,024 elements | 449.6 | 216.5 | 2.08× faster |
| integer operator.subtract | 1,024 elements, int64 | 464.4 | 223.5 | 2.08× faster |
| signbit | 1,024 elements | 360.0 | 173.1 | 2.08× faster |
| arcsin | 3 elements | 241.9 | 116.3 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 2,904.0 | 1,393.5 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 979.5 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 459.0 | 2.09× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,667.0 | 5,583.0 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,395.5 | 5,437.5 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,375.0 | 5,416.5 | 2.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,770.5 | 5,583.5 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| logical xor | 3 elements | 256.9 | 121.7 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 2,250.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,541.0 | 5,458.0 | 2.11× faster |
| floor divide | 3 elements | 267.3 | 126.4 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 354.5 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,708.0 | 1,750.0 | 2.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,208.0 | 1,041.5 | 2.12× faster |
| bitwise not | 1,024 elements | 409.8 | 193.2 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,687.5 | 2,208.5 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 229.8 | 108.2 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,791.0 | 5,542.0 | 2.13× faster |
| Array method: astype | 3 elements | 212.6 | 99.9 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 709.0 | 333.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 709.0 | 333.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 958.0 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,208.3 | 1,975.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.5 | 958.0 | 2.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 312.5 | 2.13× faster |
| integer operator.equal | 1,024 elements, int64 | 445.9 | 209.2 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,375.0 | 5,334.0 | 2.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 312.5 | 2.13× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 356.2 | 166.7 | 2.14× faster |
| integer operator.invert | 1,024 elements, int64 | 411.4 | 192.5 | 2.14× faster |
| rint | 3 elements | 232.7 | 108.8 | 2.14× faster |
| integer operator.multiply | 1,024 elements, int64 | 742.4 | 347.0 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,417.0 | 5,334.0 | 2.14× faster |
| integer operator.less | 1,024 elements, int64 | 448.5 | 209.5 | 2.14× faster |
| Output reuse: left shift | 8 × 3, int64 | 468.8 | 218.8 | 2.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 449.0 | 209.4 | 2.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,145.5 | 1,000.0 | 2.15× faster |
| logical or | 3 elements | 260.0 | 121.0 | 2.15× faster |
| split | 3 elements | 3,382.5 | 1,572.7 | 2.15× faster |
| Output reuse: right shift | 8 × 3, int64 | 475.0 | 220.8 | 2.15× faster |
| 3D vector subtraction | pre-existing rows | 269.2 | 125.1 | 2.15× faster |
| integer operator.negative | 1,024 elements, int64 | 413.7 | 192.1 | 2.15× faster |
| integer operator.positive | 1,024 elements, int64 | 412.4 | 191.4 | 2.15× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.2 | 350.0 | 2.15× faster |
| integer operator.greater equal | 1,024 elements, int64 | 451.4 | 209.3 | 2.16× faster |
| integer operator.greater | 1,024 elements, int64 | 452.7 | 209.9 | 2.16× faster |
| operator.xor | 1,024 elements | 485.4 | 224.9 | 2.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,804.1 | 833.3 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 542.0 | 250.0 | 2.17× faster |
| integer operator.not equal | 1,024 elements, int64 | 455.2 | 209.9 | 2.17× faster |
| 2D vector subtraction | pre-existing rows | 267.5 | 123.2 | 2.17× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 288.3 | 132.7 | 2.17× faster |
| sign | 1,024 elements | 975.7 | 448.7 | 2.17× faster |
| 3D vector component-wise multiplication | pre-existing rows | 272.7 | 125.3 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,792.0 | 4,021.0 | 2.19× faster |
| log1p | 3 elements | 242.3 | 110.8 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,333.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,937.5 | 4,083.0 | 2.19× faster |
| integer operator.absolute | 1,024 elements, int64 | 422.3 | 192.8 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,583.0 | 3,917.0 | 2.19× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 612.5 | 279.2 | 2.19× faster |
| sinh | 3 elements | 240.6 | 109.6 | 2.20× faster |
| 3D vector addition | pre-existing rows | 273.5 | 124.5 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,542.0 | 3,875.0 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 208.0 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 1,208.0 | 2.21× faster |
| log | 3 elements | 242.5 | 109.8 | 2.21× faster |
| unique | 1,024 elements | 13,595.4 | 6,150.1 | 2.21× faster |
| Array method: max | 1,024 elements | 466.7 | 210.8 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 770.5 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,334.0 | 2.22× faster |
| 2D vector component-wise multiplication | pre-existing rows | 271.2 | 122.3 | 2.22× faster |
| 2D vector addition | pre-existing rows | 271.9 | 122.6 | 2.22× faster |
| Array method: min | 1,024 elements | 467.2 | 210.2 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 750.0 | 2.22× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 187.5 | 2.22× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,042.0 | 916.0 | 2.23× faster |
| exp | 3 elements | 237.9 | 106.7 | 2.23× faster |
| fmin.different | 3 elements | 244.4 | 109.6 | 2.23× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 354.5 | 2.23× faster |
| arctan | 3 elements | 241.7 | 108.3 | 2.23× faster |
| log10 | 3 elements | 240.8 | 107.7 | 2.24× faster |
| Output reuse: vecdot | 8 × 3, float64 | 587.5 | 262.5 | 2.24× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 334.0 | 2.25× faster |
| log2 | 3 elements | 241.7 | 107.5 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 333.5 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| Array method: all | 1,024 elements | 1,053.9 | 468.4 | 2.25× faster |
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
| expm1 | 3 elements | 240.0 | 106.5 | 2.25× faster |
| logical and | 1,024 elements | 1,052.9 | 466.8 | 2.26× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,089.6 | 920.8 | 2.27× faster |
| divide | 3 elements | 251.1 | 110.6 | 2.27× faster |
| Output reuse: var | 512 × 3, float64 | 12,960.4 | 5,695.9 | 2.28× faster |
| squeeze | 1 × 16 × 64 | 205.8 | 90.4 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,042.0 | 2.28× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,016.6 | 445.9 | 2.28× faster |
| shape | 3 elements | 135.0 | 59.2 | 2.28× faster |
| shape | 1,024 elements | 134.6 | 58.8 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,292.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,958.5 | 1,292.0 | 2.29× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,210.5 | 8,822.9 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 1,000.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 1,000.0 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 417.0 | 2.30× faster |
| true divide | 3 elements | 250.5 | 109.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.5 | 1,208.0 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 333.0 | 2.31× faster |
| squared distance | 1,024 elements | 953.6 | 411.5 | 2.32× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 1,042.0 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 1,166.0 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,709.0 | 1,166.0 | 2.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 1,791.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,583.0 | 3,687.5 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 125.0 | 2.33× faster |
| empty like | 1,024 elements | 210.0 | 90.2 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,833.5 | 3,792.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,979.5 | 3,854.5 | 2.33× faster |
| integer divide | 1,024 elements, int64 | 1,586.2 | 680.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,000.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.5 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 125.0 | 2.34× faster |
| maximum | 3 elements | 259.5 | 111.0 | 2.34× faster |
| Arguments: var correction | 512 × 3, float64 | 13,050.0 | 5,575.0 | 2.34× faster |
| integer true divide | 1,024 elements, int64 | 1,594.3 | 680.8 | 2.34× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,127.1 | 5,595.9 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 1,208.0 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,625.0 | 3,667.0 | 2.35× faster |
| minimum | 3 elements | 259.7 | 110.3 | 2.35× faster |
| Output reuse: std | 512 × 3, float64 | 13,468.7 | 5,714.6 | 2.36× faster |
| vstack | 1,024 elements | 1,490.0 | 631.5 | 2.36× faster |
| operator.divmod | 3 elements | 620.2 | 262.6 | 2.36× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 2,291.0 | 2.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,020.8 | 5,500.0 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,145.5 | 1,750.0 | 2.37× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,254.1 | 529.1 | 2.37× faster |
| integer divmod | 3 elements, int64 | 601.1 | 253.6 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 334.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 334.0 | 2.37× faster |
| signbit | 3 elements | 232.7 | 98.1 | 2.37× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,589.4 | 669.4 | 2.37× faster |
| Output reuse: divide | 8 × 3, float64 | 395.9 | 166.6 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 1,750.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,083.0 | 2.39× faster |
| in-place power | 3 elements | 250.0 | 104.5 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,167.0 | 2.39× faster |
| isfinite | 3 elements | 240.6 | 100.4 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.5 | 2.40× faster |
| arctan2 | 3 elements | 265.0 | 110.5 | 2.40× faster |
| copy | 3 elements | 281.0 | 117.1 | 2.40× faster |
| integer power | 3 elements, int64 | 255.9 | 106.6 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 1,750.0 | 2.40× faster |
| integer pow | 3 elements, int64 | 256.3 | 106.5 | 2.41× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 1,000.0 | 2.42× faster |
| ceil | 3 elements | 230.0 | 95.1 | 2.42× faster |
| isinf | 3 elements | 240.8 | 99.4 | 2.42× faster |
| Output reuse: add | 8 × 3, float64 | 404.1 | 166.7 | 2.42× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,035.4 | 427.1 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.5 | 1,167.0 | 2.43× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,416.7 | 583.3 | 2.43× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.9 | 183.4 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,562.5 | 1,875.0 | 2.43× faster |
| tan | 3 elements | 235.0 | 96.5 | 2.44× faster |
| Arguments: std correction | 512 × 3, float64 | 13,560.4 | 5,566.6 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 854.5 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 333.0 | 2.44× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,631.3 | 5,585.5 | 2.44× faster |
| cos | 3 elements | 231.8 | 94.8 | 2.45× faster |
| isnan | 3 elements | 239.4 | 97.9 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,512.5 | 5,504.1 | 2.45× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.9 | 100.0 | 2.46× faster |
| arccos | 3 elements | 234.6 | 95.4 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 1,042.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 1,042.0 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.0 | 270.5 | 2.46× faster |
| sin | 3 elements | 233.8 | 94.7 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,416.5 | 2.47× faster |
| floor | 3 elements | 231.1 | 93.5 | 2.47× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 600.0 | 241.6 | 2.48× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.2 | 162.5 | 2.49× faster |
| Output reuse: multiply | 8 × 3, float64 | 404.2 | 162.5 | 2.49× faster |
| Output reuse: round | 8 × 3, float64 | 616.7 | 247.9 | 2.49× faster |
| sign | 3 elements | 235.1 | 94.5 | 2.49× faster |
| integer negative | 3 elements, int64 | 229.0 | 92.0 | 2.49× faster |
| transpose | 16 × 64 | 240.8 | 96.7 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| integer absolute | 3 elements, int64 | 227.8 | 91.4 | 2.49× faster |
| Arguments: interp period | 512 elements | 9,466.7 | 3,795.8 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,541.0 | 1,417.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,583.0 | 1,833.0 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.8 | 108.3 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,958.5 | 2,375.0 | 2.51× faster |
| transpose | 1 × 3 | 242.3 | 96.5 | 2.51× faster |
| unravel index | 3 elements | 466.3 | 185.6 | 2.51× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.4 | 162.5 | 2.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,041.0 | 1,208.0 | 2.52× faster |
| logical and | 3 elements | 259.3 | 103.0 | 2.52× faster |
| unique: return counts | 512 elements | 7,502.1 | 2,972.9 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,208.5 | 875.0 | 2.52× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,209.0 | 875.0 | 2.52× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 410.4 | 162.5 | 2.53× faster |
| integer abs | 3 elements, int64 | 230.4 | 91.1 | 2.53× faster |
| column stack | 1,024 elements | 1,886.5 | 744.4 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,167.0 | 2.54× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 1,000.0 | 2.54× faster |
| integer positive | 3 elements, int64 | 230.1 | 90.4 | 2.55× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,475.0 | 579.2 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,271.0 | 5,208.5 | 2.55× faster |
| Output reuse: clip | 512 × 3, float64 | 2,241.7 | 879.2 | 2.55× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,916.6 | 2,712.5 | 2.55× faster |
| Arguments: reshape copy | 512 × 3, float64 | 937.5 | 366.6 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,583.5 | 1,791.5 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,041.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,458.5 | 5,250.0 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,145.5 | 5,125.0 | 2.56× faster |
| count nonzero | 3 elements | 168.3 | 65.6 | 2.57× faster |
| Output reuse: fmax | 8 × 3, float64 | 406.3 | 158.3 | 2.57× faster |
| integer floor divide | 3 elements, int64 | 256.7 | 100.0 | 2.57× faster |
| where(condition): 1d | 512 elements | 1,091.6 | 425.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 750.0 | 292.0 | 2.57× faster |
| integer remainder | 3 elements, int64 | 259.0 | 100.6 | 2.57× faster |
| result type | 1,024 elements | 134.4 | 52.2 | 2.57× faster |
| integer mod | 3 elements, int64 | 258.0 | 100.2 | 2.57× faster |
| integer add | 3 elements, int64 | 256.9 | 99.6 | 2.58× faster |
| result type | 3 elements | 134.4 | 52.1 | 2.58× faster |
| positive | 3 elements | 233.3 | 90.3 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 541.0 | 209.0 | 2.59× faster |
| Output reuse: minimum | 8 × 3, float64 | 420.8 | 162.5 | 2.59× faster |
| nonzero | 3 elements | 343.8 | 132.7 | 2.59× faster |
| integer multiply | 3 elements, int64 | 257.3 | 99.3 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,542.0 | 1,750.0 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,250.0 | 5,104.5 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 541.0 | 208.0 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,125.0 | 5,042.0 | 2.60× faster |
| bitwise invert | 3 elements | 228.1 | 87.6 | 2.60× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,604.5 | 1,000.0 | 2.60× faster |
| isscalar | 1,024 elements | 471.0 | 180.6 | 2.61× faster |
| hypot | 3 elements | 257.6 | 98.7 | 2.61× faster |
| bitwise not | 3 elements | 229.9 | 87.9 | 2.62× faster |
| 3D vector component-wise division | pre-existing rows | 263.8 | 100.8 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 334.0 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.0 | 1,208.0 | 2.62× faster |
| integer not equal | 3 elements, int64 | 257.5 | 98.2 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 333.5 | 2.62× faster |
| integer greater equal | 3 elements, int64 | 258.7 | 98.6 | 2.62× faster |
| invert | 3 elements | 230.7 | 87.9 | 2.62× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 1,000.0 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 1,000.0 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 1,000.0 | 2.62× faster |
| integer equal | 3 elements, int64 | 257.8 | 98.2 | 2.63× faster |
| not equal | 3 elements | 258.6 | 98.5 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 333.0 | 2.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 875.0 | 333.0 | 2.63× faster |
| equal | 3 elements | 257.8 | 98.1 | 2.63× faster |
| logical not | 3 elements | 232.1 | 88.1 | 2.63× faster |
| integer less | 3 elements, int64 | 259.0 | 98.3 | 2.63× faster |
| isscalar | 3 elements | 469.4 | 178.1 | 2.64× faster |
| integer greater | 3 elements, int64 | 258.4 | 98.0 | 2.64× faster |
| integer maximum | 3 elements, int64 | 255.0 | 96.7 | 2.64× faster |
| integer subtract | 3 elements, int64 | 257.3 | 97.5 | 2.64× faster |
| bincount | 1,024 elements | 1,549.2 | 585.8 | 2.64× faster |
| integer operator.power | 3 elements, int64 | 265.1 | 100.2 | 2.65× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.3 | 154.2 | 2.65× faster |
| Output reuse: fmin | 8 × 3, float64 | 408.3 | 154.2 | 2.65× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 375.0 | 141.6 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,917.0 | 4,875.0 | 2.65× faster |
| unravel index | 1,024 elements | 1,885.2 | 710.6 | 2.65× faster |
| greater equal | 3 elements | 261.4 | 98.5 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.0 | 2,292.0 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 2,292.0 | 2.65× faster |
| integer less equal | 3 elements, int64 | 260.3 | 98.0 | 2.66× faster |
| Output reuse: mean | 512 × 3, float64 | 5,262.5 | 1,979.1 | 2.66× faster |
| bitwise and | 3 elements | 256.9 | 96.6 | 2.66× faster |
| less | 3 elements | 261.7 | 98.4 | 2.66× faster |
| bitwise or | 3 elements | 257.0 | 96.6 | 2.66× faster |
| right shift | 3 elements | 259.6 | 97.5 | 2.66× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 1,000.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 1,000.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 187.5 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,167.0 | 812.5 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,395.5 | 5,021.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| less equal | 3 elements | 262.6 | 98.4 | 2.67× faster |
| count nonzero | 1,024 elements | 512.3 | 191.9 | 2.67× faster |
| greater | 3 elements | 262.0 | 98.1 | 2.67× faster |
| searchsorted | 1,024 elements | 8,121.9 | 3,034.6 | 2.68× faster |
| sqrt | 3 elements | 225.9 | 84.4 | 2.68× faster |
| integer minimum | 3 elements, int64 | 256.6 | 95.8 | 2.68× faster |
| 2D vector component-wise division | pre-existing rows | 262.6 | 97.9 | 2.68× faster |
| left shift | 3 elements | 261.5 | 97.4 | 2.68× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 1,000.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,354.5 | 875.0 | 2.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,083.0 | 2.69× faster |
| copysign | 1,024 elements | 707.7 | 262.7 | 2.69× faster |
| reshape | 1,024 elements | 407.5 | 151.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,500.0 | 5,000.0 | 2.70× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,700.0 | 629.2 | 2.70× faster |
| bitwise xor | 3 elements | 262.0 | 96.9 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,979.0 | 4,792.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| abs | 3 elements | 236.2 | 87.0 | 2.71× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,833.3 | 675.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,250.0 | 4,875.0 | 2.72× faster |
| Array method: sum | 1,024 elements | 570.0 | 209.2 | 2.72× faster |
| negative | 3 elements | 232.5 | 85.3 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,729.5 | 1,000.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,875.0 | 4,687.5 | 2.75× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 167.0 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 333.0 | 2.75× faster |
| absolute | 3 elements | 235.9 | 85.6 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,042.0 | 2.76× faster |
| Output reuse: positive | 512 × 3, float64 | 793.8 | 287.5 | 2.76× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.8 | 341.7 | 2.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.0 | 375.0 | 2.78× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 393.7 | 141.7 | 2.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,714.6 | 616.7 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,979.0 | 4,667.0 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 209.0 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 209.0 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 209.0 | 2.79× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,197.9 | 429.2 | 2.79× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 812.5 | 291.0 | 2.79× faster |
| column stack | 3 elements | 1,084.8 | 388.5 | 2.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,209.0 | 791.0 | 2.79× faster |
| operator.floordiv | 3 elements | 267.9 | 95.5 | 2.81× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.5 | 208.0 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 979.5 | 2.81× faster |
| 3D vector absolute value | pre-existing rows | 234.7 | 83.5 | 2.81× faster |
| integer operator.greater equal | 3 elements, int64 | 271.2 | 96.2 | 2.82× faster |
| integer operator.equal | 3 elements, int64 | 270.5 | 95.9 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,708.5 | 958.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,083.5 | 4,625.0 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 271.5 | 95.9 | 2.83× faster |
| 2D vector absolute value | pre-existing rows | 237.0 | 83.7 | 2.83× faster |
| diag | 32 elements | 933.3 | 329.6 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,062.5 | 375.0 | 2.83× faster |
| integer operator.greater | 3 elements, int64 | 272.3 | 96.0 | 2.84× faster |
| integer operator.less | 3 elements, int64 | 273.2 | 96.3 | 2.84× faster |
| integer operator.power | 1,024 elements, int64 | 1,827.9 | 643.6 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 792.0 | 2.84× faster |
| integer power | 1,024 elements, int64 | 1,818.1 | 638.3 | 2.85× faster |
| integer pow | 1,024 elements, int64 | 1,818.0 | 638.2 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,188.0 | 4,625.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| integer operator.less equal | 3 elements, int64 | 274.0 | 95.9 | 2.86× faster |
| Arguments: bincount weights | 512 elements | 1,631.2 | 570.9 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 291.5 | 2.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,979.5 | 1,042.0 | 2.86× faster |
| bool | scalar 3 | 161.0 | 56.3 | 2.86× faster |
| array | 1,024 elements | 20,031.3 | 7,002.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| vstack | 3 elements | 1,166.5 | 407.1 | 2.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 834.0 | 291.0 | 2.87× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 991.7 | 345.9 | 2.87× faster |
| Array method: astype | 1,024 elements | 649.0 | 226.1 | 2.87× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 237.9 | 82.7 | 2.88× faster |
| Arguments: tobytes order | 512 × 3, float64 | 900.0 | 312.5 | 2.88× faster |
| bool | scalar 1,024 | 161.3 | 56.0 | 2.88× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 229.2 | 2.89× faster |
| stack | 1,024 elements | 1,557.8 | 538.8 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 958.0 | 2.89× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 979.5 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,291.5 | 792.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,291.5 | 791.5 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.0 | 2.90× faster |
| Arguments: index range | 8 × 3, float64 | 1,262.5 | 435.4 | 2.90× faster |
| diff | 1,024 elements | 1,332.7 | 459.4 | 2.90× faster |
| integer operator.remainder | 3 elements, int64 | 267.4 | 92.1 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,833.5 | 4,417.0 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 959.0 | 2.91× faster |
| round.decimals | 3 elements | 1,438.1 | 494.0 | 2.91× faster |
| integer operator.positive | 3 elements, int64 | 242.5 | 83.3 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.0 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,875.0 | 4,417.0 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,000.0 | 2.92× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,412.5 | 483.4 | 2.92× faster |
| around.decimals | 3 elements | 1,454.0 | 497.3 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 270.5 | 2.93× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 854.5 | 292.0 | 2.93× faster |
| integer operator.negative | 3 elements, int64 | 240.3 | 82.1 | 2.93× faster |
| integer operator.bitwise or | 3 elements, int64 | 274.5 | 93.6 | 2.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,812.5 | 959.0 | 2.93× faster |
| matmul | 1,024 elements | 653.8 | 222.9 | 2.93× faster |
| integer operator.invert | 3 elements, int64 | 242.0 | 82.5 | 2.93× faster |
| integer operator.bitwise and | 3 elements, int64 | 273.6 | 93.1 | 2.94× faster |
| Output reuse: copysign | 8 × 3, float64 | 404.1 | 137.5 | 2.94× faster |
| 2D vector unary plus | pre-existing rows | 242.4 | 82.3 | 2.95× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,209.0 | 750.0 | 2.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,334.0 | 792.0 | 2.95× faster |
| integer operator.absolute | 3 elements, int64 | 239.0 | 81.1 | 2.95× faster |
| 3D vector unary plus | pre-existing rows | 243.7 | 82.6 | 2.95× faster |
| broadcast arrays | 3 elements | 764.0 | 258.5 | 2.96× faster |
| broadcast arrays | 1,024 elements | 766.5 | 259.2 | 2.96× faster |
| operator.left shift | 3 elements | 276.3 | 93.2 | 2.96× faster |
| distance | 1,024 elements | 1,306.8 | 440.7 | 2.97× faster |
| operator.right shift | 3 elements | 273.5 | 92.2 | 2.97× faster |
| Output reuse: stack | 8 × 3, float64 | 1,520.8 | 512.5 | 2.97× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,836.2 | 6,681.2 | 2.97× faster |
| Output reuse: less | 8 × 3, float64 | 408.4 | 137.5 | 2.97× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,229.5 | 750.0 | 2.97× faster |
| fliplr | 3 elements | 230.2 | 77.1 | 2.99× faster |
| fliplr | 1,024 elements | 230.2 | 77.1 | 2.99× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 741.6 | 247.9 | 2.99× faster |
| take | 1,024 elements | 2,901.9 | 969.4 | 2.99× faster |
| dot | 1,024 elements | 507.7 | 169.6 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 1,042.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 250.0 | 3.00× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,650.0 | 550.0 | 3.00× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,083.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| integer operator.subtract | 3 elements, int64 | 270.0 | 89.9 | 3.00× faster |
| determinant | 32 × 32 | 4,804.0 | 1,598.5 | 3.01× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,052.0 | 350.0 | 3.01× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,429.2 | 17,104.1 | 3.01× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,656.2 | 550.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| integer operator.multiply | 3 elements, int64 | 274.8 | 91.2 | 3.01× faster |
| linalg.det | 32 × 32 | 4,819.8 | 1,598.6 | 3.02× faster |
| random.rand | 3 elements | 344.0 | 114.0 | 3.02× faster |
| operator.xor | 3 elements | 277.9 | 91.9 | 3.02× faster |
| integer operator.add | 3 elements, int64 | 274.4 | 90.4 | 3.04× faster |
| Array method: max | 3 elements | 372.9 | 122.6 | 3.04× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.0 | 3,270.5 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,584.0 | 3,145.5 | 3.05× faster |
| Array protocol: iter | 1,024 int64 elements | 20,099.8 | 6,592.5 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,050.0 | 3,945.9 | 3.05× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,754.2 | 1,554.2 | 3.06× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,504.1 | 491.7 | 3.06× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.0 | 625.0 | 3.07× faster |
| Array method: prod | 3 elements | 432.5 | 141.0 | 3.07× faster |
| not equal | 1,024 elements | 654.0 | 213.0 | 3.07× faster |
| reshape | 3 elements | 421.0 | 137.1 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 834.0 | 3.07× faster |
| Array method: min | 3 elements | 373.7 | 121.4 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,917.0 | 3,209.0 | 3.09× faster |
| Arguments: reshape copy | 8 × 3, float64 | 695.8 | 225.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,820.8 | 587.5 | 3.10× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,208.0 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,979.0 | 959.0 | 3.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,166.5 | 3.11× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 935.4 | 300.0 | 3.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 1,042.0 | 3.12× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 991.7 | 316.6 | 3.13× faster |
| less | 1,024 elements | 665.4 | 212.3 | 3.13× faster |
| greater | 1,024 elements | 666.0 | 212.2 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 916.5 | 292.0 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 916.5 | 292.0 | 3.14× faster |
| greater equal | 1,024 elements | 666.1 | 212.1 | 3.14× faster |
| less equal | 1,024 elements | 666.0 | 212.0 | 3.14× faster |
| equal | 1,024 elements | 666.5 | 212.1 | 3.14× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,227.1 | 1,977.1 | 3.15× faster |
| Arguments: unique equal nan | 512 elements | 7,470.8 | 2,370.8 | 3.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,708.5 | 541.0 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.5 | 1,042.0 | 3.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| Arguments: full like shape | 512 × 3, float64 | 975.0 | 308.3 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.5 | 959.0 | 3.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.5 | 959.0 | 3.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,181.2 | 687.5 | 3.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,239.6 | 704.2 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.0 | 458.0 | 3.18× faster |
| inner | 1,024 elements | 612.9 | 192.3 | 3.19× faster |
| array equiv | 3 elements | 948.1 | 297.3 | 3.19× faster |
| diag | 3 elements | 672.3 | 210.8 | 3.19× faster |
| flatnonzero | 3 elements | 585.4 | 183.3 | 3.19× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,118.7 | 350.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 833.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 208.0 | 3.21× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,166.7 | 675.0 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 584.0 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,875.0 | 584.0 | 3.21× faster |
| Arguments: ones like shape | 512 × 3, float64 | 964.5 | 300.0 | 3.21× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 583.0 | 3.22× faster |
| sort | 3 elements, non-monotonic | 528.5 | 164.2 | 3.22× faster |
| squared length | 1,024 elements | 519.4 | 161.0 | 3.23× faster |
| eye | 32 × 32 | 994.8 | 307.5 | 3.24× faster |
| frombuffer.offset | 3 elements | 321.2 | 99.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,895.5 | 583.0 | 3.25× faster |
| hstack | 1,024 elements | 1,165.9 | 358.4 | 3.25× faster |
| positive | 1,024 elements | 632.8 | 194.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| 3D vector negation | pre-existing rows | 245.6 | 75.1 | 3.27× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,662.5 | 812.5 | 3.28× faster |
| moveaxis | 1 × 3 | 1,557.1 | 475.0 | 3.28× faster |
| 2D vector negation | pre-existing rows | 245.5 | 74.8 | 3.28× faster |
| moveaxis | 16 × 64 | 1,559.4 | 475.0 | 3.28× faster |
| Output reuse: clip | 8 × 3, float64 | 1,206.2 | 366.7 | 3.29× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,062.5 | 3.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,162.5 | 1,566.7 | 3.30× faster |
| cumprod | 1,024 elements | 4,505.6 | 1,365.9 | 3.30× faster |
| frombuffer.offset | 1,024 elements | 327.1 | 99.0 | 3.30× faster |
| Array protocol: iter | 3 int64 elements | 423.0 | 128.0 | 3.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 458.0 | 3.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,041.0 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| all | 1,024 elements | 1,458.6 | 437.2 | 3.34× faster |
| nonzero | 1,024 elements | 2,388.7 | 715.6 | 3.34× faster |
| Array protocol: repr | 1,024 int64 elements | 14,290.4 | 4,264.1 | 3.35× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 459.0 | 3.36× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,041.0 | 3.36× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,129.1 | 335.4 | 3.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,791.0 | 1,125.0 | 3.37× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 1,000.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,646.0 | 1,666.0 | 3.39× faster |
| rollaxis | 1 × 3 | 389.6 | 114.8 | 3.39× faster |
| rollaxis | 16 × 64 | 389.2 | 114.4 | 3.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,216.7 | 1,533.3 | 3.40× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,737.5 | 1,391.7 | 3.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,562.5 | 459.0 | 3.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,562.5 | 459.0 | 3.40× faster |
| intp | scalar 1,024 | 188.3 | 55.2 | 3.41× faster |
| ix  | 1,024 elements | 1,301.8 | 381.6 | 3.41× faster |
| int64 | scalar 1,024 | 188.5 | 55.2 | 3.41× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,583.0 | 1,625.0 | 3.44× faster |
| int64 | scalar 3 | 188.3 | 54.8 | 3.44× faster |
| intp | scalar 3 | 189.0 | 55.0 | 3.44× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 1,000.0 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,584.0 | 1,042.0 | 3.44× faster |
| array equiv | 1,024 elements | 1,411.2 | 410.0 | 3.44× faster |
| logical or | 1,024 elements | 1,053.5 | 306.0 | 3.44× faster |
| flatnonzero | 1,024 elements | 2,640.4 | 766.5 | 3.44× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,225.0 | 645.8 | 3.45× faster |
| array equal | 3 elements | 782.9 | 226.9 | 3.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 542.0 | 3.46× faster |
| full | 1,024 elements | 632.7 | 182.7 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 541.0 | 3.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 541.0 | 3.47× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,202.1 | 345.8 | 3.48× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,042.0 | 3.48× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 1,000.0 | 3.48× faster |
| Arguments: index tuple | 8 × 3, float64 | 950.0 | 273.0 | 3.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,250.0 | 1,792.0 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,041.5 | 1,729.5 | 3.49× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,041.5 | 584.0 | 3.50× faster |
| divmod | 3 elements | 606.7 | 173.4 | 3.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,354.0 | 958.0 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,895.5 | 541.0 | 3.50× faster |
| Output reuse: not equal | 512 × 3, float64 | 964.6 | 275.0 | 3.51× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 583.0 | 166.0 | 3.51× faster |
| Output reuse: argmin | 8 × 3, float64 | 629.2 | 179.1 | 3.51× faster |
| operator.matmul | 1,024 elements | 677.9 | 192.7 | 3.52× faster |
| trace | 32 × 32 | 696.7 | 197.9 | 3.52× faster |
| diff | 3 elements | 1,121.9 | 317.5 | 3.53× faster |
| ix  | 3 elements | 1,299.4 | 365.9 | 3.55× faster |
| eye | 2 × 2 | 688.1 | 193.5 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,083.0 | 1,709.0 | 3.56× faster |
| Arguments: index tuple | 512 × 3, float64 | 950.0 | 266.7 | 3.56× faster |
| Output reuse: argmax | 8 × 3, float64 | 625.0 | 175.0 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,813.0 | 1,625.0 | 3.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,583.5 | 1,000.0 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,125.0 | 1,709.0 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,084.0 | 1,417.0 | 3.59× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,604.5 | 1,000.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,417.0 | 1,500.0 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 542.0 | 3.61× faster |
| Array method: any | 3 elements | 736.3 | 203.7 | 3.61× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,937.5 | 6,618.8 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 1,417.0 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,104.0 | 1,687.5 | 3.62× faster |
| Output reuse: less | 512 × 3, float64 | 964.6 | 266.6 | 3.62× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.9 | 275.0 | 3.62× faster |
| Arguments: astype dtype | 512 × 3, float64 | 875.0 | 241.6 | 3.62× faster |
| meshgrid | two 32-element vectors | 6,504.6 | 1,795.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,438.0 | 1,500.0 | 3.63× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,162.5 | 1,975.0 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,584.0 | 3.63× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,758.3 | 1,308.3 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 584.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 584.0 | 3.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,925.0 | 6,558.4 | 3.65× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,208.4 | 1,975.0 | 3.65× faster |
| full like | 1,024 elements | 739.2 | 202.5 | 3.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,979.5 | 542.0 | 3.65× faster |
| array equal | 1,024 elements | 1,247.5 | 341.5 | 3.65× faster |
| where | 1,024 elements | 1,048.9 | 287.1 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,333.0 | 1,458.0 | 3.66× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,667.0 | 1,000.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 500.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,291.0 | 1,708.5 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,645.9 | 1,804.2 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,833.0 | 1,583.0 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,833.5 | 1,583.0 | 3.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,556.3 | 420.9 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,334.0 | 1,708.5 | 3.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 1,000.0 | 3.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 1,000.0 | 3.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.5 | 1,000.0 | 3.71× faster |
| Output reuse: greater | 512 × 3, float64 | 966.7 | 260.4 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,416.5 | 1,458.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,187.5 | 3.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 750.0 | 3.72× faster |
| trace | 1 × 3 | 686.7 | 184.2 | 3.73× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,729.5 | 1,000.0 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,504.1 | 6,568.7 | 3.73× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,854.1 | 495.9 | 3.74× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,072.9 | 1,891.7 | 3.74× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.6 | 258.4 | 3.74× faster |
| Output reuse: equal | 512 × 3, float64 | 966.7 | 258.4 | 3.74× faster |
| Output reuse: less equal | 512 × 3, float64 | 966.7 | 258.4 | 3.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,700.0 | 454.1 | 3.74× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,562.5 | 417.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,537.5 | 6,527.1 | 3.76× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 520.5 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,958.0 | 1,583.0 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,812.5 | 1,542.0 | 3.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,895.5 | 500.0 | 3.79× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.5 | 3.79× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 791.5 | 208.5 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.5 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,584.0 | 417.0 | 3.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,166.6 | 6,620.8 | 3.80× faster |
| ones | 1,024 elements | 700.3 | 184.1 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,708.0 | 3.81× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,485.5 | 1,433.4 | 3.83× faster |
| identity | 32 × 32 | 1,239.0 | 322.9 | 3.84× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,687.5 | 959.0 | 3.85× faster |
| Output reuse: prod | 512 × 3, float64 | 3,829.1 | 995.8 | 3.85× faster |
| take | 3 elements | 596.9 | 155.2 | 3.85× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,604.0 | 417.0 | 3.85× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,470.8 | 1,420.9 | 3.85× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,300.0 | 6,568.7 | 3.85× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,375.0 | 6,575.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 333.0 | 3.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 1,041.0 | 3.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.0 | 1,479.5 | 3.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,479.5 | 1,667.0 | 3.89× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,500.0 | 6,558.4 | 3.89× faster |
| stack | 3 elements | 1,235.6 | 317.3 | 3.89× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 458.0 | 3.91× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,247.9 | 829.2 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,208.0 | 1,583.0 | 3.92× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,120.8 | 285.5 | 3.93× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 514.9 | 130.4 | 3.95× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,792.0 | 959.0 | 3.95× faster |
| expand dims | 3 elements | 915.8 | 231.5 | 3.96× faster |
| expand dims | 1,024 elements | 916.0 | 231.5 | 3.96× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,666.6 | 420.9 | 3.96× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,283.3 | 829.1 | 3.96× faster |
| isneginf | 1,024 elements | 1,165.6 | 293.5 | 3.97× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,166.5 | 1,542.0 | 4.00× faster |
| ravel multi index | 3 elements | 606.7 | 151.7 | 4.00× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 187.5 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,833.0 | 1,458.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 583.0 | 145.5 | 4.01× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,822.9 | 704.2 | 4.01× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.3 | 125.8 | 4.02× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 521.8 | 129.8 | 4.02× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.8 | 191.7 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,208.0 | 1,542.0 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,208.5 | 1,542.0 | 4.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 453.3 | 112.4 | 4.03× faster |
| around | 1,024 elements | 804.4 | 199.4 | 4.03× faster |
| 2D vector addition | indexed row, tuple as left operand | 523.3 | 129.6 | 4.04× faster |
| round | 1,024 elements | 797.4 | 196.9 | 4.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,417.0 | 1,333.0 | 4.06× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,354.5 | 333.0 | 4.07× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 516.2 | 126.8 | 4.07× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 538.9 | 131.7 | 4.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 458.0 | 4.09× faster |
| 2D vector addition | indexed row, tuple as right operand | 522.7 | 127.6 | 4.10× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 521.9 | 127.4 | 4.10× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,656.3 | 404.2 | 4.10× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 770.9 | 187.5 | 4.11× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 334.0 | 4.12× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 544.8 | 131.8 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.5 | 625.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.5 | 625.0 | 4.13× faster |
| Arguments: full like shape | 8 × 3, float64 | 804.2 | 193.8 | 4.15× faster |
| broadcast shapes | 3 elements | 774.8 | 186.7 | 4.15× faster |
| 3D vector addition | indexed row, tuple as left operand | 545.8 | 131.5 | 4.15× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 527.9 | 126.2 | 4.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 458.0 | 4.19× faster |
| integer divide | 3 elements, int64 | 538.3 | 128.4 | 4.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,480.0 | 1,065.4 | 4.20× faster |
| broadcast shapes | 1,024 elements | 790.8 | 187.1 | 4.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,645.5 | 625.0 | 4.23× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 141.7 | 4.23× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 540.2 | 127.4 | 4.24× faster |
| argmax | 1,024 elements | 1,306.5 | 308.1 | 4.24× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,604.0 | 1,083.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.5 | 333.0 | 4.25× faster |
| Array method: sum | 3 elements | 378.2 | 88.9 | 4.25× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,208.0 | 1,459.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| Arguments: take clip | 512 × 3, float64 | 4,468.8 | 1,050.0 | 4.26× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 510.8 | 120.0 | 4.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,500.0 | 1,292.0 | 4.26× faster |
| ptp | 1,024 elements | 1,498.7 | 351.5 | 4.26× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 166.0 | 4.27× faster |
| Arguments: ones like shape | 8 × 3, float64 | 800.0 | 187.5 | 4.27× faster |
| Output reuse: take | 512 × 3, float64 | 3,912.5 | 916.7 | 4.27× faster |
| integer true divide | 3 elements, int64 | 549.1 | 128.2 | 4.28× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,141.7 | 500.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 583.0 | 4.29× faster |
| Array method: mean | 1,024 elements | 1,381.3 | 321.7 | 4.29× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,077.1 | 483.4 | 4.30× faster |
| broadcast to | 1,024 elements | 1,382.3 | 321.7 | 4.30× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 545.2 | 126.8 | 4.30× faster |
| broadcast to | 3 elements | 1,373.5 | 319.4 | 4.30× faster |
| 3D vector addition | indexed row, tuple as right operand | 544.9 | 126.6 | 4.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,604.5 | 604.5 | 4.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,041.0 | 937.5 | 4.31× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,158.4 | 268.7 | 4.31× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,141.7 | 264.5 | 4.32× faster |
| Arguments: searchsorted right | 8 elements | 650.0 | 150.0 | 4.33× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,420.8 | 327.1 | 4.34× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,354.0 | 1,000.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,541.5 | 583.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,542.0 | 583.0 | 4.36× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 535.1 | 122.2 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,645.5 | 375.0 | 4.39× faster |
| interp.unordered | 3 elements | 503.7 | 114.6 | 4.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,563.0 | 583.0 | 4.40× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.8 | 470.9 | 4.40× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,185.4 | 950.0 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| identity | 2 × 2 | 919.4 | 207.7 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,584.0 | 583.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.5 | 291.0 | 4.44× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 291.0 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 291.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| interp | 3 elements | 502.5 | 112.7 | 4.46× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,368.8 | 304.2 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 166.5 | 4.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,958.4 | 1,100.0 | 4.51× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| integer operator.true divide | 3 elements, int64 | 539.8 | 118.6 | 4.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,417.0 | 750.0 | 4.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,709.0 | 375.0 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,520.5 | 333.0 | 4.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,854.5 | 625.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,334.0 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 145.5 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 145.5 | 4.58× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,437.5 | 312.5 | 4.60× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,437.5 | 312.5 | 4.60× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.0 | 333.5 | 4.62× faster |
| 2D vector subtraction | existing row, tuple as right operand | 443.4 | 95.9 | 4.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,625.0 | 1,000.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D vector subtraction | existing row, tuple as left operand | 445.5 | 96.1 | 4.64× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,354.5 | 292.0 | 4.64× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,145.8 | 462.5 | 4.64× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,354.5 | 937.5 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,520.5 | 542.0 | 4.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 1,020.5 | 4.65× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 583.0 | 125.0 | 4.66× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,791.6 | 1,454.2 | 4.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,291.0 | 917.0 | 4.68× faster |
| full | 3 elements | 471.5 | 100.6 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,541.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,541.5 | 542.0 | 4.69× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| meshgrid | two 3-element vectors | 5,967.3 | 1,271.0 | 4.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,542.0 | 541.0 | 4.70× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,254.1 | 479.2 | 4.70× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 449.4 | 95.5 | 4.71× faster |
| indices | 32 × 32 | 2,090.2 | 444.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 416.0 | 4.71× faster |
| 2D vector addition | existing row, tuple as left operand | 452.4 | 95.9 | 4.72× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,575.0 | 545.8 | 4.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,458.0 | 520.5 | 4.72× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 687.5 | 145.5 | 4.73× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 312.5 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 791.0 | 167.0 | 4.74× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,583.0 | 334.0 | 4.74× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 446.7 | 94.2 | 4.74× faster |
| ones like | 1,024 elements | 865.6 | 182.5 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.5 | 333.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| 2D vector addition | existing row, tuple as right operand | 447.9 | 93.8 | 4.78× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,691.6 | 6,845.8 | 4.78× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,395.5 | 292.0 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,133.3 | 445.9 | 4.78× faster |
| full like | 3 elements | 578.3 | 120.8 | 4.79× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 436.8 | 91.1 | 4.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,396.0 | 291.0 | 4.80× faster |
| zeros like | 1,024 elements | 799.2 | 166.4 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,604.0 | 542.0 | 4.80× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,470.8 | 1,137.5 | 4.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 562.5 | 4.81× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 709.0 | 4.82× faster |
| matmul | 3 elements | 516.6 | 107.1 | 4.82× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,327.1 | 687.5 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| where | 3 elements | 520.1 | 107.2 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,833.0 | 583.5 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,520.5 | 312.5 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 3D vector subtraction | existing row, tuple as left operand | 470.6 | 96.6 | 4.87× faster |
| zeros like: dtype=float | 512 elements | 812.5 | 166.6 | 4.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 471.0 | 96.5 | 4.88× faster |
| zeros like: dtype=int | 512 elements | 816.7 | 166.7 | 4.90× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,062.5 | 625.0 | 4.90× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,879.1 | 587.5 | 4.90× faster |
| 3D vector addition | existing row, tuple as left operand | 474.9 | 96.9 | 4.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 474.9 | 96.9 | 4.90× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,881.2 | 585.4 | 4.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,875.0 | 584.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 270.5 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 541.0 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 541.0 | 4.93× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,583.3 | 320.8 | 4.94× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 438.7 | 88.7 | 4.95× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,858.3 | 979.2 | 4.96× faster |
| vecdot | 3 elements | 476.2 | 95.8 | 4.97× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 460.8 | 92.6 | 4.98× faster |
| sum | 1,024 elements | 1,052.5 | 210.9 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,459.0 | 292.0 | 5.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 468.2 | 93.7 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 3D vector addition | existing row, tuple as right operand | 471.4 | 94.2 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 291.5 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| repeat | 3 elements | 570.0 | 113.3 | 5.03× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,416.5 | 479.5 | 5.04× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,625.0 | 5,875.0 | 5.04× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,820.8 | 558.3 | 5.05× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,768.8 | 350.0 | 5.05× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 462.4 | 91.2 | 5.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.5 | 583.5 | 5.07× faster |
| std | 1,024 elements | 5,532.7 | 1,087.3 | 5.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,333.0 | 458.0 | 5.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,125.0 | 417.0 | 5.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 375.0 | 5.11× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,812.5 | 1,917.0 | 5.12× faster |
| degrees | 1,024 elements | 1,271.2 | 247.7 | 5.13× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,833.5 | 1,916.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,500.0 | 292.0 | 5.14× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,268.8 | 441.6 | 5.14× faster |
| rad2deg | 1,024 elements | 1,272.3 | 246.9 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| Array method: all | 3 elements | 639.4 | 124.0 | 5.16× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 646.0 | 125.0 | 5.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,750.0 | 917.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 458.0 | 5.19× faster |
| Output reuse: logical and | 8 × 3, float64 | 929.2 | 179.1 | 5.19× faster |
| integer operator.matmul | 3 elements, int64 | 494.0 | 95.2 | 5.19× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,258.3 | 5,825.0 | 5.19× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.5 | 584.0 | 5.21× faster |
| amin | 1,024 elements | 917.2 | 175.9 | 5.21× faster |
| amax | 1,024 elements | 918.1 | 176.0 | 5.22× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,852.0 | 545.8 | 5.23× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,834.0 | 541.0 | 5.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 333.0 | 5.26× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,675.0 | 318.7 | 5.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 459.0 | 5.27× faster |
| clip | 1,024 elements | 1,883.4 | 357.4 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,416.5 | 458.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D vector cross product | pre-existing rows | 304.2 | 57.5 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.5 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.5 | 291.0 | 5.30× faster |
| Output reuse: logical xor | 8 × 3, float64 | 927.1 | 175.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,333.0 | 250.0 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 500.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.5 | 250.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,334.0 | 250.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 125.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 125.0 | 5.34× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,687.5 | 500.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,354.5 | 437.5 | 5.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,583.0 | 292.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,167.0 | 583.0 | 5.43× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,516.7 | 279.2 | 5.43× faster |
| zeros like: dtype=bool | 512 elements | 750.0 | 137.5 | 5.45× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,525.0 | 279.2 | 5.46× faster |
| interp.unordered | 1,024 elements | 52,055.8 | 9,506.0 | 5.48× faster |
| zeros like: dtype=bool | 8 elements | 708.3 | 129.2 | 5.48× faster |
| zeros like: dtype=float | 8 elements | 708.4 | 129.2 | 5.48× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,614.6 | 1,022.9 | 5.49× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 687.5 | 125.0 | 5.50× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,516.6 | 275.0 | 5.51× faster |
| zeros like: dtype=int | 8 elements | 712.5 | 129.1 | 5.52× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 520.5 | 5.52× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 316.7 | 5.57× faster |
| Array method: any | 1,024 elements | 1,131.0 | 202.9 | 5.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 583.0 | 5.57× faster |
| ravel multi index | 1,024 elements | 3,617.3 | 648.8 | 5.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 917.0 | 5.59× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 917.0 | 5.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.0 | 417.0 | 5.59× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,425.0 | 433.3 | 5.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 458.0 | 5.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 709.0 | 5.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,354.5 | 417.0 | 5.65× faster |
| radians | 1,024 elements | 1,271.5 | 224.5 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| linspace: dtype=float64 | 512 samples | 3,045.8 | 537.5 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| deg2rad | 1,024 elements | 1,271.6 | 224.3 | 5.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 458.0 | 5.73× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 250.0 | 5.75× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,416.7 | 766.7 | 5.76× faster |
| Output reuse: logical or | 8 × 3, float64 | 937.5 | 162.5 | 5.77× faster |
| Output reuse: amin | 512 × 3, float64 | 6,658.4 | 1,154.1 | 5.77× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,416.0 | 417.0 | 5.79× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 250.0 | 5.84× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,042.0 | 520.5 | 5.84× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,416.5 | 583.0 | 5.86× faster |
| tile | 1,024 elements | 1,881.0 | 320.8 | 5.86× faster |
| Array method: mean | 3 elements | 1,183.1 | 201.5 | 5.87× faster |
| fabs | 1,024 elements | 1,290.0 | 219.0 | 5.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,666.0 | 792.0 | 5.89× faster |
| argmin | 3 elements | 618.8 | 104.8 | 5.90× faster |
| argmax | 3 elements | 617.7 | 104.0 | 5.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,479.5 | 417.0 | 5.95× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,979.5 | 500.0 | 5.96× faster |
| argwhere | 1,024 elements | 3,772.8 | 632.5 | 5.96× faster |
| Output reuse: sum | 8 × 3, float64 | 1,195.9 | 200.0 | 5.98× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,195.8 | 366.6 | 5.99× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 584.0 | 5.99× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,166.7 | 358.3 | 6.05× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,410.4 | 395.8 | 6.09× faster |
| linspace: dtype=int64 | 512 samples | 3,779.2 | 618.8 | 6.11× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,533.3 | 414.6 | 6.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,292.0 | 375.0 | 6.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 375.0 | 6.11× faster |
| unique: return index | 512 elements | 13,695.9 | 2,239.6 | 6.12× faster |
| inner | 3 elements | 470.4 | 76.9 | 6.12× faster |
| Output reuse: isneginf | 8 × 3, float64 | 816.6 | 133.3 | 6.13× faster |
| searchsorted | 3 elements | 580.0 | 94.4 | 6.14× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 950.0 | 154.2 | 6.16× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,062.5 | 333.5 | 6.18× faster |
| operator.matmul | 3 elements | 524.8 | 84.8 | 6.19× faster |
| Output reuse: prod | 8 × 3, float64 | 1,135.5 | 183.3 | 6.19× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,333.3 | 533.3 | 6.25× faster |
| hstack | 3 elements | 837.9 | 133.9 | 6.26× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,095.9 | 175.0 | 6.26× faster |
| around | 3 elements | 621.5 | 98.5 | 6.31× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,762.5 | 279.2 | 6.31× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,167.0 | 500.0 | 6.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.5 | 229.5 | 6.36× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,916.0 | 458.0 | 6.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,917.0 | 458.0 | 6.37× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,312.5 | 833.5 | 6.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,334.0 | 209.0 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 416.0 | 6.41× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,658.3 | 258.3 | 6.42× faster |
| Output reuse: amax | 8 × 3, float64 | 1,235.5 | 191.7 | 6.44× faster |
| mean | 1,024 elements | 1,574.4 | 242.9 | 6.48× faster |
| argsort | 3 elements, non-monotonic | 745.2 | 114.8 | 6.49× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 417.0 | 6.49× faster |
| unique: return index | 8 elements | 2,591.6 | 395.9 | 6.55× faster |
| dot | 3 elements | 361.7 | 55.2 | 6.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.5 | 416.0 | 6.56× faster |
| 3D vector dot product | pre-existing rows | 363.7 | 55.2 | 6.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| Output reuse: any | 8 × 3, float64 | 1,162.5 | 175.0 | 6.64× faster |
| ones | 3 elements | 539.2 | 80.9 | 6.67× faster |
| 2D vector dot product | pre-existing rows | 363.5 | 54.5 | 6.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,395.5 | 209.0 | 6.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,062.5 | 458.0 | 6.69× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,792.0 | 417.0 | 6.70× faster |
| diagflat | 32 elements | 2,562.9 | 382.7 | 6.70× faster |
| Output reuse: amin | 8 × 3, float64 | 1,231.3 | 183.3 | 6.72× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,084.0 | 458.0 | 6.73× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.5 | 6.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: all | 512 × 3, float64 | 4,508.3 | 658.4 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 292.0 | 6.85× faster |
| Output reuse: all | 8 × 3, float64 | 1,175.0 | 170.9 | 6.88× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| Arguments: unique options | 512 elements | 20,283.3 | 2,927.1 | 6.93× faster |
| squared length | 3 elements | 380.8 | 54.8 | 6.95× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 395.5 | 6.95× faster |
| 3D vector squared length | pre-existing rows | 381.7 | 54.8 | 6.97× faster |
| round | 3 elements | 588.5 | 84.4 | 6.97× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 416.0 | 7.06× faster |
| 2D vector squared length | pre-existing rows | 381.5 | 53.9 | 7.08× faster |
| linspace: dtype=int64 | 8 samples | 3,008.3 | 425.0 | 7.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 209.0 | 7.08× faster |
| ones like | 3 elements | 698.3 | 98.5 | 7.09× faster |
| linspace: dtype=bool | 512 samples | 3,439.6 | 483.3 | 7.12× faster |
| isclose | 1,024 elements | 9,695.6 | 1,361.7 | 7.12× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,292.0 | 458.5 | 7.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,291.5 | 458.0 | 7.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,292.0 | 458.0 | 7.19× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,104.0 | 292.0 | 7.21× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,464.6 | 341.6 | 7.21× faster |
| argmin | 1,024 elements | 1,301.5 | 178.5 | 7.29× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,887.5 | 1,766.7 | 7.29× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 49,948.0 | 6,802.1 | 7.34× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 209.0 | 7.38× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,441.7 | 329.2 | 7.42× faster |
| linspace: dtype=float64 | 8 samples | 2,597.9 | 350.0 | 7.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,666.7 | 1,693.8 | 7.48× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,631.2 | 1,687.5 | 7.49× faster |
| allclose | 1,024 elements | 10,721.9 | 1,424.4 | 7.53× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,491.7 | 197.9 | 7.54× faster |
| ptp | 3 elements | 1,302.1 | 172.7 | 7.54× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,583.0 | 208.5 | 7.59× faster |
| outer | 3 elements | 1,099.2 | 144.4 | 7.61× faster |
| cumsum | 3 elements | 847.1 | 109.6 | 7.73× faster |
| vector norm: ord=1, axis=0 | 8 elements | 966.7 | 125.0 | 7.73× faster |
| isposinf | 1,024 elements | 1,492.5 | 192.7 | 7.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,156.8 | 149.3 | 7.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 375.0 | 7.78× faster |
| random.uniform | 3 elements | 1,056.9 | 135.8 | 7.78× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,987.5 | 2,691.7 | 7.80× faster |
| nansum | 1,024 elements, finite/NaN | 4,190.0 | 534.6 | 7.84× faster |
| Arguments: interp period | 8 elements | 5,425.0 | 691.7 | 7.84× faster |
| squared distance | 3 elements | 621.5 | 78.3 | 7.94× faster |
| zeros like | 3 elements | 635.5 | 79.5 | 7.99× faster |
| 3D vector squared distance | pre-existing rows | 618.8 | 77.1 | 8.03× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,020.5 | 375.0 | 8.05× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,043.8 | 129.2 | 8.08× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,618.8 | 200.0 | 8.09× faster |
| linspace: endpoint=False | 512 samples | 2,643.8 | 325.0 | 8.13× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,633.4 | 200.0 | 8.17× faster |
| linspace: dtype=bool | 8 samples | 2,777.1 | 339.5 | 8.18× faster |
| outer | 1,024 elements | 8,780.0 | 1,070.6 | 8.20× faster |
| linspace: retstep=True | 512 samples | 2,841.7 | 345.9 | 8.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,083.0 | 375.0 | 8.22× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,131.2 | 137.5 | 8.23× faster |
| 2D vector squared distance | pre-existing rows | 619.0 | 74.5 | 8.31× faster |
| cross | 1,024 × 3 | 14,899.4 | 1,792.3 | 8.31× faster |
| Output reuse: any | 512 × 3, float64 | 4,191.6 | 504.2 | 8.31× faster |
| prod | 3 elements | 851.9 | 102.3 | 8.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| isneginf | 3 elements | 803.3 | 95.4 | 8.42× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,233.4 | 145.9 | 8.45× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,095.8 | 129.2 | 8.48× faster |
| indices | 2 × 2 | 1,507.1 | 177.5 | 8.49× faster |
| diagflat | 3 elements | 2,230.0 | 261.9 | 8.51× faster |
| cumprod | 3 elements | 817.8 | 94.7 | 8.64× faster |
| linspace: retstep=True | 8 samples | 2,437.5 | 279.2 | 8.73× faster |
| linspace: endpoint=False | 8 samples | 2,223.0 | 254.2 | 8.75× faster |
| any | 3 elements | 1,117.3 | 126.9 | 8.80× faster |
| Arguments: index memoryview | 8 × 3, float64 | 973.0 | 108.3 | 8.98× faster |
| interp.periodic | 3 elements | 5,210.0 | 573.3 | 9.09× faster |
| 3D vector distance | pre-existing rows | 958.3 | 103.4 | 9.27× faster |
| distance | 3 elements | 959.2 | 103.3 | 9.29× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,206.2 | 129.2 | 9.34× faster |
| amax | 3 elements | 823.9 | 87.8 | 9.38× faster |
| sum | 3 elements | 852.4 | 90.3 | 9.44× faster |
| amin | 3 elements | 828.7 | 86.5 | 9.58× faster |
| linspace | 1,024 elements | 3,001.0 | 313.1 | 9.58× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,162.5 | 225.0 | 9.61× faster |
| 2D vector distance | pre-existing rows | 966.5 | 100.3 | 9.64× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,173.0 | 225.0 | 9.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,083.0 | 625.0 | 9.73× faster |
| clip | 3 elements | 1,156.5 | 118.2 | 9.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,250.0 | 625.0 | 10.00× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,677.1 | 166.6 | 10.07× faster |
| roll | 1,024 elements | 3,549.8 | 351.2 | 10.11× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.5 | 167.0 | 10.23× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,825.0 | 175.0 | 10.43× faster |
| Output reuse: mean | 8 × 3, float64 | 2,114.5 | 202.1 | 10.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,125.0 | 583.5 | 10.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,125.0 | 583.0 | 10.51× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,318.7 | 691.6 | 10.58× faster |
| random.randint | 3 elements | 2,149.8 | 201.7 | 10.66× faster |
| isposinf | 3 elements | 1,020.6 | 95.2 | 10.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 604.5 | 10.75× faster |
| linalg.norm | 3 elements | 671.6 | 61.7 | 10.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,354.5 | 583.0 | 10.90× faster |
| 3D vector length (norm) | pre-existing rows | 677.3 | 61.7 | 10.98× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,459.0 | 583.0 | 11.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 584.0 | 11.13× faster |
| mean | 3 elements | 1,374.2 | 122.5 | 11.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,354.5 | 208.0 | 11.32× faster |
| 2D vector length (norm) | pre-existing rows | 688.0 | 60.7 | 11.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,395.5 | 209.0 | 11.46× faster |
| nansum | 3 elements, finite/NaN | 2,139.2 | 183.7 | 11.65× faster |
| any | 1,024 elements | 1,505.6 | 125.6 | 11.99× faster |
| all | 3 elements | 1,053.2 | 87.4 | 12.05× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,239.6 | 1,241.6 | 12.27× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,495.9 | 120.8 | 12.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,833.0 | 458.0 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,854.0 | 458.0 | 12.78× faster |
| unique: return counts | 8 elements | 4,447.9 | 345.9 | 12.86× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,572.9 | 200.0 | 12.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,895.5 | 458.0 | 12.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,896.0 | 458.0 | 12.87× faster |
| linalg.det | 3 × 3 | 1,423.7 | 110.5 | 12.88× faster |
| Output reuse: var | 8 × 3, float64 | 5,091.7 | 391.7 | 13.00× faster |
| determinant | 3 × 3 | 1,437.0 | 110.5 | 13.00× faster |
| roll | 3 elements | 3,335.8 | 254.6 | 13.10× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,325.0 | 177.0 | 13.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,292.0 | 395.5 | 13.38× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,604.2 | 566.7 | 13.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,187.5 | 458.0 | 13.51× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,208.0 | 458.0 | 13.55× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,250.0 | 458.0 | 13.65× faster |
| argwhere | 3 elements | 1,258.7 | 91.5 | 13.76× faster |
| Output reuse: std | 8 × 3, float64 | 5,395.8 | 391.7 | 13.78× faster |
| normalize | 3 elements | 1,086.2 | 77.8 | 13.96× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,877.0 | 133.3 | 14.08× faster |
| tile | 3 elements | 1,625.2 | 115.4 | 14.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,208.5 | 437.5 | 14.19× faster |
| linspace | 3 elements | 2,299.2 | 161.5 | 14.24× faster |
| 3D vector normalization | pre-existing rows | 1,101.0 | 76.2 | 14.45× faster |
| Arguments: unique equal nan | 8 elements | 4,408.3 | 304.2 | 14.49× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,917.0 | 333.0 | 14.77× faster |
| 2D vector normalization | pre-existing rows | 1,101.8 | 74.5 | 14.79× faster |
| Arguments: unique options | 8 elements | 7,589.6 | 512.5 | 14.81× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,958.0 | 333.0 | 14.89× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,864.6 | 450.0 | 15.25× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,239.6 | 341.7 | 15.33× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,758.4 | 816.7 | 15.62× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,608.4 | 1,712.5 | 16.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,375.0 | 333.0 | 16.14× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,591.6 | 1,708.4 | 16.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,417.0 | 334.0 | 16.22× faster |
| Arguments: var correction | 8 × 3, float64 | 5,179.2 | 316.7 | 16.35× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,781.2 | 1,685.4 | 16.48× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,777.0 | 1,683.4 | 16.50× faster |
| nanmax | 3 elements, finite/NaN | 1,523.7 | 92.3 | 16.51× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,500.0 | 333.0 | 16.52× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,521.0 | 334.0 | 16.53× faster |
| nanmin | 3 elements, finite/NaN | 1,519.4 | 91.7 | 16.57× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,367.3 | 1,638.5 | 16.70× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,116.7 | 304.1 | 16.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,625.0 | 334.0 | 16.84× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,558.3 | 320.8 | 17.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,833.0 | 333.0 | 17.52× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,550.0 | 1,450.0 | 17.62× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,460.5 | 304.2 | 17.95× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,102.1 | 1,441.7 | 18.11× faster |
| Arguments: std correction | 8 × 3, float64 | 5,481.2 | 300.0 | 18.27× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,781.3 | 1,416.7 | 18.90× faster |
| Array protocol: contains | 3 int64 elements | 959.3 | 50.5 | 19.00× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,995.8 | 1,416.7 | 19.06× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,445.9 | 702.0 | 19.15× faster |
| unique | 3 elements | 4,000.0 | 185.6 | 21.55× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,210.2 | 1,494.8 | 24.89× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,993.8 | 604.2 | 26.47× faster |
| std | 3 elements | 4,725.8 | 172.3 | 27.43× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,039.5 | 612.5 | 29.45× faster |
| unique: axis=0, return index | 8 × 2 | 12,977.1 | 439.5 | 29.53× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 174,493.8 | 5,416.6 | 32.21× faster |
| unique: axis=0, return counts | 512 × 2 | 128,527.1 | 3,966.7 | 32.40× faster |
| unique: axis=0, return counts | 8 × 2 | 14,754.1 | 445.8 | 33.10× faster |
| isclose | 3 elements | 7,365.6 | 214.4 | 34.35× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 144,441.7 | 4,029.2 | 35.85× faster |
| unique: axis=0, return index | 512 × 2 | 137,308.3 | 3,425.0 | 40.09× faster |
| allclose | 3 elements | 8,323.5 | 122.3 | 68.06× faster |
| cross | 3 elements | 9,544.8 | 81.3 | 117.40× faster |
| 3D vector cross product | pre-existing rows | 9,546.6 | 81.0 | 117.86× faster |
| Array protocol: repr | 3 int64 elements | 10,081.9 | 81.8 | 123.25× faster |
| coplanar | 4 points | 11,782.1 | 49.2 | 239.47× faster |
| coplanar | 1,024 points | 696,097.5 | 1,081.7 | 643.52× faster |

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

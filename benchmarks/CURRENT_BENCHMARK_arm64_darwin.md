# nvarray full benchmark (arm64, darwin)

**2026-12-15 19:38 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1922/1997**
Median nvarray vs NumPy: **2.77× faster** · Average nvarray vs NumPy: **4.41× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 8,208.0 | 19,833.0 | 2.42× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 8,417.0 | 20,041.0 | 2.38× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.7 | 9,091.6 | 2.29× slower |
| exp **NumPy wins** | 1,024 elements | 2,755.8 | 6,104.4 | 2.22× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, contiguous | 2,666.5 | 5,250.0 | 1.97× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,451.5 | 14,665.4 | 1.74× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 833.0 | 1.67× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,784.2 | 5,900.2 | 1.56× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,395.5 | 11,458.0 | 1.55× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,645.5 | 11,375.0 | 1.49× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 3,541.0 | 5,250.0 | 1.48× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, reversed | 3,541.0 | 5,250.0 | 1.48× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,500.0 | 11,083.0 | 1.48× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,791.0 | 11,000.0 | 1.41× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 3,766.7 | 5,108.3 | 1.36× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.2 | 412.5 | 1.36× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 3,770.8 | 4,985.4 | 1.32× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 4,714.6 | 6,054.2 | 1.28× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,604.5 | 12,229.5 | 1.27× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,375.0 | 11,917.0 | 1.27× slower |
| log **NumPy wins** | 1,024 elements | 3,247.9 | 4,073.1 | 1.25× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,125.0 | 11,291.0 | 1.24× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,416.5 | 11,458.0 | 1.22× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,375.0 | 11,291.0 | 1.20× slower |
| sin **NumPy wins** | 1,024 elements | 2,774.3 | 3,329.0 | 1.20× slower |
| cos **NumPy wins** | 1,024 elements | 2,849.8 | 3,407.4 | 1.20× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 4,754.2 | 5,683.4 | 1.20× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,666.0 | 11,458.0 | 1.19× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, reversed | 708.0 | 833.5 | 1.18× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,125.0 | 11,917.0 | 1.18× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 583.0 | 1.17× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 5,200.0 | 6,054.2 | 1.16× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,106.5 | 5,938.5 | 1.16× slower |
| log2 **NumPy wins** | 1,024 elements | 3,305.4 | 3,811.5 | 1.15× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,375.0 | 11,958.0 | 1.15× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,375.0 | 11,917.0 | 1.15× slower |
| log10 **NumPy wins** | 1,024 elements | 3,584.2 | 4,073.1 | 1.14× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 4,529.1 | 5,108.3 | 1.13× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 4,704.2 | 5,193.7 | 1.10× slower |
| Output reuse: arcsinh **NumPy wins** | 8 × 3, float64 | 412.5 | 454.2 | 1.10× slower |
| 2D sin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 458.0 | 500.0 | 1.09× slower |
| 2D cos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 458.0 | 500.0 | 1.09× slower |
| expm1 **NumPy wins** | 1,024 elements | 3,242.7 | 3,497.1 | 1.08× slower |
| 2D sinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.0 | 583.0 | 1.08× slower |
| 2D log10 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 542.0 | 584.0 | 1.08× slower |
| 2D log2 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 542.0 | 583.0 | 1.08× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 318.8 | 341.7 | 1.07× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 22,104.0 | 23,291.0 | 1.05× slower |
| Output reuse: log10 **NumPy wins** | 8 × 3, float64 | 325.0 | 341.7 | 1.05× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,270.5 | 12,875.0 | 1.05× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, transposed-strided | 2,625.0 | 2,750.0 | 1.05× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 22,291.0 | 23,312.5 | 1.05× slower |
| sinh **NumPy wins** | 1,024 elements | 3,501.5 | 3,658.7 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 917.0 | 958.0 | 1.04× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,116.7 | 8,477.0 | 1.04× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,854.5 | 12,375.0 | 1.04× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 10,666.7 | 11,054.2 | 1.04× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,104.5 | 12,500.0 | 1.03× slower |
| Output reuse: log2 **NumPy wins** | 8 × 3, float64 | 316.7 | 325.0 | 1.03× slower |
| Output reuse: expm1 **NumPy wins** | 8 × 3, float64 | 316.6 | 323.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 58.7 | 59.8 | 1.02× slower |
| arcsinh **NumPy wins** | 1,024 elements | 7,270.6 | 7,400.4 | 1.02× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 2,666.0 | 2,709.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 59.0 | 59.8 | 1.01× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 333.3 | 337.5 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,670.8 | 7,754.5 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,672.5 | 7,753.2 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 59.0 | 1.01× slower |
| sin out **NumPy wins** | 512 elements | 1,770.8 | 1,783.4 | 1.01× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 208.4 | 209.2 | 1.00× slower |
| 2D expm1 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.5 | 542.0 | 1.00× slower |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| ascontiguousarray | 3 elements | 59.0 | 59.0 | same speed |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,854.5 | 12,833.0 | 1.00× faster |
| Output reuse: sinh | 8 × 3, float64 | 329.2 | 327.1 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.1 | 5,439.6 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,037.5 | 9,956.2 | 1.01× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.9 | 341.7 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 11,864.6 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 12,833.0 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.5 | 9,458.0 | 1.04× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,841.7 | 5,610.4 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,645.5 | 9,250.0 | 1.04× faster |
| tan | 1,024 elements | 3,560.9 | 3,409.9 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 206.7 | 197.6 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 8,292.0 | 1.05× faster |
| arctan | 1,024 elements | 3,998.7 | 3,774.0 | 1.06× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 8,250.0 | 1.06× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 5,862.5 | 1.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 12,791.5 | 1.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,770.5 | 1,666.0 | 1.06× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 325.0 | 1.06× faster |
| arccos | 1,024 elements | 4,174.5 | 3,912.9 | 1.07× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 583.0 | 1.07× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 625.0 | 583.0 | 1.07× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,283.3 | 3,041.7 | 1.08× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.8 | 895.8 | 1.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,841.6 | 7,231.2 | 1.08× faster |
| Array method: tolist | 3 elements | 110.3 | 101.1 | 1.09× faster |
| Output reuse: minimum | 512 × 3, float64 | 972.9 | 891.7 | 1.09× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,470.8 | 3,179.2 | 1.09× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| divmod | 1,024 elements | 5,245.0 | 4,758.4 | 1.10× faster |
| Array method: tolist | 1,024 elements | 11,991.7 | 10,790.4 | 1.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,771.0 | 1,584.0 | 1.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 9,458.5 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,797.9 | 46,771.5 | 1.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 1,875.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,900.4 | 58,874.2 | 1.14× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 275.0 | 1.14× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 275.0 | 1.14× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,792.0 | 3,333.0 | 1.14× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.4 | 5,850.0 | 1.14× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.5 | 11,584.0 | 1.14× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.5 | 584.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,793.1 | 51,494.2 | 1.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,458.0 | 8,250.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 2,104.5 | 1.15× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 7,917.0 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| hypot | 1,024 elements | 2,271.3 | 1,964.9 | 1.16× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 791.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 2,083.0 | 1.16× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,208.0 | 7,916.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,249.0 | 1,073.1 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,912.1 | 38,571.3 | 1.16× faster |
| log1p | 1,024 elements | 4,589.2 | 3,935.6 | 1.17× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.7 | 291.7 | 1.17× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,518.8 | 1,295.8 | 1.17× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,625.0 | 11,583.0 | 1.18× faster |
| Array method: transpose | 3 elements | 152.9 | 129.6 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,459.0 | 2,084.0 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,287.5 | 5,320.9 | 1.18× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 275.0 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,377.1 | 2,847.9 | 1.19× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,687.5 | 7,320.8 | 1.19× faster |
| Array method: transpose | 1,024 elements | 153.7 | 129.0 | 1.19× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,145.5 | 958.5 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,292.0 | 1,916.0 | 1.20× faster |
| vecdot | 1,024 elements | 618.3 | 516.5 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 2,084.0 | 1.20× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,745.8 | 7,212.5 | 1.21× faster |
| Arguments: asarray copy | 512 × 3, float64 | 106.2 | 87.5 | 1.21× faster |
| random.seed | seed value | 1,513.5 | 1,246.7 | 1.21× faster |
| Output reuse: stack | 512 × 3, float64 | 6,125.0 | 5,041.7 | 1.21× faster |
| arctan2 | 1,024 elements | 6,846.2 | 5,628.9 | 1.22× faster |
| floor divide | 1,024 elements | 5,151.5 | 4,232.1 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,754.1 | 5,548.0 | 1.22× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.6 | 337.5 | 1.23× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 337.5 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,375.0 | 1,916.5 | 1.24× faster |
| Output reuse: square | 512 × 3, float64 | 441.7 | 356.2 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.3 | 608.3 | 1.25× faster |
| Array method: ravel | 3 elements | 97.2 | 77.8 | 1.25× faster |
| Array method: ravel | 1,024 elements | 97.2 | 77.8 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,777.5 | 1,422.1 | 1.25× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,041.5 | 833.0 | 1.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 7,875.0 | 1.26× faster |
| fromiter | 1,024 elements | 11,809.4 | 9,314.0 | 1.27× faster |
| arcsin | 1,024 elements | 4,523.3 | 3,546.3 | 1.28× faster |
| Arguments: fromiter count | 512 Python integers | 6,120.9 | 4,787.5 | 1.28× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,604.0 | 8,292.0 | 1.28× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,754.2 | 5,266.7 | 1.28× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,375.0 | 1,070.8 | 1.28× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 583.0 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 173.5 | 134.4 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.2 | 101.3 | 1.30× faster |
| mod | 1,024 elements | 5,226.9 | 3,987.1 | 1.31× faster |
| concatenate | 3 elements | 389.6 | 296.5 | 1.31× faster |
| remainder | 1,024 elements | 5,245.4 | 3,982.1 | 1.32× faster |
| Array method: reshape | 1,024 elements | 144.7 | 109.3 | 1.32× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 4,145.5 | 1.33× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.9 | 204.1 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,460.5 | 11,562.5 | 1.34× faster |
| zeros | 1,024 elements | 236.7 | 177.0 | 1.34× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,497.9 | 11,541.7 | 1.34× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 187.5 | 1.36× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.9 | 291.6 | 1.36× faster |
| squeeze | 1 × 3 | 195.8 | 144.0 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,804.1 | 11,620.8 | 1.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,395.5 | 1,750.0 | 1.37× faster |
| concatenate | 1,024 elements | 692.9 | 505.4 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,476.7 | 1,076.6 | 1.37× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,292.0 | 3,125.0 | 1.37× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,191.6 | 866.6 | 1.38× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 820.9 | 595.9 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,417.0 | 1,750.0 | 1.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,750.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 542.0 | 1.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 825.0 | 595.8 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,791.0 | 1.40× faster |
| float64 | scalar 3 | 86.3 | 61.7 | 1.40× faster |
| left shift | 1,024 elements | 459.3 | 328.2 | 1.40× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.8 | 566.7 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,458.5 | 1,750.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,125.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,125.0 | 1.41× faster |
| integer minimum | 1,024 elements, int64 | 504.7 | 357.0 | 1.41× faster |
| right shift | 1,024 elements | 491.9 | 347.8 | 1.41× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 6,333.0 | 1.41× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,979.5 | 6,333.5 | 1.42× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 308.4 | 1.42× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 308.3 | 1.42× faster |
| float64 | scalar 1,024 | 87.3 | 61.5 | 1.42× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,250.0 | 7,917.0 | 1.42× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 6,333.0 | 1.42× faster |
| integer maximum | 1,024 elements, int64 | 508.7 | 357.8 | 1.42× faster |
| Output reuse: ceil | 512 × 3, float64 | 439.6 | 308.3 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.5 | 583.0 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 183.4 | 1.43× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 2,125.0 | 1.43× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,959.0 | 6,250.0 | 1.43× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,053.5 | 1,423.2 | 1.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 3,292.0 | 1.44× faster |
| divide | 1,024 elements | 480.4 | 331.9 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.5 | 2,042.0 | 1.45× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 2,125.0 | 1.45× faster |
| true divide | 1,024 elements | 484.4 | 331.9 | 1.46× faster |
| operator.right shift | 1,024 elements | 504.4 | 345.4 | 1.46× faster |
| nvarray | 1,024 elements | 237.9 | 162.4 | 1.46× faster |
| Output reuse: round | 512 × 3, float64 | 812.5 | 554.2 | 1.47× faster |
| Output reuse: divmod | 8 × 3, float64 | 825.0 | 562.5 | 1.47× faster |
| operator.left shift | 1,024 elements | 477.3 | 325.4 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,042.0 | 1.47× faster |
| frombuffer.writable | 1,024 elements | 141.5 | 96.3 | 1.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,559.0 | 1,058.1 | 1.47× faster |
| frombuffer.writable | 3 elements | 142.3 | 96.0 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,597.0 | 1,074.3 | 1.49× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 584.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 500.0 | 1.50× faster |
| logical xor | 1,024 elements | 967.1 | 643.2 | 1.50× faster |
| atleast 1d | 1,024 elements | 159.2 | 105.8 | 1.50× faster |
| integer divmod | 1,024 elements, int64 | 2,183.4 | 1,450.5 | 1.51× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 250.0 | 166.0 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,754.2 | 2,487.5 | 1.51× faster |
| sqrt | 1,024 elements | 584.6 | 386.2 | 1.51× faster |
| Output reuse: negative | 512 × 3, float64 | 441.6 | 291.7 | 1.51× faster |
| atleast 1d | 3 elements | 160.0 | 105.6 | 1.52× faster |
| sqrt out | 512 elements | 425.0 | 279.2 | 1.52× faster |
| Array method: reshape | 3 elements | 144.5 | 94.9 | 1.52× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 679.1 | 1.53× faster |
| Output reuse: abs | 512 × 3, float64 | 441.7 | 287.5 | 1.54× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 542.0 | 1.54× faster |
| operator.divmod | 1,024 elements | 2,241.4 | 1,456.3 | 1.54× faster |
| Output reuse: radians | 8 × 3, float64 | 272.9 | 177.1 | 1.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 6,333.0 | 1.55× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 6,333.0 | 1.55× faster |
| maximum | 1,024 elements | 496.8 | 320.7 | 1.55× faster |
| Arguments: fromiter count | 8 Python integers | 445.8 | 287.5 | 1.55× faster |
| repeat | 1,024 elements | 1,274.0 | 821.5 | 1.55× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 279.1 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| Output reuse: signbit | 512 × 3, float64 | 370.9 | 237.5 | 1.56× faster |
| flip | 3 elements | 275.8 | 176.3 | 1.56× faster |
| Output reuse: invert | 512 × 3, int64 | 437.5 | 279.2 | 1.57× faster |
| minimum | 1,024 elements | 497.1 | 317.1 | 1.57× faster |
| iterable | 3 elements | 92.5 | 59.0 | 1.57× faster |
| flip | 1,024 elements | 277.1 | 176.7 | 1.57× faster |
| Arguments: transpose axes | 512 × 3, float64 | 333.3 | 212.5 | 1.57× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.4 | 212.5 | 1.57× faster |
| iterable | 1,024 elements | 92.3 | 58.8 | 1.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,271.0 | 2,083.0 | 1.57× faster |
| prod | 1,024 elements | 2,173.1 | 1,383.8 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,542.0 | 2,250.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,542.0 | 2,250.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| empty | 1,024 elements | 142.3 | 89.8 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,792.0 | 1,750.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 1,958.0 | 1.60× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,333.5 | 2,083.5 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,875.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 520.5 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 520.5 | 1.60× faster |
| multiply | 1,024 elements | 457.5 | 284.9 | 1.61× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 904.2 | 562.5 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,709.0 | 1.61× faster |
| Array protocol: unpickle | 3 int64 elements | 1,895.1 | 1,176.7 | 1.61× faster |
| subtract | 1,024 elements | 460.0 | 285.1 | 1.61× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| in-place mod | 1,024 elements | 2,020.5 | 1,250.0 | 1.62× faster |
| Output reuse: power | 8 × 3, float64 | 579.2 | 358.3 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,167.0 | 1,959.0 | 1.62× faster |
| nvarray | 3 elements | 121.8 | 75.3 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,833.0 | 1,750.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,834.0 | 1,750.0 | 1.62× faster |
| add | 1,024 elements | 455.5 | 280.2 | 1.63× faster |
| zeros | 3 elements | 123.6 | 75.9 | 1.63× faster |
| isnan | 1,024 elements | 408.3 | 250.4 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,833.0 | 1.64× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 3,354.5 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,187.0 | 1,333.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,292.0 | 1.64× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,095.8 | 1,272.9 | 1.65× faster |
| Output reuse: trunc | 8 × 3, float64 | 258.3 | 156.2 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,041.0 | 1,833.0 | 1.66× faster |
| pow | 3 elements | 270.3 | 162.9 | 1.66× faster |
| power | 3 elements | 270.4 | 162.9 | 1.66× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 408.3 | 1.66× faster |
| empty | 3 elements | 117.5 | 70.6 | 1.66× faster |
| var | 1,024 elements | 5,207.5 | 3,128.3 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| array | 3 elements | 223.1 | 133.8 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,062.5 | 1,833.5 | 1.67× faster |
| isinf | 1,024 elements | 403.8 | 241.0 | 1.68× faster |
| ndim | 1,024 elements | 120.2 | 71.7 | 1.68× faster |
| ndim | 3 elements | 120.4 | 71.7 | 1.68× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 520.5 | 1.68× faster |
| frombuffer | 1,024 elements | 159.8 | 95.0 | 1.68× faster |
| frombuffer | 3 elements | 160.2 | 95.2 | 1.68× faster |
| sin out | 8 elements | 266.7 | 158.3 | 1.68× faster |
| square | 3 elements | 236.9 | 140.4 | 1.69× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,175.0 | 1,287.5 | 1.69× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.0 | 1,792.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 1,792.0 | 1.70× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 654.2 | 385.4 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 417.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 417.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 417.0 | 1.70× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 652.1 | 383.4 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 416.0 | 1.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,812.5 | 6,333.5 | 1.71× faster |
| Output reuse: sum | 512 × 3, float64 | 4,210.4 | 2,462.5 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,750.0 | 1.71× faster |
| square | 1,024 elements | 410.6 | 239.4 | 1.72× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 145.5 | 1.72× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 145.5 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.0 | 2,667.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,583.5 | 2,667.0 | 1.72× faster |
| var | 3 elements | 4,469.0 | 2,597.7 | 1.72× faster |
| integer mod | 1,024 elements, int64 | 1,784.3 | 1,036.3 | 1.72× faster |
| Array method: flatten | 1,024 elements | 343.5 | 199.3 | 1.72× faster |
| Arguments: empty like shape | 8 × 3, float64 | 272.9 | 158.3 | 1.72× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 459.0 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,500.0 | 5,500.0 | 1.73× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,720.9 | 17,777.1 | 1.73× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 662.5 | 383.3 | 1.73× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 458.0 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,854.0 | 5,667.0 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,500.0 | 5,459.0 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 167.0 | 1.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,875.0 | 5,667.0 | 1.74× faster |
| Array method: copy | 1,024 elements | 336.7 | 192.6 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 167.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 166.0 | 1.76× faster |
| integer remainder | 1,024 elements, int64 | 1,828.1 | 1,038.9 | 1.76× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,312.5 | 17,743.7 | 1.76× faster |
| around.decimals | 1,024 elements | 1,989.6 | 1,127.1 | 1.77× faster |
| Output reuse: negative | 8 × 3, float64 | 254.2 | 143.8 | 1.77× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 145.8 | 1.77× faster |
| where(condition): 2d | 8 × 2 | 435.5 | 245.8 | 1.77× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,845.9 | 1,041.4 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,991.7 | 5,629.2 | 1.77× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 375.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,666.5 | 2,625.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 11,125.0 | 6,250.0 | 1.78× faster |
| round.decimals | 1,024 elements | 1,990.8 | 1,117.7 | 1.78× faster |
| interp | 1,024 elements | 4,946.0 | 2,771.7 | 1.78× faster |
| trunc | 3 elements | 239.0 | 133.7 | 1.79× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 395.5 | 1.79× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 395.5 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.5 | 395.5 | 1.79× faster |
| fromiter | 3 elements | 359.2 | 200.2 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 539.5 | 300.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 417.0 | 1.80× faster |
| Output reuse: right shift | 512 × 3, int64 | 652.0 | 362.5 | 1.80× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 750.0 | 416.7 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,054.2 | 1,696.5 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 416.5 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 416.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| integer add | 1,024 elements, int64 | 448.5 | 248.4 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,666.0 | 2,583.5 | 1.81× faster |
| logical not | 1,024 elements | 633.0 | 350.4 | 1.81× faster |
| linalg.norm | 1,024 elements | 818.2 | 452.6 | 1.81× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,275.0 | 704.2 | 1.81× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.8 | 287.5 | 1.81× faster |
| trunc | 1,024 elements | 414.4 | 228.7 | 1.81× faster |
| sqrt out | 8 elements | 241.7 | 133.3 | 1.81× faster |
| Arguments: take clip | 8 × 3, float64 | 733.4 | 404.1 | 1.81× faster |
| Array method: flatten | 3 elements | 175.7 | 96.1 | 1.83× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 335.4 | 183.4 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,250.0 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,104.5 | 5,500.0 | 1.84× faster |
| diagonal | 1 × 3 | 405.4 | 220.6 | 1.84× faster |
| Array method: copy | 3 elements | 169.6 | 92.2 | 1.84× faster |
| add | 3 elements | 252.9 | 137.4 | 1.84× faster |
| diagonal | 32 × 32 | 405.0 | 219.8 | 1.84× faster |
| Arguments: bincount weights | 8 elements | 345.9 | 187.5 | 1.84× faster |
| Output reuse: sqrt | 8 × 3, float64 | 254.1 | 137.5 | 1.85× faster |
| Output reuse: rint | 8 × 3, float64 | 254.1 | 137.5 | 1.85× faster |
| Output reuse: left shift | 512 × 3, int64 | 662.5 | 358.4 | 1.85× faster |
| fmax | 1,024 elements | 510.2 | 275.6 | 1.85× faster |
| arange | 1,024 elements | 423.4 | 228.7 | 1.85× faster |
| isfinite | 1,024 elements | 390.4 | 210.8 | 1.85× faster |
| Output reuse: positive | 8 × 3, float64 | 262.5 | 141.7 | 1.85× faster |
| Output reuse: sign | 8 × 3, float64 | 266.6 | 143.8 | 1.85× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,537.5 | 829.1 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.5 | 1,187.5 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,583.5 | 5,687.5 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,209.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,583.0 | 2,458.5 | 1.86× faster |
| Output reuse: fmin | 512 × 3, float64 | 816.7 | 437.5 | 1.87× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 466.7 | 250.0 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,520.5 | 5,625.0 | 1.87× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 160.4 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 822.9 | 439.5 | 1.87× faster |
| fmin | 1,024 elements | 512.5 | 273.5 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 133.4 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,229.5 | 5,458.0 | 1.87× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 133.3 | 1.88× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 316.6 | 168.8 | 1.88× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,542.0 | 2,417.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 354.5 | 1.88× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 354.5 | 1.88× faster |
| where(condition): 1d | 8 elements | 266.7 | 141.7 | 1.88× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 829.1 | 439.6 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,687.5 | 17,787.5 | 1.89× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 316.6 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 308.3 | 162.5 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.0 | 417.0 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 417.0 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 416.5 | 1.90× faster |
| mod | 3 elements | 269.8 | 141.8 | 1.90× faster |
| bitwise xor | 1,024 elements | 448.3 | 235.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 1,833.0 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 916.0 | 479.5 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,584.0 | 2,395.5 | 1.91× faster |
| remainder | 3 elements | 269.6 | 140.8 | 1.91× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.8 | 245.8 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 958.0 | 500.0 | 1.92× faster |
| Output reuse: take | 8 × 3, float64 | 1,022.9 | 533.3 | 1.92× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,070.9 | 17,750.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 256.2 | 133.4 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,562.5 | 2,375.0 | 1.92× faster |
| floor | 1,024 elements | 408.2 | 212.2 | 1.92× faster |
| Output reuse: remainder | 8 × 3, float64 | 533.3 | 277.1 | 1.92× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 2,333.0 | 1.93× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 475.0 | 245.9 | 1.93× faster |
| Output reuse: subtract | 512 × 3, float64 | 595.9 | 308.4 | 1.93× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.4 | 133.4 | 1.94× faster |
| ceil | 1,024 elements | 413.2 | 213.3 | 1.94× faster |
| Output reuse: ceil | 8 × 3, float64 | 258.3 | 133.3 | 1.94× faster |
| fmin.different | 1,024 elements | 485.6 | 249.8 | 1.94× faster |
| atleast 2d | 3 elements | 302.1 | 155.4 | 1.94× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 729.5 | 375.0 | 1.95× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 375.0 | 1.95× faster |
| Output reuse: multiply | 512 × 3, float64 | 600.0 | 308.4 | 1.95× faster |
| atleast 2d | 1,024 elements | 301.7 | 155.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,333.0 | 1,708.0 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 841.1 | 431.0 | 1.95× faster |
| rint | 1,024 elements | 408.3 | 209.2 | 1.95× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.4 | 133.4 | 1.95× faster |
| bincount | 3 elements | 238.7 | 121.9 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,041.5 | 1.96× faster |
| normalize | 1,024 elements | 1,463.9 | 745.7 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,209.0 | 1,125.0 | 1.96× faster |
| Output reuse: var | 512 × 3, float64 | 12,983.4 | 6,608.3 | 1.96× faster |
| bitwise and | 1,024 elements | 449.4 | 228.6 | 1.97× faster |
| integer subtract | 1,024 elements, int64 | 448.9 | 228.3 | 1.97× faster |
| integer less | 1,024 elements, int64 | 430.1 | 218.7 | 1.97× faster |
| Output reuse: isfinite | 8 × 3, float64 | 262.5 | 133.3 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,104.5 | 2,083.0 | 1.97× faster |
| bitwise or | 1,024 elements | 450.3 | 228.4 | 1.97× faster |
| fmax | 3 elements | 267.7 | 135.6 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,750.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| multiply | 3 elements | 259.5 | 131.0 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,062.5 | 1,041.0 | 1.98× faster |
| subtract | 3 elements | 260.7 | 131.5 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,312.5 | 1,667.0 | 1.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,562.5 | 1,791.5 | 1.99× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 564.6 | 283.4 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 209.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 354.5 | 2.00× faster |
| empty like | 3 elements | 179.0 | 89.6 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| size | 1,024 elements | 146.9 | 73.5 | 2.00× faster |
| copysign | 3 elements | 258.3 | 129.2 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 1,792.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 5,750.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 395.5 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 1,750.0 | 2.00× faster |
| in-place power | 3 elements | 250.0 | 125.0 | 2.00× faster |
| negative | 1,024 elements | 409.3 | 204.6 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 395.5 | 2.00× faster |
| size | 3 elements | 147.1 | 73.5 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| bitwise invert | 1,024 elements | 399.7 | 199.1 | 2.01× faster |
| interp.periodic | 1,024 elements | 22,145.6 | 11,024.8 | 2.01× faster |
| Arguments: var correction | 512 × 3, float64 | 13,100.0 | 6,520.8 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,854.5 | 1,917.0 | 2.01× faster |
| Arguments: take wrap | 8 × 3, float64 | 758.3 | 377.1 | 2.01× faster |
| where(condition): 2d | 512 × 2 | 4,435.4 | 2,204.2 | 2.01× faster |
| integer negative | 1,024 elements, int64 | 404.1 | 200.8 | 2.01× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,218.8 | 6,560.4 | 2.01× faster |
| Output reuse: std | 512 × 3, float64 | 13,493.7 | 6,679.2 | 2.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,959.0 | 1,958.5 | 2.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,958.0 | 1,958.0 | 2.02× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,062.5 | 6,458.3 | 2.02× faster |
| fmin | 3 elements | 267.5 | 132.1 | 2.02× faster |
| invert | 1,024 elements | 406.0 | 200.4 | 2.03× faster |
| arcsinh | 3 elements | 252.5 | 124.6 | 2.03× faster |
| absolute | 1,024 elements | 407.5 | 200.6 | 2.03× faster |
| integer positive | 1,024 elements, int64 | 401.1 | 197.4 | 2.03× faster |
| fabs | 3 elements | 236.9 | 116.5 | 2.03× faster |
| arange | 3 elements | 259.6 | 127.6 | 2.03× faster |
| integer multiply | 1,024 elements, int64 | 723.1 | 355.3 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,292.0 | 1,125.0 | 2.04× faster |
| integer less equal | 1,024 elements, int64 | 430.9 | 211.4 | 2.04× faster |
| integer operator.add | 1,024 elements, int64 | 462.2 | 226.4 | 2.04× faster |
| integer equal | 1,024 elements, int64 | 432.6 | 211.4 | 2.05× faster |
| rad2deg | 3 elements | 230.5 | 112.6 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,583.0 | 1,750.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,584.0 | 1,750.0 | 2.05× faster |
| bitwise not | 1,024 elements | 404.6 | 197.5 | 2.05× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,237.5 | 1,091.7 | 2.05× faster |
| copy | 1,024 elements | 445.4 | 217.3 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,875.0 | 5,791.5 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 833.0 | 2.05× faster |
| degrees | 3 elements | 230.7 | 112.4 | 2.05× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 770.5 | 375.0 | 2.05× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 465.5 | 226.5 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,458.5 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,458.5 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,645.5 | 1,770.5 | 2.06× faster |
| Array method: astype | 3 elements | 207.0 | 100.5 | 2.06× faster |
| integer greater equal | 1,024 elements, int64 | 433.8 | 210.5 | 2.06× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 133.4 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,479.5 | 1,687.5 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,062.5 | 1,000.0 | 2.06× faster |
| integer greater | 1,024 elements, int64 | 434.5 | 210.6 | 2.06× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 333.0 | 2.06× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 464.6 | 225.0 | 2.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,627.7 | 787.9 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 1,875.0 | 2.07× faster |
| nanmin | 1,024 elements, finite/NaN | 1,629.0 | 787.9 | 2.07× faster |
| abs | 1,024 elements | 405.5 | 196.0 | 2.07× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,020.5 | 1,458.5 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,167.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 2,292.0 | 2.07× faster |
| integer operator.subtract | 1,024 elements, int64 | 462.5 | 223.0 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,666.5 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,084.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,875.0 | 5,709.0 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 2,857.8 | 1,373.2 | 2.08× faster |
| operator.xor | 1,024 elements | 468.4 | 225.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.0 | 1,479.5 | 2.08× faster |
| integer not equal | 1,024 elements, int64 | 440.3 | 211.0 | 2.09× faster |
| Output reuse: concatenate | 8 × 3, float64 | 583.3 | 279.2 | 2.09× faster |
| Arguments: std correction | 512 × 3, float64 | 13,606.2 | 6,508.4 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,542.0 | 5,520.5 | 2.09× faster |
| deg2rad | 3 elements | 230.2 | 110.1 | 2.09× faster |
| radians | 3 elements | 230.4 | 110.1 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,709.0 | 2,250.0 | 2.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 1,334.0 | 2.09× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,558.3 | 6,454.1 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 833.0 | 2.10× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,720.8 | 6,527.0 | 2.10× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| floor divide | 3 elements | 264.6 | 125.3 | 2.11× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.0 | 1,084.0 | 2.11× faster |
| arcsin | 3 elements | 242.7 | 114.6 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,750.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 334.0 | 2.12× faster |
| Output reuse: mean | 512 × 3, float64 | 5,229.2 | 2,466.6 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 333.5 | 2.12× faster |
| log1p | 3 elements | 242.5 | 114.2 | 2.12× faster |
| integer operator.multiply | 1,024 elements, int64 | 739.6 | 348.2 | 2.12× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.2 | 166.7 | 2.12× faster |
| integer operator.less | 1,024 elements, int64 | 446.9 | 210.3 | 2.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 979.5 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,625.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 709.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| integer operator.less equal | 1,024 elements, int64 | 447.7 | 210.2 | 2.13× faster |
| integer operator.equal | 1,024 elements, int64 | 447.9 | 210.2 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| integer abs | 1,024 elements, int64 | 422.2 | 198.0 | 2.13× faster |
| logical xor | 3 elements | 257.4 | 120.6 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 231.0 | 108.2 | 2.13× faster |
| integer operator.greater equal | 1,024 elements, int64 | 449.5 | 210.2 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,416.5 | 5,333.0 | 2.14× faster |
| integer operator.greater | 1,024 elements, int64 | 450.5 | 210.3 | 2.14× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 750.0 | 350.0 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,875.0 | 5,541.5 | 2.14× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 604.2 | 281.2 | 2.15× faster |
| integer absolute | 1,024 elements, int64 | 421.7 | 196.2 | 2.15× faster |
| 3D vector subtraction | pre-existing rows | 273.5 | 127.2 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,521.0 | 5,354.0 | 2.15× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.7 | 216.7 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,625.0 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,854.0 | 5,500.0 | 2.16× faster |
| 2D vector subtraction | pre-existing rows | 270.5 | 125.5 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 5,333.0 | 2.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,816.7 | 841.7 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 542.0 | 250.0 | 2.17× faster |
| integer operator.not equal | 1,024 elements, int64 | 457.7 | 210.8 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,750.0 | 2,187.5 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,854.5 | 5,458.5 | 2.17× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.8 | 216.7 | 2.17× faster |
| logical or | 3 elements | 260.4 | 119.8 | 2.17× faster |
| signbit | 1,024 elements | 383.7 | 176.5 | 2.17× faster |
| arctan | 3 elements | 241.9 | 111.2 | 2.18× faster |
| integer operator.invert | 1,024 elements, int64 | 413.9 | 189.9 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,375.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,583.0 | 2.18× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 729.5 | 333.5 | 2.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,833.0 | 2,208.5 | 2.19× faster |
| integer operator.positive | 1,024 elements, int64 | 415.7 | 189.8 | 2.19× faster |
| 3D vector addition | pre-existing rows | 278.5 | 127.1 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 458.0 | 209.0 | 2.19× faster |
| log10 | 3 elements | 241.7 | 110.2 | 2.19× faster |
| 3D vector component-wise multiplication | pre-existing rows | 278.4 | 126.9 | 2.19× faster |
| 2D vector addition | pre-existing rows | 275.6 | 125.5 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,479.5 | 1,584.0 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,625.0 | 5,291.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 417.0 | 2.20× faster |
| sinh | 3 elements | 241.5 | 109.8 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,916.0 | 5,417.0 | 2.20× faster |
| integer operator.negative | 1,024 elements, int64 | 416.7 | 189.3 | 2.20× faster |
| rint | 3 elements | 233.1 | 105.8 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.5 | 208.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 1,020.5 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 208.0 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 1,208.0 | 2.21× faster |
| Array method: max | 1,024 elements | 466.1 | 211.1 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 792.0 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,583.5 | 2.21× faster |
| 2D vector component-wise multiplication | pre-existing rows | 276.5 | 125.0 | 2.21× faster |
| sign | 1,024 elements | 993.1 | 447.9 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 770.5 | 2.22× faster |
| exp | 3 elements | 238.1 | 107.3 | 2.22× faster |
| unique | 1,024 elements | 13,566.2 | 6,112.3 | 2.22× faster |
| fmin.different | 3 elements | 243.8 | 109.8 | 2.22× faster |
| log | 3 elements | 235.6 | 106.0 | 2.22× faster |
| logical and | 1,024 elements | 1,035.6 | 465.6 | 2.22× faster |
| expm1 | 3 elements | 240.4 | 107.7 | 2.23× faster |
| Output reuse: vecdot | 8 × 3, float64 | 595.8 | 266.7 | 2.23× faster |
| log2 | 3 elements | 240.8 | 107.7 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,041.0 | 2.24× faster |
| Array method: min | 1,024 elements | 467.9 | 208.5 | 2.24× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| empty like | 1,024 elements | 204.4 | 91.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,334.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 750.0 | 333.5 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 333.5 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,145.5 | 4,062.5 | 2.25× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 287.5 | 127.7 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,770.5 | 3,895.5 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,004.2 | 445.8 | 2.25× faster |
| squeeze | 1 × 16 × 64 | 203.3 | 90.2 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,833.0 | 5,250.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,125.0 | 4,041.5 | 2.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 458.5 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,834.0 | 5,208.0 | 2.27× faster |
| operator.divmod | 3 elements | 612.9 | 269.6 | 2.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,084.0 | 916.0 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,770.5 | 3,854.5 | 2.28× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 1,042.0 | 2.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,562.5 | 5,062.5 | 2.28× faster |
| integer add | 3 elements, int64 | 249.6 | 109.1 | 2.29× faster |
| shape | 3 elements | 134.6 | 58.8 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,958.0 | 1,292.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 1,000.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 1,000.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 291.0 | 2.29× faster |
| true divide | 3 elements | 251.5 | 109.7 | 2.29× faster |
| divide | 3 elements | 251.6 | 109.7 | 2.29× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,258.3 | 8,829.1 | 2.29× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,108.3 | 918.7 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,479.5 | 5,000.0 | 2.30× faster |
| shape | 1,024 elements | 135.4 | 58.8 | 2.30× faster |
| integer divmod | 3 elements, int64 | 600.9 | 260.7 | 2.30× faster |
| Array method: all | 1,024 elements | 1,061.0 | 460.3 | 2.31× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 770.5 | 333.0 | 2.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.5 | 1,042.0 | 2.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,292.0 | 2.32× faster |
| integer divide | 1,024 elements, int64 | 1,583.2 | 679.7 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| integer operator.absolute | 1,024 elements, int64 | 436.3 | 186.8 | 2.34× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,104.5 | 2.34× faster |
| vstack | 1,024 elements | 1,486.3 | 635.0 | 2.34× faster |
| integer true divide | 1,024 elements, int64 | 1,593.2 | 680.2 | 2.34× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,834.0 | 1,208.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,209.0 | 1,791.0 | 2.35× faster |
| minimum | 3 elements | 259.7 | 110.5 | 2.35× faster |
| Output reuse: divide | 8 × 3, float64 | 391.7 | 166.6 | 2.35× faster |
| maximum | 3 elements | 260.1 | 110.6 | 2.35× faster |
| squared distance | 1,024 elements | 972.8 | 413.6 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,354.5 | 1,000.0 | 2.35× faster |
| Arguments: tobytes order | 8 × 3, float64 | 275.0 | 116.7 | 2.36× faster |
| copy | 3 elements | 281.0 | 119.2 | 2.36× faster |
| isnan | 3 elements | 236.9 | 100.4 | 2.36× faster |
| signbit | 3 elements | 236.9 | 100.4 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 229.5 | 2.36× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.5 | 333.5 | 2.37× faster |
| integer pow | 3 elements, int64 | 253.3 | 106.7 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.5 | 2.37× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 333.0 | 2.38× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.8 | 187.5 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 333.0 | 2.38× faster |
| arctan2 | 3 elements | 265.2 | 111.5 | 2.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,875.0 | 1,208.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 1,208.0 | 2.38× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,370.8 | 575.0 | 2.38× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,599.9 | 669.2 | 2.39× faster |
| in-place floor divide | 3 elements | 500.0 | 209.0 | 2.39× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 958.0 | 2.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,292.0 | 1,792.0 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,083.0 | 3,792.0 | 2.40× faster |
| integer less | 3 elements, int64 | 255.2 | 106.5 | 2.40× faster |
| invert | 3 elements | 229.6 | 95.8 | 2.40× faster |
| isinf | 3 elements | 250.8 | 104.6 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 166.7 | 2.40× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 166.7 | 2.40× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 166.6 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,262.5 | 525.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,209.0 | 1,750.0 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 1,125.0 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.5 | 1,125.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,792.0 | 3,645.5 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,917.0 | 1,208.0 | 2.41× faster |
| integer power | 3 elements, int64 | 251.7 | 104.2 | 2.42× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 1,000.0 | 2.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,437.5 | 2,250.0 | 2.42× faster |
| isfinite | 3 elements | 244.2 | 101.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,166.5 | 3,791.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 604.5 | 250.0 | 2.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 1,750.0 | 2.43× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,354.5 | 1,375.0 | 2.44× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,041.7 | 425.0 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,791.5 | 3,584.0 | 2.45× faster |
| Arguments: interp period | 512 elements | 9,356.2 | 3,804.2 | 2.46× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.9 | 241.6 | 2.47× faster |
| bitwise xor | 3 elements | 251.9 | 102.1 | 2.47× faster |
| floor | 3 elements | 234.9 | 95.2 | 2.47× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,439.6 | 583.3 | 2.47× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 354.5 | 2.47× faster |
| tan | 3 elements | 231.8 | 93.9 | 2.47× faster |
| ceil | 3 elements | 233.0 | 94.1 | 2.48× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 1,042.0 | 2.48× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,041.0 | 2.48× faster |
| transpose | 16 × 64 | 240.0 | 96.7 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,520.5 | 1,417.0 | 2.48× faster |
| transpose | 1 × 3 | 240.0 | 96.3 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 334.0 | 2.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 417.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.5 | 2.50× faster |
| arccos | 3 elements | 235.8 | 94.4 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.5 | 834.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,541.0 | 1,417.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,583.5 | 1,834.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 625.0 | 250.0 | 2.50× faster |
| integer negative | 3 elements, int64 | 227.6 | 91.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 833.0 | 333.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 834.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 333.0 | 2.50× faster |
| Output reuse: round | 8 × 3, float64 | 616.6 | 245.8 | 2.51× faster |
| column stack | 1,024 elements | 1,872.1 | 745.8 | 2.51× faster |
| cos | 3 elements | 234.8 | 93.5 | 2.51× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,604.5 | 1,833.5 | 2.51× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.3 | 162.5 | 2.51× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.4 | 162.5 | 2.51× faster |
| Output reuse: fmax | 8 × 3, float64 | 408.4 | 162.5 | 2.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,041.0 | 1,208.5 | 2.52× faster |
| unique: return counts | 512 elements | 7,495.8 | 2,977.1 | 2.52× faster |
| logical and | 3 elements | 260.7 | 103.4 | 2.52× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,625.0 | 1,041.0 | 2.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 1,041.0 | 2.52× faster |
| unravel index | 3 elements | 467.3 | 185.2 | 2.52× faster |
| integer mod | 3 elements, int64 | 249.0 | 98.6 | 2.53× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 410.5 | 162.5 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 2,375.0 | 2.53× faster |
| less | 3 elements | 264.7 | 104.7 | 2.53× faster |
| integer remainder | 3 elements, int64 | 249.2 | 98.5 | 2.53× faster |
| integer floor divide | 3 elements, int64 | 253.2 | 100.0 | 2.53× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,904.2 | 2,716.7 | 2.54× faster |
| bitwise invert | 3 elements | 230.8 | 90.6 | 2.55× faster |
| hypot | 3 elements | 254.1 | 99.7 | 2.55× faster |
| sin | 3 elements | 236.0 | 92.5 | 2.55× faster |
| Arguments: reshape copy | 512 × 3, float64 | 925.0 | 362.5 | 2.55× faster |
| count nonzero | 3 elements | 167.3 | 65.4 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,041.0 | 2.56× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 95.9 | 2.56× faster |
| Output reuse: clip | 512 × 3, float64 | 2,243.7 | 875.0 | 2.56× faster |
| nonzero | 3 elements | 340.2 | 132.5 | 2.57× faster |
| where(condition): 1d | 512 elements | 1,091.7 | 425.0 | 2.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,167.0 | 2.57× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 875.0 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| positive | 3 elements | 235.1 | 91.4 | 2.57× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.3 | 158.3 | 2.58× faster |
| Output reuse: fmin | 8 × 3, float64 | 408.3 | 158.3 | 2.58× faster |
| integer positive | 3 elements, int64 | 229.3 | 88.9 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 645.5 | 250.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 1,000.0 | 2.58× faster |
| right shift | 3 elements | 252.7 | 97.8 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 1,000.0 | 2.58× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 141.6 | 2.59× faster |
| sign | 3 elements | 237.0 | 91.5 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| bitwise not | 3 elements | 233.5 | 89.9 | 2.60× faster |
| integer greater equal | 3 elements, int64 | 256.7 | 98.8 | 2.60× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,041.5 | 2.60× faster |
| integer equal | 3 elements, int64 | 256.4 | 98.6 | 2.60× faster |
| 3D vector component-wise division | pre-existing rows | 268.0 | 102.9 | 2.60× faster |
| integer greater | 3 elements, int64 | 256.5 | 98.4 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,562.5 | 1,750.0 | 2.61× faster |
| integer multiply | 3 elements, int64 | 254.9 | 97.6 | 2.61× faster |
| integer absolute | 3 elements, int64 | 230.1 | 88.1 | 2.61× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,020.5 | 2.61× faster |
| bitwise and | 3 elements | 251.6 | 96.1 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,750.0 | 5,250.0 | 2.62× faster |
| integer not equal | 3 elements, int64 | 255.3 | 97.4 | 2.62× faster |
| bincount | 1,024 elements | 1,556.7 | 593.1 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 333.0 | 2.63× faster |
| integer less equal | 3 elements, int64 | 256.0 | 97.4 | 2.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.5 | 1,125.0 | 2.63× faster |
| result type | 3 elements | 134.4 | 51.1 | 2.63× faster |
| isscalar | 3 elements | 469.6 | 178.5 | 2.63× faster |
| isscalar | 1,024 elements | 469.2 | 178.3 | 2.63× faster |
| unravel index | 1,024 elements | 1,881.5 | 713.1 | 2.64× faster |
| logical not | 3 elements | 234.3 | 88.8 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 292.0 | 2.64× faster |
| integer abs | 3 elements, int64 | 231.2 | 87.6 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,417.0 | 5,083.0 | 2.64× faster |
| result type | 1,024 elements | 134.9 | 51.1 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,750.0 | 5,208.0 | 2.64× faster |
| bitwise or | 3 elements | 253.7 | 96.0 | 2.64× faster |
| integer subtract | 3 elements, int64 | 255.5 | 96.5 | 2.65× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,020.5 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,645.5 | 1,750.0 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.5 | 2,291.0 | 2.66× faster |
| left shift | 3 elements | 255.0 | 95.8 | 2.66× faster |
| integer maximum | 3 elements, int64 | 253.7 | 95.2 | 2.66× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D vector component-wise division | pre-existing rows | 267.8 | 100.4 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| greater equal | 3 elements | 261.0 | 97.8 | 2.67× faster |
| less equal | 3 elements | 262.4 | 98.3 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,125.0 | 2,291.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,479.0 | 5,041.0 | 2.67× faster |
| searchsorted | 1,024 elements | 8,126.5 | 3,034.8 | 2.68× faster |
| equal | 3 elements | 263.0 | 98.2 | 2.68× faster |
| integer minimum | 3 elements, int64 | 253.9 | 94.8 | 2.68× faster |
| 3D vector absolute value | pre-existing rows | 235.9 | 87.9 | 2.68× faster |
| count nonzero | 1,024 elements | 513.1 | 191.0 | 2.69× faster |
| not equal | 3 elements | 263.3 | 98.0 | 2.69× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 895.5 | 333.0 | 2.69× faster |
| greater | 3 elements | 262.9 | 97.4 | 2.70× faster |
| integer operator.power | 3 elements, int64 | 267.6 | 99.1 | 2.70× faster |
| reshape | 1,024 elements | 408.1 | 151.0 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,000.0 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,000.0 | 2.71× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,000.0 | 2.71× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,000.0 | 2.71× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,852.0 | 683.4 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| Arguments: tobytes order | 512 × 3, float64 | 872.9 | 320.9 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| copysign | 1,024 elements | 709.6 | 260.2 | 2.73× faster |
| diag | 32 elements | 900.2 | 330.0 | 2.73× faster |
| 2D vector absolute value | pre-existing rows | 237.0 | 86.8 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,167.0 | 792.0 | 2.74× faster |
| Array method: sum | 1,024 elements | 572.0 | 208.9 | 2.74× faster |
| negative | 3 elements | 235.0 | 85.5 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,750.0 | 5,000.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 333.0 | 2.75× faster |
| diff | 1,024 elements | 1,326.3 | 481.5 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,667.0 | 4,958.5 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 166.0 | 2.77× faster |
| abs | 3 elements | 234.3 | 84.7 | 2.77× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.8 | 341.7 | 2.77× faster |
| absolute | 3 elements | 234.9 | 84.7 | 2.77× faster |
| Output reuse: positive | 512 × 3, float64 | 797.9 | 287.5 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,895.5 | 1,042.0 | 2.78× faster |
| integer operator.less | 3 elements, int64 | 272.5 | 97.8 | 2.79× faster |
| integer operator.remainder | 3 elements, int64 | 264.5 | 94.9 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,917.0 | 687.5 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,375.0 | 4,791.5 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,375.0 | 4,791.5 | 2.79× faster |
| integer operator.greater equal | 3 elements, int64 | 273.0 | 97.8 | 2.79× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 395.8 | 141.6 | 2.80× faster |
| integer operator.not equal | 3 elements, int64 | 272.7 | 97.5 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,916.0 | 1,042.0 | 2.80× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,737.5 | 620.8 | 2.80× faster |
| sqrt | 3 elements | 229.0 | 81.8 | 2.80× faster |
| integer operator.less equal | 3 elements, int64 | 273.0 | 97.5 | 2.80× faster |
| Output reuse: less | 8 × 3, float64 | 408.4 | 145.8 | 2.80× faster |
| integer pow | 1,024 elements, int64 | 1,778.9 | 635.0 | 2.80× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,204.1 | 429.2 | 2.81× faster |
| column stack | 3 elements | 1,082.7 | 385.0 | 2.81× faster |
| integer power | 1,024 elements, int64 | 1,779.4 | 632.6 | 2.81× faster |
| integer operator.greater | 3 elements, int64 | 273.4 | 97.1 | 2.82× faster |
| integer operator.negative | 3 elements, int64 | 238.0 | 84.4 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,521.0 | 4,791.0 | 2.82× faster |
| integer operator.equal | 3 elements, int64 | 275.2 | 97.5 | 2.82× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 141.7 | 2.82× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,062.5 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,541.0 | 4,791.5 | 2.83× faster |
| vstack | 3 elements | 1,156.5 | 409.0 | 2.83× faster |
| integer operator.invert | 3 elements, int64 | 240.1 | 84.9 | 2.83× faster |
| operator.floordiv | 3 elements | 272.5 | 96.2 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,062.5 | 375.0 | 2.83× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,750.0 | 616.6 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 791.0 | 2.84× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 791.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,166.5 | 4,625.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| Arguments: searchsorted right | 512 elements | 660.4 | 231.3 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 834.0 | 292.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.5 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 291.0 | 2.87× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 991.6 | 345.9 | 2.87× faster |
| around.decimals | 3 elements | 1,461.5 | 509.4 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,166.5 | 4,583.0 | 2.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,395.5 | 833.0 | 2.88× faster |
| integer operator.positive | 3 elements, int64 | 241.1 | 83.8 | 2.88× faster |
| integer operator.power | 1,024 elements, int64 | 1,827.0 | 634.7 | 2.88× faster |
| stack | 1,024 elements | 1,575.5 | 546.9 | 2.88× faster |
| Output reuse: not equal | 8 × 3, float64 | 408.4 | 141.7 | 2.88× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.4 | 141.7 | 2.88× faster |
| 2D vector unary plus | pre-existing rows | 244.8 | 84.9 | 2.88× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,406.2 | 487.5 | 2.88× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 959.0 | 2.89× faster |
| 3D vector unary plus | pre-existing rows | 246.2 | 85.2 | 2.89× faster |
| Arguments: bincount weights | 512 elements | 1,643.8 | 568.8 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,291.0 | 792.0 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,292.0 | 791.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,354.5 | 812.5 | 2.90× faster |
| Arguments: index range | 512 × 3, float64 | 22,993.8 | 7,931.3 | 2.90× faster |
| bool | scalar 3 | 163.3 | 56.2 | 2.91× faster |
| round.decimals | 3 elements | 1,476.7 | 507.3 | 2.91× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 141.7 | 2.91× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 141.7 | 2.91× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 141.7 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.5 | 2.91× faster |
| bool | scalar 1,024 | 164.0 | 56.3 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.0 | 2.91× faster |
| integer operator.bitwise and | 3 elements, int64 | 274.2 | 94.1 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.0 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.0 | 2.91× faster |
| matmul | 1,024 elements | 650.7 | 223.2 | 2.92× faster |
| operator.right shift | 3 elements | 271.4 | 92.9 | 2.92× faster |
| integer operator.subtract | 3 elements, int64 | 269.9 | 92.3 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 270.5 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 270.5 | 2.93× faster |
| Array method: astype | 1,024 elements | 650.6 | 222.0 | 2.93× faster |
| distance | 1,024 elements | 1,304.5 | 444.6 | 2.93× faster |
| integer operator.multiply | 3 elements, int64 | 273.3 | 93.1 | 2.94× faster |
| integer operator.bitwise or | 3 elements, int64 | 274.3 | 93.4 | 2.94× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,041.7 | 354.2 | 2.94× faster |
| operator.left shift | 3 elements | 272.8 | 92.5 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.5 | 958.5 | 2.96× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 958.5 | 2.96× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,958.0 | 1,000.0 | 2.96× faster |
| Output reuse: stack | 8 × 3, float64 | 1,516.7 | 512.5 | 2.96× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,858.8 | 6,701.4 | 2.96× faster |
| dot | 1,024 elements | 505.5 | 170.4 | 2.97× faster |
| operator.xor | 3 elements | 275.0 | 92.7 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,479.5 | 4,542.0 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,479.5 | 4,541.0 | 2.97× faster |
| integer operator.absolute | 3 elements, int64 | 240.9 | 81.1 | 2.97× faster |
| integer operator.add | 3 elements, int64 | 272.6 | 91.7 | 2.97× faster |
| fliplr | 3 elements | 230.0 | 77.1 | 2.98× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.9 | 250.0 | 2.98× faster |
| Array method: max | 3 elements | 366.9 | 122.7 | 2.99× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 245.2 | 81.9 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 333.5 | 3.00× faster |
| Arguments: full like shape | 512 × 3, float64 | 975.0 | 325.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place left shift | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| fliplr | 1,024 elements | 231.7 | 77.1 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,167.0 | 4,375.0 | 3.01× faster |
| array | 1,024 elements | 20,030.4 | 6,653.8 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| Array protocol: iter | 1,024 int64 elements | 20,113.5 | 6,663.4 | 3.02× faster |
| take | 1,024 elements | 2,894.2 | 957.5 | 3.02× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,584.0 | 3,166.0 | 3.03× faster |
| random.rand | 3 elements | 350.4 | 115.6 | 3.03× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,504.1 | 495.8 | 3.03× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,810.4 | 595.8 | 3.04× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.0 | 1,042.0 | 3.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,045.9 | 3,962.5 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,250.0 | 4,354.5 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,735.5 | 1,554.2 | 3.05× faster |
| reshape | 3 elements | 421.9 | 138.3 | 3.05× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,062.5 | 3.06× faster |
| less | 1,024 elements | 667.3 | 218.0 | 3.06× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,673.0 | 545.8 | 3.07× faster |
| Arguments: ones like shape | 512 × 3, float64 | 958.3 | 312.5 | 3.07× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| Arguments: index range | 8 × 3, float64 | 1,308.3 | 425.0 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,020.5 | 3,250.0 | 3.08× faster |
| diag | 3 elements | 662.9 | 215.0 | 3.08× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 952.1 | 308.4 | 3.09× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,677.1 | 541.7 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 833.0 | 3.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,167.0 | 3.11× faster |
| Array method: min | 3 elements | 374.5 | 120.2 | 3.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 1,042.0 | 3.12× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 687.5 | 3.13× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.5 | 625.0 | 3.13× faster |
| sort | 3 elements, non-monotonic | 519.2 | 165.6 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 916.0 | 292.0 | 3.14× faster |
| variable-count repeat | 8 elements, int64, reversed | 916.5 | 292.0 | 3.14× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,210.4 | 704.2 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 292.0 | 3.14× faster |
| broadcast arrays | 1,024 elements | 774.2 | 246.5 | 3.14× faster |
| determinant | 32 × 32 | 4,921.5 | 1,563.6 | 3.15× faster |
| Arguments: reshape copy | 8 × 3, float64 | 695.8 | 220.8 | 3.15× faster |
| linalg.det | 32 × 32 | 4,929.9 | 1,563.6 | 3.15× faster |
| broadcast arrays | 3 elements | 777.1 | 246.3 | 3.16× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.5 | 1,208.0 | 3.16× faster |
| 3D vector negation | pre-existing rows | 245.4 | 77.7 | 3.16× faster |
| not equal | 1,024 elements | 667.8 | 211.4 | 3.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| frombuffer.offset | 3 elements | 317.9 | 100.6 | 3.16× faster |
| greater | 1,024 elements | 665.9 | 210.6 | 3.16× faster |
| less equal | 1,024 elements | 666.3 | 210.6 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| greater equal | 1,024 elements | 667.9 | 210.8 | 3.17× faster |
| equal | 1,024 elements | 668.2 | 210.6 | 3.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,260.4 | 1,970.9 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.0 | 459.0 | 3.18× faster |
| Arguments: unique equal nan | 512 elements | 7,537.5 | 2,370.8 | 3.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,854.5 | 583.0 | 3.18× faster |
| inner | 1,024 elements | 613.3 | 192.7 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,458.0 | 458.0 | 3.18× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 959.0 | 3.19× faster |
| flatnonzero | 3 elements | 591.0 | 185.0 | 3.19× faster |
| 2D vector negation | pre-existing rows | 246.1 | 77.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 833.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.5 | 208.0 | 3.20× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,122.9 | 350.0 | 3.21× faster |
| eye | 32 × 32 | 996.5 | 310.6 | 3.21× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,167.0 | 3.21× faster |
| frombuffer.offset | 1,024 elements | 324.8 | 101.0 | 3.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,416.0 | 750.0 | 3.22× faster |
| array equiv | 3 elements | 983.5 | 305.0 | 3.22× faster |
| Output reuse: clip | 8 × 3, float64 | 1,197.9 | 370.8 | 3.23× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,172.9 | 670.9 | 3.24× faster |
| positive | 1,024 elements | 632.7 | 194.8 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,004.2 | 308.3 | 3.26× faster |
| squared length | 1,024 elements | 522.0 | 160.1 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,271.0 | 1,000.0 | 3.27× faster |
| cumprod | 1,024 elements | 4,476.0 | 1,365.7 | 3.28× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,654.2 | 808.3 | 3.28× faster |
| hstack | 1,024 elements | 1,148.3 | 348.9 | 3.29× faster |
| moveaxis | 16 × 64 | 1,568.8 | 475.2 | 3.30× faster |
| Array method: prod | 3 elements | 471.5 | 142.7 | 3.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,166.7 | 1,562.5 | 3.31× faster |
| moveaxis | 1 × 3 | 1,573.3 | 473.8 | 3.32× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,041.0 | 3.32× faster |
| Array protocol: repr | 1,024 int64 elements | 14,169.4 | 4,260.8 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,145.9 | 341.7 | 3.35× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 459.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 583.0 | 3.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,042.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 459.0 | 3.36× faster |
| nonzero | 1,024 elements | 2,404.4 | 715.2 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 520.5 | 3.36× faster |
| rollaxis | 1 × 3 | 387.5 | 115.0 | 3.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.5 | 1,125.0 | 3.39× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 1,020.5 | 3.39× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,733.3 | 1,395.8 | 3.39× faster |
| array equal | 3 elements | 800.4 | 235.8 | 3.39× faster |
| Array protocol: iter | 3 int64 elements | 429.1 | 126.0 | 3.41× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,216.7 | 1,531.3 | 3.41× faster |
| full | 1,024 elements | 633.5 | 185.2 | 3.42× faster |
| rollaxis | 16 × 64 | 391.5 | 114.4 | 3.42× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,197.9 | 350.0 | 3.42× faster |
| array equiv | 1,024 elements | 1,418.5 | 414.0 | 3.43× faster |
| ix  | 1,024 elements | 1,300.3 | 379.0 | 3.43× faster |
| int64 | scalar 3 | 188.3 | 54.8 | 3.44× faster |
| int64 | scalar 1,024 | 189.2 | 55.0 | 3.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,792.0 | 520.5 | 3.44× faster |
| intp | scalar 1,024 | 189.8 | 55.0 | 3.45× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,231.3 | 645.8 | 3.46× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 1,000.0 | 3.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,000.0 | 3.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,000.0 | 3.46× faster |
| all | 1,024 elements | 1,476.5 | 426.4 | 3.46× faster |
| eye | 2 × 2 | 688.8 | 198.8 | 3.46× faster |
| trace | 32 × 32 | 703.5 | 202.9 | 3.47× faster |
| Arguments: index tuple | 512 × 3, float64 | 954.1 | 275.0 | 3.47× faster |
| intp | scalar 3 | 189.8 | 54.6 | 3.48× faster |
| logical or | 1,024 elements | 1,055.9 | 303.7 | 3.48× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,625.0 | 1,042.0 | 3.48× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 1,000.0 | 3.48× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 1,000.0 | 3.48× faster |
| operator.matmul | 1,024 elements | 672.9 | 193.3 | 3.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,250.0 | 1,792.0 | 3.49× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 167.0 | 3.49× faster |
| flatnonzero | 1,024 elements | 2,677.3 | 766.7 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,187.5 | 1,770.5 | 3.49× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,834.0 | 1,667.0 | 3.50× faster |
| Output reuse: not equal | 512 × 3, float64 | 962.5 | 275.0 | 3.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,895.5 | 541.0 | 3.50× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.8 | 283.3 | 3.52× faster |
| diff | 3 elements | 1,129.2 | 321.2 | 3.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.0 | 1,250.0 | 3.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,917.0 | 542.0 | 3.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,917.0 | 542.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,062.5 | 583.0 | 3.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,916.5 | 541.5 | 3.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 459.0 | 3.54× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,916.0 | 541.0 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,208.5 | 1,750.0 | 3.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,625.0 | 458.0 | 3.55× faster |
| Arguments: index tuple | 8 × 3, float64 | 954.1 | 268.8 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 562.5 | 3.56× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,416.5 | 959.0 | 3.56× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,417.0 | 959.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,541.0 | 3.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.5 | 959.0 | 3.58× faster |
| array equal | 1,024 elements | 1,286.7 | 358.8 | 3.59× faster |
| ix  | 3 elements | 1,299.5 | 362.3 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,833.5 | 1,625.0 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,834.0 | 1,625.0 | 3.59× faster |
| full like | 1,024 elements | 733.1 | 204.0 | 3.59× faster |
| divmod | 3 elements | 610.3 | 169.4 | 3.60× faster |
| where | 1,024 elements | 1,048.1 | 290.9 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 1,417.0 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,125.0 | 1,417.0 | 3.62× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,910.4 | 6,610.4 | 3.62× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,727.1 | 1,306.3 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 541.0 | 3.62× faster |
| meshgrid | two 32-element vectors | 6,454.8 | 1,778.1 | 3.63× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,160.4 | 1,970.8 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,208.0 | 1,708.0 | 3.63× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,952.1 | 6,577.0 | 3.64× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,189.5 | 1,970.9 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,166.5 | 1,687.5 | 3.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,533.3 | 418.7 | 3.66× faster |
| Output reuse: less | 512 × 3, float64 | 962.5 | 262.5 | 3.67× faster |
| Output reuse: greater | 512 × 3, float64 | 962.5 | 262.5 | 3.67× faster |
| Arguments: astype dtype | 512 × 3, float64 | 887.5 | 241.6 | 3.67× faster |
| Output reuse: argmax | 8 × 3, float64 | 629.1 | 170.9 | 3.68× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.7 | 262.5 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,664.6 | 1,804.2 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| Output reuse: argmin | 8 × 3, float64 | 633.3 | 170.9 | 3.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,700.0 | 458.4 | 3.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,854.5 | 500.0 | 3.71× faster |
| trace | 1 × 3 | 696.5 | 187.7 | 3.71× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,166.0 | 583.5 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,416.0 | 1,458.0 | 3.71× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,167.0 | 583.0 | 3.72× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,860.4 | 500.0 | 3.72× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 258.4 | 3.72× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,479.1 | 6,556.3 | 3.73× faster |
| Array method: any | 3 elements | 757.1 | 202.7 | 3.74× faster |
| Output reuse: equal | 512 × 3, float64 | 966.7 | 258.4 | 3.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,770.5 | 1,542.0 | 3.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,545.8 | 6,543.8 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 520.5 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,812.5 | 1,542.0 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,813.0 | 1,542.0 | 3.77× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 750.0 | 3.78× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,100.0 | 1,879.1 | 3.78× faster |
| identity | 32 × 32 | 1,232.1 | 325.4 | 3.79× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,791.5 | 1,000.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| take | 3 elements | 589.8 | 155.0 | 3.81× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 416.0 | 3.81× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,875.0 | 1,542.0 | 3.81× faster |
| ones | 1,024 elements | 695.1 | 182.4 | 3.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,122.9 | 6,583.3 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 458.0 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,895.5 | 1,541.5 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,916.0 | 500.0 | 3.83× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,445.9 | 1,420.9 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,917.0 | 500.0 | 3.83× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,456.3 | 1,420.8 | 3.84× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,291.6 | 6,583.3 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,458.5 | 1,417.0 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,584.0 | 1,708.5 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,459.0 | 1,416.5 | 3.85× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,362.5 | 6,568.8 | 3.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,937.5 | 500.0 | 3.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,625.0 | 1,709.0 | 3.88× faster |
| Output reuse: prod | 512 × 3, float64 | 3,845.8 | 991.7 | 3.88× faster |
| stack | 3 elements | 1,237.5 | 318.9 | 3.88× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,116.7 | 287.5 | 3.88× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.5 | 959.0 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,225.0 | 827.0 | 3.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,558.4 | 6,552.1 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 416.0 | 3.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 959.0 | 3.91× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,245.9 | 829.2 | 3.91× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 507.3 | 129.3 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,646.0 | 1,687.5 | 3.94× faster |
| expand dims | 3 elements | 920.4 | 233.7 | 3.94× faster |
| isneginf | 1,024 elements | 1,194.2 | 301.5 | 3.96× faster |
| expand dims | 1,024 elements | 921.7 | 232.3 | 3.97× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,792.0 | 1,458.0 | 3.97× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,625.0 | 1,667.0 | 3.97× faster |
| Arguments: searchsorted right | 8 elements | 645.9 | 162.5 | 3.97× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,979.5 | 1,000.0 | 3.98× faster |
| around | 1,024 elements | 817.5 | 205.2 | 3.98× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,595.9 | 400.0 | 3.99× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,827.1 | 708.4 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.5 | 4.01× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 453.4 | 113.1 | 4.01× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 520.5 | 129.8 | 4.01× faster |
| Arguments: full like shape | 8 × 3, float64 | 818.8 | 204.1 | 4.01× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,270.5 | 1,562.5 | 4.01× faster |
| ravel multi index | 3 elements | 602.9 | 150.2 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,020.5 | 1,000.0 | 4.02× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 789.5 | 195.9 | 4.03× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 1,000.0 | 4.04× faster |
| round | 1,024 elements | 774.4 | 191.2 | 4.05× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 526.5 | 129.7 | 4.06× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,354.5 | 333.0 | 4.07× faster |
| 2D vector addition | indexed row, tuple as left operand | 527.7 | 129.7 | 4.07× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,292.0 | 1,541.0 | 4.08× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.9 | 187.5 | 4.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,354.0 | 1,541.5 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,354.5 | 1,541.0 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 687.5 | 166.0 | 4.14× faster |
| integer true divide | 3 elements, int64 | 524.8 | 126.7 | 4.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,691.7 | 408.3 | 4.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,875.0 | 1,417.0 | 4.15× faster |
| broadcast shapes | 1,024 elements | 773.7 | 186.5 | 4.15× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,683.3 | 404.2 | 4.16× faster |
| broadcast shapes | 3 elements | 776.7 | 186.5 | 4.16× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 533.1 | 127.7 | 4.17× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 520.6 | 124.7 | 4.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,187.0 | 1,000.0 | 4.19× faster |
| integer divide | 3 elements, int64 | 529.9 | 126.5 | 4.19× faster |
| Arguments: take clip | 512 × 3, float64 | 4,470.8 | 1,066.7 | 4.19× faster |
| Arguments: ones like shape | 8 × 3, float64 | 804.2 | 191.7 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 625.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,375.0 | 1,041.0 | 4.20× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,291.0 | 1,020.5 | 4.20× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 525.9 | 125.0 | 4.21× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,208.0 | 1,000.0 | 4.21× faster |
| 2D vector addition | indexed row, tuple as right operand | 527.1 | 125.0 | 4.22× faster |
| argmax | 1,024 elements | 1,297.3 | 307.1 | 4.22× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,937.5 | 458.0 | 4.23× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 515.0 | 121.5 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,435.5 | 337.5 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| Array method: sum | 3 elements | 379.8 | 89.2 | 4.26× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 544.9 | 127.8 | 4.26× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 312.5 | 4.27× faster |
| cumsum | 1,024 elements | 4,471.2 | 1,046.7 | 4.27× faster |
| Output reuse: take | 512 × 3, float64 | 3,898.0 | 912.5 | 4.27× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,139.5 | 266.7 | 4.27× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,066.7 | 483.4 | 4.28× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,141.7 | 266.7 | 4.28× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,123.0 | 495.9 | 4.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,250.0 | 1,458.0 | 4.29× faster |
| in-place floor divide | 1,024 elements | 1,791.0 | 417.0 | 4.29× faster |
| identity | 2 × 2 | 914.2 | 212.5 | 4.30× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 549.8 | 127.7 | 4.31× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,479.5 | 1,270.5 | 4.31× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 544.8 | 126.2 | 4.32× faster |
| 3D vector addition | indexed row, tuple as left operand | 551.7 | 127.4 | 4.33× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 595.8 | 137.5 | 4.33× faster |
| ptp | 1,024 elements | 1,498.7 | 345.0 | 4.34× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,437.5 | 1,020.5 | 4.35× faster |
| interp.unordered | 3 elements | 510.4 | 117.1 | 4.36× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 550.7 | 126.3 | 4.36× faster |
| 3D vector addition | indexed row, tuple as right operand | 550.9 | 126.2 | 4.37× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,166.7 | 954.1 | 4.37× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 729.5 | 167.0 | 4.37× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 539.3 | 123.3 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,562.5 | 1,041.0 | 4.38× faster |
| array split | 1,024 elements | 3,520.8 | 803.3 | 4.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 312.5 | 4.40× faster |
| interp | 3 elements | 509.8 | 115.6 | 4.41× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,058.3 | 466.6 | 4.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,417.0 | 1,000.0 | 4.42× faster |
| Array method: mean | 1,024 elements | 1,410.8 | 319.4 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.0 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,583.5 | 583.0 | 4.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,542.0 | 1,250.0 | 4.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,083.0 | 917.0 | 4.45× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,604.5 | 584.0 | 4.46× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| split | 1,024 elements | 3,877.3 | 857.5 | 4.52× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,129.2 | 470.8 | 4.52× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,116.7 | 687.5 | 4.53× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| integer operator.true divide | 3 elements, int64 | 537.1 | 118.0 | 4.55× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,709.0 | 375.0 | 4.56× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,991.7 | 1,093.8 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,520.5 | 333.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.5 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.5 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,334.0 | 291.5 | 4.58× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.5 | 291.0 | 4.58× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,375.0 | 300.0 | 4.58× faster |
| broadcast to | 1,024 elements | 1,392.3 | 302.1 | 4.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 750.0 | 4.61× faster |
| broadcast to | 3 elements | 1,392.1 | 301.9 | 4.61× faster |
| indices | 32 × 32 | 2,045.4 | 443.3 | 4.61× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| array split | 3 elements | 3,057.3 | 660.2 | 4.63× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 937.5 | 4.67× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,556.3 | 545.8 | 4.68× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,562.5 | 333.5 | 4.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,542.0 | 542.0 | 4.69× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| full | 3 elements | 472.3 | 100.6 | 4.69× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,250.0 | 479.1 | 4.70× faster |
| where | 3 elements | 521.1 | 110.9 | 4.70× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,566.7 | 333.3 | 4.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 416.0 | 4.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 416.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 441.9 | 93.8 | 4.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 583.0 | 4.72× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 291.5 | 4.72× faster |
| ones like | 1,024 elements | 868.8 | 184.0 | 4.72× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,562.5 | 541.5 | 4.73× faster |
| matmul | 3 elements | 512.3 | 108.1 | 4.74× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,858.3 | 1,445.9 | 4.74× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,583.5 | 333.0 | 4.76× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 604.5 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 917.0 | 4.77× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,127.0 | 445.8 | 4.77× faster |
| split | 3 elements | 3,417.3 | 715.4 | 4.78× faster |
| full like | 3 elements | 576.2 | 120.6 | 4.78× faster |
| meshgrid | two 3-element vectors | 5,937.1 | 1,241.3 | 4.78× faster |
| in-place bitwise and | 3 elements | 500.0 | 104.5 | 4.78× faster |
| in-place left shift | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,722.9 | 6,795.8 | 4.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,208.5 | 458.0 | 4.82× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,485.4 | 1,133.4 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 541.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| zeros like | 1,024 elements | 802.8 | 165.4 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,834.0 | 583.5 | 4.86× faster |
| 2D vector subtraction | existing row, tuple as left operand | 452.4 | 93.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,625.0 | 334.0 | 4.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 333.5 | 4.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,437.5 | 500.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,625.0 | 333.0 | 4.88× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 455.6 | 93.1 | 4.89× faster |
| zeros like: dtype=int | 512 elements | 816.7 | 166.7 | 4.90× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,125.0 | 6,758.4 | 4.90× faster |
| zeros like: dtype=float | 512 elements | 816.6 | 166.6 | 4.90× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,708.0 | 959.0 | 4.91× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 452.9 | 92.1 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.5 | 541.5 | 4.92× faster |
| 2D vector addition | existing row, tuple as left operand | 456.5 | 92.7 | 4.92× faster |
| vecdot | 3 elements | 467.1 | 94.8 | 4.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,541.0 | 312.5 | 4.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.5 | 312.5 | 4.93× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 466.9 | 94.6 | 4.94× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,167.0 | 437.5 | 4.95× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,895.5 | 584.0 | 4.96× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,893.8 | 583.4 | 4.96× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,893.7 | 583.3 | 4.96× faster |
| 2D vector subtraction | existing row, tuple as right operand | 448.8 | 90.4 | 4.96× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 443.8 | 89.1 | 4.98× faster |
| sum | 1,024 elements | 1,045.1 | 209.5 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 480.5 | 96.2 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,708.0 | 542.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 583.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| repeat | 3 elements | 566.3 | 112.7 | 5.02× faster |
| 2D vector addition | existing row, tuple as right operand | 455.4 | 90.0 | 5.06× faster |
| 3D vector subtraction | existing row, tuple as left operand | 478.2 | 94.4 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,479.5 | 292.0 | 5.07× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,750.0 | 5,866.6 | 5.07× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,854.2 | 562.5 | 5.07× faster |
| std | 1,024 elements | 5,530.6 | 1,089.2 | 5.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 541.0 | 5.08× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,654.2 | 325.0 | 5.09× faster |
| 3D vector addition | existing row, tuple as left operand | 479.9 | 94.2 | 5.09× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,262.5 | 441.6 | 5.12× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,500.0 | 292.0 | 5.14× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.8 | 179.2 | 5.14× faster |
| 3D vector subtraction | existing row, tuple as right operand | 474.4 | 92.1 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,762.5 | 341.7 | 5.16× faster |
| degrees | 1,024 elements | 1,271.8 | 246.3 | 5.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,875.0 | 750.0 | 5.17× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 469.3 | 90.8 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.0 | 417.0 | 5.19× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,625.0 | 312.5 | 5.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| integer operator.matmul | 3 elements, int64 | 495.8 | 95.0 | 5.22× faster |
| rad2deg | 1,024 elements | 1,272.1 | 243.7 | 5.22× faster |
| Output reuse: logical and | 8 × 3, float64 | 935.4 | 179.1 | 5.22× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,339.5 | 5,808.3 | 5.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 478.5 | 91.6 | 5.22× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,021.0 | 1,917.0 | 5.23× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 270.5 | 5.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,167.0 | 604.5 | 5.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 334.0 | 5.24× faster |
| 3D vector addition | existing row, tuple as right operand | 479.3 | 91.3 | 5.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,312.5 | 250.0 | 5.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,312.5 | 250.0 | 5.25× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,083.5 | 1,916.0 | 5.26× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,416.5 | 458.0 | 5.28× faster |
| clip | 1,024 elements | 1,884.8 | 357.2 | 5.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,417.0 | 458.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,417.0 | 458.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D vector cross product | pre-existing rows | 302.4 | 57.1 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 291.0 | 5.30× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,852.0 | 537.5 | 5.31× faster |
| amax | 1,024 elements | 931.6 | 174.9 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,333.0 | 250.0 | 5.33× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,504.2 | 281.3 | 5.35× faster |
| amin | 1,024 elements | 929.2 | 173.7 | 5.35× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,562.5 | 292.0 | 5.35× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| Array method: all | 3 elements | 643.6 | 120.2 | 5.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,458.5 | 459.0 | 5.36× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 270.5 | 5.39× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,612.5 | 1,037.5 | 5.41× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,354.5 | 250.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.0 | 292.0 | 5.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,584.0 | 292.0 | 5.42× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,516.7 | 279.2 | 5.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,583.0 | 291.0 | 5.44× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.5 | 291.0 | 5.44× faster |
| interp.unordered | 1,024 elements | 51,809.2 | 9,494.0 | 5.46× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,958.0 | 542.0 | 5.46× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,504.2 | 275.0 | 5.47× faster |
| zeros like: dtype=bool | 8 elements | 708.3 | 129.2 | 5.48× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,604.5 | 292.0 | 5.49× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,375.0 | 250.0 | 5.50× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,412.5 | 437.5 | 5.51× faster |
| zeros like: dtype=float | 8 elements | 712.5 | 129.1 | 5.52× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,229.0 | 584.0 | 5.53× faster |
| zeros like: dtype=int | 8 elements | 714.6 | 129.2 | 5.53× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 270.5 | 5.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,062.5 | 729.5 | 5.57× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.6 | 316.7 | 5.58× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,625.0 | 291.0 | 5.58× faster |
| linspace: dtype=float64 | 512 samples | 3,041.7 | 543.7 | 5.59× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.5 | 520.5 | 5.60× faster |
| ravel multi index | 1,024 elements | 3,646.5 | 650.0 | 5.61× faster |
| Output reuse: sum | 8 × 3, float64 | 1,168.8 | 208.3 | 5.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,041.0 | 541.0 | 5.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,541.5 | 625.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| fabs | 1,024 elements | 1,313.3 | 231.0 | 5.69× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,083.0 | 542.0 | 5.69× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,375.0 | 417.0 | 5.70× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 270.5 | 5.70× faster |
| radians | 1,024 elements | 1,273.2 | 222.7 | 5.72× faster |
| zeros like: dtype=bool | 512 elements | 764.5 | 133.4 | 5.73× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 458.0 | 5.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 458.0 | 5.73× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,129.1 | 545.8 | 5.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,229.5 | 562.5 | 5.74× faster |
| Array method: any | 1,024 elements | 1,164.0 | 202.7 | 5.74× faster |
| Output reuse: logical or | 8 × 3, float64 | 933.4 | 162.5 | 5.74× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,429.1 | 770.8 | 5.75× faster |
| deg2rad | 1,024 elements | 1,272.7 | 220.7 | 5.77× faster |
| Output reuse: amin | 512 × 3, float64 | 6,666.7 | 1,150.0 | 5.80× faster |
| argwhere | 1,024 elements | 3,748.7 | 645.4 | 5.81× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 500.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 250.0 | 5.84× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,438.0 | 417.0 | 5.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,687.5 | 458.0 | 5.87× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,179.1 | 370.8 | 5.88× faster |
| tile | 1,024 elements | 1,899.6 | 322.5 | 5.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,208.0 | 542.0 | 5.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,458.0 | 583.5 | 5.93× faster |
| argmin | 3 elements | 612.3 | 102.7 | 5.96× faster |
| searchsorted | 3 elements | 575.4 | 96.5 | 5.96× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,214.5 | 370.9 | 5.97× faster |
| argmax | 3 elements | 614.4 | 102.9 | 5.97× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,729.0 | 959.0 | 5.97× faster |
| unique: return index | 512 elements | 13,591.7 | 2,268.7 | 5.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 417.0 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,500.0 | 250.0 | 6.00× faster |
| operator.matmul | 3 elements | 511.3 | 85.2 | 6.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,558.4 | 425.0 | 6.02× faster |
| in-place right shift | 3 elements | 500.0 | 83.0 | 6.02× faster |
| Array method: mean | 3 elements | 1,202.9 | 199.2 | 6.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,542.0 | 917.0 | 6.04× faster |
| hstack | 3 elements | 825.1 | 136.4 | 6.05× faster |
| Output reuse: isneginf | 8 × 3, float64 | 808.4 | 133.3 | 6.06× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,583.0 | 917.0 | 6.09× faster |
| inner | 3 elements | 469.2 | 76.9 | 6.10× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.0 | 375.0 | 6.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 375.0 | 6.11× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,433.3 | 395.9 | 6.15× faster |
| allclose | 1,024 elements | 10,769.0 | 1,750.0 | 6.15× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 229.5 | 6.17× faster |
| around | 3 elements | 621.0 | 100.2 | 6.20× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 956.3 | 154.2 | 6.20× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,091.7 | 175.0 | 6.24× faster |
| Output reuse: prod | 8 × 3, float64 | 1,150.0 | 183.3 | 6.27× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.6 | 281.3 | 6.28× faster |
| linspace: dtype=int64 | 512 samples | 3,833.4 | 608.4 | 6.30× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,896.0 | 458.0 | 6.32× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,583.0 | 250.0 | 6.33× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,675.0 | 262.5 | 6.38× faster |
| argsort | 3 elements, non-monotonic | 755.0 | 117.5 | 6.43× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,916.5 | 917.0 | 6.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 417.0 | 6.49× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,709.0 | 416.0 | 6.51× faster |
| mean | 1,024 elements | 1,585.2 | 242.7 | 6.53× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 458.0 | 6.55× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,729.5 | 416.5 | 6.55× faster |
| Output reuse: amax | 8 × 3, float64 | 1,258.3 | 191.7 | 6.56× faster |
| dot | 3 elements | 362.7 | 55.2 | 6.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.5 | 6.59× faster |
| 3D vector dot product | pre-existing rows | 363.9 | 55.1 | 6.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 416.0 | 6.61× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,520.5 | 229.5 | 6.63× faster |
| ones | 3 elements | 539.0 | 81.1 | 6.65× faster |
| 2D vector dot product | pre-existing rows | 363.1 | 54.5 | 6.66× faster |
| unique: return index | 8 elements | 2,639.6 | 395.8 | 6.67× faster |
| diagflat | 32 elements | 2,530.0 | 375.4 | 6.74× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,958.0 | 437.5 | 6.76× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| Output reuse: all | 8 × 3, float64 | 1,162.5 | 170.8 | 6.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 458.5 | 6.82× faster |
| round | 3 elements | 588.3 | 86.2 | 6.82× faster |
| Output reuse: all | 512 × 3, float64 | 4,508.3 | 658.3 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,000.0 | 292.0 | 6.85× faster |
| Output reuse: any | 8 × 3, float64 | 1,170.8 | 170.8 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 291.0 | 6.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,021.0 | 292.0 | 6.92× faster |
| Arguments: unique options | 512 elements | 20,193.7 | 2,916.7 | 6.92× faster |
| Output reuse: amin | 8 × 3, float64 | 1,250.0 | 179.2 | 6.98× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 416.5 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| ones like | 3 elements | 694.6 | 99.0 | 7.02× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 209.0 | 7.08× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,458.3 | 345.9 | 7.11× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,479.5 | 208.0 | 7.11× faster |
| linspace: dtype=int64 | 8 samples | 2,995.8 | 420.9 | 7.12× faster |
| 3D vector squared length | pre-existing rows | 383.4 | 53.6 | 7.15× faster |
| squared length | 3 elements | 383.6 | 53.6 | 7.16× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,447.9 | 341.6 | 7.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,291.0 | 459.0 | 7.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,292.0 | 458.0 | 7.19× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 417.0 | 7.19× faster |
| outer | 3 elements | 1,075.8 | 149.4 | 7.20× faster |
| isclose | 1,024 elements | 9,815.2 | 1,362.5 | 7.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,737.5 | 1,762.5 | 7.23× faster |
| 2D vector squared length | pre-existing rows | 383.3 | 53.0 | 7.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,167.0 | 437.5 | 7.24× faster |
| linspace: dtype=bool | 512 samples | 3,420.9 | 468.8 | 7.30× faster |
| argmin | 1,024 elements | 1,296.5 | 177.3 | 7.31× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,521.0 | 208.0 | 7.31× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,491.6 | 1,693.7 | 7.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,510.4 | 1,691.6 | 7.40× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,833.5 | 1,584.0 | 7.47× faster |
| isposinf | 1,024 elements | 1,455.2 | 192.9 | 7.54× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,583.0 | 209.0 | 7.57× faster |
| linspace: dtype=float64 | 8 samples | 2,595.9 | 341.7 | 7.60× faster |
| cumsum | 3 elements | 856.3 | 112.7 | 7.60× faster |
| Arguments: interp period | 8 elements | 5,445.9 | 712.5 | 7.64× faster |
| ptp | 3 elements | 1,306.9 | 170.0 | 7.69× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,897.9 | 2,708.3 | 7.72× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,516.6 | 195.9 | 7.74× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 375.0 | 7.78× faster |
| Array protocol: contains | 1,024 int64 elements | 1,164.8 | 149.1 | 7.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 416.0 | 7.81× faster |
| random.uniform | 3 elements | 1,071.0 | 136.9 | 7.82× faster |
| vector norm: ord=1, axis=0 | 8 elements | 947.9 | 120.9 | 7.84× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,045.8 | 133.3 | 7.85× faster |
| nansum | 1,024 elements, finite/NaN | 4,113.8 | 523.5 | 7.86× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,042.0 | 375.0 | 8.11× faster |
| zeros like | 3 elements | 635.4 | 78.2 | 8.13× faster |
| 3D vector squared distance | pre-existing rows | 631.6 | 76.9 | 8.21× faster |
| squared distance | 3 elements | 629.5 | 76.5 | 8.23× faster |
| isneginf | 3 elements | 809.2 | 97.9 | 8.27× faster |
| outer | 1,024 elements | 8,739.2 | 1,054.6 | 8.29× faster |
| diagflat | 3 elements | 2,220.6 | 266.7 | 8.33× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,637.5 | 195.8 | 8.36× faster |
| linspace: endpoint=False | 512 samples | 2,633.3 | 314.5 | 8.37× faster |
| Output reuse: any | 512 × 3, float64 | 4,187.5 | 500.0 | 8.38× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,012.5 | 120.8 | 8.38× faster |
| cross | 1,024 × 3 | 15,011.2 | 1,789.7 | 8.39× faster |
| indices | 2 × 2 | 1,486.5 | 177.1 | 8.39× faster |
| 2D vector squared distance | pre-existing rows | 624.9 | 74.4 | 8.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,750.0 | 208.0 | 8.41× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,158.4 | 137.5 | 8.42× faster |
| prod | 3 elements | 866.2 | 102.7 | 8.43× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,125.0 | 133.3 | 8.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,167.0 | 375.0 | 8.45× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,654.2 | 195.8 | 8.45× faster |
| linspace: retstep=True | 512 samples | 2,854.2 | 337.5 | 8.46× faster |
| linspace: dtype=bool | 8 samples | 2,768.7 | 325.0 | 8.52× faster |
| cumprod | 3 elements | 806.3 | 94.4 | 8.54× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,813.0 | 1,375.0 | 8.59× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,254.2 | 145.8 | 8.60× faster |
| any | 3 elements | 1,111.5 | 126.7 | 8.77× faster |
| linspace: retstep=True | 8 samples | 2,414.5 | 270.8 | 8.92× faster |
| linspace: endpoint=False | 8 samples | 2,222.9 | 245.8 | 9.04× faster |
| 3D vector distance | pre-existing rows | 949.7 | 102.5 | 9.27× faster |
| interp.periodic | 3 elements | 5,323.8 | 574.0 | 9.27× faster |
| distance | 3 elements | 955.8 | 102.6 | 9.32× faster |
| sum | 3 elements | 849.1 | 89.9 | 9.44× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,183.4 | 125.0 | 9.47× faster |
| amax | 3 elements | 823.6 | 86.4 | 9.53× faster |
| 2D vector distance | pre-existing rows | 952.6 | 99.5 | 9.57× faster |
| linspace | 1,024 elements | 2,998.9 | 312.8 | 9.59× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,175.0 | 225.0 | 9.67× faster |
| amin | 3 elements | 823.7 | 85.2 | 9.67× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,166.7 | 220.9 | 9.81× faster |
| clip | 3 elements | 1,159.0 | 117.5 | 9.86× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,208.0 | 625.0 | 9.93× faster |
| Output reuse: mean | 8 × 3, float64 | 2,072.9 | 208.3 | 9.95× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,658.3 | 166.6 | 9.95× faster |
| roll | 1,024 elements | 3,557.7 | 349.6 | 10.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,208.0 | 604.5 | 10.27× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,833.4 | 175.0 | 10.48× faster |
| isposinf | 3 elements | 1,022.3 | 97.3 | 10.51× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,583.5 | 625.0 | 10.53× faster |
| Arguments: index memoryview | 512 × 3, float64 | 10,535.4 | 1,000.0 | 10.54× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,604.5 | 625.0 | 10.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,167.0 | 583.0 | 10.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,187.5 | 583.0 | 10.61× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,477.1 | 693.8 | 10.78× faster |
| random.randint | 3 elements | 2,166.5 | 201.0 | 10.78× faster |
| linalg.norm | 3 elements | 673.2 | 62.0 | 10.86× faster |
| 3D vector length (norm) | pre-existing rows | 678.3 | 62.0 | 10.94× faster |
| 2D vector length (norm) | pre-existing rows | 674.8 | 61.0 | 11.06× faster |
| mean | 3 elements | 1,391.7 | 124.2 | 11.21× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,583.5 | 583.5 | 11.28× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,625.0 | 584.0 | 11.34× faster |
| nansum | 3 elements, finite/NaN | 2,097.7 | 181.5 | 11.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,417.0 | 209.0 | 11.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,417.0 | 208.5 | 11.59× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,091.6 | 1,262.5 | 11.95× faster |
| any | 1,024 elements | 1,531.7 | 125.8 | 12.18× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,483.4 | 120.9 | 12.27× faster |
| all | 3 elements | 1,076.2 | 85.0 | 12.66× faster |
| unique: return counts | 8 elements | 4,433.3 | 350.0 | 12.67× faster |
| Output reuse: var | 8 × 3, float64 | 5,091.7 | 400.0 | 12.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,875.0 | 458.0 | 12.83× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,591.6 | 200.0 | 12.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,958.5 | 458.0 | 13.01× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,958.5 | 458.0 | 13.01× faster |
| Output reuse: std | 8 × 3, float64 | 5,345.8 | 408.3 | 13.09× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,645.8 | 575.0 | 13.30× faster |
| roll | 3 elements | 3,282.3 | 246.2 | 13.33× faster |
| determinant | 3 × 3 | 1,481.4 | 111.1 | 13.33× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,348.0 | 175.0 | 13.42× faster |
| argwhere | 3 elements | 1,254.6 | 93.5 | 13.42× faster |
| linalg.det | 3 × 3 | 1,494.3 | 111.0 | 13.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,167.0 | 458.0 | 13.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,958.0 | 437.5 | 13.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,250.0 | 458.0 | 13.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,292.0 | 458.0 | 13.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,312.5 | 458.0 | 13.78× faster |
| Arguments: unique equal nan | 8 elements | 4,341.7 | 312.5 | 13.89× faster |
| tile | 3 elements | 1,621.3 | 116.5 | 13.92× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,862.5 | 133.3 | 13.97× faster |
| linspace | 3 elements | 2,284.5 | 162.8 | 14.03× faster |
| normalize | 3 elements | 1,079.9 | 76.7 | 14.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,312.5 | 375.0 | 14.17× faster |
| 3D vector normalization | pre-existing rows | 1,108.6 | 77.9 | 14.23× faster |
| 2D vector normalization | pre-existing rows | 1,106.0 | 76.6 | 14.44× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,204.2 | 1,870.9 | 14.54× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,241.6 | 358.3 | 14.63× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,683.3 | 1,875.0 | 14.76× faster |
| Arguments: unique options | 8 elements | 7,583.3 | 512.5 | 14.80× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,760.4 | 1,850.0 | 15.01× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,089.6 | 1,850.0 | 15.18× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,083.0 | 333.0 | 15.26× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,084.0 | 333.0 | 15.27× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,933.3 | 450.0 | 15.41× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,785.4 | 816.7 | 15.65× faster |
| Arguments: var correction | 8 × 3, float64 | 5,158.3 | 325.0 | 15.87× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,793.7 | 1,612.5 | 16.00× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,881.3 | 1,614.6 | 16.03× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,375.0 | 334.0 | 16.09× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,137.5 | 312.5 | 16.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 333.0 | 16.52× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,539.6 | 333.4 | 16.62× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,541.5 | 333.5 | 16.62× faster |
| nanmax | 3 elements, finite/NaN | 1,519.6 | 91.0 | 16.70× faster |
| nanmin | 3 elements, finite/NaN | 1,520.6 | 91.0 | 16.71× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,815.4 | 1,662.3 | 16.73× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,520.8 | 1,583.4 | 16.75× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,666.0 | 333.0 | 17.02× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,870.8 | 1,579.2 | 17.02× faster |
| Arguments: std correction | 8 × 3, float64 | 5,460.4 | 316.6 | 17.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 333.0 | 17.27× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,427.0 | 312.5 | 17.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,791.5 | 333.0 | 17.39× faster |
| Array protocol: contains | 3 int64 elements | 967.2 | 50.5 | 19.15× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,525.0 | 704.2 | 19.21× faster |
| unique | 3 elements | 3,875.0 | 185.4 | 20.90× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,764.5 | 604.2 | 26.09× faster |
| std | 3 elements | 4,792.1 | 176.0 | 27.23× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,896.0 | 1,322.5 | 28.65× faster |
| unique: axis=0, return index | 8 × 2 | 13,016.7 | 441.7 | 29.47× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,004.1 | 610.4 | 29.50× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,741.7 | 5,408.3 | 31.76× faster |
| unique: axis=0, return counts | 512 × 2 | 126,245.9 | 3,916.6 | 32.23× faster |
| unique: axis=0, return counts | 8 × 2 | 14,760.4 | 445.8 | 33.11× faster |
| isclose | 3 elements | 7,461.7 | 214.8 | 34.74× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 142,266.6 | 4,008.3 | 35.49× faster |
| unique: axis=0, return index | 512 × 2 | 134,818.7 | 3,398.0 | 39.68× faster |
| allclose | 3 elements | 8,351.5 | 122.3 | 68.29× faster |
| 3D vector cross product | pre-existing rows | 9,656.2 | 83.1 | 116.20× faster |
| cross | 3 elements | 9,637.2 | 82.9 | 116.25× faster |
| Array protocol: repr | 3 int64 elements | 10,186.5 | 81.5 | 124.99× faster |
| coplanar | 4 points | 11,730.8 | 49.4 | 237.47× faster |
| coplanar | 1,024 points | 696,574.8 | 1,082.1 | 643.72× faster |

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

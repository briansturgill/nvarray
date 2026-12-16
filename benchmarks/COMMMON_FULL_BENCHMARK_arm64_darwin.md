# nvarray common-path full benchmark (arm64, darwin)

**2026-12-15 18:55 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1960/1997**
Median nvarray vs NumPy: **2.71× faster** · Average nvarray vs NumPy: **4.25× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| random.randint **NumPy wins** | 1,024 elements | 8,485.6 | 14,698.5 | 1.73× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,791.7 | 5,869.4 | 1.55× slower |
| divide **NumPy wins** | 1,024 elements | 484.9 | 643.8 | 1.33× slower |
| true divide **NumPy wins** | 1,024 elements | 485.4 | 643.8 | 1.33× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,708.0 | 11,375.0 | 1.31× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,708.0 | 11,375.0 | 1.31× slower |
| Array method: max **NumPy wins** | 1,024 elements | 466.1 | 580.6 | 1.25× slower |
| Array method: min **NumPy wins** | 1,024 elements | 467.2 | 579.7 | 1.24× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 793.8 | 975.0 | 1.23× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,084.0 | 11,083.0 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,145.5 | 10,833.5 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 11,209.0 | 1.18× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,158.1 | 5,911.0 | 1.15× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,875.0 | 11,000.0 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,104.5 | 11,208.0 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,917.0 | 9,625.0 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 9,667.0 | 1.08× slower |
| fmin.different **NumPy wins** | 1,024 elements | 482.1 | 514.8 | 1.07× slower |
| fmin **NumPy wins** | 1,024 elements | 506.9 | 540.0 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,958.0 | 9,500.0 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,958.5 | 9,500.0 | 1.06× slower |
| fmax **NumPy wins** | 1,024 elements | 506.7 | 536.9 | 1.06× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,127.1 | 8,475.0 | 1.04× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.0 | 2,250.0 | 1.04× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 2,250.0 | 1.04× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 2,291.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.8 | 61.3 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 59.6 | 61.0 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.5 | 2,250.0 | 1.02× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,583.0 | 10,771.0 | 1.02× slower |
| power **NumPy wins** | 1,024 elements | 7,676.7 | 7,757.8 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,678.8 | 7,758.1 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 60.2 | 60.6 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 60.4 | 60.6 | 1.00× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,208.0 | 13,250.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 38.0 | 38.1 | 1.00× slower |
| Array method: tobytes | 1,024 elements | 208.1 | 208.1 | same speed |
| Array protocol: len | 3 int64 elements | 38.1 | 38.0 | 1.00× faster |
| maximum | 1,024 elements | 498.6 | 496.5 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,039.6 | 9,962.5 | 1.01× faster |
| minimum | 1,024 elements | 500.5 | 496.2 | 1.01× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,750.0 | 6,687.5 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 13,208.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.5 | 21,833.5 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,854.5 | 11,708.0 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,672.9 | 10,527.1 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 9,958.0 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 11,870.8 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.4 | 6,529.1 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,334.0 | 21,875.0 | 1.02× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,223.0 | 6,093.8 | 1.02× faster |
| arctan2 | 1,024 elements | 6,850.3 | 6,703.1 | 1.02× faster |
| logical not | 1,024 elements | 629.3 | 613.9 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 13,125.0 | 1.03× faster |
| arcsinh | 1,024 elements | 7,264.2 | 7,076.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,458.0 | 12,104.5 | 1.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,477.0 | 5,320.8 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.5 | 13,187.5 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,709.0 | 12,333.0 | 1.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 9,458.5 | 1.03× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 9,458.0 | 1.03× faster |
| arcsin | 1,024 elements | 4,510.8 | 4,375.4 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,083.0 | 11,708.5 | 1.03× faster |
| Array protocol: reversed | 3 int64 elements | 204.9 | 197.9 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,334.0 | 9,958.5 | 1.04× faster |
| log1p | 1,024 elements | 4,584.6 | 4,401.0 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,375.0 | 9,958.5 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,625.0 | 9,208.0 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 8,958.0 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,916.5 | 9,458.0 | 1.05× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,835.4 | 5,560.4 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,667.0 | 9,208.5 | 1.05× faster |
| arccos | 1,024 elements | 4,170.4 | 3,968.1 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 7,792.0 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,458.5 | 8,000.0 | 1.06× faster |
| tan | 1,024 elements | 3,560.7 | 3,366.6 | 1.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,166.5 | 2,042.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,667.0 | 7,208.0 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,417.0 | 8,833.0 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,166.0 | 8,583.0 | 1.07× faster |
| sinh | 1,024 elements | 3,497.5 | 3,269.4 | 1.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,195.8 | 4,841.7 | 1.07× faster |
| arctan | 1,024 elements | 3,983.1 | 3,701.2 | 1.08× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,745.9 | 4,395.8 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 3,966.7 | 3,672.9 | 1.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 2,083.0 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 4,706.3 | 4,354.2 | 1.08× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,283.4 | 3,037.5 | 1.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,702.0 | 4,327.1 | 1.09× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 4,158.3 | 1.09× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,462.5 | 3,175.0 | 1.09× faster |
| Array method: tolist | 3 elements | 110.3 | 101.1 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.5 | 6,792.0 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,667.0 | 8,812.5 | 1.10× faster |
| log10 | 1,024 elements | 3,574.8 | 3,254.4 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 833.0 | 1.10× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 8,500.0 | 1.10× faster |
| log2 | 1,024 elements | 3,302.7 | 2,984.8 | 1.11× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,808.3 | 7,054.2 | 1.11× faster |
| divmod | 1,024 elements | 5,281.0 | 4,768.0 | 1.11× faster |
| Array method: tolist | 1,024 elements | 11,982.5 | 10,813.3 | 1.11× faster |
| log | 1,024 elements | 3,247.7 | 2,928.1 | 1.11× faster |
| Output reuse: cos | 512 × 3, float64 | 3,766.6 | 3,395.9 | 1.11× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,375.0 | 9,333.0 | 1.11× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,375.0 | 9,312.5 | 1.11× faster |
| exp | 1,024 elements | 2,751.5 | 2,462.1 | 1.12× faster |
| expm1 | 1,024 elements | 3,233.1 | 2,892.7 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,767.5 | 47,104.8 | 1.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,604.5 | 9,459.0 | 1.12× faster |
| sin out | 512 elements | 1,768.8 | 1,562.5 | 1.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 1,875.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 67,587.9 | 59,610.6 | 1.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 2,083.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 59,147.1 | 51,765.8 | 1.14× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,202.1 | 1,050.0 | 1.14× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.0 | 6,562.5 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,245.7 | 1,083.6 | 1.15× faster |
| sin | 1,024 elements | 2,770.8 | 2,407.5 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 541.5 | 1.15× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.9 | 708.4 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.0 | 2,084.0 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,962.3 | 38,634.4 | 1.16× faster |
| cos | 1,024 elements | 2,848.9 | 2,447.9 | 1.16× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 825.0 | 708.3 | 1.16× faster |
| hypot | 1,024 elements | 2,273.9 | 1,949.8 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.3 | 650.0 | 1.17× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,516.7 | 1,300.0 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,437.5 | 2,083.0 | 1.17× faster |
| logical xor | 1,024 elements | 972.3 | 830.4 | 1.17× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 350.0 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Array method: transpose | 1,024 elements | 155.0 | 131.2 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.4 | 7,329.1 | 1.18× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,270.5 | 1,916.0 | 1.19× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,383.3 | 2,854.1 | 1.19× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,306.2 | 5,312.5 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 2,104.5 | 1.19× faster |
| floor divide | 1,024 elements | 5,137.2 | 4,323.7 | 1.19× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 645.5 | 542.0 | 1.19× faster |
| argmin | 1,024 elements | 1,296.3 | 1,086.7 | 1.19× faster |
| argmax | 1,024 elements | 1,302.5 | 1,091.2 | 1.19× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.8 | 3,158.4 | 1.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,291.0 | 1,916.0 | 1.20× faster |
| Array method: transpose | 3 elements | 153.3 | 128.1 | 1.20× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 416.0 | 1.20× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,792.0 | 6,458.0 | 1.21× faster |
| random.seed | seed value | 1,510.4 | 1,247.3 | 1.21× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,745.9 | 7,210.4 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 3,708.0 | 1.21× faster |
| Output reuse: stack | 512 × 3, float64 | 6,141.6 | 5,031.3 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,779.1 | 5,550.0 | 1.22× faster |
| Arguments: asarray copy | 512 × 3, float64 | 112.5 | 91.7 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 1,791.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,752.1 | 1,418.8 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,583.0 | 3,708.0 | 1.24× faster |
| Array method: ravel | 3 elements | 97.2 | 77.8 | 1.25× faster |
| Array method: ravel | 1,024 elements | 97.2 | 77.8 | 1.25× faster |
| vecdot | 1,024 elements | 616.0 | 492.3 | 1.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,729.5 | 1,375.0 | 1.26× faster |
| right shift | 1,024 elements | 493.9 | 390.7 | 1.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.0 | 3,625.0 | 1.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 2,270.5 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,270.5 | 1,792.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,542.0 | 3,583.0 | 1.27× faster |
| fromiter | 1,024 elements | 11,809.0 | 9,310.8 | 1.27× faster |
| Output reuse: arcsin | 8 × 3, float64 | 341.7 | 268.7 | 1.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 458.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 2,250.0 | 1.28× faster |
| Arguments: fromiter count | 512 Python integers | 6,110.4 | 4,777.1 | 1.28× faster |
| Output reuse: log1p | 8 × 3, float64 | 341.7 | 266.7 | 1.28× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,375.0 | 1,068.8 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.4 | 104.0 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 178.5 | 138.1 | 1.29× faster |
| remainder | 1,024 elements | 5,214.4 | 4,033.1 | 1.29× faster |
| logical and | 1,024 elements | 1,056.7 | 816.2 | 1.29× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 1,833.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,729.5 | 1,333.0 | 1.30× faster |
| mod | 1,024 elements | 5,233.6 | 4,032.5 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.5 | 417.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,979.5 | 2,291.5 | 1.30× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 625.0 | 479.5 | 1.30× faster |
| Output reuse: degrees | 8 × 3, float64 | 266.7 | 204.2 | 1.31× faster |
| operator.right shift | 1,024 elements | 505.9 | 385.2 | 1.31× faster |
| Output reuse: sinh | 8 × 3, float64 | 323.0 | 245.8 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.5 | 2,250.0 | 1.31× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 1,792.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,791.0 | 1.33× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 191.6 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| zeros | 1,024 elements | 237.1 | 177.6 | 1.34× faster |
| Output reuse: arctan | 8 × 3, float64 | 329.2 | 245.8 | 1.34× faster |
| concatenate | 3 elements | 393.8 | 294.0 | 1.34× faster |
| Array method: reshape | 1,024 elements | 144.8 | 108.1 | 1.34× faster |
| squeeze | 1 × 3 | 195.6 | 146.0 | 1.34× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,770.5 | 1.34× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 325.0 | 1.35× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.3 | 191.7 | 1.35× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,480.3 | 1,089.5 | 1.36× faster |
| sqrt out | 512 elements | 425.0 | 312.5 | 1.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.0 | 1,770.5 | 1.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,827.1 | 11,589.6 | 1.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,860.4 | 11,591.7 | 1.37× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,083.0 | 791.0 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 459.0 | 333.0 | 1.38× faster |
| Output reuse: log10 | 8 × 3, float64 | 323.0 | 233.3 | 1.38× faster |
| concatenate | 1,024 elements | 695.6 | 501.9 | 1.39× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 520.5 | 375.0 | 1.39× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 225.0 | 1.39× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.6 | 245.9 | 1.39× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.5 | 2,125.0 | 1.39× faster |
| ptp | 1,024 elements | 1,514.8 | 1,087.5 | 1.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,127.1 | 11,570.9 | 1.39× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 825.0 | 591.7 | 1.39× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.5 | 1,729.5 | 1.40× faster |
| float64 | scalar 3 | 87.1 | 62.3 | 1.40× faster |
| Output reuse: log2 | 8 × 3, float64 | 314.6 | 225.0 | 1.40× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 312.5 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,167.0 | 833.0 | 1.40× faster |
| float64 | scalar 1,024 | 86.9 | 61.9 | 1.40× faster |
| Output reuse: exp | 8 × 3, float64 | 304.1 | 216.6 | 1.40× faster |
| Output reuse: log | 8 × 3, float64 | 316.6 | 225.0 | 1.41× faster |
| integer minimum | 1,024 elements, int64 | 503.6 | 357.4 | 1.41× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,125.0 | 1.41× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 833.3 | 587.5 | 1.42× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,020.5 | 2,125.0 | 1.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,750.0 | 3,333.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.5 | 2,042.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,917.0 | 2,042.0 | 1.43× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 2,125.0 | 1.43× faster |
| integer maximum | 1,024 elements, int64 | 511.9 | 357.7 | 1.43× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 216.6 | 1.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 3,292.0 | 1.44× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 1,667.0 | 1.45× faster |
| bincount | 1,024 elements | 1,551.7 | 1,069.8 | 1.45× faster |
| nvarray | 1,024 elements | 235.1 | 161.0 | 1.46× faster |
| Output reuse: round | 512 × 3, float64 | 810.5 | 554.1 | 1.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,666.0 | 3,187.5 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,070.5 | 1,411.8 | 1.47× faster |
| Output reuse: tan | 8 × 3, float64 | 320.8 | 218.7 | 1.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,708.0 | 3,208.0 | 1.47× faster |
| Output reuse: right shift | 512 × 3, int64 | 689.6 | 466.7 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 833.3 | 562.5 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,599.2 | 1,078.5 | 1.48× faster |
| sqrt | 1,024 elements | 595.5 | 401.6 | 1.48× faster |
| Output reuse: signbit | 512 × 3, float64 | 370.8 | 250.0 | 1.48× faster |
| flip | 1,024 elements | 267.5 | 179.2 | 1.49× faster |
| Output reuse: sign | 512 × 3, float64 | 1,033.4 | 691.6 | 1.49× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 167.0 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,607.7 | 1,073.5 | 1.50× faster |
| atleast 1d | 1,024 elements | 162.1 | 108.1 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,187.5 | 1,458.0 | 1.50× faster |
| atleast 1d | 3 elements | 162.9 | 108.3 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,735.4 | 2,470.8 | 1.51× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,709.0 | 1,791.5 | 1.51× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 1,458.0 | 1.51× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.5 | 1,458.0 | 1.51× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,209.0 | 1,458.0 | 1.52× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 216.7 | 1.52× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.1 | 216.6 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,042.0 | 2,000.0 | 1.52× faster |
| flip | 3 elements | 268.8 | 176.7 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,729.5 | 1,791.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,083.5 | 2,020.5 | 1.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,291.0 | 1,500.0 | 1.53× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 204.2 | 1.53× faster |
| frombuffer.writable | 3 elements | 144.6 | 94.4 | 1.53× faster |
| Array method: reshape | 3 elements | 144.6 | 94.3 | 1.53× faster |
| frombuffer.writable | 1,024 elements | 145.4 | 94.8 | 1.53× faster |
| integer divmod | 1,024 elements, int64 | 2,221.0 | 1,445.5 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.0 | 2,250.0 | 1.54× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 833.5 | 542.0 | 1.54× faster |
| operator.divmod | 1,024 elements | 2,245.2 | 1,458.7 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,416.0 | 7,416.0 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,354.5 | 7,375.0 | 1.54× faster |
| repeat | 1,024 elements | 1,269.8 | 821.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 1,750.0 | 1.55× faster |
| sin out | 8 elements | 264.5 | 170.9 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,750.0 | 7,583.5 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,750.0 | 7,583.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.0 | 1,792.0 | 1.56× faster |
| Output reuse: negative | 512 × 3, float64 | 441.6 | 283.4 | 1.56× faster |
| Output reuse: abs | 512 × 3, float64 | 441.7 | 283.4 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,437.5 | 7,334.0 | 1.56× faster |
| Output reuse: radians | 8 × 3, float64 | 266.7 | 170.9 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,417.0 | 7,312.5 | 1.56× faster |
| Output reuse: fmax | 512 × 3, float64 | 823.0 | 527.1 | 1.56× faster |
| prod | 1,024 elements | 2,160.4 | 1,383.5 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,083.5 | 1,333.5 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.0 | 1,333.0 | 1.56× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 525.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,792.0 | 7,541.5 | 1.56× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 279.2 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 292.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,771.0 | 7,500.0 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,708.5 | 5,542.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,542.0 | 2,250.0 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,062.0 | 5,750.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,291.5 | 2,083.5 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,020.5 | 5,708.0 | 1.58× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.6 | 279.2 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 1,833.0 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,792.0 | 5,520.5 | 1.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,291.0 | 2,062.5 | 1.60× faster |
| iterable | 1,024 elements | 95.6 | 59.8 | 1.60× faster |
| nvarray | 3 elements | 121.7 | 76.1 | 1.60× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 270.9 | 1.60× faster |
| Output reuse: invert | 512 × 3, int64 | 433.4 | 270.9 | 1.60× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,250.0 | 1.60× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 158.3 | 1.61× faster |
| empty | 1,024 elements | 142.9 | 88.8 | 1.61× faster |
| Arguments: fromiter count | 8 Python integers | 450.0 | 279.2 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 1,834.0 | 1.61× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| isfinite | 1,024 elements | 377.5 | 232.9 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 500.0 | 1.62× faster |
| zeros | 3 elements | 121.9 | 74.8 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.0 | 1,812.5 | 1.63× faster |
| var | 1,024 elements | 5,207.5 | 3,189.4 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,145.5 | 6,208.5 | 1.63× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.8 | 241.7 | 1.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,209.0 | 1,958.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.0 | 1,854.5 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,458.0 | 6,375.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,583.0 | 2,791.0 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,542.0 | 6,417.0 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 1,927.9 | 1,171.2 | 1.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,229.5 | 1,958.0 | 1.65× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 920.9 | 558.3 | 1.65× faster |
| iterable | 3 elements | 97.7 | 59.2 | 1.65× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 416.5 | 1.65× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 479.5 | 1.65× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 479.5 | 1.65× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 479.5 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,208.0 | 6,166.5 | 1.66× faster |
| Output reuse: power | 8 × 3, float64 | 587.5 | 354.2 | 1.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 2,708.5 | 1.66× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,100.0 | 1,262.5 | 1.66× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 500.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 834.0 | 500.0 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 683.3 | 408.3 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,791.0 | 1.68× faster |
| sqrt out | 8 elements | 237.5 | 141.6 | 1.68× faster |
| pow | 3 elements | 272.5 | 162.1 | 1.68× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 520.5 | 1.68× faster |
| var | 3 elements | 4,436.7 | 2,638.1 | 1.68× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,158.3 | 1,283.3 | 1.68× faster |
| power | 3 elements | 272.5 | 161.9 | 1.68× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 395.5 | 1.69× faster |
| empty | 3 elements | 118.1 | 70.0 | 1.69× faster |
| array | 3 elements | 222.4 | 131.7 | 1.69× faster |
| Output reuse: sign | 8 × 3, float64 | 260.4 | 154.2 | 1.69× faster |
| square | 3 elements | 237.3 | 140.4 | 1.69× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 147.9 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,750.0 | 1.69× faster |
| Array method: flatten | 1,024 elements | 340.2 | 201.1 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,583.5 | 2,709.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,584.0 | 2,708.5 | 1.69× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| isnan | 1,024 elements | 389.6 | 229.4 | 1.70× faster |
| amin | 1,024 elements | 926.5 | 545.4 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.5 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 416.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 416.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 1,542.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 1,750.0 | 1.70× faster |
| amax | 1,024 elements | 932.8 | 546.1 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 854.5 | 500.0 | 1.71× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 662.5 | 387.5 | 1.71× faster |
| ndim | 3 elements | 120.6 | 70.4 | 1.71× faster |
| ndim | 1,024 elements | 120.4 | 70.2 | 1.72× faster |
| Array method: copy | 1,024 elements | 338.1 | 196.8 | 1.72× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 458.5 | 1.73× faster |
| add | 1,024 elements | 456.4 | 264.2 | 1.73× faster |
| subtract | 1,024 elements | 455.4 | 263.6 | 1.73× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 662.5 | 383.3 | 1.73× faster |
| multiply | 1,024 elements | 458.6 | 265.0 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,667.0 | 1,541.0 | 1.73× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 729.1 | 420.8 | 1.73× faster |
| diagonal | 32 × 32 | 398.7 | 229.8 | 1.73× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 479.5 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,584.0 | 1.74× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 675.0 | 387.5 | 1.74× faster |
| frombuffer | 1,024 elements | 162.3 | 93.1 | 1.74× faster |
| Output reuse: isnan | 512 × 3, float64 | 414.6 | 237.5 | 1.75× faster |
| isinf | 1,024 elements | 389.2 | 222.9 | 1.75× faster |
| diagonal | 1 × 3 | 400.6 | 229.4 | 1.75× faster |
| frombuffer | 3 elements | 162.3 | 92.9 | 1.75× faster |
| trunc | 3 elements | 239.2 | 136.9 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 167.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| integer remainder | 1,024 elements, int64 | 1,825.9 | 1,043.2 | 1.75× faster |
| integer mod | 1,024 elements, int64 | 1,827.0 | 1,042.2 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 292.0 | 166.5 | 1.75× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 237.5 | 1.75× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 329.2 | 187.5 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 166.0 | 1.76× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 520.5 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,500.0 | 1,417.0 | 1.76× faster |
| square | 1,024 elements | 409.2 | 231.5 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,020.5 | 1,708.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,646.0 | 2,625.0 | 1.77× faster |
| Output reuse: positive | 8 × 3, float64 | 258.3 | 145.8 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,025.0 | 5,654.2 | 1.77× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 375.0 | 1.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,479.0 | 5,333.0 | 1.78× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,846.0 | 1,038.1 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,083.0 | 1,733.0 | 1.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,500.0 | 5,333.0 | 1.78× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,875.0 | 1,612.5 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,633.3 | 17,154.2 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,833.0 | 5,500.0 | 1.79× faster |
| interp | 1,024 elements | 4,961.5 | 2,771.0 | 1.79× faster |
| Output reuse: negative | 8 × 3, float64 | 254.2 | 141.7 | 1.79× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,897.9 | 1,612.5 | 1.80× faster |
| fromiter | 3 elements | 354.4 | 197.1 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.9 | 539.6 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 1,458.0 | 1.80× faster |
| where(condition): 2d | 8 × 2 | 435.4 | 241.7 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,833.0 | 5,458.0 | 1.80× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 304.1 | 168.7 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 416.0 | 1.80× faster |
| around.decimals | 1,024 elements | 1,979.6 | 1,097.9 | 1.80× faster |
| round.decimals | 1,024 elements | 1,983.3 | 1,099.2 | 1.80× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,256.2 | 695.9 | 1.81× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.7 | 300.0 | 1.81× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,458.5 | 3,020.5 | 1.81× faster |
| linalg.norm | 1,024 elements | 817.8 | 451.8 | 1.81× faster |
| Output reuse: minimum | 512 × 3, float64 | 973.0 | 537.5 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,104.5 | 1,709.0 | 1.82× faster |
| array split | 1,024 elements | 3,534.4 | 1,945.6 | 1.82× faster |
| Array method: flatten | 3 elements | 174.3 | 95.9 | 1.82× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 141.7 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 1,458.0 | 1.83× faster |
| Output reuse: signbit | 8 × 3, float64 | 247.9 | 135.5 | 1.83× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,312.5 | 17,114.5 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 1,708.0 | 1.83× faster |
| Output reuse: ceil | 8 × 3, float64 | 252.0 | 137.5 | 1.83× faster |
| Array method: copy | 3 elements | 170.1 | 92.8 | 1.83× faster |
| Output reuse: floor divide | 8 × 3, float64 | 527.0 | 287.5 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 375.0 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,250.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| trunc | 1,024 elements | 416.7 | 226.9 | 1.84× faster |
| Arguments: take clip | 8 × 3, float64 | 729.2 | 395.8 | 1.84× faster |
| Output reuse: rint | 8 × 3, float64 | 245.9 | 133.4 | 1.84× faster |
| Arguments: bincount weights | 8 elements | 345.9 | 187.5 | 1.84× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 137.5 | 1.85× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,533.3 | 829.2 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,167.0 | 1,708.5 | 1.85× faster |
| arange | 1,024 elements | 430.5 | 232.2 | 1.85× faster |
| Output reuse: left shift | 512 × 3, int64 | 664.6 | 354.2 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 354.5 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 354.5 | 1.88× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 354.5 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| remainder | 3 elements | 268.7 | 141.8 | 1.89× faster |
| Output reuse: clip | 512 × 3, float64 | 2,227.1 | 1,175.0 | 1.90× faster |
| mod | 3 elements | 269.1 | 141.9 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 417.0 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.0 | 417.0 | 1.90× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 131.2 | 1.91× faster |
| Output reuse: isnan | 8 × 3, float64 | 254.2 | 133.4 | 1.91× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 135.5 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 459.0 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 459.0 | 1.91× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,959.0 | 3,125.0 | 1.91× faster |
| where(condition): 1d | 8 elements | 262.5 | 137.5 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,833.0 | 1.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,645.4 | 860.2 | 1.91× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.8 | 245.8 | 1.92× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.9 | 245.8 | 1.92× faster |
| nanmin | 1,024 elements, finite/NaN | 1,638.5 | 854.8 | 1.92× faster |
| dot | 1,024 elements | 506.9 | 264.2 | 1.92× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 312.5 | 1.92× faster |
| rint | 1,024 elements | 400.0 | 208.3 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,812.5 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 1,812.5 | 1.93× faster |
| Output reuse: remainder | 8 × 3, float64 | 531.2 | 275.0 | 1.93× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 475.0 | 245.8 | 1.93× faster |
| left shift | 1,024 elements | 463.4 | 239.6 | 1.93× faster |
| squared distance | 1,024 elements | 977.5 | 505.4 | 1.93× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| atleast 2d | 3 elements | 312.7 | 161.3 | 1.94× faster |
| atleast 2d | 1,024 elements | 311.9 | 160.8 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,417.0 | 1.94× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 2,834.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 1,459.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 1,458.0 | 1.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,292.0 | 6,833.5 | 1.95× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 375.0 | 1.95× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 154.2 | 1.95× faster |
| split | 1,024 elements | 3,906.7 | 2,002.5 | 1.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,625.0 | 6,979.5 | 1.95× faster |
| Output reuse: take | 8 × 3, float64 | 1,025.0 | 525.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,792.0 | 1.95× faster |
| normalize | 1,024 elements | 1,457.5 | 745.6 | 1.95× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,292.0 | 6,791.5 | 1.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,583.5 | 6,938.0 | 1.96× faster |
| Output reuse: add | 512 × 3, float64 | 604.2 | 308.3 | 1.96× faster |
| empty like | 3 elements | 182.5 | 93.1 | 1.96× faster |
| integer operator.matmul | 1,024 elements, int64 | 844.7 | 430.9 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,041.5 | 1,041.0 | 1.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,685.5 | 17,158.3 | 1.96× faster |
| bitwise or | 1,024 elements | 451.6 | 229.8 | 1.97× faster |
| bitwise and | 1,024 elements | 452.0 | 230.0 | 1.97× faster |
| size | 1,024 elements | 145.0 | 73.7 | 1.97× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.0 | 1,417.0 | 1.97× faster |
| size | 3 elements | 145.4 | 73.7 | 1.97× faster |
| bitwise xor | 1,024 elements | 453.5 | 229.8 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 1,667.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.0 | 1,750.0 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.5 | 1,792.0 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,770.5 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,083.5 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,083.5 | 1.98× faster |
| integer add | 1,024 elements, int64 | 451.5 | 228.0 | 1.98× faster |
| squared length | 1,024 elements | 520.6 | 262.8 | 1.98× faster |
| integer subtract | 1,024 elements, int64 | 450.4 | 227.3 | 1.98× faster |
| fmin | 3 elements | 268.5 | 135.4 | 1.98× faster |
| fabs | 3 elements | 236.7 | 119.2 | 1.99× faster |
| Output reuse: multiply | 512 × 3, float64 | 604.2 | 304.2 | 1.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,979.5 | 1,500.0 | 1.99× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,033.3 | 17,116.7 | 1.99× faster |
| array split | 3 elements | 3,031.7 | 1,524.2 | 1.99× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 334.0 | 1.99× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 334.0 | 1.99× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 334.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 334.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 354.5 | 2.00× faster |
| bincount | 3 elements | 237.3 | 118.8 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,833.0 | 1,917.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,916.0 | 1,958.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 395.5 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.5 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 854.5 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 1,000.0 | 2.00× faster |
| bitwise invert | 1,024 elements | 398.1 | 199.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 333.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.0 | 333.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.5 | 145.5 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| Arguments: bincount weights | 512 elements | 1,637.5 | 816.7 | 2.01× faster |
| interp.periodic | 1,024 elements | 22,172.9 | 11,024.8 | 2.01× faster |
| ceil | 1,024 elements | 409.8 | 203.6 | 2.01× faster |
| signbit | 1,024 elements | 356.5 | 176.9 | 2.02× faster |
| copysign | 3 elements | 259.2 | 128.3 | 2.02× faster |
| integer less equal | 1,024 elements, int64 | 431.2 | 213.3 | 2.02× faster |
| Arguments: take wrap | 8 × 3, float64 | 750.0 | 370.8 | 2.02× faster |
| integer greater | 1,024 elements, int64 | 432.8 | 213.9 | 2.02× faster |
| integer less | 1,024 elements, int64 | 430.9 | 212.9 | 2.02× faster |
| integer equal | 1,024 elements, int64 | 430.7 | 212.8 | 2.02× faster |
| where(condition): 2d | 512 × 2 | 4,454.1 | 2,200.0 | 2.02× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.8 | 158.3 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.5 | 1,459.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 1,458.0 | 2.03× faster |
| copy | 1,024 elements | 445.4 | 219.2 | 2.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,167.0 | 2.04× faster |
| operator.left shift | 1,024 elements | 476.1 | 233.6 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,209.0 | 1,083.5 | 2.04× faster |
| integer greater equal | 1,024 elements, int64 | 434.2 | 212.9 | 2.04× faster |
| arcsinh | 3 elements | 252.9 | 124.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,209.0 | 1,083.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 1,000.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,220.9 | 1,087.5 | 2.04× faster |
| Output reuse: fabs | 8 × 3, float64 | 272.9 | 133.4 | 2.05× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,396.0 | 6,541.5 | 2.05× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 350.0 | 170.8 | 2.05× faster |
| fmax | 3 elements | 268.1 | 130.8 | 2.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,083.5 | 6,375.0 | 2.05× faster |
| integer operator.subtract | 1,024 elements, int64 | 460.4 | 224.3 | 2.05× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,354.0 | 6,500.0 | 2.05× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 375.0 | 2.05× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 375.0 | 2.05× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 770.5 | 375.0 | 2.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,104.0 | 6,375.0 | 2.06× faster |
| invert | 1,024 elements | 404.6 | 196.8 | 2.06× faster |
| bitwise not | 1,024 elements | 400.1 | 194.6 | 2.06× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 575.0 | 279.2 | 2.06× faster |
| integer multiply | 1,024 elements, int64 | 727.1 | 352.1 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 1,875.0 | 2.07× faster |
| integer not equal | 1,024 elements, int64 | 441.6 | 213.5 | 2.07× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 465.7 | 225.1 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 2,793.1 | 1,349.0 | 2.07× faster |
| degrees | 3 elements | 226.1 | 109.2 | 2.07× faster |
| integer operator.add | 1,024 elements, int64 | 462.9 | 223.5 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| floor | 1,024 elements | 408.9 | 197.4 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,667.0 | 2.07× faster |
| integer positive | 1,024 elements, int64 | 404.4 | 194.9 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,417.0 | 1,645.5 | 2.08× faster |
| matmul | 1,024 elements | 658.9 | 317.1 | 2.08× faster |
| absolute | 1,024 elements | 406.3 | 195.4 | 2.08× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 469.0 | 225.5 | 2.08× faster |
| rad2deg | 3 elements | 227.2 | 109.2 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| floor divide | 3 elements | 266.2 | 127.6 | 2.09× faster |
| deg2rad | 3 elements | 226.5 | 108.4 | 2.09× faster |
| Output reuse: concatenate | 8 × 3, float64 | 583.4 | 279.2 | 2.09× faster |
| operator.xor | 1,024 elements | 469.1 | 224.4 | 2.09× faster |
| radians | 3 elements | 227.4 | 108.7 | 2.09× faster |
| integer negative | 1,024 elements, int64 | 407.6 | 194.7 | 2.09× faster |
| integer operator.less equal | 1,024 elements, int64 | 447.6 | 213.8 | 2.09× faster |
| Array method: astype | 3 elements | 210.7 | 100.6 | 2.09× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| arange | 3 elements | 261.0 | 124.3 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 833.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,020.5 | 959.0 | 2.11× faster |
| negative | 1,024 elements | 409.0 | 194.1 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| subtract | 3 elements | 256.7 | 121.6 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,666.0 | 2,208.0 | 2.11× faster |
| integer absolute | 1,024 elements, int64 | 411.1 | 194.5 | 2.11× faster |
| arcsin | 3 elements | 242.1 | 114.4 | 2.12× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 600.0 | 283.3 | 2.12× faster |
| multiply | 3 elements | 258.5 | 122.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,708.0 | 1,750.0 | 2.12× faster |
| integer abs | 1,024 elements, int64 | 413.2 | 194.7 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 709.0 | 334.0 | 2.12× faster |
| Arguments: index range | 512 × 3, float64 | 17,158.3 | 8,079.2 | 2.12× faster |
| integer operator.less | 1,024 elements, int64 | 445.5 | 209.6 | 2.13× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.5 | 333.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,625.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,459.0 | 1,625.0 | 2.13× faster |
| logical xor | 3 elements | 257.8 | 121.1 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,195.8 | 1,970.9 | 2.13× faster |
| integer operator.equal | 1,024 elements, int64 | 446.3 | 209.5 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 958.0 | 2.13× faster |
| abs | 1,024 elements | 412.2 | 193.4 | 2.13× faster |
| Output reuse: right shift | 8 × 3, int64 | 470.9 | 220.8 | 2.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 312.5 | 2.13× faster |
| integer operator.multiply | 1,024 elements, int64 | 742.9 | 347.9 | 2.14× faster |
| add | 3 elements | 259.1 | 121.3 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 979.5 | 458.0 | 2.14× faster |
| integer operator.greater equal | 1,024 elements, int64 | 447.9 | 209.4 | 2.14× faster |
| split | 3 elements | 3,391.3 | 1,582.1 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,708.5 | 5,458.0 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 959.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 2,208.0 | 2.15× faster |
| log1p | 3 elements | 243.8 | 113.3 | 2.15× faster |
| inner | 1,024 elements | 616.2 | 286.3 | 2.15× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.2 | 350.0 | 2.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,417.0 | 1,584.0 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,687.5 | 5,417.0 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,416.5 | 5,291.0 | 2.16× faster |
| integer operator.greater | 1,024 elements, int64 | 452.1 | 209.5 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 791.0 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 270.5 | 125.0 | 2.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,808.4 | 833.4 | 2.17× faster |
| rint | 3 elements | 232.7 | 107.1 | 2.17× faster |
| logical or | 3 elements | 260.9 | 119.9 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| integer operator.not equal | 1,024 elements, int64 | 458.3 | 209.9 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,583.0 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,750.0 | 5,375.0 | 2.19× faster |
| sign | 1,024 elements | 977.9 | 446.6 | 2.19× faster |
| integer operator.positive | 1,024 elements, int64 | 410.8 | 187.6 | 2.19× faster |
| squeeze | 1 × 16 × 64 | 200.4 | 91.5 | 2.19× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 729.5 | 333.0 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 458.0 | 209.0 | 2.19× faster |
| Output reuse: left shift | 8 × 3, int64 | 475.0 | 216.7 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,542.0 | 5,250.0 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,459.0 | 5,208.0 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 459.0 | 208.5 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 459.0 | 208.5 | 2.20× faster |
| integer operator.invert | 1,024 elements, int64 | 414.6 | 188.0 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,854.0 | 5,375.0 | 2.21× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 459.0 | 208.0 | 2.21× faster |
| arctan | 3 elements | 241.5 | 109.4 | 2.21× faster |
| unique | 1,024 elements | 13,569.2 | 6,142.8 | 2.21× faster |
| integer operator.absolute | 1,024 elements, int64 | 419.5 | 189.7 | 2.21× faster |
| log2 | 3 elements | 240.4 | 108.5 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,459.0 | 5,166.5 | 2.22× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 283.3 | 127.5 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 750.0 | 2.22× faster |
| fmin.different | 3 elements | 243.8 | 109.6 | 2.22× faster |
| expm1 | 3 elements | 239.4 | 107.5 | 2.23× faster |
| log | 3 elements | 240.6 | 107.9 | 2.23× faster |
| log10 | 3 elements | 241.2 | 108.1 | 2.23× faster |
| sinh | 3 elements | 240.8 | 107.5 | 2.24× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,708.0 | 1,208.0 | 2.24× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 334.0 | 2.25× faster |
| empty like | 1,024 elements | 207.9 | 92.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 562.5 | 250.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 562.5 | 250.0 | 2.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,012.5 | 450.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| Output reuse: vecdot | 8 × 3, float64 | 591.7 | 262.5 | 2.25× faster |
| Array method: all | 1,024 elements | 1,058.5 | 469.4 | 2.26× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 238.0 | 105.5 | 2.26× faster |
| integer operator.negative | 1,024 elements, int64 | 419.7 | 186.0 | 2.26× faster |
| shape | 3 elements | 135.0 | 59.8 | 2.26× faster |
| shape | 1,024 elements | 135.0 | 59.6 | 2.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 916.5 | 2.27× faster |
| exp | 3 elements | 240.0 | 105.4 | 2.28× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,093.8 | 916.7 | 2.28× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 292.0 | 2.28× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 292.0 | 2.28× faster |
| true divide | 3 elements | 251.3 | 110.0 | 2.28× faster |
| divide | 3 elements | 251.2 | 109.9 | 2.29× faster |
| Output reuse: var | 512 × 3, float64 | 12,970.8 | 5,668.8 | 2.29× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,122.9 | 8,789.6 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,292.0 | 1,000.0 | 2.29× faster |
| in-place power | 1,024 elements | 667.0 | 291.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,395.5 | 1,042.0 | 2.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 416.0 | 2.30× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 770.5 | 333.0 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 770.5 | 333.0 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 770.5 | 333.0 | 2.31× faster |
| operator.divmod | 3 elements | 611.3 | 263.8 | 2.32× faster |
| 3D vector subtraction | pre-existing rows | 269.0 | 115.9 | 2.32× faster |
| operator.matmul | 1,024 elements | 677.5 | 291.9 | 2.32× faster |
| signbit | 3 elements | 233.7 | 100.6 | 2.32× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.5 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D vector subtraction | pre-existing rows | 268.6 | 114.5 | 2.35× faster |
| integer true divide | 1,024 elements, int64 | 1,594.4 | 679.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 1,792.0 | 2.35× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,916.0 | 2.35× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,312.5 | 1,833.0 | 2.35× faster |
| integer divide | 1,024 elements, int64 | 1,602.0 | 678.8 | 2.36× faster |
| arctan2 | 3 elements | 265.1 | 112.2 | 2.36× faster |
| vstack | 1,024 elements | 1,490.0 | 630.6 | 2.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,095.8 | 5,537.5 | 2.36× faster |
| Arguments: var correction | 512 × 3, float64 | 13,122.9 | 5,543.8 | 2.37× faster |
| 3D vector addition | pre-existing rows | 273.5 | 115.5 | 2.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 334.0 | 2.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 334.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 334.0 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,145.5 | 1,750.0 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,145.5 | 1,750.0 | 2.37× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,216.6 | 5,579.2 | 2.37× faster |
| 3D vector component-wise multiplication | pre-existing rows | 273.0 | 115.0 | 2.37× faster |
| Output reuse: std | 512 × 3, float64 | 13,466.7 | 5,666.7 | 2.38× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.9 | 187.5 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 333.0 | 2.38× faster |
| integer divmod | 3 elements, int64 | 598.0 | 251.4 | 2.38× faster |
| 2D vector component-wise multiplication | pre-existing rows | 270.7 | 113.8 | 2.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,166.5 | 1,750.0 | 2.38× faster |
| copy | 3 elements | 281.7 | 118.3 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,458.0 | 2,291.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| 2D vector addition | pre-existing rows | 272.8 | 113.7 | 2.40× faster |
| Output reuse: divide | 8 × 3, float64 | 400.0 | 166.7 | 2.40× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,607.5 | 669.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 416.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 1,125.0 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.5 | 1,125.0 | 2.41× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.9 | 112.5 | 2.41× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,043.8 | 433.4 | 2.41× faster |
| maximum | 3 elements | 259.1 | 107.4 | 2.41× faster |
| Output reuse: minimum | 8 × 3, float64 | 412.5 | 170.8 | 2.42× faster |
| Output reuse: round | 8 × 3, float64 | 614.6 | 254.2 | 2.42× faster |
| isinf | 3 elements | 241.0 | 99.6 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 1,083.0 | 2.42× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,262.5 | 520.8 | 2.42× faster |
| Output reuse: add | 8 × 3, float64 | 404.2 | 166.7 | 2.42× faster |
| isfinite | 3 elements | 242.3 | 99.8 | 2.43× faster |
| Arguments: astype dtype | 8 × 3, float64 | 243.8 | 100.0 | 2.44× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,037.5 | 425.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,587.5 | 5,541.7 | 2.45× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,389.6 | 566.7 | 2.45× faster |
| isnan | 3 elements | 241.7 | 98.5 | 2.45× faster |
| Output reuse: multiply | 8 × 3, float64 | 404.2 | 164.6 | 2.46× faster |
| Arguments: std correction | 512 × 3, float64 | 13,600.0 | 5,533.4 | 2.46× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,458.5 | 1,000.0 | 2.46× faster |
| arccos | 3 elements | 232.5 | 94.4 | 2.46× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,693.7 | 5,558.3 | 2.46× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.9 | 241.7 | 2.47× faster |
| distance | 1,024 elements | 1,308.1 | 529.7 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| minimum | 3 elements | 260.5 | 105.2 | 2.48× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,042.0 | 2.48× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,375.0 | 958.0 | 2.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,209.0 | 2.48× faster |
| ceil | 3 elements | 229.9 | 92.5 | 2.49× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.1 | 162.5 | 2.49× faster |
| floor | 3 elements | 230.6 | 92.7 | 2.49× faster |
| tan | 3 elements | 233.1 | 93.6 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 416.5 | 167.0 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 334.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 417.0 | 167.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 417.0 | 167.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.5 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 729.5 | 292.0 | 2.50× faster |
| cos | 3 elements | 232.7 | 93.1 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,542.0 | 1,417.0 | 2.50× faster |
| Arguments: interp period | 512 elements | 9,431.2 | 3,773.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,437.5 | 575.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 833.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 412.5 | 164.6 | 2.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,458.5 | 1,375.0 | 2.52× faster |
| invert | 3 elements | 224.0 | 89.0 | 2.52× faster |
| integer pow | 3 elements, int64 | 256.0 | 101.7 | 2.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,417.0 | 959.0 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,041.5 | 3,584.0 | 2.52× faster |
| integer power | 3 elements, int64 | 256.6 | 101.7 | 2.52× faster |
| column stack | 1,024 elements | 1,883.1 | 745.6 | 2.53× faster |
| sign | 3 elements | 233.4 | 92.4 | 2.53× faster |
| transpose | 16 × 64 | 243.8 | 96.5 | 2.53× faster |
| unravel index | 3 elements | 467.5 | 185.0 | 2.53× faster |
| sin | 3 elements | 233.3 | 92.3 | 2.53× faster |
| count nonzero | 3 elements | 168.1 | 66.5 | 2.53× faster |
| transpose | 1 × 3 | 242.7 | 96.0 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,062.5 | 3,583.0 | 2.53× faster |
| hypot | 3 elements | 256.5 | 101.4 | 2.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 312.5 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,167.0 | 2.54× faster |
| Arguments: reshape copy | 512 × 3, float64 | 933.3 | 366.7 | 2.55× faster |
| positive | 3 elements | 229.6 | 90.1 | 2.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,708.0 | 1,062.5 | 2.55× faster |
| unique: return counts | 512 elements | 7,579.2 | 2,973.0 | 2.55× faster |
| result type | 3 elements | 134.4 | 52.7 | 2.55× faster |
| integer less | 3 elements, int64 | 256.1 | 100.4 | 2.55× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.2 | 158.4 | 2.55× faster |
| result type | 1,024 elements | 134.5 | 52.7 | 2.55× faster |
| logical and | 3 elements | 260.6 | 102.1 | 2.55× faster |
| integer greater equal | 3 elements, int64 | 256.6 | 100.5 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,750.0 | 3,417.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,750.0 | 3,416.5 | 2.56× faster |
| integer equal | 3 elements, int64 | 256.4 | 100.1 | 2.56× faster |
| integer floor divide | 3 elements, int64 | 255.3 | 99.6 | 2.56× faster |
| integer negative | 3 elements, int64 | 226.6 | 88.3 | 2.57× faster |
| integer greater | 3 elements, int64 | 258.3 | 100.6 | 2.57× faster |
| logical not | 3 elements | 232.4 | 90.5 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,208.5 | 2,417.0 | 2.57× faster |
| integer not equal | 3 elements, int64 | 257.3 | 100.1 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| bitwise invert | 3 elements | 228.3 | 88.7 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.0 | 2.58× faster |
| Output reuse: fmax | 8 × 3, float64 | 408.4 | 158.4 | 2.58× faster |
| integer positive | 3 elements, int64 | 229.3 | 88.9 | 2.58× faster |
| bitwise not | 3 elements | 228.9 | 88.7 | 2.58× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 420.9 | 2.58× faster |
| integer less equal | 3 elements, int64 | 258.2 | 99.8 | 2.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,125.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,333.0 | 2.59× faster |
| nonzero | 3 elements | 338.3 | 130.4 | 2.59× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,912.5 | 2,658.3 | 2.60× faster |
| right shift | 3 elements | 254.9 | 98.0 | 2.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 542.0 | 208.0 | 2.61× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 542.0 | 208.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,562.5 | 1,750.0 | 2.61× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.2 | 154.2 | 2.62× faster |
| bitwise or | 3 elements | 256.1 | 97.7 | 2.62× faster |
| greater | 3 elements | 262.7 | 100.2 | 2.62× faster |
| isscalar | 3 elements | 470.2 | 179.2 | 2.62× faster |
| 3D vector component-wise division | pre-existing rows | 264.6 | 100.8 | 2.62× faster |
| greater equal | 3 elements | 262.8 | 100.1 | 2.63× faster |
| bitwise xor | 3 elements | 255.5 | 97.3 | 2.63× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 139.6 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 333.0 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 333.0 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 333.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,604.5 | 1,750.0 | 2.63× faster |
| less | 3 elements | 263.2 | 99.9 | 2.63× faster |
| bitwise and | 3 elements | 257.2 | 97.6 | 2.64× faster |
| less equal | 3 elements | 261.6 | 99.2 | 2.64× faster |
| integer mod | 3 elements, int64 | 255.3 | 96.7 | 2.64× faster |
| isscalar | 1,024 elements | 471.0 | 178.1 | 2.64× faster |
| integer remainder | 3 elements, int64 | 256.1 | 96.7 | 2.65× faster |
| Output reuse: fmin | 8 × 3, float64 | 408.4 | 154.2 | 2.65× faster |
| equal | 3 elements | 263.4 | 99.3 | 2.65× faster |
| left shift | 3 elements | 258.7 | 97.5 | 2.65× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,208.0 | 1,208.0 | 2.66× faster |
| not equal | 3 elements | 263.8 | 99.2 | 2.66× faster |
| Output reuse: mean | 512 × 3, float64 | 5,243.7 | 1,970.9 | 2.66× faster |
| count nonzero | 1,024 elements | 513.5 | 192.9 | 2.66× faster |
| integer multiply | 3 elements, int64 | 258.0 | 96.9 | 2.66× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.8 | 420.8 | 2.66× faster |
| integer maximum | 3 elements, int64 | 256.8 | 96.4 | 2.66× faster |
| in-place right shift | 1,024 elements | 666.0 | 250.0 | 2.66× faster |
| unravel index | 1,024 elements | 1,885.6 | 707.7 | 2.66× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 312.5 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 250.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 312.5 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,125.0 | 2,291.5 | 2.67× faster |
| searchsorted | 1,024 elements | 8,114.6 | 3,032.9 | 2.68× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 379.2 | 141.7 | 2.68× faster |
| integer minimum | 3 elements, int64 | 256.7 | 95.6 | 2.69× faster |
| 2D vector component-wise division | pre-existing rows | 263.7 | 98.2 | 2.69× faster |
| integer add | 3 elements, int64 | 257.6 | 95.9 | 2.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,125.0 | 791.0 | 2.69× faster |
| variable-count repeat | 8 elements, float64, reversed | 895.5 | 333.0 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 562.5 | 209.0 | 2.69× faster |
| diag | 32 elements | 882.3 | 327.5 | 2.69× faster |
| integer subtract | 3 elements, int64 | 256.8 | 95.3 | 2.69× faster |
| integer operator.power | 3 elements, int64 | 264.0 | 97.9 | 2.70× faster |
| copysign | 1,024 elements | 702.9 | 260.6 | 2.70× faster |
| integer abs | 3 elements, int64 | 235.7 | 87.2 | 2.70× faster |
| integer absolute | 3 elements, int64 | 236.3 | 87.3 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,104.5 | 2,250.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,822.9 | 670.8 | 2.72× faster |
| reshape | 1,024 elements | 409.8 | 150.8 | 2.72× faster |
| Array method: sum | 1,024 elements | 571.1 | 209.5 | 2.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,708.3 | 625.0 | 2.73× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,709.0 | 625.0 | 2.73× faster |
| negative | 3 elements | 232.1 | 84.8 | 2.74× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,854.0 | 1,042.0 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,854.5 | 1,042.0 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 833.5 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 833.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 916.0 | 333.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 916.5 | 333.0 | 2.75× faster |
| Output reuse: positive | 512 × 3, float64 | 791.7 | 287.5 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 333.0 | 2.75× faster |
| integer operator.less | 3 elements, int64 | 272.4 | 98.9 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| sqrt | 3 elements | 224.9 | 81.5 | 2.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 708.0 | 2.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,720.8 | 620.9 | 2.77× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 958.4 | 345.8 | 2.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 812.5 | 292.0 | 2.78× faster |
| 3D vector absolute value | pre-existing rows | 232.8 | 83.5 | 2.79× faster |
| absolute | 3 elements | 232.3 | 83.2 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,625.0 | 4,854.5 | 2.81× faster |
| integer operator.greater equal | 3 elements, int64 | 273.1 | 97.2 | 2.81× faster |
| column stack | 3 elements | 1,089.6 | 387.7 | 2.81× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 667.0 | 2.81× faster |
| integer operator.equal | 3 elements, int64 | 271.9 | 96.7 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,708.0 | 4,875.0 | 2.81× faster |
| abs | 3 elements | 234.0 | 83.1 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 233.8 | 83.0 | 2.82× faster |
| where | 1,024 elements | 1,056.7 | 374.9 | 2.82× faster |
| operator.floordiv | 3 elements | 269.8 | 95.7 | 2.82× faster |
| integer operator.less equal | 3 elements, int64 | 273.0 | 96.8 | 2.82× faster |
| integer operator.not equal | 3 elements, int64 | 272.8 | 96.7 | 2.82× faster |
| vstack | 3 elements | 1,153.3 | 408.3 | 2.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 708.0 | 2.82× faster |
| diff | 1,024 elements | 1,315.4 | 464.8 | 2.83× faster |
| integer power | 1,024 elements, int64 | 1,814.9 | 640.0 | 2.84× faster |
| 2D vector unary plus | pre-existing rows | 238.8 | 84.2 | 2.84× faster |
| integer pow | 1,024 elements, int64 | 1,814.5 | 639.4 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 1,042.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 792.0 | 2.84× faster |
| integer operator.greater | 3 elements, int64 | 274.0 | 96.3 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,292.0 | 4,667.0 | 2.85× faster |
| Arguments: tobytes order | 512 × 3, float64 | 866.7 | 304.2 | 2.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 979.5 | 2.85× faster |
| integer operator.power | 1,024 elements, int64 | 1,824.5 | 640.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 834.0 | 292.0 | 2.86× faster |
| broadcast arrays | 1,024 elements | 743.3 | 259.8 | 2.86× faster |
| 3D vector unary plus | pre-existing rows | 241.9 | 84.5 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,375.0 | 4,667.0 | 2.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 291.0 | 2.87× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 991.7 | 345.9 | 2.87× faster |
| integer operator.remainder | 3 elements, int64 | 265.2 | 92.5 | 2.87× faster |
| broadcast arrays | 3 elements | 744.4 | 259.6 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| integer operator.positive | 3 elements, int64 | 242.1 | 84.2 | 2.88× faster |
| Array method: astype | 1,024 elements | 654.6 | 226.5 | 2.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 958.0 | 2.89× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 979.5 | 2.89× faster |
| around.decimals | 3 elements | 1,447.5 | 500.4 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.0 | 2.90× faster |
| round.decimals | 3 elements | 1,444.4 | 497.7 | 2.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 229.5 | 2.91× faster |
| operator.right shift | 3 elements | 269.5 | 92.7 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 959.0 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 959.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.0 | 2.91× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,408.3 | 483.3 | 2.91× faster |
| operator.left shift | 3 elements | 273.0 | 93.2 | 2.93× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,638.3 | 6,701.6 | 2.93× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,275.0 | 775.0 | 2.94× faster |
| Output reuse: copysign | 8 × 3, float64 | 404.2 | 137.5 | 2.94× faster |
| integer operator.bitwise and | 3 elements, int64 | 274.0 | 93.0 | 2.95× faster |
| operator.xor | 3 elements | 275.0 | 93.3 | 2.95× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 241.7 | 81.9 | 2.95× faster |
| integer operator.bitwise or | 3 elements, int64 | 273.7 | 92.7 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 958.0 | 2.96× faster |
| integer operator.multiply | 3 elements, int64 | 270.3 | 91.4 | 2.96× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,958.0 | 1,000.0 | 2.96× faster |
| integer operator.negative | 3 elements, int64 | 241.4 | 81.5 | 2.96× faster |
| Output reuse: stack | 8 × 3, float64 | 1,506.3 | 508.4 | 2.96× faster |
| stack | 1,024 elements | 1,587.4 | 534.7 | 2.97× faster |
| integer operator.invert | 3 elements, int64 | 241.4 | 81.3 | 2.97× faster |
| Output reuse: less equal | 8 × 3, float64 | 420.8 | 141.6 | 2.97× faster |
| integer operator.subtract | 3 elements, int64 | 268.2 | 90.2 | 2.97× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,479.2 | 495.8 | 2.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,229.5 | 2,084.0 | 2.99× faster |
| bool | scalar 1,024 | 169.6 | 56.7 | 2.99× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 875.0 | 292.0 | 3.00× faster |
| bool | scalar 3 | 170.0 | 56.7 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 220.9 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| fliplr | 3 elements | 230.2 | 76.7 | 3.00× faster |
| Output reuse: less | 8 × 3, float64 | 425.0 | 141.6 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 625.0 | 208.0 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| take | 1,024 elements | 2,897.1 | 963.7 | 3.01× faster |
| fliplr | 1,024 elements | 230.0 | 76.5 | 3.01× faster |
| array | 1,024 elements | 20,037.3 | 6,658.9 | 3.01× faster |
| Arguments: index range | 8 × 3, float64 | 1,279.2 | 425.0 | 3.01× faster |
| integer operator.absolute | 3 elements, int64 | 246.6 | 81.9 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| determinant | 32 × 32 | 4,800.6 | 1,592.1 | 3.02× faster |
| Output reuse: equal | 8 × 3, float64 | 414.6 | 137.5 | 3.02× faster |
| integer operator.add | 3 elements, int64 | 271.1 | 89.9 | 3.02× faster |
| Array protocol: iter | 1,024 int64 elements | 19,927.9 | 6,603.8 | 3.02× faster |
| linalg.det | 32 × 32 | 4,816.5 | 1,592.1 | 3.03× faster |
| diag | 3 elements | 641.7 | 212.1 | 3.03× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,604.5 | 3,167.0 | 3.03× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.8 | 245.8 | 3.03× faster |
| Array method: max | 3 elements | 373.9 | 123.2 | 3.03× faster |
| reshape | 3 elements | 419.0 | 137.9 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,725.0 | 1,554.2 | 3.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,050.0 | 3,958.4 | 3.04× faster |
| array equiv | 3 elements | 913.8 | 299.8 | 3.05× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,375.0 | 4,375.0 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,375.0 | 4,375.0 | 3.06× faster |
| random.rand | 3 elements | 349.2 | 114.2 | 3.06× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,000.0 | 4,250.0 | 3.06× faster |
| Output reuse: greater | 8 × 3, float64 | 420.8 | 137.5 | 3.06× faster |
| Output reuse: greater equal | 8 × 3, float64 | 420.8 | 137.5 | 3.06× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,979.5 | 3,250.0 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,062.5 | 4,250.0 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| Array method: min | 3 elements | 374.6 | 121.6 | 3.08× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,827.0 | 591.7 | 3.09× faster |
| Output reuse: not equal | 8 × 3, float64 | 425.0 | 137.5 | 3.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,938.0 | 625.0 | 3.10× faster |
| in-place bitwise xor | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,625.0 | 845.8 | 3.10× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,225.0 | 714.6 | 3.11× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,662.5 | 533.4 | 3.12× faster |
| greater | 1,024 elements | 667.5 | 214.1 | 3.12× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,650.0 | 529.2 | 3.12× faster |
| Array method: prod | 3 elements | 438.7 | 140.2 | 3.13× faster |
| Arguments: reshape copy | 8 × 3, float64 | 704.2 | 225.0 | 3.13× faster |
| not equal | 1,024 elements | 668.4 | 213.2 | 3.14× faster |
| less | 1,024 elements | 667.9 | 213.0 | 3.14× faster |
| greater equal | 1,024 elements | 667.7 | 212.8 | 3.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,437.5 | 458.0 | 3.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,270.5 | 1,042.0 | 3.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,354.5 | 750.0 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,667.0 | 1,167.0 | 3.14× faster |
| equal | 1,024 elements | 668.3 | 212.6 | 3.14× faster |
| less equal | 1,024 elements | 668.9 | 212.7 | 3.14× faster |
| eye | 32 × 32 | 990.4 | 314.6 | 3.15× faster |
| Arguments: unique equal nan | 512 elements | 7,512.5 | 2,385.4 | 3.15× faster |
| Arguments: ones like shape | 512 × 3, float64 | 958.3 | 304.2 | 3.15× faster |
| 3D vector negation | pre-existing rows | 240.8 | 76.3 | 3.16× faster |
| sort | 3 elements, non-monotonic | 521.0 | 165.0 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.0 | 1,042.0 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.5 | 959.0 | 3.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 959.0 | 3.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 959.0 | 3.17× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 959.0 | 3.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 958.0 | 3.18× faster |
| Arguments: full like shape | 512 × 3, float64 | 979.2 | 308.3 | 3.18× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.8 | 683.4 | 3.18× faster |
| 2D vector negation | pre-existing rows | 240.8 | 75.8 | 3.18× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,167.0 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.0 | 458.0 | 3.18× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 956.3 | 300.0 | 3.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 875.0 | 3.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 959.0 | 3.19× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 834.0 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 834.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| flatnonzero | 3 elements | 585.8 | 182.9 | 3.20× faster |
| frombuffer.offset | 3 elements | 317.3 | 99.0 | 3.21× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,008.3 | 314.5 | 3.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 792.0 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 583.5 | 3.21× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 479.5 | 3.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,542.0 | 479.5 | 3.22× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,084.0 | 959.0 | 3.22× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,825.0 | 564.6 | 3.23× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 792.0 | 3.24× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 167.0 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,896.0 | 583.0 | 3.25× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,197.9 | 675.0 | 3.26× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| frombuffer.offset | 1,024 elements | 323.5 | 99.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 458.0 | 3.28× faster |
| positive | 1,024 elements | 631.9 | 192.6 | 3.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.0 | 520.5 | 3.28× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 453.6 | 138.2 | 3.28× faster |
| hstack | 1,024 elements | 1,182.8 | 359.1 | 3.29× faster |
| Output reuse: clip | 8 × 3, float64 | 1,225.0 | 370.9 | 3.30× faster |
| cumprod | 1,024 elements | 4,515.6 | 1,366.0 | 3.31× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,175.0 | 1,564.5 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 14,112.5 | 4,265.5 | 3.31× faster |
| moveaxis | 1 × 3 | 1,567.3 | 473.5 | 3.31× faster |
| Output reuse: argmin | 8 × 3, float64 | 620.8 | 187.5 | 3.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 1,042.0 | 3.32× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,681.2 | 806.3 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| Output reuse: argmax | 8 × 3, float64 | 625.0 | 187.5 | 3.33× faster |
| ix  | 1,024 elements | 1,298.6 | 388.8 | 3.34× faster |
| moveaxis | 16 × 64 | 1,580.2 | 472.9 | 3.34× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,209.0 | 959.0 | 3.35× faster |
| array equiv | 1,024 elements | 1,375.0 | 410.8 | 3.35× faster |
| nonzero | 1,024 elements | 2,392.3 | 714.6 | 3.35× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,154.2 | 2,133.3 | 3.35× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,160.4 | 2,133.3 | 3.36× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,645.5 | 1,084.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 458.5 | 3.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 792.0 | 3.37× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 792.0 | 3.37× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,179.2 | 350.0 | 3.37× faster |
| Array protocol: iter | 3 int64 elements | 421.9 | 125.1 | 3.37× faster |
| array equal | 3 elements | 784.2 | 232.3 | 3.38× faster |
| all | 1,024 elements | 1,466.9 | 434.2 | 3.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 959.0 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,834.0 | 541.0 | 3.39× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 792.0 | 3.39× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 792.0 | 3.39× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,208.3 | 650.0 | 3.40× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,735.4 | 1,393.7 | 3.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.9 | 1,531.2 | 3.41× faster |
| rollaxis | 16 × 64 | 391.0 | 114.2 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,063.0 | 1,770.5 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| flatnonzero | 1,024 elements | 2,633.8 | 767.3 | 3.43× faster |
| rollaxis | 1 × 3 | 392.7 | 114.2 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.5 | 1,042.0 | 3.44× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,120.8 | 7,591.6 | 3.44× faster |
| clip | 1,024 elements | 1,884.4 | 547.6 | 3.44× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,191.7 | 7,887.5 | 3.45× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,302.1 | 7,620.9 | 3.45× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,229.5 | 645.5 | 3.45× faster |
| intp | scalar 1,024 | 190.8 | 55.2 | 3.46× faster |
| int64 | scalar 1,024 | 191.5 | 55.4 | 3.46× faster |
| intp | scalar 3 | 191.5 | 55.4 | 3.46× faster |
| full | 1,024 elements | 647.5 | 187.3 | 3.46× faster |
| eye | 2 × 2 | 680.4 | 196.3 | 3.47× faster |
| logical or | 1,024 elements | 1,057.5 | 304.6 | 3.47× faster |
| int64 | scalar 3 | 191.9 | 55.2 | 3.48× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,812.5 | 520.5 | 3.48× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,543.8 | 7,616.7 | 3.48× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,895.5 | 542.0 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,125.0 | 1,750.0 | 3.50× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,137.5 | 325.0 | 3.50× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,581.3 | 7,591.6 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,895.5 | 541.0 | 3.50× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,620.9 | 7,862.5 | 3.51× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,706.2 | 7,883.4 | 3.51× faster |
| trace | 32 × 32 | 701.0 | 198.3 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,041.0 | 1,708.0 | 3.54× faster |
| meshgrid | two 32-element vectors | 6,391.2 | 1,806.7 | 3.54× faster |
| Output reuse: not equal | 512 × 3, float64 | 975.0 | 275.0 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,770.5 | 1,625.0 | 3.55× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,958.3 | 7,860.4 | 3.56× faster |
| ix  | 3 elements | 1,301.2 | 365.5 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,791.0 | 1,625.0 | 3.56× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,083.0 | 583.0 | 3.57× faster |
| Array method: any | 3 elements | 739.6 | 206.7 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,084.0 | 1,417.0 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,208.0 | 1,729.5 | 3.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 417.0 | 3.60× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 625.0 | 3.60× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 625.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,718.7 | 1,308.3 | 3.61× faster |
| divmod | 3 elements | 607.1 | 168.2 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,791.5 | 1,604.5 | 3.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,125.0 | 1,417.0 | 3.62× faster |
| diff | 3 elements | 1,118.3 | 309.0 | 3.62× faster |
| array equal | 1,024 elements | 1,245.0 | 344.0 | 3.62× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.8 | 275.0 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 584.0 | 3.64× faster |
| Arguments: index tuple | 512 × 3, float64 | 956.3 | 262.5 | 3.64× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,695.9 | 464.6 | 3.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,566.7 | 429.2 | 3.65× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,820.8 | 497.9 | 3.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,875.0 | 1,604.5 | 3.66× faster |
| Arguments: astype dtype | 512 × 3, float64 | 885.4 | 241.7 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 500.0 | 3.67× faster |
| full like | 1,024 elements | 754.4 | 205.6 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,833.0 | 1,583.5 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,654.2 | 1,804.1 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 417.0 | 3.70× faster |
| Output reuse: less equal | 512 × 3, float64 | 970.8 | 262.5 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,854.5 | 1,583.0 | 3.70× faster |
| Arguments: index tuple | 8 × 3, float64 | 956.3 | 258.4 | 3.70× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 770.5 | 208.0 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,875.0 | 1,583.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,750.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,750.0 | 3.71× faster |
| Output reuse: less | 512 × 3, float64 | 975.0 | 262.5 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.0 | 1,187.5 | 3.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,521.0 | 1,750.0 | 3.73× faster |
| Output reuse: greater | 512 × 3, float64 | 970.9 | 260.4 | 3.73× faster |
| isneginf | 1,024 elements | 1,138.1 | 305.2 | 3.73× faster |
| identity | 32 × 32 | 1,222.3 | 327.3 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,375.0 | 1,437.5 | 3.74× faster |
| Output reuse: equal | 512 × 3, float64 | 966.7 | 258.4 | 3.74× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,479.5 | 1,459.0 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,791.5 | 1,542.0 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,479.5 | 1,458.5 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,417.0 | 1,708.0 | 3.76× faster |
| Output reuse: greater equal | 512 × 3, float64 | 970.9 | 258.4 | 3.76× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,047.9 | 1,875.0 | 3.76× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,041.5 | 542.0 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,458.0 | 3.77× faster |
| trace | 1 × 3 | 699.6 | 185.4 | 3.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,895.5 | 500.0 | 3.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,895.5 | 500.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| take | 3 elements | 594.2 | 155.6 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 458.0 | 3.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,042.0 | 3.84× faster |
| Output reuse: prod | 512 × 3, float64 | 3,823.0 | 991.7 | 3.85× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,577.1 | 408.3 | 3.86× faster |
| ones | 1,024 elements | 699.5 | 180.7 | 3.87× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,495.9 | 1,416.6 | 3.88× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,500.0 | 1,416.6 | 3.88× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,800.0 | 3,287.5 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,187.5 | 1,583.0 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 500.0 | 3.92× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,552.0 | 395.8 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,208.0 | 1,583.0 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,209.0 | 1,583.0 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,229.0 | 1,583.0 | 3.93× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,313.0 | 333.0 | 3.94× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,283.4 | 829.2 | 3.96× faster |
| stack | 3 elements | 1,253.1 | 316.4 | 3.96× faster |
| expand dims | 1,024 elements | 922.9 | 232.9 | 3.96× faster |
| expand dims | 3 elements | 922.9 | 232.7 | 3.97× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 513.3 | 129.4 | 3.97× faster |
| broadcast shapes | 1,024 elements | 748.1 | 188.1 | 3.98× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 833.0 | 209.0 | 3.99× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 503.4 | 126.3 | 3.99× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 667.0 | 4.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 667.0 | 4.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 667.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| broadcast shapes | 3 elements | 756.9 | 188.5 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,658.3 | 412.5 | 4.02× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,320.8 | 825.0 | 4.03× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,810.4 | 697.9 | 4.03× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 520.1 | 129.1 | 4.03× faster |
| cross | 1,024 × 3 | 14,929.0 | 3,703.8 | 4.03× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 515.3 | 127.8 | 4.03× faster |
| 2D vector addition | indexed row, tuple as left operand | 522.0 | 129.1 | 4.04× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,875.0 | 958.0 | 4.04× faster |
| around | 1,024 elements | 803.1 | 198.3 | 4.05× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,116.7 | 275.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,542.0 | 625.0 | 4.07× faster |
| ravel multi index | 3 elements | 607.7 | 149.4 | 4.07× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,662.5 | 408.3 | 4.07× faster |
| round | 1,024 elements | 781.3 | 191.7 | 4.08× faster |
| Arguments: full like shape | 8 × 3, float64 | 800.0 | 195.9 | 4.08× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 520.6 | 127.3 | 4.09× faster |
| 2D vector addition | indexed row, tuple as right operand | 522.3 | 127.7 | 4.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 458.0 | 4.09× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,858.4 | 41,931.3 | 4.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 833.0 | 4.10× faster |
| Arguments: searchsorted right | 8 elements | 654.2 | 158.3 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.0 | 625.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,583.0 | 625.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,584.0 | 625.0 | 4.13× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 687.5 | 166.0 | 4.14× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 687.5 | 166.0 | 4.14× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 687.5 | 166.0 | 4.14× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 537.2 | 129.7 | 4.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.0 | 834.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,604.5 | 625.0 | 4.17× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 525.9 | 126.1 | 4.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,206.3 | 1,483.4 | 4.18× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 542.5 | 129.4 | 4.19× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,020.5 | 958.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,474.0 | 1,065.2 | 4.20× faster |
| 3D vector addition | indexed row, tuple as left operand | 544.3 | 129.4 | 4.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,791.5 | 1,375.0 | 4.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,791.5 | 1,375.0 | 4.21× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 509.3 | 120.9 | 4.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,108.3 | 500.0 | 4.22× faster |
| integer divide | 3 elements, int64 | 536.0 | 127.0 | 4.22× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 791.7 | 187.5 | 4.22× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,645.5 | 625.0 | 4.23× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 483.3 | 4.24× faster |
| Output reuse: take | 512 × 3, float64 | 3,895.8 | 916.7 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.0 | 333.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| integer true divide | 3 elements, int64 | 541.3 | 127.1 | 4.26× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 539.3 | 126.5 | 4.26× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 708.0 | 166.0 | 4.27× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 708.0 | 166.0 | 4.27× faster |
| Arguments: take clip | 512 × 3, float64 | 4,462.5 | 1,045.8 | 4.27× faster |
| identity | 2 × 2 | 909.2 | 212.5 | 4.28× faster |
| Array method: sum | 3 elements | 379.0 | 88.3 | 4.29× faster |
| 3D vector addition | indexed row, tuple as right operand | 544.4 | 126.8 | 4.29× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 544.0 | 126.7 | 4.29× faster |
| in-place floor divide | 1,024 elements | 1,791.0 | 417.0 | 4.29× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 792.0 | 4.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 792.0 | 4.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 792.0 | 4.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 792.0 | 4.31× faster |
| Arguments: ones like shape | 8 × 3, float64 | 791.7 | 183.4 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,675.0 | 387.5 | 4.32× faster |
| broadcast to | 1,024 elements | 1,382.1 | 319.4 | 4.33× faster |
| broadcast to | 3 elements | 1,385.2 | 319.8 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 125.0 | 4.34× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,709.0 | 854.5 | 4.34× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,158.3 | 266.7 | 4.34× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,270.5 | 291.5 | 4.36× faster |
| Array method: mean | 1,024 elements | 1,405.4 | 322.3 | 4.36× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 533.8 | 122.3 | 4.36× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,458.0 | 1,250.0 | 4.37× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,154.1 | 950.0 | 4.37× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,459.0 | 333.5 | 4.37× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,166.6 | 266.6 | 4.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.5 | 333.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,583.5 | 584.0 | 4.42× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 608.3 | 137.5 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 291.0 | 4.44× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.5 | 291.0 | 4.44× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,081.3 | 468.8 | 4.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,666.5 | 375.0 | 4.44× faster |
| interp.unordered | 3 elements | 515.2 | 115.8 | 4.45× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 816.6 | 183.4 | 4.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,729.5 | 834.0 | 4.47× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,089.6 | 466.7 | 4.48× faster |
| interp | 3 elements | 514.6 | 114.8 | 4.48× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,345.8 | 300.0 | 4.49× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 334.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,404.1 | 312.5 | 4.49× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 562.5 | 125.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,312.5 | 291.5 | 4.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,954.2 | 1,100.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,708.0 | 375.0 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.5 | 292.0 | 4.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,854.5 | 625.0 | 4.57× faster |
| meshgrid | two 3-element vectors | 5,890.8 | 1,289.2 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 291.5 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 291.0 | 4.58× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 750.0 | 4.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,541.5 | 1,208.5 | 4.59× faster |
| integer operator.true divide | 3 elements, int64 | 549.5 | 119.3 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,917.0 | 416.0 | 4.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 750.0 | 4.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 750.0 | 4.61× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 770.5 | 166.5 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,108.3 | 670.9 | 4.63× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,354.5 | 292.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,520.5 | 542.0 | 4.65× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,779.1 | 1,450.0 | 4.68× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,562.5 | 333.0 | 4.69× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,542.0 | 541.5 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 541.0 | 4.70× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 291.5 | 4.72× faster |
| indices | 32 × 32 | 2,094.8 | 444.0 | 4.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 291.0 | 4.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,333.0 | 917.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,166.5 | 458.0 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,167.0 | 458.0 | 4.73× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 312.5 | 4.73× faster |
| ones like | 1,024 elements | 883.3 | 186.2 | 4.74× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,354.5 | 917.0 | 4.75× faster |
| full | 3 elements | 486.9 | 102.5 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,584.0 | 333.0 | 4.76× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,584.0 | 333.0 | 4.76× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 435.7 | 91.4 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,584.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 541.5 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.5 | 541.5 | 4.77× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 270.5 | 4.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.8 | 443.8 | 4.78× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,395.5 | 292.0 | 4.78× faster |
| where | 3 elements | 520.0 | 108.8 | 4.78× faster |
| in-place bitwise and | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,395.5 | 291.5 | 4.79× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,443.7 | 1,135.5 | 4.79× faster |
| matmul | 3 elements | 517.4 | 107.9 | 4.80× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,697.9 | 6,802.1 | 4.81× faster |
| isposinf | 1,024 elements | 1,474.2 | 306.0 | 4.82× faster |
| 2D vector subtraction | existing row, tuple as left operand | 446.9 | 92.6 | 4.83× faster |
| vecdot | 3 elements | 465.8 | 96.5 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 500.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.0 | 500.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 449.5 | 92.8 | 4.84× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D vector subtraction | existing row, tuple as right operand | 443.0 | 91.3 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,833.0 | 583.0 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,041.0 | 625.0 | 4.87× faster |
| 2D vector addition | existing row, tuple as left operand | 451.1 | 92.7 | 4.87× faster |
| full like | 3 elements | 596.5 | 122.3 | 4.88× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,667.0 | 750.0 | 4.89× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,667.0 | 750.0 | 4.89× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,150.0 | 439.6 | 4.89× faster |
| zeros like | 1,024 elements | 801.5 | 163.8 | 4.89× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,060.4 | 6,754.1 | 4.89× faster |
| std | 1,024 elements | 5,495.8 | 1,122.5 | 4.90× faster |
| zeros like: dtype=float | 512 elements | 816.6 | 166.7 | 4.90× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,687.5 | 750.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| zeros like: dtype=int | 512 elements | 820.8 | 166.7 | 4.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 583.0 | 4.93× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 291.5 | 4.93× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 460.1 | 93.1 | 4.94× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,195.8 | 443.8 | 4.95× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 437.4 | 88.3 | 4.95× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,862.5 | 981.3 | 4.96× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 446.7 | 90.1 | 4.96× faster |
| 2D vector addition | existing row, tuple as right operand | 448.2 | 90.4 | 4.96× faster |
| 3D vector subtraction | existing row, tuple as left operand | 471.5 | 94.9 | 4.97× faster |
| 3D vector subtraction | existing row, tuple as right operand | 467.8 | 94.1 | 4.97× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 473.6 | 94.7 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 3D vector addition | existing row, tuple as left operand | 473.7 | 94.5 | 5.01× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 792.0 | 5.05× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 792.0 | 5.05× faster |
| sum | 1,024 elements | 1,063.6 | 210.5 | 5.05× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,235.4 | 441.6 | 5.06× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 3D vector addition | existing row, tuple as right operand | 471.4 | 92.9 | 5.07× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,825.0 | 4,687.5 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,629.1 | 5,825.0 | 5.09× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 470.6 | 92.2 | 5.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 375.0 | 5.11× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,833.4 | 554.2 | 5.11× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,879.1 | 4,668.8 | 5.11× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,020.5 | 1,958.0 | 5.12× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 461.9 | 89.9 | 5.14× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,854.5 | 1,917.0 | 5.14× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 583.5 | 5.14× faster |
| repeat | 3 elements | 576.5 | 112.1 | 5.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,145.5 | 417.0 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,500.0 | 291.5 | 5.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 792.0 | 5.16× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,225.0 | 237.5 | 5.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 459.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,729.5 | 333.5 | 5.19× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| Output reuse: logical and | 8 × 3, float64 | 933.3 | 179.2 | 5.21× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,520.5 | 291.5 | 5.22× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,804.2 | 537.5 | 5.22× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,479.2 | 4,691.6 | 5.22× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,762.5 | 337.5 | 5.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,791.5 | 917.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,395.5 | 458.0 | 5.23× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,289.6 | 5,785.5 | 5.24× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 270.5 | 5.24× faster |
| integer operator.matmul | 3 elements, int64 | 497.7 | 94.9 | 5.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,250.0 | 1,000.0 | 5.25× faster |
| Output reuse: logical xor | 8 × 3, float64 | 931.2 | 177.0 | 5.26× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,537.4 | 4,650.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,084.0 | 584.0 | 5.28× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.5 | 583.5 | 5.28× faster |
| degrees | 1,024 elements | 1,269.9 | 240.2 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 291.0 | 5.30× faster |
| Array method: all | 3 elements | 635.4 | 119.7 | 5.31× faster |
| 2D vector cross product | pre-existing rows | 305.0 | 57.2 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.5 | 500.0 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 500.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 125.0 | 5.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,104.2 | 4,700.0 | 5.34× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,562.5 | 292.0 | 5.35× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| rad2deg | 1,024 elements | 1,270.7 | 237.1 | 5.36× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,270.8 | 4,710.4 | 5.36× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,458.0 | 458.0 | 5.37× faster |
| zeros like: dtype=bool | 8 elements | 720.8 | 133.3 | 5.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 500.0 | 5.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.0 | 500.0 | 5.42× faster |
| linspace: dtype=float64 | 512 samples | 2,983.3 | 550.0 | 5.42× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,389.6 | 4,662.5 | 5.45× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,520.8 | 279.2 | 5.45× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,604.2 | 1,020.8 | 5.49× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| Array method: any | 1,024 elements | 1,137.7 | 206.5 | 5.51× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,581.3 | 4,637.5 | 5.52× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,541.6 | 279.2 | 5.52× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,458.0 | 625.0 | 5.53× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,229.5 | 583.0 | 5.54× faster |
| zeros like: dtype=bool | 512 elements | 762.5 | 137.5 | 5.55× faster |
| interp.unordered | 1,024 elements | 52,109.2 | 9,360.8 | 5.57× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,104.5 | 916.5 | 5.57× faster |
| Output reuse: radians | 512 × 3, float64 | 1,764.6 | 316.6 | 5.57× faster |
| ravel multi index | 1,024 elements | 3,615.0 | 648.3 | 5.58× faster |
| zeros like: dtype=float | 8 elements | 720.8 | 129.2 | 5.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 916.0 | 5.59× faster |
| zeros like: dtype=int | 8 elements | 722.9 | 129.2 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,334.0 | 417.0 | 5.60× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,431.2 | 433.4 | 5.61× faster |
| Output reuse: logical or | 8 × 3, float64 | 935.4 | 166.6 | 5.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,584.0 | 458.0 | 5.64× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 708.0 | 125.0 | 5.66× faster |
| argmax | 3 elements | 615.8 | 108.5 | 5.68× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,604.5 | 458.5 | 5.68× faster |
| Output reuse: amin | 512 × 3, float64 | 6,662.5 | 1,170.9 | 5.69× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,400.0 | 768.8 | 5.72× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 500.0 | 5.75× faster |
| fabs | 1,024 elements | 1,287.3 | 222.7 | 5.78× faster |
| deg2rad | 1,024 elements | 1,270.8 | 217.8 | 5.83× faster |
| tile | 1,024 elements | 1,879.8 | 322.1 | 5.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,167.0 | 542.0 | 5.84× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 500.0 | 5.88× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,110.5 | 529.2 | 5.88× faster |
| Output reuse: isneginf | 8 × 3, float64 | 808.4 | 137.5 | 5.88× faster |
| radians | 1,024 elements | 1,270.4 | 215.9 | 5.88× faster |
| Array method: mean | 3 elements | 1,187.1 | 201.7 | 5.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,666.0 | 792.0 | 5.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,437.5 | 583.0 | 5.90× faster |
| argwhere | 1,024 elements | 3,761.4 | 637.8 | 5.90× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,437.5 | 412.5 | 5.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,083.0 | 520.5 | 5.92× faster |
| argmin | 3 elements | 614.4 | 103.7 | 5.92× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| Output reuse: sum | 8 × 3, float64 | 1,170.8 | 195.9 | 5.98× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,547.9 | 425.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,250.0 | 375.0 | 6.00× faster |
| searchsorted | 3 elements | 585.6 | 97.3 | 6.02× faster |
| operator.matmul | 3 elements | 515.4 | 85.6 | 6.02× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,485.4 | 412.5 | 6.03× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,362.5 | 391.7 | 6.03× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,812.0 | 792.0 | 6.08× faster |
| unique: return index | 512 elements | 13,647.9 | 2,245.8 | 6.08× faster |
| inner | 3 elements | 473.3 | 77.3 | 6.12× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,633.3 | 266.6 | 6.13× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,541.0 | 250.0 | 6.16× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| argsort | 3 elements, non-monotonic | 725.6 | 116.9 | 6.21× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,916.5 | 792.0 | 6.21× faster |
| Output reuse: prod | 8 × 3, float64 | 1,139.6 | 183.3 | 6.22× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,762.5 | 283.4 | 6.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,562.5 | 250.0 | 6.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 458.0 | 6.28× faster |
| hstack | 3 elements | 846.6 | 134.6 | 6.29× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,525.0 | 241.6 | 6.31× faster |
| around | 3 elements | 625.2 | 98.7 | 6.33× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,116.6 | 175.0 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 417.0 | 6.40× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.5 | 208.5 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 416.0 | 6.41× faster |
| linspace: dtype=int64 | 512 samples | 3,795.8 | 591.7 | 6.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,104.0 | 792.0 | 6.44× faster |
| mean | 1,024 elements | 1,577.3 | 244.6 | 6.45× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.5 | 458.5 | 6.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,958.5 | 458.0 | 6.46× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 945.8 | 145.8 | 6.49× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.0 | 416.0 | 6.51× faster |
| dot | 3 elements | 362.8 | 55.2 | 6.57× faster |
| 3D vector dot product | pre-existing rows | 364.2 | 55.2 | 6.60× faster |
| diagflat | 32 elements | 2,519.0 | 381.7 | 6.60× faster |
| Output reuse: amax | 8 × 3, float64 | 1,245.8 | 187.5 | 6.64× faster |
| 2D vector dot product | pre-existing rows | 363.2 | 54.5 | 6.66× faster |
| ones | 3 elements | 541.0 | 81.0 | 6.68× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,292.0 | 792.0 | 6.68× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,396.0 | 208.0 | 6.71× faster |
| unique: return index | 8 elements | 2,670.8 | 395.9 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.5 | 209.0 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| Output reuse: any | 8 × 3, float64 | 1,164.6 | 170.8 | 6.82× faster |
| Output reuse: all | 512 × 3, float64 | 4,495.8 | 658.3 | 6.83× faster |
| Output reuse: amin | 8 × 3, float64 | 1,227.1 | 179.2 | 6.85× faster |
| Output reuse: all | 8 × 3, float64 | 1,170.9 | 170.8 | 6.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,291.5 | 334.0 | 6.86× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 291.5 | 6.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 417.0 | 6.89× faster |
| Arguments: unique options | 512 elements | 20,275.0 | 2,937.5 | 6.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 416.0 | 6.91× faster |
| round | 3 elements | 593.0 | 85.3 | 6.95× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,041.5 | 292.0 | 6.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.5 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,042.0 | 292.0 | 6.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| linspace: dtype=bool | 512 samples | 3,379.1 | 479.2 | 7.05× faster |
| ones like | 3 elements | 716.3 | 101.0 | 7.09× faster |
| squared length | 3 elements | 382.0 | 53.6 | 7.13× faster |
| linspace: dtype=int64 | 8 samples | 2,979.2 | 416.7 | 7.15× faster |
| isclose | 1,024 elements | 9,743.3 | 1,361.0 | 7.16× faster |
| 3D vector squared length | pre-existing rows | 384.5 | 53.7 | 7.16× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,292.0 | 459.0 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,291.5 | 458.5 | 7.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,291.0 | 458.0 | 7.19× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 375.0 | 7.22× faster |
| 2D vector squared length | pre-existing rows | 383.8 | 53.0 | 7.24× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,812.5 | 1,625.0 | 7.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 395.5 | 7.27× faster |
| nansum | 1,024 elements, finite/NaN | 4,156.7 | 571.7 | 7.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.0 | 417.0 | 7.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 13,112.5 | 1,762.5 | 7.44× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,745.8 | 1,695.8 | 7.52× faster |
| linspace: dtype=float64 | 8 samples | 2,575.0 | 341.7 | 7.54× faster |
| allclose | 1,024 elements | 10,731.0 | 1,423.5 | 7.54× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,037.5 | 137.5 | 7.55× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,781.3 | 1,693.8 | 7.55× faster |
| outer | 3 elements | 1,086.7 | 144.0 | 7.55× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,510.4 | 200.0 | 7.55× faster |
| outer | 1,024 elements | 8,085.8 | 1,066.9 | 7.58× faster |
| cumsum | 3 elements | 848.7 | 110.8 | 7.66× faster |
| Array protocol: contains | 1,024 int64 elements | 1,161.7 | 149.2 | 7.79× faster |
| vector norm: ord=1, axis=0 | 8 elements | 975.0 | 125.0 | 7.80× faster |
| Arguments: interp period | 8 elements | 5,462.5 | 700.0 | 7.80× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,083.4 | 2,654.2 | 7.94× faster |
| unique: axis=0, return counts | 512 × 2 | 127,272.9 | 15,929.1 | 7.99× faster |
| random.uniform | 3 elements | 1,107.7 | 137.5 | 8.06× faster |
| squared distance | 3 elements | 619.6 | 76.8 | 8.07× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,618.8 | 200.0 | 8.09× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,625.0 | 200.0 | 8.12× faster |
| prod | 3 elements | 845.0 | 103.5 | 8.16× faster |
| isneginf | 3 elements | 793.3 | 97.1 | 8.17× faster |
| linspace: endpoint=False | 512 samples | 2,635.4 | 320.9 | 8.21× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,116.7 | 135.4 | 8.25× faster |
| zeros like | 3 elements | 638.9 | 77.4 | 8.25× faster |
| 3D vector squared distance | pre-existing rows | 636.9 | 77.0 | 8.27× faster |
| linspace: retstep=True | 512 samples | 2,847.9 | 341.6 | 8.34× faster |
| 2D vector squared distance | pre-existing rows | 622.3 | 74.5 | 8.35× faster |
| diagflat | 3 elements | 2,222.5 | 265.2 | 8.38× faster |
| Output reuse: any | 512 × 3, float64 | 4,173.0 | 497.9 | 8.38× faster |
| linspace: dtype=bool | 8 samples | 2,766.6 | 329.2 | 8.40× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 167.0 | 8.49× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,895.5 | 1,395.5 | 8.52× faster |
| ptp | 3 elements | 1,327.9 | 154.0 | 8.62× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,120.8 | 129.2 | 8.67× faster |
| indices | 2 × 2 | 1,528.8 | 176.0 | 8.69× faster |
| unique: axis=0, return index | 512 × 2 | 134,443.8 | 15,431.2 | 8.71× faster |
| linspace: retstep=True | 8 samples | 2,425.0 | 272.9 | 8.89× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 142,060.4 | 15,970.8 | 8.90× faster |
| Arguments: index memoryview | 8 × 3, float64 | 964.5 | 108.4 | 8.90× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,225.0 | 137.5 | 8.91× faster |
| any | 3 elements | 1,124.8 | 126.0 | 8.93× faster |
| cumprod | 3 elements | 842.7 | 93.8 | 8.98× faster |
| linspace: endpoint=False | 8 samples | 2,216.6 | 245.9 | 9.01× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.0 | 187.5 | 9.11× faster |
| 3D vector distance | pre-existing rows | 947.8 | 103.2 | 9.18× faster |
| interp.periodic | 3 elements | 5,391.3 | 585.2 | 9.21× faster |
| distance | 3 elements | 959.7 | 103.4 | 9.28× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,202.1 | 129.2 | 9.30× faster |
| amax | 3 elements | 830.3 | 87.7 | 9.47× faster |
| 2D vector distance | pre-existing rows | 948.5 | 100.1 | 9.48× faster |
| linspace | 1,024 elements | 2,964.4 | 311.7 | 9.51× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,417.0 | 250.0 | 9.67× faster |
| sum | 3 elements | 867.1 | 89.4 | 9.70× faster |
| amin | 3 elements | 833.5 | 85.5 | 9.75× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,202.1 | 225.0 | 9.79× faster |
| roll | 1,024 elements | 3,571.9 | 363.1 | 9.84× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,654.2 | 166.7 | 9.92× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,191.6 | 220.8 | 9.93× faster |
| clip | 3 elements | 1,164.2 | 115.0 | 10.12× faster |
| Output reuse: mean | 8 × 3, float64 | 2,079.2 | 200.0 | 10.40× faster |
| isposinf | 3 elements | 1,014.0 | 97.1 | 10.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,125.0 | 583.0 | 10.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,125.0 | 583.0 | 10.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,187.5 | 584.0 | 10.60× faster |
| 3D vector length (norm) | pre-existing rows | 674.7 | 62.0 | 10.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,350.0 | 675.0 | 10.89× faster |
| linalg.norm | 3 elements | 678.4 | 62.0 | 10.94× faster |
| random.randint | 3 elements | 2,225.0 | 202.7 | 10.98× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,437.5 | 583.0 | 11.04× faster |
| 2D vector length (norm) | pre-existing rows | 674.8 | 61.0 | 11.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,458.0 | 583.0 | 11.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 583.5 | 11.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 583.0 | 11.15× faster |
| mean | 3 elements | 1,386.7 | 124.0 | 11.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 208.0 | 11.22× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,145.5 | 542.0 | 11.34× faster |
| nansum | 3 elements, finite/NaN | 2,134.8 | 182.5 | 11.70× faster |
| any | 1,024 elements | 1,514.6 | 125.8 | 12.04× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,914.6 | 1,225.0 | 12.18× faster |
| all | 3 elements | 1,052.4 | 85.9 | 12.25× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,504.2 | 118.7 | 12.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,833.5 | 458.0 | 12.74× faster |
| linalg.det | 3 × 3 | 1,421.2 | 110.5 | 12.86× faster |
| unique: return counts | 8 elements | 4,481.3 | 345.9 | 12.96× faster |
| determinant | 3 × 3 | 1,431.8 | 110.5 | 12.96× faster |
| roll | 3 elements | 3,289.2 | 251.3 | 13.09× faster |
| Output reuse: var | 8 × 3, float64 | 5,079.1 | 385.4 | 13.18× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,545.8 | 191.6 | 13.29× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,875.0 | 437.5 | 13.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,208.5 | 458.0 | 13.56× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,229.5 | 458.0 | 13.60× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,335.4 | 170.9 | 13.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,292.0 | 458.0 | 13.74× faster |
| argwhere | 3 elements | 1,259.3 | 91.0 | 13.84× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,791.6 | 560.5 | 13.90× faster |
| Output reuse: std | 8 × 3, float64 | 5,358.3 | 383.4 | 13.98× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,833.0 | 417.0 | 13.99× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,854.5 | 417.0 | 14.04× faster |
| Arguments: unique equal nan | 8 elements | 4,408.4 | 312.5 | 14.11× faster |
| normalize | 3 elements | 1,078.8 | 76.4 | 14.12× faster |
| tile | 3 elements | 1,632.1 | 115.2 | 14.17× faster |
| linspace | 3 elements | 2,283.2 | 161.0 | 14.18× faster |
| 3D vector normalization | pre-existing rows | 1,099.7 | 76.5 | 14.38× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,866.7 | 129.2 | 14.45× faster |
| Arguments: unique options | 8 elements | 7,543.8 | 516.7 | 14.60× faster |
| 2D vector normalization | pre-existing rows | 1,097.8 | 75.0 | 14.64× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,145.5 | 417.0 | 14.74× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,021.0 | 333.0 | 15.08× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,845.8 | 437.5 | 15.65× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,250.0 | 334.0 | 15.72× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,239.5 | 329.2 | 15.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,417.0 | 334.0 | 16.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,479.5 | 333.5 | 16.43× faster |
| Arguments: var correction | 8 × 3, float64 | 5,195.8 | 314.6 | 16.52× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,562.5 | 334.0 | 16.65× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,741.7 | 1,663.3 | 16.68× faster |
| nanmax | 3 elements, finite/NaN | 1,544.8 | 92.5 | 16.70× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,545.8 | 325.0 | 17.06× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,125.0 | 300.0 | 17.08× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,708.5 | 334.0 | 17.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 334.0 | 17.22× faster |
| nanmin | 3 elements, finite/NaN | 1,539.6 | 89.2 | 17.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,792.0 | 333.0 | 17.39× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,431.2 | 295.8 | 18.36× faster |
| Arguments: std correction | 8 × 3, float64 | 5,489.6 | 295.8 | 18.56× faster |
| Array protocol: contains | 3 int64 elements | 955.5 | 50.5 | 18.92× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,489.6 | 689.5 | 19.56× faster |
| unique | 3 elements | 3,749.5 | 185.6 | 20.20× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,881.3 | 606.2 | 26.20× faster |
| std | 3 elements | 4,733.8 | 167.7 | 28.23× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,943.5 | 1,318.5 | 28.78× faster |
| unique: axis=0, return index | 8 × 2 | 13,227.1 | 437.5 | 30.23× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,249.9 | 591.7 | 30.84× faster |
| unique: axis=0, return counts | 8 × 2 | 14,922.9 | 441.7 | 33.79× faster |
| isclose | 3 elements | 7,477.1 | 214.8 | 34.81× faster |
| allclose | 3 elements | 8,362.3 | 122.5 | 68.26× faster |
| 3D vector cross product | pre-existing rows | 9,532.7 | 80.9 | 117.83× faster |
| cross | 3 elements | 9,629.2 | 80.9 | 119.03× faster |
| Array protocol: repr | 3 int64 elements | 9,938.1 | 80.8 | 123.00× faster |
| coplanar | 4 points | 11,801.3 | 49.2 | 239.86× faster |
| coplanar | 1,024 points | 699,748.5 | 1,083.1 | 646.06× faster |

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

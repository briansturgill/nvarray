# nvarray common-path full benchmark (arm64, darwin)

**2026-12-15 17:35 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1959/1997**
Median nvarray vs NumPy: **2.69× faster** · Average nvarray vs NumPy: **4.21× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| random.randint **NumPy wins** | 1,024 elements | 8,440.4 | 14,680.8 | 1.74× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,762.9 | 5,872.7 | 1.56× slower |
| Array method: max **NumPy wins** | 1,024 elements | 463.2 | 629.5 | 1.36× slower |
| unique with inverse indices **NumPy wins** | 512 elements, float64, contiguous | 11,625.0 | 15,750.0 | 1.35× slower |
| Array method: min **NumPy wins** | 1,024 elements | 464.2 | 628.3 | 1.35× slower |
| unique with inverse indices **NumPy wins** | 512 elements, float64, reversed | 11,750.0 | 15,812.5 | 1.35× slower |
| divide **NumPy wins** | 1,024 elements | 486.6 | 648.6 | 1.33× slower |
| true divide **NumPy wins** | 1,024 elements | 485.6 | 645.6 | 1.33× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,667.0 | 10,708.5 | 1.24× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,708.0 | 10,708.0 | 1.23× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 800.0 | 975.0 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 11,083.0 | 1.21× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,187.5 | 10,875.0 | 1.18× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,091.5 | 5,912.3 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 10,562.5 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,916.5 | 10,958.0 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 9,666.5 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 9,666.0 | 1.07× slower |
| fmin.different **NumPy wins** | 1,024 elements | 480.0 | 514.0 | 1.07× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 818.8 | 875.0 | 1.07× slower |
| fmin **NumPy wins** | 1,024 elements | 505.8 | 538.3 | 1.06× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 825.0 | 875.0 | 1.06× slower |
| fmax **NumPy wins** | 1,024 elements | 505.0 | 535.6 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,958.0 | 9,500.0 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,958.5 | 9,500.0 | 1.06× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,104.1 | 8,475.0 | 1.05× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 2,250.0 | 1.04× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 2,250.0 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.0 | 2,250.0 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.5 | 2,250.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 59.4 | 1.02× slower |
| pow **NumPy wins** | 1,024 elements | 7,680.8 | 7,752.1 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,682.1 | 7,752.4 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 59.0 | 59.4 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.2 | 59.4 | 1.00× slower |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,250.0 | 13,250.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| maximum | 1,024 elements | 498.9 | 497.3 | 1.00× faster |
| asarray | 3 elements | 59.4 | 59.2 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.6 | 9,954.2 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,834.0 | 11,750.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 13,208.0 | 1.01× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,604.0 | 10,500.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.5 | 21,833.0 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,670.8 | 10,525.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 9,958.5 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,791.7 | 6,670.8 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 11,870.8 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,270.5 | 21,833.0 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,660.5 | 6,529.1 | 1.02× faster |
| arctan2 | 1,024 elements | 6,859.8 | 6,716.2 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 13,166.0 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,000.0 | 10,750.0 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 213.7 | 208.7 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,458.0 | 12,166.0 | 1.02× faster |
| Array protocol: reversed | 3 int64 elements | 202.7 | 197.8 | 1.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,687.5 | 1,645.5 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,231.2 | 6,066.6 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,562.5 | 13,187.5 | 1.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,483.3 | 5,325.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.5 | 12,333.0 | 1.03× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.5 | 9,500.0 | 1.03× faster |
| arcsin | 1,024 elements | 4,511.0 | 4,374.2 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,083.0 | 11,709.0 | 1.03× faster |
| minimum | 1,024 elements | 511.7 | 495.8 | 1.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,812.5 | 9,500.0 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.5 | 10,000.0 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,334.0 | 9,959.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,604.5 | 9,250.0 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 9,459.0 | 1.04× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,312.5 | 3,183.3 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,604.5 | 9,208.0 | 1.04× faster |
| arcsinh | 1,024 elements | 7,383.3 | 7,075.6 | 1.04× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,470.8 | 3,322.9 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 8,958.0 | 1.05× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,833.3 | 5,572.9 | 1.05× faster |
| arccos | 1,024 elements | 4,173.2 | 3,982.5 | 1.05× faster |
| log1p | 1,024 elements | 4,613.5 | 4,399.0 | 1.05× faster |
| logical not | 1,024 elements | 644.9 | 613.8 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,187.5 | 7,791.0 | 1.05× faster |
| tan | 1,024 elements | 3,559.8 | 3,370.1 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 8,875.0 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,458.0 | 8,000.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 7,208.0 | 1.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,167.0 | 2,042.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 8,584.0 | 1.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,646.0 | 1.06× faster |
| sinh | 1,024 elements | 3,495.6 | 3,268.1 | 1.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,195.9 | 4,841.7 | 1.07× faster |
| arctan | 1,024 elements | 3,982.3 | 3,698.8 | 1.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,795.8 | 7,225.0 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 3,972.9 | 3,679.1 | 1.08× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 4,395.9 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.4 | 4,354.1 | 1.08× faster |
| divmod | 1,024 elements | 5,208.8 | 4,812.7 | 1.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.2 | 4,329.2 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 8,833.5 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,417.0 | 6,792.0 | 1.09× faster |
| Array method: tolist | 3 elements | 110.6 | 101.1 | 1.09× faster |
| log10 | 1,024 elements | 3,574.8 | 3,253.8 | 1.10× faster |
| Output reuse: tan | 512 × 3, float64 | 4,527.1 | 4,118.8 | 1.10× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 833.0 | 1.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 2,042.0 | 1.10× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,333.5 | 8,458.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,092.9 | 10,943.8 | 1.11× faster |
| log2 | 1,024 elements | 3,301.9 | 2,984.4 | 1.11× faster |
| log | 1,024 elements | 3,261.9 | 2,927.7 | 1.11× faster |
| floor divide | 1,024 elements | 5,140.7 | 4,606.0 | 1.12× faster |
| expm1 | 1,024 elements | 3,232.9 | 2,893.7 | 1.12× faster |
| Output reuse: cos | 512 × 3, float64 | 3,770.8 | 3,375.0 | 1.12× faster |
| exp | 1,024 elements | 2,751.0 | 2,461.9 | 1.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 9,458.0 | 1.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,145.5 | 1,917.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,462.1 | 46,578.8 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,629.0 | 58,641.0 | 1.14× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,791.0 | 3,333.5 | 1.14× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,195.8 | 1,050.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,345.4 | 51,120.6 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,625.0 | 9,292.0 | 1.14× faster |
| sin | 1,024 elements | 2,771.4 | 2,418.3 | 1.15× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.0 | 6,562.5 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,245.1 | 1,083.4 | 1.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,750.0 | 9,334.0 | 1.15× faster |
| sin out | 512 elements | 1,775.0 | 1,533.3 | 1.16× faster |
| hypot | 1,024 elements | 2,276.8 | 1,964.8 | 1.16× faster |
| cos | 1,024 elements | 2,846.4 | 2,449.2 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,677.3 | 38,358.5 | 1.16× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 583.5 | 500.0 | 1.17× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,512.5 | 1,295.8 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,437.5 | 2,084.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,437.5 | 2,084.0 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,292.0 | 1,958.0 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,250.0 | 1,917.0 | 1.17× faster |
| Array method: transpose | 3 elements | 151.5 | 128.7 | 1.18× faster |
| logical xor | 1,024 elements | 976.7 | 829.2 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,458.0 | 2,084.0 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,375.0 | 2,848.0 | 1.19× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.4 | 7,314.6 | 1.19× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,312.5 | 5,312.5 | 1.19× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,479.5 | 2,084.0 | 1.19× faster |
| argmax | 1,024 elements | 1,294.2 | 1,087.3 | 1.19× faster |
| argmin | 1,024 elements | 1,298.1 | 1,084.8 | 1.20× faster |
| Array method: transpose | 1,024 elements | 153.3 | 128.1 | 1.20× faster |
| vecdot | 1,024 elements | 623.5 | 520.6 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 417.0 | 1.20× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,458.0 | 1.20× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.9 | 3,139.6 | 1.20× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 416.0 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 416.0 | 1.20× faster |
| Output reuse: isfinite | 512 × 3, float64 | 398.0 | 329.2 | 1.21× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.4 | 89.6 | 1.21× faster |
| random.seed | seed value | 1,511.9 | 1,246.7 | 1.21× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 7,208.4 | 1.21× faster |
| Output reuse: stack | 512 × 3, float64 | 6,154.1 | 5,041.7 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,783.3 | 5,543.8 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 542.0 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.4 | 616.7 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,745.4 | 1,419.0 | 1.23× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 666.0 | 541.0 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.5 | 1,792.0 | 1.23× faster |
| Array method: ravel | 3 elements | 97.5 | 79.1 | 1.23× faster |
| Array method: ravel | 1,024 elements | 97.5 | 79.1 | 1.23× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.8 | 137.5 | 1.24× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.5 | 329.1 | 1.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,541.5 | 3,625.0 | 1.25× faster |
| right shift | 1,024 elements | 491.9 | 390.4 | 1.26× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 1,812.5 | 1.26× faster |
| fromiter | 1,024 elements | 11,819.2 | 9,319.2 | 1.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.0 | 2,291.0 | 1.27× faster |
| ptp | 1,024 elements | 1,512.7 | 1,187.7 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,542.0 | 3,562.5 | 1.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 458.0 | 1.28× faster |
| Arguments: fromiter count | 512 Python integers | 6,100.0 | 4,779.1 | 1.28× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,368.7 | 1,070.9 | 1.28× faster |
| mod | 1,024 elements | 5,231.4 | 4,064.4 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 2,291.5 | 1.29× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 1,834.0 | 1.29× faster |
| remainder | 1,024 elements | 5,227.5 | 4,033.2 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 208.3 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 89.6 | 1.30× faster |
| logical and | 1,024 elements | 1,062.3 | 815.5 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,958.0 | 2,270.5 | 1.30× faster |
| Output reuse: arcsin | 8 × 3, float64 | 358.3 | 275.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 135.0 | 103.5 | 1.30× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.6 | 318.8 | 1.31× faster |
| operator.right shift | 1,024 elements | 504.4 | 385.9 | 1.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 2,292.0 | 1.31× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 791.0 | 1.32× faster |
| Output reuse: square | 512 × 3, float64 | 435.4 | 329.2 | 1.32× faster |
| Array method: reshape | 1,024 elements | 143.4 | 108.4 | 1.32× faster |
| concatenate | 3 elements | 388.1 | 292.5 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,542.0 | 3,416.5 | 1.33× faster |
| Output reuse: log1p | 8 × 3, float64 | 343.7 | 258.3 | 1.33× faster |
| squeeze | 1 × 3 | 193.3 | 145.0 | 1.33× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.6 | 312.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,395.5 | 1,792.0 | 1.34× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,395.5 | 1,792.0 | 1.34× faster |
| Output reuse: arctan | 8 × 3, float64 | 329.2 | 245.8 | 1.34× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 241.7 | 1.34× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,570.9 | 11,562.6 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.0 | 1,792.0 | 1.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 1,792.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 3,334.0 | 1.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,125.0 | 833.0 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,614.6 | 11,558.3 | 1.35× faster |
| zeros | 1,024 elements | 239.2 | 176.8 | 1.35× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 187.5 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,479.6 | 1,089.4 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,875.0 | 11,600.0 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.0 | 1.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 1,750.0 | 1.38× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 216.7 | 1.38× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 189.6 | 1.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 814.6 | 587.5 | 1.39× faster |
| concatenate | 1,024 elements | 692.1 | 497.3 | 1.39× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 818.7 | 587.5 | 1.39× faster |
| Output reuse: right shift | 512 × 3, int64 | 645.8 | 462.5 | 1.40× faster |
| Output reuse: log2 | 8 × 3, float64 | 314.6 | 225.0 | 1.40× faster |
| float64 | scalar 1,024 | 86.0 | 61.5 | 1.40× faster |
| Output reuse: log10 | 8 × 3, float64 | 325.0 | 231.3 | 1.41× faster |
| Output reuse: log | 8 × 3, float64 | 316.6 | 225.0 | 1.41× faster |
| Output reuse: expm1 | 8 × 3, float64 | 316.6 | 225.0 | 1.41× faster |
| float64 | scalar 3 | 87.5 | 62.1 | 1.41× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,125.0 | 1.41× faster |
| integer maximum | 1,024 elements, int64 | 509.7 | 358.6 | 1.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,709.0 | 3,312.5 | 1.42× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,062.5 | 2,145.5 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 2,042.0 | 1.43× faster |
| integer minimum | 1,024 elements, int64 | 510.1 | 357.0 | 1.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.5 | 2,125.0 | 1.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 2,125.0 | 1.43× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,395.5 | 1,667.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,645.5 | 3,208.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 2,042.0 | 1.45× faster |
| Output reuse: round | 512 × 3, float64 | 804.2 | 554.1 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,057.2 | 1,412.6 | 1.46× faster |
| bincount | 1,024 elements | 1,550.0 | 1,064.0 | 1.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,708.5 | 3,209.0 | 1.47× faster |
| sqrt | 1,024 elements | 593.6 | 402.6 | 1.47× faster |
| Output reuse: divmod | 8 × 3, float64 | 825.0 | 558.3 | 1.48× faster |
| sqrt out | 512 elements | 425.0 | 287.5 | 1.48× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 295.8 | 1.48× faster |
| nvarray | 1,024 elements | 239.1 | 161.0 | 1.49× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,459.0 | 1.49× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.7 | 229.1 | 1.49× faster |
| integer floor divide | 1,024 elements, int64 | 1,608.5 | 1,077.7 | 1.49× faster |
| atleast 1d | 1,024 elements | 161.9 | 108.3 | 1.49× faster |
| atleast 1d | 3 elements | 161.9 | 108.1 | 1.50× faster |
| Output reuse: signbit | 512 × 3, float64 | 381.2 | 254.2 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,733.3 | 2,485.5 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 166.0 | 1.51× faster |
| operator.floordiv | 1,024 elements | 1,616.6 | 1,073.4 | 1.51× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,709.0 | 1,791.5 | 1.51× faster |
| frombuffer.writable | 3 elements | 143.5 | 94.8 | 1.51× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,209.0 | 1,459.0 | 1.51× faster |
| frombuffer.writable | 1,024 elements | 143.3 | 94.6 | 1.51× faster |
| Output reuse: radians | 8 × 3, float64 | 268.8 | 177.0 | 1.52× faster |
| flip | 3 elements | 265.8 | 175.0 | 1.52× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 216.7 | 1.52× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 216.6 | 1.52× faster |
| Array method: reshape | 3 elements | 143.4 | 94.3 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 1,479.5 | 1.52× faster |
| flip | 1,024 elements | 266.7 | 175.2 | 1.52× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,229.5 | 1,459.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,375.0 | 7,416.5 | 1.53× faster |
| Output reuse: sign | 512 × 3, float64 | 1,035.4 | 675.0 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,792.0 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,666.0 | 5,645.5 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,646.0 | 5,625.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,459.0 | 2,250.0 | 1.54× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 834.0 | 542.0 | 1.54× faster |
| amax | 1,024 elements | 917.0 | 595.6 | 1.54× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 541.0 | 1.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,917.0 | 5,791.0 | 1.54× faster |
| amin | 1,024 elements | 916.2 | 594.4 | 1.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,459.0 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,375.0 | 7,375.0 | 1.54× faster |
| repeat | 1,024 elements | 1,268.8 | 822.1 | 1.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,020.5 | 5,833.0 | 1.55× faster |
| operator.divmod | 1,024 elements | 2,247.7 | 1,453.2 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,833.0 | 7,625.0 | 1.55× faster |
| integer divmod | 1,024 elements, int64 | 2,240.3 | 1,442.9 | 1.55× faster |
| Output reuse: fmax | 512 × 3, float64 | 818.7 | 527.0 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,792.0 | 7,583.0 | 1.56× faster |
| prod | 1,024 elements | 2,152.1 | 1,383.7 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.0 | 1,792.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 1,792.0 | 1.56× faster |
| Output reuse: negative | 512 × 3, float64 | 441.6 | 283.3 | 1.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 2,083.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 2,083.0 | 1.56× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 525.0 | 1.56× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 292.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,542.0 | 2,250.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,083.5 | 1,958.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,250.0 | 7,125.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,354.5 | 7,187.5 | 1.58× faster |
| add | 1,024 elements | 457.2 | 288.8 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,562.0 | 2,250.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 204.2 | 1.59× faster |
| iterable | 1,024 elements | 95.2 | 59.8 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 1,333.0 | 1.59× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 195.8 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,812.0 | 7,395.5 | 1.60× faster |
| Arguments: fromiter count | 8 Python integers | 443.8 | 277.1 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,750.0 | 7,333.5 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,104.5 | 1,312.5 | 1.60× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 895.8 | 558.3 | 1.60× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 158.4 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,166.0 | 6,333.0 | 1.61× faster |
| iterable | 3 elements | 96.0 | 59.6 | 1.61× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 279.2 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 1,833.0 | 1.61× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,500.0 | 6,500.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 541.5 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,166.0 | 1,958.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,458.0 | 6,458.5 | 1.62× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 270.5 | 167.0 | 1.62× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 270.5 | 167.0 | 1.62× faster |
| Output reuse: invert | 512 × 3, int64 | 433.3 | 266.7 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,979.5 | 1,833.0 | 1.63× faster |
| Output reuse: power | 8 × 3, float64 | 579.2 | 356.3 | 1.63× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.6 | 270.8 | 1.63× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,583.0 | 1,583.0 | 1.63× faster |
| Output reuse: rint | 512 × 3, float64 | 435.4 | 266.7 | 1.63× faster |
| var | 1,024 elements | 5,144.2 | 3,151.0 | 1.63× faster |
| isfinite | 1,024 elements | 378.3 | 231.7 | 1.63× faster |
| in-place mod | 1,024 elements | 2,041.0 | 1,250.0 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,208.0 | 6,250.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,834.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,833.5 | 1.64× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 266.7 | 1.64× faster |
| subtract | 1,024 elements | 457.1 | 278.6 | 1.64× faster |
| ndim | 3 elements | 120.6 | 73.3 | 1.65× faster |
| multiply | 1,024 elements | 458.4 | 278.1 | 1.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,229.5 | 1,959.0 | 1.65× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 417.0 | 1.65× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 687.5 | 417.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,229.5 | 1,958.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,542.0 | 2,750.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 1,791.0 | 1.65× faster |
| empty | 1,024 elements | 146.8 | 88.8 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,583.0 | 2,750.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 834.0 | 500.0 | 1.67× faster |
| Array method: flatten | 1,024 elements | 336.4 | 201.1 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 404.2 | 1.68× faster |
| var | 3 elements | 4,380.0 | 2,605.0 | 1.68× faster |
| square | 3 elements | 236.7 | 140.2 | 1.69× faster |
| pow | 3 elements | 273.6 | 162.0 | 1.69× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,133.3 | 1,262.5 | 1.69× faster |
| power | 3 elements | 273.6 | 161.9 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 1,928.2 | 1,140.6 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,750.0 | 1.69× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 542.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 1,792.0 | 1.70× faster |
| nvarray | 3 elements | 127.5 | 75.1 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,181.3 | 1,283.3 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 416.5 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 1,542.0 | 1.70× faster |
| frombuffer | 3 elements | 160.2 | 94.0 | 1.70× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 183.3 | 1.70× faster |
| square | 1,024 elements | 405.8 | 237.9 | 1.71× faster |
| array | 3 elements | 225.5 | 131.5 | 1.71× faster |
| empty | 3 elements | 120.3 | 70.0 | 1.72× faster |
| ndim | 1,024 elements | 120.4 | 70.0 | 1.72× faster |
| frombuffer | 1,024 elements | 159.8 | 92.7 | 1.72× faster |
| zeros | 3 elements | 127.5 | 73.9 | 1.73× faster |
| Array method: copy | 1,024 elements | 337.6 | 195.6 | 1.73× faster |
| diagonal | 1 × 3 | 397.5 | 230.2 | 1.73× faster |
| diagonal | 32 × 32 | 396.9 | 229.6 | 1.73× faster |
| sin out | 8 elements | 266.7 | 154.1 | 1.73× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,848.5 | 1,066.3 | 1.73× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 479.5 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,416.0 | 5,416.0 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,458.0 | 5,437.5 | 1.74× faster |
| isinf | 1,024 elements | 387.9 | 222.9 | 1.74× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 729.1 | 418.8 | 1.74× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 645.9 | 370.9 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 291.0 | 167.0 | 1.74× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,723.1 | 15,909.6 | 1.74× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 654.2 | 375.0 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.5 | 167.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 167.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,521.0 | 2,584.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,208.0 | 1,833.0 | 1.75× faster |
| integer mod | 1,024 elements, int64 | 1,838.7 | 1,050.5 | 1.75× faster |
| integer remainder | 1,024 elements, int64 | 1,838.8 | 1,046.8 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,812.5 | 5,583.5 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,791.0 | 5,562.5 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,625.0 | 2,625.0 | 1.76× faster |
| where(condition): 2d | 8 × 2 | 433.4 | 245.8 | 1.76× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 654.1 | 370.9 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,167.0 | 1,792.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,791.5 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,542.0 | 1,437.5 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,812.5 | 1.77× faster |
| where(condition): 1d | 8 elements | 258.4 | 145.8 | 1.77× faster |
| Arguments: take clip | 8 × 3, float64 | 725.0 | 408.3 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 187.5 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| fromiter | 3 elements | 353.1 | 198.5 | 1.78× faster |
| interp | 1,024 elements | 4,942.1 | 2,771.9 | 1.78× faster |
| array split | 1,024 elements | 3,495.8 | 1,960.6 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,889.5 | 1,616.7 | 1.79× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,629.2 | 17,135.4 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,979.5 | 1,666.0 | 1.79× faster |
| trunc | 3 elements | 238.1 | 133.1 | 1.79× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 395.5 | 1.79× faster |
| linalg.norm | 1,024 elements | 817.2 | 456.1 | 1.79× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,020.8 | 5,591.7 | 1.79× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,887.5 | 1,610.4 | 1.79× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,247.9 | 695.9 | 1.79× faster |
| Array method: flatten | 3 elements | 172.5 | 96.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 539.6 | 300.0 | 1.80× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 145.8 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,229.5 | 1,792.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.0 | 1.80× faster |
| around.decimals | 1,024 elements | 1,983.5 | 1,098.3 | 1.81× faster |
| round.decimals | 1,024 elements | 1,989.0 | 1,100.0 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,750.0 | 1.81× faster |
| trunc | 1,024 elements | 406.9 | 224.8 | 1.81× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 459.0 | 1.81× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 229.5 | 1.82× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.9 | 533.4 | 1.82× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.9 | 533.3 | 1.82× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 141.7 | 1.82× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 141.6 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 479.5 | 1.82× faster |
| isnan | 1,024 elements | 403.8 | 221.2 | 1.83× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 287.5 | 1.83× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,142.2 | 1,715.8 | 1.83× faster |
| Array method: copy | 3 elements | 169.4 | 92.5 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 1,750.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 375.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 375.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 375.0 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,250.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.2 | 356.3 | 1.84× faster |
| sqrt out | 8 elements | 245.8 | 133.3 | 1.84× faster |
| Output reuse: positive | 8 × 3, float64 | 262.5 | 141.7 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,709.0 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 2,959.0 | 1.86× faster |
| arange | 1,024 elements | 427.6 | 229.5 | 1.86× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,266.7 | 16,779.2 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 1,917.0 | 1.87× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 304.2 | 162.5 | 1.87× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,545.9 | 825.0 | 1.87× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 133.4 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 133.4 | 1.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 937.5 | 500.0 | 1.88× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 133.3 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 354.5 | 1.88× faster |
| nanmin | 1,024 elements, finite/NaN | 1,617.1 | 859.6 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 354.5 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| nanmax | 1,024 elements, finite/NaN | 1,620.0 | 857.9 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 354.1 | 187.5 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.5 | 1,500.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,166.5 | 6,958.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,375.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 2,375.0 | 1.89× faster |
| split | 1,024 elements | 3,803.3 | 2,006.0 | 1.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 395.5 | 1.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 395.5 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 417.0 | 1.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,812.5 | 1,479.5 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 416.0 | 1.90× faster |
| Output reuse: clip | 512 × 3, float64 | 2,229.2 | 1,170.9 | 1.90× faster |
| Output reuse: invert | 8 × 3, int64 | 254.1 | 133.4 | 1.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,500.0 | 7,083.5 | 1.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,500.0 | 7,083.0 | 1.91× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 275.0 | 1.91× faster |
| squared distance | 1,024 elements | 981.9 | 513.2 | 1.91× faster |
| dot | 1,024 elements | 507.0 | 264.0 | 1.92× faster |
| Output reuse: isnan | 8 × 3, float64 | 256.3 | 133.3 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 1,625.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 1,625.0 | 1.92× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 312.5 | 162.5 | 1.92× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,229.0 | 6,875.0 | 1.92× faster |
| mod | 3 elements | 270.1 | 140.2 | 1.93× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,542.0 | 2,875.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,854.0 | 1,479.5 | 1.93× faster |
| atleast 2d | 3 elements | 307.5 | 159.4 | 1.93× faster |
| remainder | 3 elements | 270.7 | 140.2 | 1.93× faster |
| copysign | 3 elements | 257.7 | 133.3 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,625.0 | 1,875.0 | 1.93× faster |
| left shift | 1,024 elements | 462.8 | 239.3 | 1.93× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 133.3 | 1.94× faster |
| atleast 2d | 1,024 elements | 308.3 | 158.7 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.0 | 1,458.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 1,458.0 | 1.94× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 729.5 | 375.0 | 1.95× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 154.2 | 1.95× faster |
| size | 3 elements | 144.4 | 74.2 | 1.95× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 308.3 | 1.95× faster |
| rint | 1,024 elements | 399.8 | 205.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,291.5 | 1,687.5 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 840.8 | 430.8 | 1.95× faster |
| Output reuse: take | 8 × 3, float64 | 1,025.0 | 525.0 | 1.95× faster |
| size | 1,024 elements | 144.6 | 74.0 | 1.95× faster |
| bincount | 3 elements | 236.7 | 120.8 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,270.5 | 1,667.0 | 1.96× faster |
| bitwise and | 1,024 elements | 451.5 | 230.0 | 1.96× faster |
| integer subtract | 1,024 elements, int64 | 448.9 | 228.4 | 1.97× faster |
| bitwise or | 1,024 elements | 452.1 | 229.9 | 1.97× faster |
| Arguments: take wrap | 8 × 3, float64 | 745.8 | 379.2 | 1.97× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,704.2 | 17,133.3 | 1.97× faster |
| bitwise xor | 1,024 elements | 451.0 | 229.0 | 1.97× faster |
| integer add | 1,024 elements, int64 | 451.4 | 229.2 | 1.97× faster |
| add | 3 elements | 259.0 | 131.5 | 1.97× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.0 | 1,500.0 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,584.0 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,125.0 | 1,583.0 | 1.97× faster |
| ceil | 1,024 elements | 402.0 | 203.5 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,084.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| subtract | 3 elements | 257.3 | 129.9 | 1.98× faster |
| empty like | 3 elements | 177.5 | 89.6 | 1.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,895.5 | 6,500.0 | 1.98× faster |
| fabs | 3 elements | 235.2 | 118.5 | 1.98× faster |
| Output reuse: subtract | 512 × 3, float64 | 604.2 | 304.2 | 1.99× faster |
| Output reuse: multiply | 512 × 3, float64 | 604.2 | 304.2 | 1.99× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.5 | 1,500.0 | 1.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,187.5 | 1,604.5 | 1.99× faster |
| array split | 3 elements | 3,048.5 | 1,534.0 | 1.99× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 334.0 | 1.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 334.0 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 209.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 209.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 334.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 334.0 | 2.00× faster |
| squared length | 1,024 elements | 524.6 | 262.7 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.5 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 354.5 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 354.5 | 2.00× faster |
| fmin | 3 elements | 267.9 | 134.0 | 2.00× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 566.6 | 283.4 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,917.0 | 2,959.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.5 | 1,729.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,250.0 | 6,625.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,166.0 | 1,583.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,041.5 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 834.0 | 417.0 | 2.00× faster |
| in-place power | 3 elements | 250.0 | 125.0 | 2.00× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 475.0 | 237.5 | 2.00× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 475.0 | 237.5 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 1,020.5 | 2.00× faster |
| Arguments: bincount weights | 512 elements | 1,635.4 | 816.6 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,291.0 | 6,625.0 | 2.01× faster |
| invert | 1,024 elements | 398.0 | 198.2 | 2.01× faster |
| normalize | 1,024 elements | 1,490.0 | 741.8 | 2.01× faster |
| interp.periodic | 1,024 elements | 22,120.2 | 11,009.0 | 2.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,937.5 | 6,417.0 | 2.02× faster |
| where(condition): 2d | 512 × 2 | 4,441.7 | 2,200.0 | 2.02× faster |
| signbit | 1,024 elements | 355.2 | 175.8 | 2.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,958.0 | 1,958.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,541.0 | 1,750.0 | 2.02× faster |
| floor | 1,024 elements | 402.1 | 198.7 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,750.0 | 2.02× faster |
| operator.left shift | 1,024 elements | 474.8 | 234.5 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,209.0 | 1,584.0 | 2.03× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 481.3 | 237.5 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 1,500.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,959.0 | 1,459.0 | 2.03× faster |
| fmax | 3 elements | 267.3 | 131.7 | 2.03× faster |
| multiply | 3 elements | 263.4 | 129.5 | 2.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,167.0 | 2.04× faster |
| arcsinh | 3 elements | 252.7 | 124.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 1,000.0 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,937.5 | 1,437.5 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 575.0 | 281.3 | 2.04× faster |
| integer positive | 1,024 elements, int64 | 398.4 | 194.8 | 2.05× faster |
| absolute | 1,024 elements | 404.6 | 197.7 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 834.0 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.5 | 833.0 | 2.05× faster |
| bitwise not | 1,024 elements | 400.8 | 195.4 | 2.05× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 770.5 | 375.0 | 2.05× faster |
| integer less | 1,024 elements, int64 | 434.3 | 211.3 | 2.06× faster |
| integer less equal | 1,024 elements, int64 | 434.6 | 211.4 | 2.06× faster |
| integer absolute | 1,024 elements, int64 | 407.2 | 197.6 | 2.06× faster |
| integer operator.subtract | 1,024 elements, int64 | 460.0 | 223.1 | 2.06× faster |
| rad2deg | 3 elements | 229.9 | 111.4 | 2.06× faster |
| operator.xor | 1,024 elements | 465.8 | 225.7 | 2.06× faster |
| integer multiply | 1,024 elements, int64 | 726.4 | 351.9 | 2.06× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 687.5 | 333.0 | 2.06× faster |
| integer abs | 1,024 elements, int64 | 405.6 | 196.2 | 2.07× faster |
| abs | 1,024 elements | 410.4 | 198.5 | 2.07× faster |
| copy | 1,024 elements | 448.5 | 216.9 | 2.07× faster |
| bitwise invert | 1,024 elements | 406.4 | 196.5 | 2.07× faster |
| matmul | 1,024 elements | 654.9 | 316.6 | 2.07× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,254.2 | 1,089.6 | 2.07× faster |
| degrees | 3 elements | 230.8 | 111.5 | 2.07× faster |
| integer equal | 1,024 elements, int64 | 434.9 | 210.1 | 2.07× faster |
| deg2rad | 3 elements | 229.6 | 110.9 | 2.07× faster |
| integer greater equal | 1,024 elements, int64 | 437.4 | 211.2 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| integer greater | 1,024 elements, int64 | 437.5 | 211.2 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| arange | 3 elements | 259.0 | 124.6 | 2.08× faster |
| integer negative | 1,024 elements, int64 | 403.4 | 193.8 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 500.0 | 2.08× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 467.1 | 223.9 | 2.09× faster |
| integer operator.add | 1,024 elements, int64 | 464.8 | 222.5 | 2.09× faster |
| radians | 3 elements | 229.8 | 110.0 | 2.09× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 467.4 | 223.7 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 958.0 | 458.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,708.5 | 2,250.0 | 2.09× faster |
| Output reuse: fabs | 8 × 3, float64 | 279.1 | 133.3 | 2.09× faster |
| integer not equal | 1,024 elements, int64 | 443.7 | 211.6 | 2.10× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.2 | 168.8 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,646.0 | 2,208.0 | 2.10× faster |
| arcsin | 3 elements | 241.2 | 114.4 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| negative | 1,024 elements | 409.6 | 193.9 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 354.5 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 354.5 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,750.0 | 2.12× faster |
| Arguments: index range | 512 × 3, float64 | 17,166.7 | 8,075.0 | 2.13× faster |
| split | 3 elements | 3,355.2 | 1,578.1 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 959.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 709.0 | 333.0 | 2.13× faster |
| Array protocol: pickle | 3 int64 elements | 2,869.1 | 1,347.2 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,206.3 | 1,975.0 | 2.13× faster |
| integer operator.equal | 1,024 elements, int64 | 448.0 | 210.3 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.0 | 958.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 312.5 | 2.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 312.5 | 2.13× faster |
| integer operator.multiply | 1,024 elements, int64 | 741.5 | 347.1 | 2.14× faster |
| floor divide | 3 elements | 268.5 | 125.5 | 2.14× faster |
| inner | 1,024 elements | 612.7 | 286.3 | 2.14× faster |
| logical xor | 3 elements | 258.0 | 120.4 | 2.14× faster |
| integer operator.less | 1,024 elements, int64 | 447.5 | 208.8 | 2.14× faster |
| 3D vector subtraction | pre-existing rows | 270.4 | 126.1 | 2.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 448.8 | 208.9 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,709.0 | 5,437.5 | 2.15× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.1 | 350.0 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 792.0 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,416.5 | 5,291.5 | 2.16× faster |
| rint | 3 elements | 230.6 | 106.7 | 2.16× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 604.1 | 279.2 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,729.5 | 5,417.0 | 2.17× faster |
| log1p | 3 elements | 240.4 | 111.0 | 2.17× faster |
| integer operator.greater equal | 1,024 elements, int64 | 452.7 | 208.7 | 2.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,814.5 | 835.5 | 2.17× faster |
| integer operator.greater | 1,024 elements, int64 | 453.5 | 208.7 | 2.17× faster |
| 2D vector subtraction | pre-existing rows | 268.5 | 123.5 | 2.17× faster |
| 3D vector component-wise multiplication | pre-existing rows | 273.3 | 125.5 | 2.18× faster |
| Array method: astype | 3 elements | 217.0 | 99.6 | 2.18× faster |
| log2 | 3 elements | 239.4 | 109.8 | 2.18× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 227.9 | 104.5 | 2.18× faster |
| 3D vector addition | pre-existing rows | 273.5 | 125.4 | 2.18× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.3 | 209.2 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,458.0 | 5,250.0 | 2.18× faster |
| logical or | 3 elements | 261.4 | 119.6 | 2.19× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 729.5 | 333.5 | 2.19× faster |
| expm1 | 3 elements | 239.8 | 109.6 | 2.19× faster |
| sign | 1,024 elements | 978.3 | 446.6 | 2.19× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 729.5 | 333.0 | 2.19× faster |
| Output reuse: right shift | 8 × 3, int64 | 470.9 | 214.6 | 2.19× faster |
| 2D vector addition | pre-existing rows | 272.7 | 124.0 | 2.20× faster |
| 2D vector component-wise multiplication | pre-existing rows | 271.6 | 123.4 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.5 | 208.0 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 459.0 | 208.0 | 2.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,002.1 | 454.1 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 1,208.0 | 2.21× faster |
| log | 3 elements | 239.6 | 108.5 | 2.21× faster |
| fmin.different | 3 elements | 242.1 | 109.4 | 2.21× faster |
| exp | 3 elements | 237.7 | 107.3 | 2.22× faster |
| squeeze | 1 × 16 × 64 | 201.2 | 90.8 | 2.22× faster |
| sinh | 3 elements | 240.2 | 108.3 | 2.22× faster |
| integer operator.positive | 1,024 elements, int64 | 413.0 | 186.1 | 2.22× faster |
| unique | 1,024 elements | 13,667.9 | 6,153.9 | 2.22× faster |
| integer operator.absolute | 1,024 elements, int64 | 417.4 | 187.9 | 2.22× faster |
| Output reuse: left shift | 8 × 3, int64 | 472.9 | 212.5 | 2.23× faster |
| arctan | 3 elements | 242.7 | 109.0 | 2.23× faster |
| log10 | 3 elements | 241.7 | 108.3 | 2.23× faster |
| Array method: all | 1,024 elements | 1,050.4 | 469.6 | 2.24× faster |
| Output reuse: vecdot | 8 × 3, float64 | 591.7 | 264.5 | 2.24× faster |
| integer operator.invert | 1,024 elements, int64 | 416.1 | 185.9 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,708.5 | 5,208.5 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 333.5 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 333.5 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,687.5 | 750.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| empty like | 1,024 elements | 205.0 | 91.0 | 2.25× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 286.7 | 127.1 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,375.0 | 5,042.0 | 2.26× faster |
| integer operator.negative | 1,024 elements, int64 | 417.8 | 184.8 | 2.26× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 312.5 | 2.27× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 708.0 | 312.5 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,708.0 | 5,167.0 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 458.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,417.0 | 5,020.5 | 2.27× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,340.6 | 16,401.5 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,042.0 | 2.28× faster |
| operator.matmul | 1,024 elements | 666.5 | 292.3 | 2.28× faster |
| in-place right shift | 1,024 elements | 666.0 | 291.0 | 2.29× faster |
| Output reuse: var | 512 × 3, float64 | 12,987.5 | 5,666.7 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,292.0 | 1,000.0 | 2.29× faster |
| true divide | 3 elements | 251.6 | 109.6 | 2.30× faster |
| Arguments: tobytes order | 8 × 3, float64 | 258.4 | 112.5 | 2.30× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,231.3 | 8,793.8 | 2.30× faster |
| shape | 1,024 elements | 137.7 | 59.8 | 2.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 416.0 | 2.30× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,112.5 | 916.7 | 2.30× faster |
| divide | 3 elements | 252.6 | 109.6 | 2.30× faster |
| shape | 3 elements | 137.9 | 59.6 | 2.31× faster |
| vstack | 1,024 elements | 1,467.1 | 631.5 | 2.32× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 895.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.0 | 1,000.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,854.5 | 2.34× faster |
| Arguments: var correction | 512 × 3, float64 | 12,983.3 | 5,539.5 | 2.34× faster |
| integer true divide | 1,024 elements, int64 | 1,597.6 | 680.4 | 2.35× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,916.0 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 354.5 | 2.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,987.5 | 5,525.0 | 2.35× faster |
| integer divide | 1,024 elements, int64 | 1,598.5 | 680.0 | 2.35× faster |
| Output reuse: divide | 8 × 3, float64 | 391.7 | 166.6 | 2.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,079.2 | 5,554.1 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 1,750.0 | 2.36× faster |
| arctan2 | 3 elements | 266.6 | 113.1 | 2.36× faster |
| operator.divmod | 3 elements | 618.6 | 262.3 | 2.36× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 2,291.0 | 2.36× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 334.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.5 | 2.37× faster |
| signbit | 3 elements | 233.1 | 98.1 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 1,750.0 | 2.38× faster |
| Output reuse: std | 512 × 3, float64 | 13,502.1 | 5,668.7 | 2.38× faster |
| Output reuse: add | 8 × 3, float64 | 397.9 | 166.7 | 2.39× faster |
| isinf | 3 elements | 239.2 | 100.2 | 2.39× faster |
| copy | 3 elements | 281.5 | 117.7 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 209.0 | 2.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,602.8 | 669.6 | 2.39× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,037.5 | 433.3 | 2.39× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,258.3 | 525.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| where | 1,024 elements | 1,047.2 | 436.5 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 312.5 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 312.5 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 1,750.0 | 2.40× faster |
| Output reuse: hypot | 8 × 3, float64 | 441.7 | 183.4 | 2.41× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,037.5 | 429.2 | 2.42× faster |
| distance | 1,024 elements | 1,336.2 | 551.4 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 1,083.0 | 2.42× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,729.5 | 1,125.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,062.5 | 2.43× faster |
| integer divmod | 3 elements, int64 | 607.5 | 249.7 | 2.43× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,462.4 | 5,529.2 | 2.43× faster |
| Arguments: std correction | 512 × 3, float64 | 13,487.5 | 5,535.5 | 2.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 1,708.0 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,542.0 | 3,500.0 | 2.44× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,750.0 | 1,125.0 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.5 | 834.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,042.0 | 3,687.5 | 2.45× faster |
| isfinite | 3 elements | 242.9 | 99.0 | 2.45× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,610.4 | 5,543.7 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,666.0 | 3,520.5 | 2.46× faster |
| Output reuse: minimum | 8 × 3, float64 | 410.4 | 166.6 | 2.46× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.8 | 241.7 | 2.47× faster |
| Output reuse: maximum | 8 × 3, float64 | 406.3 | 164.6 | 2.47× faster |
| integer pow | 3 elements, int64 | 255.8 | 103.5 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,062.0 | 3,666.5 | 2.47× faster |
| integer power | 3 elements, int64 | 256.0 | 103.5 | 2.47× faster |
| transpose | 16 × 64 | 237.7 | 96.0 | 2.48× faster |
| transpose | 1 × 3 | 237.1 | 95.6 | 2.48× faster |
| unravel index | 3 elements | 467.3 | 188.3 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,520.5 | 1,416.0 | 2.49× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.1 | 162.5 | 2.49× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.2 | 162.5 | 2.49× faster |
| Arguments: interp period | 512 elements | 9,450.0 | 3,797.9 | 2.49× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,437.5 | 979.5 | 2.49× faster |
| maximum | 3 elements | 261.6 | 104.9 | 2.49× faster |
| column stack | 1,024 elements | 1,862.5 | 746.7 | 2.49× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,404.2 | 562.5 | 2.50× faster |
| isnan | 3 elements | 243.5 | 97.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,542.0 | 1,416.0 | 2.50× faster |
| minimum | 3 elements | 261.9 | 104.7 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| Output reuse: round | 8 × 3, float64 | 616.7 | 245.9 | 2.51× faster |
| Output reuse: multiply | 8 × 3, float64 | 408.4 | 162.5 | 2.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,041.0 | 1,208.0 | 2.52× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.2 | 160.5 | 2.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 1,042.0 | 2.52× faster |
| Arguments: astype dtype | 8 × 3, float64 | 241.7 | 95.9 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,208.0 | 875.0 | 2.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,104.5 | 833.0 | 2.53× faster |
| sin | 3 elements | 235.8 | 93.2 | 2.53× faster |
| cos | 3 elements | 233.6 | 92.2 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 312.5 | 2.53× faster |
| unique: return counts | 512 elements | 7,556.3 | 2,979.1 | 2.54× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,166.0 | 2.54× faster |
| arccos | 3 elements | 236.1 | 93.0 | 2.54× faster |
| hypot | 3 elements | 258.7 | 101.9 | 2.54× faster |
| Arguments: reshape copy | 512 × 3, float64 | 933.3 | 366.6 | 2.55× faster |
| logical and | 3 elements | 260.7 | 102.4 | 2.55× faster |
| ceil | 3 elements | 231.3 | 90.7 | 2.55× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.1 | 158.3 | 2.55× faster |
| count nonzero | 3 elements | 167.1 | 65.4 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,583.0 | 1,791.0 | 2.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 854.5 | 333.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| nonzero | 3 elements | 337.9 | 131.5 | 2.57× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,479.1 | 575.0 | 2.57× faster |
| where(condition): 1d | 512 elements | 1,093.8 | 425.0 | 2.57× faster |
| integer floor divide | 3 elements, int64 | 255.7 | 99.0 | 2.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,250.0 | 2,417.0 | 2.59× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.2 | 156.3 | 2.59× faster |
| tan | 3 elements | 236.4 | 91.4 | 2.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,833.0 | 708.5 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 541.0 | 209.0 | 2.59× faster |
| sign | 3 elements | 236.5 | 91.3 | 2.59× faster |
| integer positive | 3 elements, int64 | 230.3 | 88.9 | 2.59× faster |
| floor | 3 elements | 233.3 | 90.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,541.0 | 1,750.0 | 2.59× faster |
| integer negative | 3 elements, int64 | 228.3 | 87.9 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 208.5 | 2.60× faster |
| integer not equal | 3 elements, int64 | 257.1 | 98.9 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,167.0 | 833.0 | 2.60× faster |
| integer mod | 3 elements, int64 | 257.3 | 98.8 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 208.0 | 2.61× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,956.3 | 2,666.7 | 2.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,937.5 | 1,125.0 | 2.61× faster |
| right shift | 3 elements | 255.4 | 97.8 | 2.61× faster |
| bitwise invert | 3 elements | 229.4 | 87.7 | 2.62× faster |
| integer remainder | 3 elements, int64 | 257.6 | 98.3 | 2.62× faster |
| not equal | 3 elements | 264.4 | 100.7 | 2.63× faster |
| result type | 3 elements | 134.2 | 51.1 | 2.63× faster |
| integer less equal | 3 elements, int64 | 259.0 | 98.6 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 333.0 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 333.0 | 2.63× faster |
| integer greater equal | 3 elements, int64 | 259.1 | 98.6 | 2.63× faster |
| 3D vector component-wise division | pre-existing rows | 265.5 | 100.9 | 2.63× faster |
| result type | 1,024 elements | 134.5 | 51.1 | 2.63× faster |
| integer abs | 3 elements, int64 | 230.3 | 87.4 | 2.64× faster |
| integer less | 3 elements, int64 | 259.8 | 98.5 | 2.64× faster |
| integer equal | 3 elements, int64 | 259.6 | 98.4 | 2.64× faster |
| positive | 3 elements | 233.8 | 88.6 | 2.64× faster |
| integer add | 3 elements, int64 | 256.2 | 97.0 | 2.64× faster |
| column stack | 3 elements | 1,065.8 | 403.5 | 2.64× faster |
| bitwise not | 3 elements | 232.0 | 87.8 | 2.64× faster |
| integer greater | 3 elements, int64 | 258.8 | 97.8 | 2.65× faster |
| invert | 3 elements | 232.1 | 87.7 | 2.65× faster |
| integer absolute | 3 elements, int64 | 231.7 | 87.4 | 2.65× faster |
| unravel index | 1,024 elements | 1,874.8 | 707.1 | 2.65× faster |
| copysign | 1,024 elements | 701.9 | 264.6 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,084.0 | 2,292.0 | 2.65× faster |
| left shift | 3 elements | 255.4 | 96.2 | 2.65× faster |
| integer maximum | 3 elements, int64 | 256.5 | 96.6 | 2.66× faster |
| Output reuse: mean | 512 × 3, float64 | 5,247.9 | 1,975.0 | 2.66× faster |
| bitwise or | 3 elements | 258.9 | 97.4 | 2.66× faster |
| bitwise xor | 3 elements | 256.3 | 96.4 | 2.66× faster |
| bitwise and | 3 elements | 258.2 | 97.1 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.0 | 250.0 | 2.66× faster |
| isscalar | 3 elements | 470.2 | 176.5 | 2.66× faster |
| equal | 3 elements | 264.2 | 99.1 | 2.67× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,133.3 | 425.0 | 2.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 137.5 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| greater equal | 3 elements | 263.4 | 98.7 | 2.67× faster |
| integer multiply | 3 elements, int64 | 258.1 | 96.6 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,125.0 | 2,291.5 | 2.67× faster |
| searchsorted | 1,024 elements | 8,108.5 | 3,032.7 | 2.67× faster |
| isscalar | 1,024 elements | 470.4 | 175.8 | 2.68× faster |
| less | 3 elements | 264.3 | 98.7 | 2.68× faster |
| count nonzero | 1,024 elements | 519.0 | 193.7 | 2.68× faster |
| reshape | 1,024 elements | 405.8 | 151.3 | 2.68× faster |
| 2D vector component-wise division | pre-existing rows | 263.4 | 98.1 | 2.69× faster |
| integer subtract | 3 elements, int64 | 255.3 | 95.0 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 562.5 | 209.0 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,459.0 | 5,000.0 | 2.69× faster |
| greater | 3 elements | 263.5 | 97.8 | 2.69× faster |
| less equal | 3 elements | 264.4 | 98.1 | 2.70× faster |
| integer minimum | 3 elements, int64 | 257.8 | 95.5 | 2.70× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 833.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 708.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| integer operator.power | 3 elements, int64 | 265.1 | 97.8 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,827.1 | 672.9 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,500.0 | 4,959.0 | 2.72× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,208.3 | 443.8 | 2.72× faster |
| Array method: sum | 1,024 elements | 569.0 | 208.9 | 2.72× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 387.5 | 141.7 | 2.73× faster |
| logical not | 3 elements | 241.1 | 88.1 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,021.0 | 4,750.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,145.5 | 4,792.0 | 2.74× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 916.0 | 333.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.5 | 833.0 | 2.75× faster |
| round.decimals | 3 elements | 1,432.5 | 519.4 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,042.0 | 2.76× faster |
| diag | 32 elements | 917.1 | 331.5 | 2.77× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.8 | 341.7 | 2.77× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 812.5 | 2.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,712.5 | 616.7 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.5 | 375.0 | 2.78× faster |
| sqrt | 3 elements | 226.8 | 81.6 | 2.78× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| negative | 3 elements | 234.6 | 84.3 | 2.78× faster |
| operator.floordiv | 3 elements | 270.1 | 97.0 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 209.0 | 2.79× faster |
| 3D vector absolute value | pre-existing rows | 233.4 | 83.4 | 2.80× faster |
| integer operator.not equal | 3 elements, int64 | 271.5 | 97.0 | 2.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 312.5 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 979.5 | 2.81× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 283.4 | 2.81× faster |
| vstack | 3 elements | 1,146.5 | 408.1 | 2.81× faster |
| diff | 1,024 elements | 1,322.1 | 469.0 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 234.6 | 83.2 | 2.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 709.0 | 2.82× faster |
| absolute | 3 elements | 235.0 | 83.3 | 2.82× faster |
| integer operator.greater equal | 3 elements, int64 | 272.6 | 96.6 | 2.82× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 141.6 | 2.82× faster |
| integer operator.less | 3 elements, int64 | 272.7 | 96.5 | 2.83× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,720.8 | 608.4 | 2.83× faster |
| abs | 3 elements | 235.9 | 83.4 | 2.83× faster |
| integer operator.equal | 3 elements, int64 | 272.8 | 96.4 | 2.83× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 991.7 | 350.0 | 2.83× faster |
| integer operator.greater | 3 elements, int64 | 272.2 | 96.0 | 2.84× faster |
| integer operator.less equal | 3 elements, int64 | 273.4 | 96.3 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 1,042.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 1,084.0 | 2.84× faster |
| integer operator.power | 1,024 elements, int64 | 1,826.5 | 641.4 | 2.85× faster |
| integer pow | 1,024 elements, int64 | 1,817.5 | 637.4 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| integer power | 1,024 elements, int64 | 1,816.9 | 636.3 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 292.0 | 2.86× faster |
| Arguments: tobytes order | 512 × 3, float64 | 881.2 | 308.3 | 2.86× faster |
| stack | 1,024 elements | 1,575.9 | 551.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| integer operator.remainder | 3 elements, int64 | 266.7 | 93.1 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.0 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.0 | 2.87× faster |
| bool | scalar 3 | 162.9 | 56.7 | 2.87× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,875.0 | 1,000.0 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,479.5 | 1,209.0 | 2.88× faster |
| operator.left shift | 3 elements | 269.4 | 93.6 | 2.88× faster |
| operator.right shift | 3 elements | 268.8 | 93.3 | 2.88× faster |
| bool | scalar 1,024 | 163.1 | 56.5 | 2.89× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 229.1 | 2.89× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,416.7 | 489.6 | 2.89× faster |
| Array method: astype | 1,024 elements | 652.0 | 225.3 | 2.89× faster |
| operator.xor | 3 elements | 273.4 | 94.4 | 2.90× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,245.8 | 775.0 | 2.90× faster |
| broadcast arrays | 1,024 elements | 758.8 | 261.2 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,208.5 | 4,541.0 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.5 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.0 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 958.0 | 2.91× faster |
| integer operator.positive | 3 elements, int64 | 242.3 | 83.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,209.0 | 4,520.5 | 2.92× faster |
| 2D vector unary plus | pre-existing rows | 242.4 | 82.7 | 2.93× faster |
| Output reuse: stack | 8 × 3, float64 | 1,516.7 | 516.6 | 2.94× faster |
| 3D vector unary plus | pre-existing rows | 243.8 | 83.0 | 2.94× faster |
| broadcast arrays | 3 elements | 765.2 | 260.4 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,833.5 | 4,354.5 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 959.0 | 2.95× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 139.6 | 2.95× faster |
| fliplr | 3 elements | 228.8 | 77.3 | 2.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,187.5 | 2,083.0 | 2.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,354.5 | 792.0 | 2.97× faster |
| fliplr | 1,024 elements | 231.5 | 77.7 | 2.98× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,851.2 | 6,662.4 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,916.5 | 4,334.0 | 2.98× faster |
| integer operator.subtract | 3 elements, int64 | 268.6 | 90.1 | 2.98× faster |
| integer operator.negative | 3 elements, int64 | 240.5 | 80.6 | 2.98× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 245.6 | 82.3 | 2.98× faster |
| take | 1,024 elements | 2,884.6 | 965.8 | 2.99× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,583.5 | 3,208.0 | 2.99× faster |
| integer operator.bitwise and | 3 elements, int64 | 274.6 | 91.8 | 2.99× faster |
| integer operator.bitwise or | 3 elements, int64 | 274.7 | 91.7 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 875.0 | 292.0 | 3.00× faster |
| in-place bitwise or | 1,024 elements | 625.0 | 208.5 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| random.rand | 3 elements | 344.8 | 114.8 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 812.5 | 270.5 | 3.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,450.0 | 17,095.8 | 3.01× faster |
| array | 1,024 elements | 20,035.8 | 6,653.8 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| integer operator.multiply | 3 elements, int64 | 274.1 | 91.0 | 3.01× faster |
| integer operator.invert | 3 elements, int64 | 242.2 | 80.4 | 3.01× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 741.6 | 245.9 | 3.02× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,646.0 | 1,208.0 | 3.02× faster |
| determinant | 32 × 32 | 4,811.0 | 1,593.1 | 3.02× faster |
| Arguments: index range | 8 × 3, float64 | 1,270.8 | 420.8 | 3.02× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,958.0 | 3,292.0 | 3.02× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.0 | 3,292.0 | 3.02× faster |
| Array method: max | 3 elements | 370.1 | 122.3 | 3.03× faster |
| linalg.det | 32 × 32 | 4,827.8 | 1,593.1 | 3.03× faster |
| integer operator.absolute | 3 elements, int64 | 242.2 | 79.8 | 3.04× faster |
| integer operator.add | 3 elements, int64 | 272.6 | 89.8 | 3.04× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,166.5 | 3.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,041.6 | 3,954.2 | 3.05× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,814.6 | 595.8 | 3.05× faster |
| reshape | 3 elements | 418.5 | 137.3 | 3.05× faster |
| Array protocol: iter | 1,024 int64 elements | 20,099.0 | 6,589.6 | 3.05× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,741.6 | 1,554.2 | 3.05× faster |
| Array method: prod | 3 elements | 429.8 | 140.8 | 3.05× faster |
| around.decimals | 3 elements | 1,452.9 | 475.8 | 3.05× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,570.8 | 841.7 | 3.05× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,504.1 | 491.7 | 3.06× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,648.0 | 537.5 | 3.07× faster |
| Arguments: reshape copy | 8 × 3, float64 | 691.7 | 225.0 | 3.07× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 250.0 | 3.08× faster |
| Array method: min | 3 elements | 370.3 | 120.1 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| sort | 3 elements, non-monotonic | 510.8 | 165.2 | 3.09× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,675.0 | 541.7 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,062.5 | 3.10× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 833.0 | 3.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,334.0 | 750.0 | 3.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 334.0 | 3.12× faster |
| diag | 3 elements | 668.7 | 214.2 | 3.12× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,041.5 | 333.0 | 3.13× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,041.5 | 333.0 | 3.13× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 991.7 | 316.7 | 3.13× faster |
| array equiv | 3 elements | 942.7 | 301.0 | 3.13× faster |
| Output reuse: less | 8 × 3, float64 | 431.3 | 137.5 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 292.0 | 3.14× faster |
| Arguments: unique equal nan | 512 elements | 7,504.2 | 2,387.5 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.5 | 1,166.0 | 3.14× faster |
| greater | 1,024 elements | 674.6 | 213.6 | 3.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| less | 1,024 elements | 674.8 | 213.5 | 3.16× faster |
| less equal | 1,024 elements | 675.1 | 213.5 | 3.16× faster |
| Arguments: full like shape | 512 × 3, float64 | 975.0 | 308.3 | 3.16× faster |
| greater equal | 1,024 elements | 674.9 | 213.4 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 962.5 | 304.2 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,139.6 | 675.0 | 3.17× faster |
| flatnonzero | 3 elements | 583.7 | 184.0 | 3.17× faster |
| equal | 1,024 elements | 674.8 | 212.4 | 3.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 812.5 | 3.18× faster |
| not equal | 1,024 elements | 673.7 | 211.7 | 3.18× faster |
| in-place left shift | 1,024 elements | 666.0 | 209.0 | 3.19× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,206.3 | 691.7 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 209.0 | 3.19× faster |
| Arguments: ones like shape | 512 × 3, float64 | 970.8 | 304.1 | 3.19× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 834.0 | 3.20× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 833.5 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| 3D vector negation | pre-existing rows | 243.6 | 75.9 | 3.21× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 792.0 | 3.21× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,167.0 | 3.21× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 958.0 | 3.22× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 833.0 | 3.23× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,137.5 | 662.5 | 3.23× faster |
| positive | 1,024 elements | 632.6 | 195.7 | 3.23× faster |
| moveaxis | 1 × 3 | 1,554.2 | 480.8 | 3.23× faster |
| 2D vector negation | pre-existing rows | 243.9 | 75.4 | 3.23× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 792.0 | 3.24× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 792.0 | 3.24× faster |
| eye | 32 × 32 | 997.9 | 307.7 | 3.24× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,664.5 | 820.9 | 3.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 250.0 | 3.25× faster |
| moveaxis | 16 × 64 | 1,563.1 | 480.6 | 3.25× faster |
| frombuffer.offset | 1,024 elements | 322.7 | 99.0 | 3.26× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| frombuffer.offset | 3 elements | 324.0 | 99.2 | 3.27× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 455.0 | 139.2 | 3.27× faster |
| Output reuse: clip | 8 × 3, float64 | 1,214.5 | 370.8 | 3.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,916.0 | 583.0 | 3.29× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,835.4 | 558.4 | 3.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.5 | 583.0 | 3.29× faster |
| cumprod | 1,024 elements | 4,489.2 | 1,365.3 | 3.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,292.0 | 1,000.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,625.0 | 1,708.0 | 3.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,164.6 | 1,564.5 | 3.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 479.5 | 3.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,062.0 | 1,833.0 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 14,159.8 | 4,265.7 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| array equal | 3 elements | 776.2 | 232.9 | 3.33× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 834.0 | 250.0 | 3.34× faster |
| nonzero | 1,024 elements | 2,385.0 | 714.4 | 3.34× faster |
| intp | scalar 1,024 | 189.4 | 56.7 | 3.34× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,470.8 | 7,616.7 | 3.34× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 833.0 | 3.35× faster |
| Output reuse: argmin | 8 × 3, float64 | 629.2 | 187.5 | 3.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,042.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 459.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 459.0 | 3.36× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,175.0 | 2,135.4 | 3.36× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,175.0 | 2,135.4 | 3.36× faster |
| intp | scalar 3 | 189.2 | 56.3 | 3.36× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 792.0 | 3.37× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 792.0 | 3.37× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 792.0 | 3.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,104.5 | 625.0 | 3.37× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,042.0 | 1,792.0 | 3.37× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,042.0 | 1,791.5 | 3.37× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,702.1 | 7,612.5 | 3.38× faster |
| Output reuse: argmax | 8 × 3, float64 | 633.4 | 187.5 | 3.38× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,062.5 | 1,792.0 | 3.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 959.0 | 3.39× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,733.3 | 1,395.8 | 3.39× faster |
| all | 1,024 elements | 1,473.1 | 434.0 | 3.39× faster |
| array equiv | 1,024 elements | 1,399.6 | 412.3 | 3.39× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,216.7 | 1,533.4 | 3.40× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,191.6 | 350.0 | 3.40× faster |
| full | 1,024 elements | 625.2 | 183.3 | 3.41× faster |
| rollaxis | 16 × 64 | 389.8 | 114.2 | 3.41× faster |
| int64 | scalar 3 | 188.5 | 55.2 | 3.41× faster |
| hstack | 1,024 elements | 1,171.6 | 343.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,770.5 | 1,688.0 | 3.42× faster |
| rollaxis | 1 × 3 | 390.4 | 114.2 | 3.42× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,562.5 | 1,042.0 | 3.42× faster |
| ix  | 1,024 elements | 1,294.4 | 378.6 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,709.0 | 1,666.0 | 3.43× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,520.9 | 443.8 | 3.43× faster |
| int64 | scalar 1,024 | 189.2 | 55.2 | 3.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,854.5 | 541.0 | 3.43× faster |
| clip | 1,024 elements | 1,877.0 | 547.5 | 3.43× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,202.0 | 641.7 | 3.43× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.5 | 1,000.0 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 1,042.0 | 3.44× faster |
| flatnonzero | 1,024 elements | 2,631.9 | 764.6 | 3.44× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,164.6 | 7,887.5 | 3.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 459.0 | 3.45× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,214.6 | 7,887.5 | 3.45× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| Array protocol: iter | 3 int64 elements | 434.9 | 125.6 | 3.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,166.0 | 625.0 | 3.47× faster |
| diff | 3 elements | 1,111.7 | 320.2 | 3.47× faster |
| trace | 32 × 32 | 687.7 | 197.9 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,791.0 | 1,666.0 | 3.48× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,447.9 | 7,593.8 | 3.48× faster |
| Array method: any | 3 elements | 727.3 | 208.3 | 3.49× faster |
| eye | 2 × 2 | 687.7 | 196.9 | 3.49× faster |
| logical or | 1,024 elements | 1,063.8 | 304.2 | 3.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,895.5 | 542.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,895.5 | 542.0 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,417.0 | 1,833.5 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,770.5 | 1,645.5 | 3.51× faster |
| Output reuse: not equal | 512 × 3, float64 | 964.6 | 275.0 | 3.51× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 583.0 | 166.0 | 3.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,729.5 | 1,625.0 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,729.5 | 1,625.0 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,292.0 | 1,500.0 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,437.5 | 1,541.0 | 3.53× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,766.7 | 7,862.5 | 3.53× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,783.4 | 7,864.5 | 3.53× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,208.0 | 625.0 | 3.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,916.5 | 542.0 | 3.54× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,625.0 | 3.54× faster |
| Arguments: index tuple | 512 × 3, float64 | 958.4 | 270.8 | 3.54× faster |
| divmod | 3 elements | 604.5 | 170.2 | 3.55× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.7 | 279.2 | 3.55× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,438.0 | 1,812.5 | 3.55× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,020.8 | 7,591.7 | 3.56× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,417.0 | 959.0 | 3.56× faster |
| Arguments: index tuple | 8 × 3, float64 | 958.3 | 268.7 | 3.57× faster |
| meshgrid | two 32-element vectors | 6,468.1 | 1,811.7 | 3.57× faster |
| array equal | 1,024 elements | 1,237.1 | 345.6 | 3.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,791.0 | 500.0 | 3.58× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,416.5 | 1,791.0 | 3.58× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,150.0 | 320.9 | 3.58× faster |
| ix  | 3 elements | 1,301.5 | 363.1 | 3.58× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,438.0 | 959.0 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,083.5 | 1,417.0 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.5 | 3.60× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 625.0 | 3.60× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 625.0 | 3.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,458.0 | 1,792.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,104.5 | 1,416.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,437.5 | 1,500.0 | 3.62× faster |
| trace | 1 × 3 | 678.3 | 186.9 | 3.63× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,743.8 | 1,304.2 | 3.64× faster |
| full like | 1,024 elements | 748.1 | 205.4 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 583.0 | 3.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,208.5 | 3.65× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,500.0 | 3.67× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,818.7 | 495.9 | 3.67× faster |
| Output reuse: amax | 512 × 3, float64 | 6,645.9 | 1,804.1 | 3.68× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 417.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 541.0 | 3.70× faster |
| Output reuse: less | 512 × 3, float64 | 987.5 | 266.7 | 3.70× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 770.5 | 208.0 | 3.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,562.5 | 420.9 | 3.71× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.7 | 260.4 | 3.71× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 258.4 | 3.72× faster |
| Arguments: astype dtype | 512 × 3, float64 | 887.5 | 237.5 | 3.74× faster |
| Output reuse: greater | 512 × 3, float64 | 966.7 | 258.4 | 3.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,104.5 | 1,625.0 | 3.76× faster |
| Output reuse: equal | 512 × 3, float64 | 970.8 | 258.4 | 3.76× faster |
| isneginf | 1,024 elements | 1,145.4 | 304.4 | 3.76× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,693.7 | 450.0 | 3.76× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,063.0 | 1,604.5 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,625.0 | 959.0 | 3.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,145.5 | 1,625.0 | 3.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,146.0 | 1,625.0 | 3.78× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,060.4 | 1,866.6 | 3.78× faster |
| take | 3 elements | 585.0 | 154.6 | 3.78× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.5 | 3.80× faster |
| identity | 32 × 32 | 1,242.7 | 327.1 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 791.5 | 208.0 | 3.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 459.0 | 3.81× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.0 | 500.0 | 3.83× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,470.9 | 1,425.0 | 3.84× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,604.5 | 417.0 | 3.85× faster |
| ones | 1,024 elements | 709.8 | 184.2 | 3.85× faster |
| Output reuse: prod | 512 × 3, float64 | 3,825.0 | 991.6 | 3.86× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,491.7 | 1,420.9 | 3.86× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,783.4 | 3,306.3 | 3.87× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 515.1 | 133.2 | 3.87× faster |
| expand dims | 3 elements | 909.4 | 234.8 | 3.87× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,584.0 | 666.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 333.0 | 3.88× faster |
| 2D vector addition | indexed row, tuple as left operand | 523.3 | 134.8 | 3.88× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,587.5 | 408.4 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 521.9 | 133.8 | 3.90× faster |
| expand dims | 1,024 elements | 915.8 | 234.6 | 3.90× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 875.0 | 3.91× faster |
| around | 1,024 elements | 788.5 | 201.9 | 3.91× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 458.0 | 3.91× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,254.2 | 831.2 | 3.92× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,558.3 | 397.9 | 3.92× faster |
| stack | 3 elements | 1,239.8 | 315.9 | 3.92× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,243.8 | 825.0 | 3.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 666.0 | 3.94× faster |
| ravel multi index | 3 elements | 599.8 | 152.1 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.0 | 1,458.0 | 3.94× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,791.5 | 959.0 | 3.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,792.0 | 959.0 | 3.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,770.5 | 1,458.0 | 3.96× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.5 | 959.0 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 667.0 | 4.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 667.0 | 4.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 667.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,116.7 | 279.1 | 4.00× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.4 | 126.3 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 333.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 666.0 | 166.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,831.2 | 704.2 | 4.02× faster |
| broadcast shapes | 3 elements | 757.1 | 187.9 | 4.03× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,520.5 | 625.0 | 4.03× faster |
| round | 1,024 elements | 770.7 | 190.0 | 4.06× faster |
| broadcast shapes | 1,024 elements | 763.3 | 187.9 | 4.06× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,541.5 | 625.0 | 4.07× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,354.5 | 333.0 | 4.07× faster |
| cross | 1,024 × 3 | 14,994.2 | 3,683.5 | 4.07× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 516.2 | 126.6 | 4.08× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,641.6 | 400.0 | 4.10× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 539.4 | 131.2 | 4.11× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 834.0 | 4.12× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,568.7 | 41,862.5 | 4.12× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 521.3 | 126.4 | 4.12× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,658.4 | 402.1 | 4.12× faster |
| 2D vector addition | indexed row, tuple as right operand | 522.2 | 126.6 | 4.12× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.0 | 625.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,583.0 | 625.0 | 4.13× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,654.1 | 400.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 604.5 | 4.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,895.5 | 458.0 | 4.14× faster |
| 3D vector addition | indexed row, tuple as left operand | 545.9 | 131.6 | 4.15× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 544.6 | 131.0 | 4.16× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,604.5 | 625.0 | 4.17× faster |
| Arguments: searchsorted right | 8 elements | 643.7 | 154.1 | 4.18× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 527.9 | 126.3 | 4.18× faster |
| cumsum | 1,024 elements | 4,461.5 | 1,064.8 | 4.19× faster |
| Arguments: take clip | 512 × 3, float64 | 4,456.3 | 1,062.5 | 4.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,416.5 | 1,291.0 | 4.20× faster |
| broadcast to | 3 elements | 1,376.9 | 327.7 | 4.20× faster |
| integer true divide | 3 elements, int64 | 533.1 | 126.8 | 4.20× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,243.7 | 1,483.3 | 4.21× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 775.0 | 183.3 | 4.23× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 510.7 | 120.7 | 4.23× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 539.7 | 127.4 | 4.24× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 141.6 | 4.24× faster |
| broadcast to | 1,024 elements | 1,392.5 | 328.5 | 4.24× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,417.0 | 334.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.5 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.5 | 167.0 | 4.24× faster |
| Output reuse: take | 512 × 3, float64 | 3,897.9 | 916.7 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.5 | 333.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.5 | 333.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| Array method: sum | 3 elements | 376.0 | 88.3 | 4.26× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 708.0 | 166.0 | 4.27× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.0 | 312.5 | 4.27× faster |
| 3D vector addition | indexed row, tuple as right operand | 544.9 | 127.5 | 4.27× faster |
| integer divide | 3 elements, int64 | 540.4 | 126.3 | 4.28× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 544.9 | 127.0 | 4.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,104.2 | 489.6 | 4.30× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,043.7 | 475.0 | 4.30× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,156.2 | 268.7 | 4.30× faster |
| interp | 3 elements | 506.5 | 117.5 | 4.31× faster |
| Arguments: ones like shape | 8 × 3, float64 | 808.3 | 187.5 | 4.31× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,395.5 | 1,250.0 | 4.32× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 791.7 | 183.4 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| interp.unordered | 3 elements | 497.3 | 115.2 | 4.32× faster |
| Array method: mean | 1,024 elements | 1,378.7 | 319.2 | 4.32× faster |
| identity | 2 × 2 | 915.6 | 211.7 | 4.32× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 125.0 | 4.34× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 534.5 | 122.7 | 4.36× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| Arguments: full like shape | 8 × 3, float64 | 818.8 | 187.5 | 4.37× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 792.0 | 4.37× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 792.0 | 4.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 333.5 | 4.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,162.5 | 950.0 | 4.38× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,168.7 | 266.7 | 4.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 312.5 | 4.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 916.0 | 4.41× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,291.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.5 | 291.0 | 4.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,052.0 | 458.3 | 4.48× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,312.5 | 292.0 | 4.49× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,312.5 | 292.0 | 4.49× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,416.5 | 312.5 | 4.53× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,416.7 | 312.5 | 4.53× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,954.2 | 1,089.6 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.5 | 292.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,521.0 | 333.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,125.0 | 464.6 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.5 | 291.0 | 4.58× faster |
| meshgrid | two 3-element vectors | 5,950.6 | 1,298.3 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 145.5 | 4.58× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 312.5 | 4.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 625.0 | 4.60× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,833.0 | 833.0 | 4.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 750.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.0 | 334.0 | 4.61× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 334.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,354.5 | 292.0 | 4.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 458.0 | 4.64× faster |
| ones like | 1,024 elements | 850.8 | 183.1 | 4.65× faster |
| indices | 32 × 32 | 2,061.3 | 442.7 | 4.66× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,358.4 | 291.7 | 4.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,937.5 | 416.0 | 4.66× faster |
| 2D vector subtraction | existing row, tuple as left operand | 446.7 | 95.9 | 4.66× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 583.0 | 125.0 | 4.66× faster |
| integer operator.true divide | 3 elements, int64 | 551.0 | 118.1 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 750.0 | 4.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 750.0 | 4.67× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 451.3 | 96.4 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,562.5 | 333.0 | 4.69× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,541.0 | 541.0 | 4.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D vector addition | existing row, tuple as left operand | 452.7 | 96.1 | 4.71× faster |
| full like | 3 elements | 576.9 | 122.3 | 4.72× faster |
| full | 3 elements | 473.7 | 100.4 | 4.72× faster |
| 2D vector subtraction | existing row, tuple as right operand | 444.6 | 94.2 | 4.72× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,845.8 | 1,450.0 | 4.72× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,562.5 | 542.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,562.5 | 542.0 | 4.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,334.0 | 916.0 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.0 | 167.0 | 4.74× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.5 | 334.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 500.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.5 | 333.0 | 4.76× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.5 | 333.0 | 4.76× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,584.0 | 333.0 | 4.76× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 791.0 | 166.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 917.0 | 4.77× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 447.5 | 93.7 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 437.3 | 91.5 | 4.78× faster |
| std | 1,024 elements | 5,395.4 | 1,126.0 | 4.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 625.0 | 4.80× faster |
| isposinf | 1,024 elements | 1,473.1 | 306.7 | 4.80× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,462.5 | 1,135.5 | 4.81× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,724.9 | 6,793.8 | 4.82× faster |
| matmul | 3 elements | 514.9 | 106.8 | 4.82× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 500.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 433.4 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 833.0 | 4.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 833.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,154.2 | 443.8 | 4.85× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 708.0 | 145.5 | 4.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,437.5 | 500.0 | 4.88× faster |
| 2D vector addition | existing row, tuple as right operand | 449.1 | 92.1 | 4.88× faster |
| where | 3 elements | 520.8 | 106.8 | 4.88× faster |
| zeros like: dtype=float | 512 elements | 812.5 | 166.6 | 4.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,645.5 | 541.0 | 4.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,062.5 | 625.0 | 4.90× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,250.0 | 459.0 | 4.90× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 438.9 | 89.3 | 4.91× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| zeros like | 1,024 elements | 810.0 | 164.4 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 312.5 | 4.93× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 354.5 | 4.94× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,202.1 | 445.9 | 4.94× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,858.3 | 983.3 | 4.94× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,335.4 | 675.0 | 4.94× faster |
| 3D vector subtraction | existing row, tuple as left operand | 472.6 | 95.5 | 4.95× faster |
| repeat | 3 elements | 569.0 | 114.8 | 4.96× faster |
| 3D vector addition | existing row, tuple as left operand | 476.1 | 95.9 | 4.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 476.2 | 95.8 | 4.97× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 461.7 | 92.8 | 4.98× faster |
| 3D vector subtraction | existing row, tuple as right operand | 468.5 | 94.0 | 4.98× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,771.0 | 1,958.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,395.5 | 479.5 | 5.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,167.0 | 834.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,459.0 | 292.0 | 5.00× faster |
| zeros like: dtype=int | 512 elements | 812.5 | 162.5 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 541.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,235.4 | 445.8 | 5.01× faster |
| sum | 1,024 elements | 1,052.6 | 209.6 | 5.02× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,937.5 | 583.5 | 5.03× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 791.5 | 5.05× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,616.7 | 5,854.2 | 5.06× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,479.5 | 291.5 | 5.08× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 471.3 | 92.8 | 5.08× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,837.5 | 558.3 | 5.08× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 462.3 | 90.8 | 5.09× faster |
| degrees | 1,024 elements | 1,271.9 | 249.8 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,333.0 | 458.0 | 5.09× faster |
| 3D vector addition | existing row, tuple as right operand | 471.5 | 92.5 | 5.10× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,875.0 | 4,675.0 | 5.11× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.6 | 345.8 | 5.11× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,812.5 | 1,917.0 | 5.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,709.0 | 333.0 | 5.13× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,004.2 | 4,677.1 | 5.13× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,145.5 | 417.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| rad2deg | 1,024 elements | 1,270.9 | 246.0 | 5.17× faster |
| vecdot | 3 elements | 485.6 | 93.8 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,375.0 | 458.0 | 5.19× faster |
| integer operator.matmul | 3 elements, int64 | 493.7 | 94.9 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,041.5 | 583.5 | 5.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,959.0 | 375.0 | 5.22× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,322.9 | 5,793.8 | 5.23× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 270.5 | 5.24× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,167.0 | 604.5 | 5.24× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,460.4 | 4,656.3 | 5.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,292.0 | 625.0 | 5.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,270.5 | 1,000.0 | 5.27× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 520.5 | 5.28× faster |
| 2D vector cross product | pre-existing rows | 301.8 | 57.1 | 5.29× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,570.9 | 4,641.6 | 5.29× faster |
| Output reuse: logical xor | 8 × 3, float64 | 927.0 | 175.0 | 5.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 541.0 | 5.31× faster |
| Output reuse: logical and | 8 × 3, float64 | 933.3 | 175.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 125.0 | 5.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,177.1 | 4,714.6 | 5.34× faster |
| linspace: dtype=float64 | 512 samples | 3,016.6 | 564.6 | 5.34× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,514.6 | 283.3 | 5.35× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,504.1 | 281.3 | 5.35× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,260.4 | 4,702.1 | 5.37× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.5 | 750.0 | 5.39× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,852.1 | 529.2 | 5.39× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.5 | 541.0 | 5.39× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,271.0 | 792.0 | 5.39× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,595.8 | 1,037.5 | 5.39× faster |
| Array method: all | 3 elements | 640.2 | 118.4 | 5.41× faster |
| Array method: any | 1,024 elements | 1,131.5 | 209.0 | 5.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 500.0 | 5.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,291.5 | 792.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,362.5 | 4,658.4 | 5.44× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,479.2 | 4,677.1 | 5.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,104.5 | 750.0 | 5.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 250.0 | 5.50× faster |
| zeros like: dtype=bool | 512 elements | 758.4 | 137.5 | 5.52× faster |
| zeros like: dtype=float | 8 elements | 712.5 | 129.1 | 5.52× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,393.8 | 433.4 | 5.52× faster |
| zeros like: dtype=int | 8 elements | 716.7 | 129.2 | 5.55× faster |
| zeros like: dtype=bool | 8 elements | 716.7 | 129.2 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,616.5 | 650.0 | 5.56× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,417.0 | 792.0 | 5.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,562.5 | 458.0 | 5.59× faster |
| interp.unordered | 1,024 elements | 51,834.0 | 9,242.3 | 5.61× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,167.0 | 917.0 | 5.63× faster |
| radians | 1,024 elements | 1,271.6 | 225.6 | 5.64× faster |
| Output reuse: radians | 512 × 3, float64 | 1,764.6 | 312.5 | 5.65× faster |
| Output reuse: amin | 512 × 3, float64 | 6,641.7 | 1,170.8 | 5.67× faster |
| deg2rad | 1,024 elements | 1,270.7 | 223.6 | 5.68× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,083.5 | 542.0 | 5.69× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,410.4 | 775.0 | 5.69× faster |
| isclose | 1,024 elements | 9,645.4 | 1,685.2 | 5.72× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 458.0 | 5.73× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,462.5 | 429.1 | 5.74× faster |
| Output reuse: logical or | 8 × 3, float64 | 937.5 | 162.5 | 5.77× faster |
| tile | 1,024 elements | 1,864.4 | 322.3 | 5.78× faster |
| argmax | 3 elements | 607.7 | 105.0 | 5.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,145.5 | 542.0 | 5.80× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,435.5 | 418.8 | 5.82× faster |
| Output reuse: sum | 8 × 3, float64 | 1,164.6 | 200.0 | 5.82× faster |
| fabs | 1,024 elements | 1,286.7 | 220.2 | 5.84× faster |
| Array method: mean | 3 elements | 1,176.7 | 200.8 | 5.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,417.0 | 583.0 | 5.86× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,416.5 | 750.0 | 5.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 792.0 | 5.89× faster |
| argwhere | 1,024 elements | 3,768.2 | 637.7 | 5.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,708.0 | 792.0 | 5.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,458.0 | 917.0 | 5.95× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place left shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| argmin | 3 elements | 611.9 | 102.5 | 5.97× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 584.0 | 5.99× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,250.0 | 375.0 | 6.00× faster |
| unique: return index | 512 elements | 13,672.9 | 2,268.7 | 6.03× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,387.5 | 395.8 | 6.03× faster |
| operator.matmul | 3 elements | 513.1 | 84.4 | 6.08× faster |
| around | 3 elements | 618.3 | 101.7 | 6.08× faster |
| searchsorted | 3 elements | 569.6 | 93.5 | 6.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,583.0 | 916.0 | 6.09× faster |
| Output reuse: isneginf | 8 × 3, float64 | 816.7 | 133.4 | 6.12× faster |
| inner | 3 elements | 471.2 | 76.9 | 6.13× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,558.4 | 416.7 | 6.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 250.0 | 6.16× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.5 | 250.0 | 6.17× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,114.6 | 179.2 | 6.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,854.0 | 458.0 | 6.23× faster |
| hstack | 3 elements | 822.8 | 131.7 | 6.25× faster |
| Output reuse: prod | 8 × 3, float64 | 1,133.3 | 181.3 | 6.25× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,354.1 | 533.3 | 6.29× faster |
| linspace: dtype=int64 | 512 samples | 3,768.8 | 595.9 | 6.32× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,662.5 | 262.5 | 6.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,916.0 | 459.0 | 6.35× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 417.0 | 6.40× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 208.0 | 6.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 416.0 | 6.41× faster |
| Output reuse: amax | 8 × 3, float64 | 1,233.3 | 191.7 | 6.43× faster |
| argsort | 3 elements, non-monotonic | 746.7 | 116.0 | 6.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.5 | 416.0 | 6.51× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,764.6 | 270.9 | 6.51× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 950.0 | 145.8 | 6.52× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 229.5 | 6.54× faster |
| mean | 1,024 elements | 1,582.1 | 241.5 | 6.55× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 209.0 | 6.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 209.0 | 6.58× faster |
| 3D vector dot product | pre-existing rows | 362.8 | 54.9 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| dot | 3 elements | 363.4 | 54.9 | 6.62× faster |
| unique: return index | 8 elements | 2,625.0 | 395.8 | 6.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 417.0 | 6.70× faster |
| 2D vector dot product | pre-existing rows | 363.3 | 54.2 | 6.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,083.0 | 458.0 | 6.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,083.0 | 458.0 | 6.73× faster |
| ones | 3 elements | 542.4 | 80.2 | 6.76× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: all | 512 × 3, float64 | 4,502.1 | 658.3 | 6.84× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 292.0 | 6.85× faster |
| Output reuse: any | 8 × 3, float64 | 1,170.8 | 170.8 | 6.85× faster |
| diagflat | 32 elements | 2,559.2 | 372.7 | 6.87× faster |
| Arguments: unique options | 512 elements | 20,333.3 | 2,958.3 | 6.87× faster |
| Output reuse: amin | 8 × 3, float64 | 1,233.3 | 179.2 | 6.88× faster |
| Output reuse: all | 8 × 3, float64 | 1,177.1 | 170.8 | 6.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 417.0 | 6.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,750.0 | 833.0 | 6.90× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,166.5 | 458.0 | 6.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,167.0 | 458.0 | 6.91× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,312.5 | 334.0 | 6.92× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| linspace: dtype=int64 | 8 samples | 2,995.8 | 429.1 | 6.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,042.0 | 292.0 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,042.0 | 292.0 | 6.99× faster |
| ones like | 3 elements | 687.9 | 98.3 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 417.0 | 7.04× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 208.0 | 7.11× faster |
| linspace: dtype=bool | 512 samples | 3,416.6 | 479.2 | 7.13× faster |
| round | 3 elements | 600.4 | 84.2 | 7.13× faster |
| squared length | 3 elements | 382.6 | 53.6 | 7.14× faster |
| 3D vector squared length | pre-existing rows | 384.3 | 53.6 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D vector squared length | pre-existing rows | 383.6 | 53.0 | 7.24× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,333.5 | 458.0 | 7.28× faster |
| nansum | 1,024 elements, finite/NaN | 4,168.5 | 572.7 | 7.28× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,895.8 | 1,754.2 | 7.35× faster |
| linspace: dtype=float64 | 8 samples | 2,583.3 | 350.0 | 7.38× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,004.1 | 6,758.3 | 7.40× faster |
| outer | 3 elements | 1,076.9 | 145.2 | 7.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,597.9 | 1,691.7 | 7.45× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,562.5 | 1,683.3 | 7.46× faster |
| allclose | 1,024 elements | 10,645.6 | 1,424.4 | 7.47× faster |
| random.uniform | 3 elements | 1,061.7 | 139.4 | 7.62× faster |
| cumsum | 3 elements | 842.5 | 110.6 | 7.62× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,516.7 | 197.9 | 7.66× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,520.5 | 459.0 | 7.67× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,037.5 | 133.4 | 7.78× faster |
| Arguments: interp period | 8 elements | 5,420.8 | 695.8 | 7.79× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,114.6 | 2,704.2 | 7.81× faster |
| Array protocol: contains | 1,024 int64 elements | 1,170.0 | 149.1 | 7.85× faster |
| vector norm: ord=1, axis=0 | 8 elements | 968.8 | 122.9 | 7.88× faster |
| unique: axis=0, return counts | 512 × 2 | 126,216.7 | 15,593.8 | 8.09× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,687.5 | 208.0 | 8.11× faster |
| outer | 1,024 elements | 8,742.9 | 1,074.8 | 8.13× faster |
| squared distance | 3 elements | 626.3 | 76.8 | 8.15× faster |
| linspace: retstep=True | 512 samples | 2,862.5 | 350.0 | 8.18× faster |
| prod | 3 elements | 840.2 | 102.5 | 8.20× faster |
| 3D vector squared distance | pre-existing rows | 628.9 | 76.6 | 8.21× faster |
| zeros like | 3 elements | 637.2 | 77.4 | 8.23× faster |
| linspace: dtype=bool | 8 samples | 2,766.7 | 335.5 | 8.25× faster |
| linspace: endpoint=False | 512 samples | 2,625.0 | 316.7 | 8.29× faster |
| isneginf | 3 elements | 791.7 | 95.2 | 8.32× faster |
| Output reuse: any | 512 × 3, float64 | 4,179.2 | 500.0 | 8.36× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,116.6 | 133.4 | 8.37× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,654.2 | 195.9 | 8.44× faster |
| 2D vector squared distance | pre-existing rows | 625.2 | 74.0 | 8.45× faster |
| indices | 2 × 2 | 1,488.1 | 175.0 | 8.50× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,668.7 | 195.9 | 8.52× faster |
| diagflat | 3 elements | 2,253.5 | 264.0 | 8.54× faster |
| ptp | 3 elements | 1,314.0 | 153.3 | 8.57× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,110.5 | 129.2 | 8.60× faster |
| Arguments: index memoryview | 8 × 3, float64 | 975.0 | 112.5 | 8.67× faster |
| any | 3 elements | 1,093.1 | 126.0 | 8.68× faster |
| cumprod | 3 elements | 814.5 | 93.7 | 8.69× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.5 | 167.0 | 8.73× faster |
| linspace: retstep=True | 8 samples | 2,412.5 | 275.0 | 8.77× faster |
| unique: axis=0, return index | 512 × 2 | 133,908.4 | 15,095.8 | 8.87× faster |
| linspace: endpoint=False | 8 samples | 2,200.0 | 245.9 | 8.95× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,337.5 | 15,629.2 | 9.04× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,245.9 | 137.5 | 9.06× faster |
| interp.periodic | 3 elements | 5,224.2 | 575.6 | 9.08× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,206.3 | 129.2 | 9.34× faster |
| amax | 3 elements | 822.8 | 87.7 | 9.38× faster |
| 3D vector distance | pre-existing rows | 961.8 | 102.5 | 9.38× faster |
| distance | 3 elements | 962.9 | 102.4 | 9.40× faster |
| linspace | 1,024 elements | 2,984.2 | 313.0 | 9.53× faster |
| sum | 3 elements | 852.5 | 88.9 | 9.59× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,170.8 | 225.0 | 9.65× faster |
| 2D vector distance | pre-existing rows | 962.0 | 99.4 | 9.68× faster |
| amin | 3 elements | 824.6 | 85.1 | 9.69× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,187.5 | 225.0 | 9.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,000.0 | 604.5 | 9.93× faster |
| roll | 1,024 elements | 3,504.4 | 351.5 | 9.97× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,664.6 | 166.7 | 9.99× faster |
| clip | 3 elements | 1,158.9 | 114.8 | 10.09× faster |
| Output reuse: mean | 8 × 3, float64 | 2,075.0 | 200.0 | 10.38× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,062.5 | 583.0 | 10.40× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,083.0 | 584.0 | 10.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,083.0 | 583.0 | 10.43× faster |
| isposinf | 3 elements | 1,008.1 | 96.5 | 10.45× faster |
| random.randint | 3 elements | 2,205.8 | 202.9 | 10.87× faster |
| linalg.norm | 3 elements | 672.0 | 61.7 | 10.89× faster |
| 3D vector length (norm) | pre-existing rows | 674.7 | 61.7 | 10.94× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,433.3 | 679.2 | 10.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,416.5 | 583.0 | 11.01× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,437.5 | 584.0 | 11.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,437.5 | 583.5 | 11.03× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,458.0 | 583.0 | 11.08× faster |
| 2D vector length (norm) | pre-existing rows | 677.4 | 60.7 | 11.16× faster |
| mean | 3 elements | 1,362.5 | 121.9 | 11.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,354.5 | 208.0 | 11.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 209.0 | 11.36× faster |
| nansum | 3 elements, finite/NaN | 2,107.7 | 180.2 | 11.70× faster |
| any | 1,024 elements | 1,484.6 | 126.0 | 11.78× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,485.5 | 120.8 | 12.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,708.5 | 458.0 | 12.46× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,218.8 | 1,220.8 | 12.47× faster |
| all | 3 elements | 1,073.4 | 84.6 | 12.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,834.0 | 458.0 | 12.74× faster |
| Output reuse: var | 8 × 3, float64 | 5,022.9 | 393.7 | 12.76× faster |
| unique: return counts | 8 elements | 4,470.9 | 348.0 | 12.85× faster |
| linalg.det | 3 × 3 | 1,446.5 | 111.1 | 13.02× faster |
| determinant | 3 × 3 | 1,459.0 | 111.1 | 13.13× faster |
| roll | 3 elements | 3,341.9 | 252.5 | 13.24× faster |
| Output reuse: std | 8 × 3, float64 | 5,302.0 | 398.0 | 13.32× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,566.6 | 191.7 | 13.39× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,343.8 | 175.0 | 13.39× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,166.5 | 458.0 | 13.46× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,687.5 | 417.0 | 13.64× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,658.3 | 558.3 | 13.72× faster |
| argwhere | 3 elements | 1,261.0 | 91.8 | 13.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,770.5 | 417.0 | 13.84× faster |
| Arguments: unique equal nan | 8 elements | 4,437.5 | 318.7 | 13.92× faster |
| tile | 3 elements | 1,615.4 | 116.0 | 13.93× faster |
| normalize | 3 elements | 1,079.6 | 76.4 | 14.13× faster |
| linspace | 3 elements | 2,288.0 | 161.5 | 14.17× faster |
| 3D vector normalization | pre-existing rows | 1,111.0 | 76.5 | 14.52× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,881.2 | 129.2 | 14.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,104.5 | 417.0 | 14.64× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,166.5 | 417.0 | 14.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,167.0 | 417.0 | 14.79× faster |
| 2D vector normalization | pre-existing rows | 1,110.3 | 74.8 | 14.84× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,958.0 | 333.0 | 14.89× faster |
| Arguments: unique options | 8 elements | 7,616.7 | 500.0 | 15.23× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,168.7 | 333.3 | 15.51× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,870.9 | 437.5 | 15.70× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,000.0 | 312.5 | 16.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,374.5 | 333.0 | 16.14× faster |
| Arguments: var correction | 8 × 3, float64 | 5,072.9 | 312.5 | 16.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,417.0 | 333.5 | 16.24× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,458.5 | 333.5 | 16.37× faster |
| nanmax | 3 elements, finite/NaN | 1,510.8 | 90.4 | 16.71× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,091.6 | 300.0 | 16.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,667.0 | 333.5 | 16.99× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,687.5 | 333.0 | 17.08× faster |
| nanmin | 3 elements, finite/NaN | 1,512.9 | 88.3 | 17.13× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 333.0 | 17.27× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,512.5 | 312.5 | 17.64× faster |
| Arguments: std correction | 8 × 3, float64 | 5,406.3 | 300.0 | 18.02× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,379.2 | 295.9 | 18.18× faster |
| Array protocol: contains | 3 int64 elements | 962.0 | 50.4 | 19.09× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,450.0 | 689.6 | 19.50× faster |
| unique | 3 elements | 3,875.0 | 186.3 | 20.80× faster |
| std | 3 elements | 4,648.1 | 169.2 | 27.47× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,164.6 | 564.6 | 28.63× faster |
| unique: axis=0, return index | 8 × 2 | 13,048.0 | 437.5 | 29.82× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,141.6 | 595.8 | 30.45× faster |
| isclose | 3 elements | 7,344.6 | 217.3 | 33.80× faster |
| unique: axis=0, return counts | 8 × 2 | 14,725.0 | 433.4 | 33.98× faster |
| allclose | 3 elements | 8,303.8 | 122.7 | 67.68× faster |
| cross | 3 elements | 9,602.2 | 80.9 | 118.69× faster |
| 3D vector cross product | pre-existing rows | 9,616.2 | 80.9 | 118.87× faster |
| Array protocol: repr | 3 int64 elements | 10,023.5 | 81.5 | 122.99× faster |
| coplanar | 4 points | 11,824.2 | 49.2 | 240.33× faster |
| coplanar | 1,024 points | 694,653.1 | 1,083.5 | 641.12× faster |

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

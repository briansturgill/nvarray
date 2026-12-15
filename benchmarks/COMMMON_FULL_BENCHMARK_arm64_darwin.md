# nvarray common-path full benchmark (arm64, darwin)

**2026-12-15 16:54 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1951/1997**
Median nvarray vs NumPy: **2.68× faster** · Average nvarray vs NumPy: **4.18× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| fmin.different **NumPy wins** | 1,024 elements | 483.5 | 1,297.1 | 2.68× slower |
| fmin **NumPy wins** | 1,024 elements | 507.1 | 1,320.6 | 2.60× slower |
| fmax **NumPy wins** | 1,024 elements | 506.7 | 1,317.1 | 2.60× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 970.9 | 2,456.3 | 2.53× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 975.0 | 2,445.8 | 2.51× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 820.8 | 1,504.2 | 1.83× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 820.8 | 1,504.2 | 1.83× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,449.4 | 14,688.7 | 1.74× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 816.7 | 1,318.7 | 1.61× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 820.8 | 1,316.7 | 1.60× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,782.1 | 5,895.0 | 1.56× slower |
| Array method: max **NumPy wins** | 1,024 elements | 463.2 | 629.9 | 1.36× slower |
| Array method: min **NumPy wins** | 1,024 elements | 463.7 | 630.2 | 1.36× slower |
| unique with inverse indices **NumPy wins** | 512 elements, float64, reversed | 11,687.5 | 15,833.0 | 1.35× slower |
| unique with inverse indices **NumPy wins** | 512 elements, float64, contiguous | 11,645.5 | 15,770.5 | 1.35× slower |
| divide **NumPy wins** | 1,024 elements | 484.2 | 647.1 | 1.34× slower |
| true divide **NumPy wins** | 1,024 elements | 484.1 | 646.8 | 1.34× slower |
| maximum **NumPy wins** | 1,024 elements | 497.9 | 624.4 | 1.25× slower |
| minimum **NumPy wins** | 1,024 elements | 498.2 | 624.3 | 1.25× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,708.0 | 10,708.0 | 1.23× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 795.9 | 975.0 | 1.23× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 11,083.0 | 1.21× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 10,625.0 | 1.21× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,125.0 | 10,833.5 | 1.19× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,121.0 | 5,911.7 | 1.15× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,084.0 | 2,333.0 | 1.12× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 11,000.0 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,520.5 | 10,500.0 | 1.10× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 2,333.0 | 1.10× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,917.0 | 9,625.0 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,020.5 | 9,667.0 | 1.07× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,166.0 | 2,312.5 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,917.0 | 9,479.5 | 1.06× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 2,333.0 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,958.0 | 9,458.0 | 1.06× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,112.5 | 8,472.9 | 1.04× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,125.0 | 10,541.5 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 58.5 | 60.2 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 59.0 | 60.2 | 1.02× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,583.0 | 10,750.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 59.4 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.8 | 59.4 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,678.0 | 7,753.7 | 1.01× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,208.0 | 13,209.0 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 10,025.0 | 9,954.2 | 1.01× faster |
| pow | 1,024 elements | 7,742.7 | 7,674.9 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 13,208.0 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,833.0 | 11,708.0 | 1.01× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,762.5 | 6,687.5 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.0 | 21,834.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.0 | 12,125.0 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,672.9 | 10,525.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 9,958.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,270.5 | 21,875.0 | 1.02× faster |
| arctan2 | 1,024 elements | 6,869.1 | 6,746.5 | 1.02× faster |
| Array protocol: reversed | 3 int64 elements | 202.4 | 198.7 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,098.0 | 11,870.8 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 6,529.1 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,542.0 | 13,208.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 13,125.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 6,070.8 | 1.03× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 9,500.0 | 1.03× faster |
| arcsinh | 1,024 elements | 7,262.3 | 7,075.2 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,084.0 | 11,729.5 | 1.03× faster |
| logical not | 1,024 elements | 632.2 | 613.6 | 1.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,483.4 | 5,320.9 | 1.03× faster |
| arcsin | 1,024 elements | 4,507.5 | 4,373.8 | 1.03× faster |
| arctan | 1,024 elements | 3,983.3 | 3,862.5 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.0 | 10,000.0 | 1.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.0 | 9,459.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,750.0 | 12,312.5 | 1.04× faster |
| Output reuse: sign | 512 × 3, float64 | 1,033.3 | 995.9 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 9,458.5 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.0 | 9,208.0 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 9,959.0 | 1.04× faster |
| log1p | 1,024 elements | 4,582.9 | 4,398.3 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,604.5 | 9,208.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 8,958.5 | 1.05× faster |
| arccos | 1,024 elements | 4,175.4 | 3,972.5 | 1.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,625.0 | 1.05× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,847.9 | 5,562.5 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,209.0 | 7,792.0 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,437.5 | 8,000.0 | 1.05× faster |
| tan | 1,024 elements | 3,561.1 | 3,365.5 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,666.0 | 7,229.0 | 1.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,167.0 | 2,042.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,145.5 | 8,604.5 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 8,812.5 | 1.07× faster |
| sinh | 1,024 elements | 3,497.5 | 3,268.5 | 1.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,187.5 | 2,042.0 | 1.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,197.9 | 4,843.7 | 1.07× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,754.1 | 4,395.8 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.3 | 4,352.1 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 3,979.2 | 3,675.0 | 1.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,845.9 | 7,233.3 | 1.08× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,300.0 | 3,041.7 | 1.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.1 | 4,329.2 | 1.09× faster |
| Array method: tobytes | 1,024 elements | 219.6 | 202.0 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,437.5 | 6,833.0 | 1.09× faster |
| divmod | 1,024 elements | 5,207.5 | 4,772.9 | 1.09× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,468.8 | 3,168.8 | 1.09× faster |
| Array method: tolist | 3 elements | 110.3 | 100.7 | 1.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,645.5 | 8,792.0 | 1.10× faster |
| log10 | 1,024 elements | 3,574.0 | 3,253.3 | 1.10× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 4,118.7 | 1.10× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 8,500.0 | 1.10× faster |
| log2 | 1,024 elements | 3,301.7 | 2,983.3 | 1.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,542.0 | 1.11× faster |
| Array method: tolist | 1,024 elements | 12,062.1 | 10,887.1 | 1.11× faster |
| log | 1,024 elements | 3,246.5 | 2,928.5 | 1.11× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,395.5 | 9,333.0 | 1.11× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,173.0 | 1,050.0 | 1.12× faster |
| exp | 1,024 elements | 2,750.4 | 2,461.5 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 2,125.0 | 1.12× faster |
| expm1 | 1,024 elements | 3,234.6 | 2,892.3 | 1.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,416.5 | 9,312.5 | 1.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 9,458.5 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,334.0 | 2,083.0 | 1.12× faster |
| Output reuse: cos | 512 × 3, float64 | 3,781.2 | 3,370.8 | 1.12× faster |
| floor divide | 1,024 elements | 5,180.1 | 4,614.7 | 1.12× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,792.0 | 3,375.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,586.5 | 46,643.1 | 1.13× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 812.5 | 1.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 1,875.0 | 1.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 2,084.0 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 2,083.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,916.0 | 51,611.0 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,960.6 | 58,544.8 | 1.14× faster |
| sin | 1,024 elements | 2,772.0 | 2,409.6 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,247.9 | 1,083.1 | 1.15× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,542.0 | 6,542.0 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 541.0 | 1.16× faster |
| sin out | 512 elements | 1,775.0 | 1,533.4 | 1.16× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,504.2 | 1,295.9 | 1.16× faster |
| Array method: transpose | 1,024 elements | 153.7 | 132.1 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,702.3 | 38,385.2 | 1.16× faster |
| Array method: transpose | 3 elements | 154.0 | 132.1 | 1.17× faster |
| logical xor | 1,024 elements | 969.7 | 829.9 | 1.17× faster |
| cos | 1,024 elements | 2,866.9 | 2,450.5 | 1.17× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,266.6 | 5,314.5 | 1.18× faster |
| Output reuse: isfinite | 512 × 3, float64 | 398.0 | 337.5 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.3 | 7,335.4 | 1.18× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,542.0 | 1.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,383.4 | 2,850.0 | 1.19× faster |
| argmin | 1,024 elements | 1,296.3 | 1,087.5 | 1.19× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 645.5 | 541.5 | 1.19× faster |
| vecdot | 1,024 elements | 616.0 | 516.5 | 1.19× faster |
| argmax | 1,024 elements | 1,294.4 | 1,084.6 | 1.19× faster |
| hypot | 1,024 elements | 2,275.2 | 1,902.0 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 1,875.0 | 1.20× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.8 | 3,139.5 | 1.20× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 416.0 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,479.5 | 3,708.0 | 1.21× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 89.6 | 1.21× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 89.6 | 1.21× faster |
| random.seed | seed value | 1,511.0 | 1,247.3 | 1.21× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,731.3 | 5,550.0 | 1.21× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 7,212.5 | 1.21× faster |
| Output reuse: stack | 512 × 3, float64 | 6,116.7 | 5,041.6 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,459.0 | 3,667.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.0 | 1,875.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 1,791.0 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 760.4 | 616.7 | 1.23× faster |
| Array method: ravel | 3 elements | 97.5 | 79.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,752.5 | 1,419.6 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 169.4 | 136.3 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,854.5 | 2,291.5 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,854.5 | 2,291.0 | 1.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,520.5 | 3,625.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 625.0 | 500.0 | 1.25× faster |
| Array method: ravel | 1,024 elements | 97.5 | 77.8 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 2,292.0 | 1.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 3,584.0 | 1.26× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 1,791.5 | 1.26× faster |
| ptp | 1,024 elements | 1,494.2 | 1,185.8 | 1.26× faster |
| right shift | 1,024 elements | 491.3 | 388.6 | 1.26× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,354.1 | 1,070.9 | 1.26× faster |
| fromiter | 1,024 elements | 11,802.7 | 9,314.2 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 2,292.0 | 1.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.5 | 458.0 | 1.27× faster |
| Arguments: fromiter count | 512 Python integers | 6,108.4 | 4,779.2 | 1.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,292.0 | 1,791.0 | 1.28× faster |
| Output reuse: arcsin | 8 × 3, float64 | 341.7 | 266.7 | 1.28× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,625.0 | 3,583.0 | 1.29× faster |
| remainder | 1,024 elements | 5,228.7 | 4,034.7 | 1.30× faster |
| logical and | 1,024 elements | 1,056.5 | 815.1 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 133.5 | 102.7 | 1.30× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,604.5 | 3,542.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 416.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 1,792.0 | 1.30× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,334.0 | 1,792.0 | 1.30× faster |
| concatenate | 3 elements | 390.0 | 299.0 | 1.30× faster |
| Array method: reshape | 1,024 elements | 141.8 | 108.6 | 1.31× faster |
| Output reuse: isinf | 512 × 3, float64 | 414.6 | 316.6 | 1.31× faster |
| mod | 1,024 elements | 5,275.8 | 4,021.7 | 1.31× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 316.6 | 1.32× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 433.4 | 329.2 | 1.32× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 1,833.5 | 1.32× faster |
| operator.right shift | 1,024 elements | 508.5 | 385.1 | 1.32× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 245.8 | 1.32× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 1,792.0 | 1.33× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 329.2 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,441.7 | 11,564.6 | 1.34× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.9 | 258.4 | 1.34× faster |
| squeeze | 1 × 3 | 193.3 | 144.2 | 1.34× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,435.4 | 11,510.4 | 1.34× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,683.4 | 11,600.0 | 1.35× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,479.6 | 1,092.8 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 200.0 | 1.35× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 187.5 | 1.36× faster |
| Output reuse: arctan | 8 × 3, float64 | 333.3 | 245.8 | 1.36× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 395.5 | 1.37× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 191.7 | 1.37× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.0 | 2,125.0 | 1.37× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 2,125.0 | 1.37× faster |
| Output reuse: log10 | 8 × 3, float64 | 320.9 | 233.3 | 1.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 814.6 | 591.7 | 1.38× faster |
| concatenate | 1,024 elements | 695.2 | 504.8 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 459.0 | 333.0 | 1.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,750.0 | 1.38× faster |
| Output reuse: log2 | 8 × 3, float64 | 312.5 | 225.0 | 1.39× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 225.0 | 1.39× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 750.0 | 1.39× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 823.0 | 591.6 | 1.39× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 2,125.0 | 1.39× faster |
| float64 | scalar 3 | 86.5 | 61.9 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 833.0 | 1.40× faster |
| Output reuse: exp | 8 × 3, float64 | 304.2 | 216.7 | 1.40× faster |
| float64 | scalar 1,024 | 86.9 | 61.9 | 1.40× faster |
| Output reuse: log | 8 × 3, float64 | 316.6 | 225.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,875.0 | 2,042.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,125.0 | 1.41× faster |
| zeros | 1,024 elements | 248.6 | 175.8 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,500.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,895.5 | 2,042.0 | 1.42× faster |
| integer maximum | 1,024 elements, int64 | 506.5 | 356.6 | 1.42× faster |
| Output reuse: right shift | 512 × 3, int64 | 658.3 | 462.5 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 509.6 | 356.0 | 1.43× faster |
| bincount | 1,024 elements | 1,548.7 | 1,070.8 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,064.4 | 1,417.3 | 1.46× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 300.0 | 1.46× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,166.5 | 1,479.5 | 1.46× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.5 | 1,645.5 | 1.47× faster |
| Output reuse: round | 512 × 3, float64 | 818.7 | 554.2 | 1.48× faster |
| sign | 1,024 elements | 978.8 | 662.2 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 829.2 | 560.4 | 1.48× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,459.0 | 1.49× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.5 | 1,458.5 | 1.49× faster |
| sqrt | 1,024 elements | 598.2 | 402.5 | 1.49× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,666.0 | 1,791.5 | 1.49× faster |
| integer floor divide | 1,024 elements, int64 | 1,604.2 | 1,077.7 | 1.49× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,667.0 | 1,791.0 | 1.49× faster |
| sqrt out | 512 elements | 429.2 | 287.5 | 1.49× faster |
| Array method: reshape | 3 elements | 141.7 | 94.4 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,733.4 | 2,485.5 | 1.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,541.5 | 5,667.0 | 1.51× faster |
| nvarray | 1,024 elements | 244.1 | 161.7 | 1.51× faster |
| atleast 1d | 3 elements | 163.5 | 108.3 | 1.51× faster |
| atleast 1d | 1,024 elements | 163.3 | 108.1 | 1.51× faster |
| frombuffer.writable | 3 elements | 143.3 | 94.8 | 1.51× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,291.5 | 7,459.0 | 1.51× faster |
| frombuffer.writable | 1,024 elements | 143.3 | 94.6 | 1.51× faster |
| operator.floordiv | 1,024 elements | 1,626.8 | 1,073.0 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,375.0 | 7,500.0 | 1.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,541.5 | 5,625.0 | 1.52× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.7 | 225.0 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,646.0 | 7,666.5 | 1.52× faster |
| flip | 1,024 elements | 266.9 | 175.6 | 1.52× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,167.0 | 2,083.0 | 1.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,937.5 | 5,875.0 | 1.52× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 520.5 | 1.52× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,729.0 | 1,792.0 | 1.52× faster |
| flip | 3 elements | 266.5 | 174.8 | 1.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,895.5 | 5,833.5 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 245.8 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,708.5 | 7,667.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,188.0 | 2,083.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,354.5 | 7,417.0 | 1.53× faster |
| amin | 1,024 elements | 912.2 | 595.6 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,750.0 | 7,667.0 | 1.53× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 214.6 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,792.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.0 | 2,250.0 | 1.54× faster |
| operator.divmod | 1,024 elements | 2,243.8 | 1,456.3 | 1.54× faster |
| repeat | 1,024 elements | 1,264.0 | 820.2 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 2,270.5 | 1.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 1,459.0 | 1.54× faster |
| amax | 1,024 elements | 920.0 | 595.5 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,479.5 | 2,250.0 | 1.55× faster |
| integer divmod | 1,024 elements, int64 | 2,232.5 | 1,443.0 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,437.5 | 7,375.0 | 1.55× faster |
| prod | 1,024 elements | 2,153.8 | 1,385.4 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,729.5 | 7,542.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| Output reuse: negative | 512 × 3, float64 | 441.6 | 283.4 | 1.56× faster |
| Arguments: fromiter count | 8 Python integers | 441.6 | 283.3 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.0 | 1,333.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,083.0 | 1,333.0 | 1.56× faster |
| in-place mod | 1,024 elements | 2,020.5 | 1,291.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,042.0 | 1,937.5 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.5 | 292.0 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 445.9 | 283.3 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,083.0 | 1,958.0 | 1.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 854.0 | 541.0 | 1.58× faster |
| Output reuse: radians | 8 × 3, float64 | 273.0 | 172.9 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| Output reuse: invert | 512 × 3, int64 | 429.1 | 270.8 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,375.0 | 6,541.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 1,833.0 | 1.59× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 195.9 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,042.0 | 6,292.0 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,042.0 | 6,270.5 | 1.60× faster |
| Output reuse: tan | 8 × 3, float64 | 320.9 | 200.0 | 1.60× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 275.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 2,791.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 1,833.5 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.5 | 1,833.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,959.0 | 1,833.0 | 1.61× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 908.3 | 562.5 | 1.61× faster |
| Output reuse: rint | 512 × 3, float64 | 437.5 | 270.8 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,437.5 | 6,459.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,167.0 | 1,958.0 | 1.62× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,396.0 | 3,333.0 | 1.62× faster |
| Output reuse: trunc | 8 × 3, float64 | 256.3 | 158.3 | 1.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,459.0 | 2,750.0 | 1.62× faster |
| add | 1,024 elements | 457.2 | 281.8 | 1.62× faster |
| Output reuse: floor | 512 × 3, float64 | 439.5 | 270.8 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 1,791.0 | 1.63× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 270.5 | 166.0 | 1.63× faster |
| iterable | 3 elements | 96.5 | 59.2 | 1.63× faster |
| var | 1,024 elements | 5,172.7 | 3,170.6 | 1.63× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,584.0 | 1,583.0 | 1.63× faster |
| Output reuse: power | 8 × 3, float64 | 579.1 | 354.2 | 1.63× faster |
| isfinite | 1,024 elements | 377.9 | 230.8 | 1.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,208.0 | 1,958.5 | 1.64× faster |
| empty | 1,024 elements | 145.5 | 88.8 | 1.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,604.5 | 1,583.5 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,458.0 | 2,708.0 | 1.65× faster |
| subtract | 1,024 elements | 453.7 | 275.5 | 1.65× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 417.0 | 1.65× faster |
| iterable | 1,024 elements | 97.7 | 59.2 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 1,906.7 | 1,153.7 | 1.65× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,095.9 | 1,266.7 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,708.0 | 1.66× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 834.0 | 500.0 | 1.67× faster |
| multiply | 1,024 elements | 456.6 | 273.6 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 683.3 | 408.3 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,792.0 | 1.67× faster |
| square | 3 elements | 235.0 | 140.0 | 1.68× faster |
| var | 3 elements | 4,384.6 | 2,604.8 | 1.68× faster |
| pow | 3 elements | 272.8 | 161.9 | 1.68× faster |
| power | 3 elements | 272.8 | 161.9 | 1.68× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,160.4 | 1,281.2 | 1.69× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 395.5 | 1.69× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 395.5 | 1.69× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 542.0 | 1.69× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,816.5 | 1,071.1 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 416.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 416.0 | 1.70× faster |
| nvarray | 3 elements | 128.2 | 75.2 | 1.70× faster |
| array | 3 elements | 224.3 | 131.5 | 1.71× faster |
| empty | 3 elements | 119.5 | 70.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 854.5 | 500.0 | 1.71× faster |
| Array method: flatten | 1,024 elements | 342.0 | 199.8 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,625.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 2,625.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,750.0 | 1.71× faster |
| frombuffer | 3 elements | 160.0 | 93.3 | 1.71× faster |
| frombuffer | 1,024 elements | 160.2 | 93.3 | 1.72× faster |
| ndim | 1,024 elements | 120.2 | 70.0 | 1.72× faster |
| ndim | 3 elements | 120.6 | 70.2 | 1.72× faster |
| Array method: copy | 1,024 elements | 337.1 | 195.9 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,333.0 | 5,417.0 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,334.0 | 5,416.0 | 1.72× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,565.2 | 15,986.0 | 1.72× faster |
| sin out | 8 elements | 266.7 | 154.2 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,666.5 | 5,583.0 | 1.73× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 650.0 | 375.0 | 1.73× faster |
| diagonal | 1 × 3 | 396.2 | 228.3 | 1.74× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 479.5 | 1.74× faster |
| integer remainder | 1,024 elements, int64 | 1,821.9 | 1,047.7 | 1.74× faster |
| integer mod | 1,024 elements, int64 | 1,822.6 | 1,047.7 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 167.0 | 1.74× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 654.2 | 375.0 | 1.74× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 654.2 | 375.0 | 1.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,708.0 | 5,562.5 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 166.5 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,833.5 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| Output reuse: sin | 8 × 3, float64 | 320.8 | 183.3 | 1.75× faster |
| zeros | 3 elements | 129.4 | 73.9 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 291.0 | 166.0 | 1.75× faster |
| isinf | 1,024 elements | 393.1 | 224.2 | 1.75× faster |
| diagonal | 32 × 32 | 400.8 | 228.1 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 166.0 | 1.76× faster |
| fromiter | 3 elements | 350.4 | 199.0 | 1.76× faster |
| isnan | 1,024 elements | 389.8 | 221.3 | 1.76× faster |
| square | 1,024 elements | 411.9 | 233.5 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,500.0 | 1,416.5 | 1.76× faster |
| Arguments: take clip | 8 × 3, float64 | 716.7 | 404.1 | 1.77× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 375.0 | 1.78× faster |
| trunc | 3 elements | 236.9 | 133.3 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,111.4 | 1,750.7 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,006.2 | 5,629.2 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,187.5 | 1,792.0 | 1.78× faster |
| around.decimals | 1,024 elements | 1,944.2 | 1,092.9 | 1.78× faster |
| interp | 1,024 elements | 4,940.6 | 2,771.3 | 1.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,750.0 | 1.79× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,877.0 | 1,608.3 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,208.0 | 1,792.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 1,792.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 1,791.0 | 1.79× faster |
| round.decimals | 1,024 elements | 2,023.1 | 1,129.4 | 1.79× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,718.7 | 17,137.5 | 1.79× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 241.7 | 1.79× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 733.3 | 408.4 | 1.80× faster |
| trunc | 1,024 elements | 408.5 | 227.5 | 1.80× faster |
| Arguments: empty like shape | 8 × 3, float64 | 277.1 | 154.2 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,879.1 | 1,600.0 | 1.80× faster |
| linalg.norm | 1,024 elements | 812.8 | 451.5 | 1.80× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 145.8 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.5 | 1.80× faster |
| array split | 1,024 elements | 3,517.9 | 1,953.3 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 416.0 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,937.5 | 1,625.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,166.0 | 1,750.0 | 1.81× faster |
| Output reuse: negative | 8 × 3, float64 | 256.3 | 141.6 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,604.5 | 1,437.5 | 1.81× faster |
| Array method: flatten | 3 elements | 172.0 | 94.8 | 1.81× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 141.7 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 479.5 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,125.0 | 1,709.0 | 1.83× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,289.6 | 704.2 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 916.0 | 500.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 687.5 | 375.0 | 1.83× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,666.0 | 2,542.0 | 1.84× faster |
| Array method: copy | 3 elements | 170.0 | 92.5 | 1.84× faster |
| Output reuse: floor divide | 8 × 3, float64 | 529.1 | 287.5 | 1.84× faster |
| Output reuse: positive | 8 × 3, float64 | 262.5 | 141.7 | 1.85× faster |
| where(condition): 1d | 8 elements | 262.5 | 141.6 | 1.85× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,458.5 | 7,250.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.5 | 1,458.5 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,562.5 | 1,917.0 | 1.86× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,181.3 | 16,777.1 | 1.86× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,166.0 | 7,083.0 | 1.86× faster |
| arange | 1,024 elements | 425.2 | 228.7 | 1.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,417.0 | 7,209.0 | 1.86× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 341.7 | 183.4 | 1.86× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,125.0 | 7,041.5 | 1.86× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,209.0 | 1.87× faster |
| sqrt out | 8 elements | 241.7 | 129.2 | 1.87× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 334.0 | 1.87× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 333.5 | 1.87× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 333.5 | 1.87× faster |
| Output reuse: left shift | 512 × 3, int64 | 656.2 | 350.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 1,666.5 | 1.88× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 133.3 | 1.88× faster |
| Arguments: bincount weights | 8 elements | 348.0 | 185.5 | 1.88× faster |
| Output reuse: take | 8 × 3, float64 | 1,020.8 | 543.8 | 1.88× faster |
| nanmax | 1,024 elements, finite/NaN | 1,608.3 | 856.2 | 1.88× faster |
| Output reuse: sqrt | 8 × 3, float64 | 258.3 | 137.5 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 354.5 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,543.8 | 820.8 | 1.88× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 354.5 | 1.88× faster |
| nanmin | 1,024 elements, finite/NaN | 1,611.5 | 856.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,458.0 | 1.89× faster |
| Output reuse: clip | 512 × 3, float64 | 2,216.7 | 1,175.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 709.0 | 375.0 | 1.89× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 709.0 | 375.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,084.0 | 1,625.0 | 1.90× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,459.0 | 2,875.0 | 1.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,770.5 | 1,459.0 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,562.5 | 1,875.0 | 1.90× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| dot | 1,024 elements | 503.8 | 263.9 | 1.91× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 458.0 | 1.91× faster |
| split | 1,024 elements | 3,847.3 | 2,012.1 | 1.91× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.5 | 1,458.5 | 1.91× faster |
| squared distance | 1,024 elements | 981.3 | 512.4 | 1.92× faster |
| mod | 3 elements | 269.1 | 140.3 | 1.92× faster |
| rint | 1,024 elements | 400.4 | 208.3 | 1.92× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 312.5 | 162.5 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,208.0 | 1,667.0 | 1.92× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 2,854.5 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,291.0 | 1,708.0 | 1.93× faster |
| Output reuse: remainder | 8 × 3, float64 | 531.3 | 275.0 | 1.93× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 334.0 | 1.93× faster |
| size | 3 elements | 143.1 | 74.0 | 1.93× faster |
| left shift | 1,024 elements | 462.2 | 239.0 | 1.93× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 129.2 | 1.93× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.4 | 133.4 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 131.2 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,604.5 | 2,375.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 1,458.0 | 1.94× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 308.4 | 1.95× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 308.4 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,625.0 | 1.95× faster |
| bincount | 3 elements | 233.5 | 119.8 | 1.95× faster |
| atleast 2d | 3 elements | 309.6 | 158.7 | 1.95× faster |
| size | 1,024 elements | 144.4 | 74.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,417.0 | 1,750.0 | 1.95× faster |
| atleast 2d | 1,024 elements | 310.2 | 158.7 | 1.95× faster |
| integer add | 1,024 elements, int64 | 448.4 | 229.4 | 1.95× faster |
| Output reuse: multiply | 512 × 3, float64 | 600.0 | 306.3 | 1.96× faster |
| integer operator.matmul | 1,024 elements, int64 | 844.5 | 430.8 | 1.96× faster |
| remainder | 3 elements | 275.1 | 140.3 | 1.96× faster |
| bitwise and | 1,024 elements | 448.3 | 228.3 | 1.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,683.4 | 17,137.5 | 1.97× faster |
| empty like | 3 elements | 178.5 | 90.8 | 1.97× faster |
| integer subtract | 1,024 elements, int64 | 447.9 | 227.7 | 1.97× faster |
| Output reuse: invert | 8 × 3, int64 | 254.2 | 129.2 | 1.97× faster |
| bitwise xor | 1,024 elements | 450.0 | 228.2 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,125.0 | 1,583.0 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,583.0 | 1.97× faster |
| bitwise or | 1,024 elements | 450.2 | 227.9 | 1.98× faster |
| Arguments: take wrap | 8 × 3, float64 | 741.6 | 375.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,062.5 | 1,041.0 | 1.98× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.8 | 237.5 | 1.98× faster |
| squared length | 1,024 elements | 520.8 | 262.7 | 1.98× faster |
| normalize | 1,024 elements | 1,469.4 | 740.5 | 1.98× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,895.5 | 1,458.0 | 1.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,479.5 | 1,750.0 | 1.99× faster |
| where(condition): 2d | 512 × 2 | 4,450.0 | 2,237.5 | 1.99× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,895.5 | 1,958.5 | 1.99× faster |
| subtract | 3 elements | 257.1 | 129.2 | 1.99× faster |
| add | 3 elements | 259.9 | 130.6 | 1.99× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,270.5 | 6,667.0 | 1.99× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,187.5 | 6,625.0 | 1.99× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 472.9 | 237.5 | 1.99× faster |
| copysign | 3 elements | 257.1 | 129.0 | 1.99× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,875.0 | 6,459.0 | 1.99× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,089.5 | 17,100.0 | 1.99× faster |
| array split | 3 elements | 3,032.7 | 1,521.0 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 209.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 334.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 334.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 334.0 | 2.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,896.0 | 6,458.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.5 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,166.0 | 1,584.0 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 308.3 | 154.2 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,417.0 | 1,709.0 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,958.0 | 2,979.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.5 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.5 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,666.5 | 833.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 316.7 | 158.3 | 2.00× faster |
| interp.periodic | 1,024 elements | 22,059.2 | 11,024.2 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 333.0 | 2.00× faster |
| multiply | 3 elements | 259.2 | 129.5 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| ceil | 1,024 elements | 405.1 | 202.0 | 2.01× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 292.0 | 145.5 | 2.01× faster |
| Arguments: bincount weights | 512 elements | 1,641.7 | 816.7 | 2.01× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.8 | 283.3 | 2.01× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 479.2 | 237.5 | 2.02× faster |
| arcsinh | 3 elements | 251.0 | 124.4 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,229.5 | 1,104.5 | 2.02× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,204.2 | 1,091.7 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 1,000.0 | 2.02× faster |
| fmin | 3 elements | 268.3 | 132.5 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,125.0 | 1,542.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,479.5 | 2.03× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 566.7 | 279.2 | 2.03× faster |
| fmax | 3 elements | 267.1 | 131.5 | 2.03× faster |
| absolute | 1,024 elements | 406.0 | 199.4 | 2.04× faster |
| fabs | 3 elements | 237.7 | 116.7 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,208.5 | 1,083.0 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,916.5 | 1,917.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,979.5 | 1,458.0 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 2,827.0 | 1,382.8 | 2.04× faster |
| integer less equal | 1,024 elements, int64 | 431.6 | 210.9 | 2.05× faster |
| operator.left shift | 1,024 elements | 477.3 | 233.2 | 2.05× faster |
| integer equal | 1,024 elements, int64 | 432.1 | 211.0 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 834.0 | 2.05× faster |
| integer less | 1,024 elements, int64 | 432.0 | 210.9 | 2.05× faster |
| bitwise not | 1,024 elements | 403.0 | 196.6 | 2.05× faster |
| integer multiply | 1,024 elements, int64 | 723.3 | 352.8 | 2.05× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 375.0 | 2.05× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 375.0 | 2.05× faster |
| signbit | 1,024 elements | 358.1 | 174.2 | 2.06× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 133.3 | 2.06× faster |
| integer greater | 1,024 elements, int64 | 436.2 | 211.1 | 2.07× faster |
| integer greater equal | 1,024 elements, int64 | 436.5 | 211.0 | 2.07× faster |
| matmul | 1,024 elements | 655.6 | 316.7 | 2.07× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,020.5 | 1,459.0 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 1,166.5 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| rad2deg | 3 elements | 228.3 | 110.1 | 2.07× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 464.1 | 223.8 | 2.07× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 579.1 | 279.2 | 2.07× faster |
| copy | 1,024 elements | 453.5 | 218.1 | 2.08× faster |
| integer operator.subtract | 1,024 elements, int64 | 463.7 | 222.8 | 2.08× faster |
| arcsin | 3 elements | 239.8 | 115.2 | 2.08× faster |
| arange | 3 elements | 259.4 | 124.6 | 2.08× faster |
| floor | 1,024 elements | 409.8 | 196.6 | 2.08× faster |
| inner | 1,024 elements | 609.8 | 292.5 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 959.0 | 2.09× faster |
| Arguments: index range | 512 × 3, float64 | 16,833.3 | 8,070.9 | 2.09× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 468.1 | 224.4 | 2.09× faster |
| operator.xor | 1,024 elements | 467.9 | 224.3 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 958.0 | 2.09× faster |
| invert | 1,024 elements | 410.6 | 196.6 | 2.09× faster |
| integer absolute | 1,024 elements, int64 | 406.9 | 194.5 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 458.0 | 2.09× faster |
| integer not equal | 1,024 elements, int64 | 442.3 | 211.2 | 2.09× faster |
| abs | 1,024 elements | 409.8 | 195.5 | 2.10× faster |
| degrees | 3 elements | 231.3 | 110.3 | 2.10× faster |
| integer abs | 1,024 elements, int64 | 410.6 | 195.6 | 2.10× faster |
| radians | 3 elements | 228.6 | 108.8 | 2.10× faster |
| integer operator.add | 1,024 elements, int64 | 468.7 | 223.0 | 2.10× faster |
| bitwise invert | 1,024 elements | 404.4 | 192.2 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,666.5 | 791.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| negative | 1,024 elements | 418.9 | 198.5 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,750.0 | 2.12× faster |
| floor divide | 3 elements | 268.6 | 126.7 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,709.0 | 5,520.5 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,250.0 | 5,292.0 | 2.13× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 333.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,204.2 | 1,975.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 333.0 | 2.13× faster |
| deg2rad | 3 elements | 230.9 | 108.4 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 958.0 | 2.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 312.5 | 2.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,375.0 | 5,333.0 | 2.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 312.5 | 2.13× faster |
| integer operator.less | 1,024 elements, int64 | 445.9 | 208.9 | 2.13× faster |
| integer operator.less equal | 1,024 elements, int64 | 446.8 | 209.2 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,750.0 | 5,500.0 | 2.14× faster |
| integer operator.equal | 1,024 elements, int64 | 446.4 | 208.9 | 2.14× faster |
| integer operator.multiply | 1,024 elements, int64 | 742.3 | 346.8 | 2.14× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 750.0 | 350.0 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,666.5 | 5,437.5 | 2.15× faster |
| integer positive | 1,024 elements, int64 | 409.9 | 190.8 | 2.15× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 358.3 | 166.7 | 2.15× faster |
| integer operator.greater equal | 1,024 elements, int64 | 449.3 | 208.9 | 2.15× faster |
| arctan | 3 elements | 241.2 | 112.1 | 2.15× faster |
| split | 3 elements | 3,393.3 | 1,575.2 | 2.15× faster |
| Array method: astype | 3 elements | 214.6 | 99.6 | 2.15× faster |
| integer operator.greater | 1,024 elements, int64 | 450.6 | 209.1 | 2.15× faster |
| log1p | 3 elements | 240.4 | 111.5 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,333.5 | 5,250.0 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,750.0 | 5,437.5 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,375.0 | 5,250.0 | 2.17× faster |
| rint | 3 elements | 230.8 | 106.5 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| logical xor | 3 elements | 260.2 | 119.9 | 2.17× faster |
| 3D vector subtraction | pre-existing rows | 273.5 | 125.7 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.5 | 2.18× faster |
| integer operator.not equal | 1,024 elements, int64 | 457.4 | 209.6 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| integer negative | 1,024 elements, int64 | 423.4 | 193.9 | 2.18× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 729.5 | 333.0 | 2.19× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,004.1 | 458.3 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,837.5 | 837.5 | 2.19× faster |
| 2D vector subtraction | pre-existing rows | 271.1 | 123.4 | 2.20× faster |
| unique | 1,024 elements | 13,600.8 | 6,190.1 | 2.20× faster |
| 3D vector addition | pre-existing rows | 275.7 | 125.4 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 417.0 | 2.20× faster |
| Output reuse: maximum | 8 × 3, float64 | 404.2 | 183.3 | 2.21× faster |
| log2 | 3 elements | 237.5 | 107.7 | 2.21× faster |
| squeeze | 1 × 16 × 64 | 199.4 | 90.4 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 1,209.0 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 208.0 | 2.21× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 228.9 | 103.7 | 2.21× faster |
| log | 3 elements | 238.1 | 107.7 | 2.21× faster |
| logical or | 3 elements | 263.4 | 119.1 | 2.21× faster |
| Output reuse: right shift | 8 × 3, int64 | 479.1 | 216.6 | 2.21× faster |
| sinh | 3 elements | 239.6 | 108.3 | 2.21× faster |
| 3D vector component-wise multiplication | pre-existing rows | 278.7 | 125.5 | 2.22× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 281.9 | 126.9 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,666.5 | 750.0 | 2.22× faster |
| log10 | 3 elements | 239.6 | 107.7 | 2.22× faster |
| fmin.different | 3 elements | 243.3 | 108.8 | 2.24× faster |
| 2D vector addition | pre-existing rows | 275.2 | 122.8 | 2.24× faster |
| Output reuse: left shift | 8 × 3, int64 | 477.1 | 212.5 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 334.0 | 2.25× faster |
| Array method: all | 1,024 elements | 1,054.0 | 469.3 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.5 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.5 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 333.5 | 2.25× faster |
| Output reuse: minimum | 8 × 3, float64 | 412.5 | 183.3 | 2.25× faster |
| integer operator.invert | 1,024 elements, int64 | 418.6 | 186.0 | 2.25× faster |
| expm1 | 3 elements | 240.2 | 106.7 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 333.0 | 2.25× faster |
| Output reuse: vecdot | 8 × 3, float64 | 591.7 | 262.5 | 2.25× faster |
| exp | 3 elements | 236.7 | 105.0 | 2.25× faster |
| 2D vector component-wise multiplication | pre-existing rows | 277.3 | 123.0 | 2.25× faster |
| operator.matmul | 1,024 elements | 656.3 | 290.2 | 2.26× faster |
| true divide | 3 elements | 251.3 | 110.9 | 2.27× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,133.3 | 8,850.0 | 2.27× faster |
| divide | 3 elements | 252.3 | 110.9 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,042.0 | 2.28× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,095.9 | 916.7 | 2.29× faster |
| empty like | 1,024 elements | 205.8 | 90.0 | 2.29× faster |
| Output reuse: var | 512 × 3, float64 | 12,966.7 | 5,666.7 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,292.0 | 1,000.0 | 2.29× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,236.0 | 16,227.9 | 2.29× faster |
| shape | 1,024 elements | 136.0 | 59.2 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 417.0 | 2.30× faster |
| integer operator.positive | 1,024 elements, int64 | 417.2 | 181.4 | 2.30× faster |
| shape | 3 elements | 136.3 | 59.2 | 2.30× faster |
| integer operator.negative | 1,024 elements, int64 | 427.0 | 185.1 | 2.31× faster |
| vstack | 1,024 elements | 1,475.0 | 637.9 | 2.31× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 770.5 | 333.0 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 770.5 | 333.0 | 2.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 770.5 | 333.0 | 2.31× faster |
| integer operator.absolute | 1,024 elements, int64 | 425.3 | 183.3 | 2.32× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 895.5 | 2.33× faster |
| integer divide | 1,024 elements, int64 | 1,587.5 | 682.4 | 2.33× faster |
| operator.divmod | 3 elements | 611.8 | 262.7 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| integer true divide | 1,024 elements, int64 | 1,592.1 | 682.4 | 2.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,083.0 | 1,750.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,500.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,500.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.5 | 250.0 | 2.33× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.2 | 172.9 | 2.34× faster |
| isinf | 3 elements | 238.5 | 101.9 | 2.34× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,917.0 | 2.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,975.0 | 5,525.0 | 2.35× faster |
| Arguments: var correction | 512 × 3, float64 | 12,993.7 | 5,525.0 | 2.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,079.1 | 5,556.3 | 2.35× faster |
| signbit | 3 elements | 230.8 | 97.7 | 2.36× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 2,292.0 | 2.36× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,833.0 | 2.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,582.9 | 669.5 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 395.5 | 167.0 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,145.5 | 1,750.0 | 2.37× faster |
| Output reuse: std | 512 × 3, float64 | 13,445.8 | 5,670.8 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 334.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,583.0 | 1,083.0 | 2.39× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,291.5 | 959.0 | 2.39× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,045.8 | 437.5 | 2.39× faster |
| arctan2 | 3 elements | 266.6 | 111.5 | 2.39× faster |
| copy | 3 elements | 280.6 | 117.1 | 2.40× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,029.1 | 429.2 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.5 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 312.5 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 312.5 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| Output reuse: divide | 8 × 3, float64 | 395.8 | 164.6 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,709.0 | 1,125.0 | 2.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 1,708.0 | 2.42× faster |
| distance | 1,024 elements | 1,303.5 | 539.5 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,917.0 | 3,687.5 | 2.42× faster |
| isnan | 3 elements | 238.3 | 98.5 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,875.0 | 3,667.0 | 2.42× faster |
| integer divmod | 3 elements, int64 | 603.7 | 249.2 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 1,083.0 | 2.42× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 292.0 | 2.42× faster |
| Output reuse: add | 8 × 3, float64 | 404.2 | 166.7 | 2.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,145.5 | 1,709.0 | 2.43× faster |
| Output reuse: multiply | 8 × 3, float64 | 404.2 | 166.6 | 2.43× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,483.3 | 5,535.4 | 2.44× faster |
| Arguments: std correction | 512 × 3, float64 | 13,485.4 | 5,533.3 | 2.44× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,552.1 | 5,554.2 | 2.44× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,383.3 | 566.7 | 2.44× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,750.0 | 1,125.0 | 2.44× faster |
| Arguments: tobytes order | 8 × 3, float64 | 275.0 | 112.5 | 2.44× faster |
| isfinite | 3 elements | 240.0 | 98.1 | 2.45× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 591.7 | 241.6 | 2.45× faster |
| Output reuse: fmax | 8 × 3, float64 | 408.3 | 166.7 | 2.45× faster |
| Output reuse: fmin | 8 × 3, float64 | 408.3 | 166.7 | 2.45× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.3 | 166.6 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 562.5 | 229.5 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 183.4 | 2.45× faster |
| unravel index | 3 elements | 466.5 | 190.0 | 2.46× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,458.0 | 1,000.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,604.5 | 3,500.0 | 2.46× faster |
| integer pow | 3 elements, int64 | 256.6 | 104.3 | 2.46× faster |
| in-place power | 1,024 elements | 666.0 | 270.5 | 2.46× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,308.3 | 531.3 | 2.46× faster |
| integer power | 3 elements, int64 | 256.7 | 104.2 | 2.46× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,417.0 | 979.5 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,667.0 | 3,500.0 | 2.48× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,042.0 | 2.48× faster |
| Output reuse: round | 8 × 3, float64 | 620.8 | 250.0 | 2.48× faster |
| transpose | 1 × 3 | 238.5 | 96.0 | 2.48× faster |
| transpose | 16 × 64 | 238.5 | 96.0 | 2.48× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.2 | 162.5 | 2.49× faster |
| count nonzero | 3 elements | 169.2 | 67.9 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| maximum | 3 elements | 260.4 | 104.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 729.5 | 291.0 | 2.51× faster |
| minimum | 3 elements | 260.6 | 103.8 | 2.51× faster |
| Arguments: interp period | 512 elements | 9,504.2 | 3,781.2 | 2.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,041.0 | 1,208.0 | 2.52× faster |
| column stack | 1,024 elements | 1,883.5 | 745.0 | 2.53× faster |
| sin | 3 elements | 233.9 | 92.4 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 1,167.0 | 2.54× faster |
| tan | 3 elements | 234.4 | 92.2 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,145.5 | 2,417.0 | 2.54× faster |
| unique: return counts | 512 elements | 7,558.3 | 2,970.9 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,459.0 | 1,750.0 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,437.0 | 5,270.5 | 2.55× faster |
| Arguments: reshape copy | 512 × 3, float64 | 925.0 | 362.5 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,083.0 | 5,125.0 | 2.55× faster |
| nonzero | 3 elements | 336.5 | 131.7 | 2.56× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.8 | 575.0 | 2.56× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,925.0 | 2,706.3 | 2.56× faster |
| hypot | 3 elements | 258.5 | 100.8 | 2.56× faster |
| cos | 3 elements | 237.5 | 92.5 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,958.0 | 5,042.0 | 2.57× faster |
| arccos | 3 elements | 239.8 | 93.2 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.0 | 2.58× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 420.9 | 2.58× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,209.0 | 854.5 | 2.59× faster |
| ceil | 3 elements | 235.0 | 90.8 | 2.59× faster |
| logical and | 3 elements | 262.7 | 101.5 | 2.59× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 366.7 | 141.6 | 2.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,834.0 | 708.0 | 2.59× faster |
| isscalar | 1,024 elements | 469.4 | 181.2 | 2.59× faster |
| integer positive | 3 elements, int64 | 232.6 | 89.7 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,541.0 | 1,750.0 | 2.59× faster |
| floor | 3 elements | 235.5 | 90.7 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,375.0 | 5,145.5 | 2.60× faster |
| integer floor divide | 3 elements, int64 | 257.1 | 98.9 | 2.60× faster |
| isscalar | 3 elements | 469.4 | 180.4 | 2.60× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,116.6 | 429.1 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 541.5 | 208.0 | 2.60× faster |
| integer mod | 3 elements, int64 | 257.1 | 98.7 | 2.60× faster |
| integer negative | 3 elements, int64 | 231.4 | 88.8 | 2.61× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 95.9 | 2.61× faster |
| integer abs | 3 elements, int64 | 231.5 | 88.7 | 2.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 750.0 | 2.61× faster |
| integer remainder | 3 elements, int64 | 257.5 | 98.6 | 2.61× faster |
| integer equal | 3 elements, int64 | 257.6 | 98.5 | 2.62× faster |
| positive | 3 elements | 232.2 | 88.7 | 2.62× faster |
| reshape | 1,024 elements | 404.4 | 154.4 | 2.62× faster |
| integer greater equal | 3 elements, int64 | 258.5 | 98.6 | 2.62× faster |
| sign | 3 elements | 235.2 | 89.7 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 333.5 | 2.62× faster |
| integer less | 3 elements, int64 | 258.7 | 98.6 | 2.62× faster |
| integer less equal | 3 elements, int64 | 257.7 | 98.1 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 333.0 | 2.63× faster |
| result type | 3 elements | 134.4 | 51.1 | 2.63× faster |
| result type | 1,024 elements | 134.4 | 51.1 | 2.63× faster |
| integer not equal | 3 elements, int64 | 258.6 | 98.3 | 2.63× faster |
| integer multiply | 3 elements, int64 | 254.0 | 96.5 | 2.63× faster |
| integer add | 3 elements, int64 | 253.3 | 96.2 | 2.63× faster |
| bitwise and | 3 elements | 253.9 | 96.1 | 2.64× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,816.7 | 687.5 | 2.64× faster |
| integer greater | 3 elements, int64 | 258.7 | 97.9 | 2.64× faster |
| unravel index | 1,024 elements | 1,883.3 | 711.9 | 2.65× faster |
| integer absolute | 3 elements, int64 | 233.7 | 88.3 | 2.65× faster |
| integer subtract | 3 elements, int64 | 253.1 | 95.6 | 2.65× faster |
| integer maximum | 3 elements, int64 | 253.4 | 95.7 | 2.65× faster |
| right shift | 3 elements | 253.9 | 95.7 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.0 | 2,291.5 | 2.65× faster |
| Output reuse: mean | 512 × 3, float64 | 5,243.8 | 1,975.0 | 2.66× faster |
| logical not | 3 elements | 234.1 | 88.1 | 2.66× faster |
| bitwise xor | 3 elements | 255.4 | 96.1 | 2.66× faster |
| 3D vector component-wise division | pre-existing rows | 267.4 | 100.6 | 2.66× faster |
| count nonzero | 1,024 elements | 514.4 | 193.5 | 2.66× faster |
| in-place right shift | 1,024 elements | 666.0 | 250.0 | 2.66× faster |
| less | 3 elements | 262.2 | 98.4 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.5 | 250.0 | 2.67× faster |
| equal | 3 elements | 262.3 | 98.2 | 2.67× faster |
| left shift | 3 elements | 256.9 | 96.1 | 2.67× faster |
| searchsorted | 1,024 elements | 8,123.1 | 3,035.2 | 2.68× faster |
| greater equal | 3 elements | 263.8 | 98.5 | 2.68× faster |
| invert | 3 elements | 235.2 | 87.8 | 2.68× faster |
| integer minimum | 3 elements, int64 | 257.5 | 96.1 | 2.68× faster |
| bitwise not | 3 elements | 234.2 | 87.4 | 2.68× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 368.7 | 137.5 | 2.68× faster |
| bitwise or | 3 elements | 257.2 | 95.9 | 2.68× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,195.8 | 445.8 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,125.0 | 791.5 | 2.68× faster |
| bitwise invert | 3 elements | 234.1 | 87.1 | 2.69× faster |
| less equal | 3 elements | 263.0 | 97.8 | 2.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,084.0 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 562.5 | 209.0 | 2.69× faster |
| copysign | 1,024 elements | 701.9 | 260.4 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 834.0 | 2.70× faster |
| not equal | 3 elements | 264.6 | 98.0 | 2.70× faster |
| where | 1,024 elements | 1,050.5 | 388.9 | 2.70× faster |
| greater | 3 elements | 264.5 | 97.9 | 2.70× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.5 | 2,250.0 | 2.70× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 147.9 | 2.70× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 791.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 791.0 | 292.0 | 2.71× faster |
| Array method: sum | 1,024 elements | 568.0 | 209.5 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| integer operator.power | 3 elements, int64 | 269.3 | 99.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 291.0 | 2.72× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,270.5 | 833.0 | 2.73× faster |
| 2D vector component-wise division | pre-existing rows | 266.8 | 97.7 | 2.73× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 334.0 | 2.75× faster |
| column stack | 3 elements | 1,066.5 | 388.3 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,291.0 | 833.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 916.0 | 333.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 333.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 333.0 | 2.75× faster |
| around.decimals | 3 elements | 1,430.0 | 519.0 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 708.0 | 2.77× faster |
| Output reuse: positive | 512 × 3, float64 | 797.9 | 287.5 | 2.78× faster |
| round.decimals | 3 elements | 1,455.0 | 524.0 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.5 | 375.0 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 812.5 | 292.0 | 2.78× faster |
| in-place power | 3 elements | 291.0 | 104.5 | 2.78× faster |
| vstack | 3 elements | 1,145.0 | 411.0 | 2.79× faster |
| sqrt | 3 elements | 226.7 | 81.2 | 2.79× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 954.1 | 341.6 | 2.79× faster |
| negative | 3 elements | 233.8 | 83.7 | 2.79× faster |
| diag | 32 elements | 909.0 | 325.0 | 2.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,725.0 | 616.6 | 2.80× faster |
| abs | 3 elements | 235.1 | 83.9 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 208.0 | 2.81× faster |
| integer operator.greater equal | 3 elements, int64 | 275.0 | 97.9 | 2.81× faster |
| 2D vector absolute value | pre-existing rows | 233.0 | 82.9 | 2.81× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,716.6 | 610.5 | 2.81× faster |
| 3D vector absolute value | pre-existing rows | 235.5 | 83.2 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,833.5 | 1,000.0 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 274.2 | 96.6 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,042.0 | 2.84× faster |
| integer operator.less | 3 elements, int64 | 273.8 | 96.4 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| integer pow | 1,024 elements, int64 | 1,816.4 | 639.0 | 2.84× faster |
| integer power | 1,024 elements, int64 | 1,816.2 | 638.7 | 2.84× faster |
| integer operator.equal | 3 elements, int64 | 273.6 | 96.2 | 2.84× faster |
| absolute | 3 elements | 237.5 | 83.5 | 2.84× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.5 | 1,208.0 | 2.85× faster |
| integer operator.power | 1,024 elements, int64 | 1,827.5 | 642.1 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| Arguments: tobytes order | 512 × 3, float64 | 881.2 | 308.3 | 2.86× faster |
| integer operator.less equal | 3 elements, int64 | 275.0 | 96.2 | 2.86× faster |
| stack | 1,024 elements | 1,573.5 | 550.0 | 2.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 834.0 | 291.0 | 2.87× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 991.7 | 345.9 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.0 | 2.87× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.0 | 2.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.0 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.0 | 2.87× faster |
| diff | 1,024 elements | 1,322.5 | 460.6 | 2.87× faster |
| integer operator.greater | 3 elements, int64 | 275.1 | 95.8 | 2.87× faster |
| bool | scalar 3 | 162.9 | 56.7 | 2.87× faster |
| operator.floordiv | 3 elements | 273.9 | 95.3 | 2.87× faster |
| integer operator.remainder | 3 elements, int64 | 267.1 | 92.9 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,479.5 | 1,208.0 | 2.88× faster |
| Output reuse: not equal | 8 × 3, float64 | 408.4 | 141.6 | 2.88× faster |
| bool | scalar 1,024 | 163.5 | 56.5 | 2.89× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,245.9 | 775.0 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,187.5 | 4,541.5 | 2.90× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,416.7 | 487.5 | 2.91× faster |
| Output reuse: stack | 8 × 3, float64 | 1,504.1 | 516.7 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 959.0 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.5 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.5 | 2.91× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 141.6 | 2.91× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 141.6 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.0 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,167.0 | 4,500.0 | 2.93× faster |
| variable-count repeat | 8 elements, int64, reversed | 854.5 | 292.0 | 2.93× faster |
| Output reuse: greater equal | 8 × 3, float64 | 414.5 | 141.6 | 2.93× faster |
| Array method: astype | 1,024 elements | 650.8 | 222.3 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 270.5 | 2.93× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 239.8 | 81.9 | 2.93× faster |
| reshape | 3 elements | 405.6 | 138.1 | 2.94× faster |
| operator.right shift | 3 elements | 271.0 | 92.2 | 2.94× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 979.5 | 333.0 | 2.94× faster |
| Output reuse: greater | 8 × 3, float64 | 416.6 | 141.6 | 2.94× faster |
| operator.xor | 3 elements | 274.5 | 93.3 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,812.5 | 4,354.5 | 2.94× faster |
| integer operator.bitwise and | 3 elements, int64 | 272.9 | 92.7 | 2.94× faster |
| broadcast arrays | 1,024 elements | 763.5 | 259.0 | 2.95× faster |
| integer operator.bitwise or | 3 elements, int64 | 273.3 | 92.7 | 2.95× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 139.6 | 2.95× faster |
| integer operator.positive | 3 elements, int64 | 245.1 | 82.9 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,812.5 | 4,333.0 | 2.96× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,479.5 | 500.0 | 2.96× faster |
| broadcast arrays | 3 elements | 763.3 | 257.9 | 2.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,125.0 | 2,062.5 | 2.97× faster |
| 2D vector unary plus | pre-existing rows | 244.5 | 82.3 | 2.97× faster |
| operator.left shift | 3 elements | 273.5 | 92.0 | 2.97× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,867.1 | 6,682.9 | 2.97× faster |
| 3D vector unary plus | pre-existing rows | 245.6 | 82.6 | 2.97× faster |
| integer operator.multiply | 3 elements, int64 | 274.9 | 92.2 | 2.98× faster |
| take | 1,024 elements | 2,893.5 | 968.5 | 2.99× faster |
| integer operator.subtract | 3 elements, int64 | 271.8 | 90.9 | 2.99× faster |
| Arguments: searchsorted right | 512 elements | 660.5 | 220.8 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,481.3 | 493.8 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 750.0 | 250.0 | 3.00× faster |
| integer operator.negative | 3 elements, int64 | 242.4 | 80.7 | 3.00× faster |
| in-place bitwise or | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| array | 1,024 elements | 20,045.6 | 6,665.7 | 3.01× faster |
| Arguments: index range | 8 × 3, float64 | 1,254.2 | 416.6 | 3.01× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 741.7 | 245.9 | 3.02× faster |
| Array method: max | 3 elements | 369.8 | 122.6 | 3.02× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,270.5 | 1,084.0 | 3.02× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,583.0 | 3,167.0 | 3.03× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,584.0 | 3,167.0 | 3.03× faster |
| determinant | 32 × 32 | 4,827.7 | 1,594.5 | 3.03× faster |
| integer operator.invert | 3 elements, int64 | 244.2 | 80.5 | 3.03× faster |
| random.rand | 3 elements | 350.2 | 115.4 | 3.03× faster |
| integer operator.absolute | 3 elements, int64 | 242.5 | 79.9 | 3.04× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,166.5 | 1,042.0 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,739.6 | 1,558.3 | 3.04× faster |
| linalg.det | 32 × 32 | 4,850.5 | 1,593.6 | 3.04× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,814.5 | 595.8 | 3.05× faster |
| integer operator.add | 3 elements, int64 | 276.5 | 90.7 | 3.05× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,917.0 | 3,250.0 | 3.05× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,575.0 | 843.7 | 3.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,654.2 | 541.7 | 3.05× faster |
| Array method: min | 3 elements | 370.6 | 121.3 | 3.06× faster |
| Arguments: reshape copy | 8 × 3, float64 | 687.5 | 225.0 | 3.06× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,050.0 | 3,941.7 | 3.06× faster |
| Array protocol: iter | 1,024 int64 elements | 20,271.2 | 6,616.1 | 3.06× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,668.7 | 541.7 | 3.08× faster |
| variable-count repeat | 8 elements, int64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 770.5 | 250.0 | 3.08× faster |
| diag | 3 elements | 662.3 | 214.8 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 500.0 | 3.08× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,917.0 | 3,209.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| in-place bitwise and | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| sort | 3 elements, non-monotonic | 516.0 | 166.2 | 3.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,334.0 | 750.0 | 3.11× faster |
| array equiv | 3 elements | 935.4 | 299.6 | 3.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,562.5 | 500.0 | 3.12× faster |
| Array method: prod | 3 elements | 440.2 | 140.8 | 3.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 959.0 | 3.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 959.0 | 3.13× faster |
| greater | 1,024 elements | 667.8 | 213.3 | 3.13× faster |
| greater equal | 1,024 elements | 667.9 | 213.0 | 3.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,437.5 | 458.0 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 583.5 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.0 | 1,166.0 | 3.14× faster |
| eye | 32 × 32 | 1,015.0 | 322.3 | 3.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| less | 1,024 elements | 666.4 | 210.8 | 3.16× faster |
| equal | 1,024 elements | 667.0 | 210.9 | 3.16× faster |
| less equal | 1,024 elements | 666.8 | 210.8 | 3.16× faster |
| not equal | 1,024 elements | 668.5 | 211.3 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 959.0 | 3.17× faster |
| Arguments: unique equal nan | 512 elements | 7,577.1 | 2,387.5 | 3.17× faster |
| fliplr | 3 elements | 245.2 | 77.1 | 3.18× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 954.2 | 300.0 | 3.18× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,208.4 | 693.8 | 3.18× faster |
| hstack | 1,024 elements | 1,145.8 | 359.4 | 3.19× faster |
| fliplr | 1,024 elements | 245.4 | 76.9 | 3.19× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,156.2 | 675.0 | 3.19× faster |
| flatnonzero | 3 elements | 583.1 | 182.5 | 3.20× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 834.0 | 3.20× faster |
| frombuffer.offset | 3 elements | 317.9 | 99.4 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,333.0 | 1,042.0 | 3.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 312.5 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 833.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 792.0 | 3.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 792.0 | 3.21× faster |
| Arguments: ones like shape | 512 × 3, float64 | 977.1 | 304.2 | 3.21× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,141.7 | 666.7 | 3.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 959.0 | 3.21× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,804.1 | 560.5 | 3.22× faster |
| positive | 1,024 elements | 632.2 | 196.4 | 3.22× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 541.0 | 3.23× faster |
| Output reuse: argmax | 8 × 3, float64 | 620.8 | 191.6 | 3.24× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,000.0 | 308.4 | 3.24× faster |
| frombuffer.offset | 1,024 elements | 322.7 | 99.4 | 3.25× faster |
| 3D vector negation | pre-existing rows | 245.6 | 75.6 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 541.0 | 166.0 | 3.26× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 792.0 | 3.26× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 792.0 | 3.26× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,666.7 | 816.6 | 3.27× faster |
| 2D vector negation | pre-existing rows | 245.3 | 75.1 | 3.27× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,145.5 | 3.27× faster |
| Output reuse: argmin | 8 × 3, float64 | 620.9 | 189.6 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 458.0 | 3.28× faster |
| cumprod | 1,024 elements | 4,475.6 | 1,365.5 | 3.28× faster |
| moveaxis | 1 × 3 | 1,558.3 | 475.4 | 3.28× faster |
| Arguments: full like shape | 512 × 3, float64 | 983.4 | 300.0 | 3.28× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 454.8 | 138.6 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,625.0 | 1,708.5 | 3.29× faster |
| moveaxis | 16 × 64 | 1,566.0 | 475.6 | 3.29× faster |
| Output reuse: clip | 8 × 3, float64 | 1,208.3 | 366.7 | 3.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,166.6 | 1,566.6 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,167.0 | 958.0 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 14,105.0 | 4,265.8 | 3.31× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,083.0 | 1,833.0 | 3.32× faster |
| all | 1,024 elements | 1,449.7 | 434.5 | 3.34× faster |
| nonzero | 1,024 elements | 2,384.8 | 714.6 | 3.34× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,125.0 | 1,833.5 | 3.34× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,154.2 | 2,137.5 | 3.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 833.0 | 3.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,042.0 | 3.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 792.0 | 3.37× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 792.0 | 3.37× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,229.5 | 958.0 | 3.37× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,042.0 | 1,792.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,770.5 | 1,708.0 | 3.38× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,225.0 | 2,137.5 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 542.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.0 | 542.0 | 3.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,834.0 | 542.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,834.0 | 542.0 | 3.38× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,725.0 | 1,395.8 | 3.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,083.0 | 1,500.0 | 3.39× faster |
| array equal | 3 elements | 782.3 | 230.6 | 3.39× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,175.0 | 345.9 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,666.0 | 1,667.0 | 3.40× faster |
| Array protocol: iter | 3 int64 elements | 428.0 | 125.9 | 3.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,212.5 | 1,533.3 | 3.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,125.0 | 625.0 | 3.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,104.5 | 1,500.0 | 3.40× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,952.1 | 7,620.8 | 3.41× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.5 | 562.5 | 3.41× faster |
| array equiv | 1,024 elements | 1,402.1 | 410.6 | 3.41× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.5 | 500.0 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,125.0 | 1,791.0 | 3.42× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,100.0 | 7,620.9 | 3.42× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,195.8 | 639.6 | 3.43× faster |
| rollaxis | 1 × 3 | 392.1 | 114.2 | 3.43× faster |
| rollaxis | 16 × 64 | 392.9 | 114.4 | 3.43× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,102.1 | 7,887.5 | 3.44× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 145.5 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.5 | 1,042.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 520.5 | 3.44× faster |
| flatnonzero | 1,024 elements | 2,634.8 | 765.2 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,750.0 | 1,667.0 | 3.45× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.7 | 287.5 | 3.45× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,250.0 | 7,887.5 | 3.45× faster |
| intp | scalar 1,024 | 190.8 | 55.2 | 3.46× faster |
| int64 | scalar 3 | 191.0 | 55.2 | 3.46× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,537.5 | 443.8 | 3.46× faster |
| trace | 32 × 32 | 686.5 | 198.1 | 3.47× faster |
| int64 | scalar 1,024 | 191.3 | 55.2 | 3.47× faster |
| ix  | 1,024 elements | 1,305.6 | 376.4 | 3.47× faster |
| intp | scalar 3 | 191.5 | 55.2 | 3.47× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,408.3 | 7,595.9 | 3.48× faster |
| logical or | 1,024 elements | 1,056.7 | 303.9 | 3.48× faster |
| full | 1,024 elements | 635.2 | 182.5 | 3.48× faster |
| clip | 1,024 elements | 1,910.0 | 547.9 | 3.49× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,120.8 | 320.9 | 3.49× faster |
| Output reuse: not equal | 512 × 3, float64 | 962.5 | 275.0 | 3.50× faster |
| diff | 3 elements | 1,124.0 | 320.4 | 3.51× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,416.0 | 1,541.0 | 3.51× faster |
| eye | 2 × 2 | 701.5 | 199.2 | 3.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,666.5 | 1,604.5 | 3.53× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,062.5 | 584.0 | 3.53× faster |
| Array method: any | 3 elements | 721.9 | 204.4 | 3.53× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,209.0 | 625.0 | 3.53× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,835.4 | 7,591.7 | 3.53× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,750.0 | 1,625.0 | 3.54× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,396.0 | 959.0 | 3.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,312.0 | 1,500.0 | 3.54× faster |
| meshgrid | two 32-element vectors | 6,469.6 | 1,823.5 | 3.55× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,625.0 | 458.0 | 3.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,770.5 | 1,625.0 | 3.55× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,800.0 | 506.2 | 3.56× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,792.0 | 1,625.0 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,541.0 | 1,833.0 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,083.0 | 583.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,375.0 | 1,500.0 | 3.58× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 500.0 | 3.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,792.0 | 500.0 | 3.58× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.5 | 959.0 | 3.58× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.5 | 959.0 | 3.58× faster |
| full like | 1,024 elements | 740.8 | 206.5 | 3.59× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,260.4 | 7,862.5 | 3.59× faster |
| Output reuse: equal | 512 × 3, float64 | 958.4 | 266.6 | 3.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 417.0 | 3.60× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,396.0 | 1,500.0 | 3.60× faster |
| divmod | 3 elements | 607.3 | 168.7 | 3.60× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 625.0 | 3.60× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 625.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 266.7 | 3.61× faster |
| Output reuse: less | 512 × 3, float64 | 962.5 | 266.6 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,479.5 | 1,792.0 | 3.62× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,725.0 | 1,306.3 | 3.62× faster |
| ix  | 3 elements | 1,305.8 | 360.3 | 3.62× faster |
| array equal | 1,024 elements | 1,244.8 | 342.7 | 3.63× faster |
| Arguments: index tuple | 8 × 3, float64 | 954.1 | 262.5 | 3.63× faster |
| Arguments: index tuple | 512 × 3, float64 | 954.1 | 262.5 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.5 | 1,208.0 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,833.0 | 500.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,417.0 | 1,750.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,834.0 | 500.0 | 3.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,562.5 | 425.0 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,643.8 | 1,804.1 | 3.68× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.7 | 262.5 | 3.68× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,966.7 | 7,864.5 | 3.68× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 417.0 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,479.0 | 1,750.0 | 3.70× faster |
| Arguments: astype dtype | 512 × 3, float64 | 897.9 | 241.6 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 541.0 | 145.5 | 3.72× faster |
| trace | 1 × 3 | 686.7 | 184.4 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 145.5 | 3.73× faster |
| take | 3 elements | 575.0 | 154.2 | 3.73× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,052.1 | 1,885.4 | 3.74× faster |
| Output reuse: greater | 512 × 3, float64 | 966.7 | 258.4 | 3.74× faster |
| identity | 32 × 32 | 1,242.1 | 331.5 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,562.5 | 417.0 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,125.0 | 1,625.0 | 3.77× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,125.0 | 1,625.0 | 3.77× faster |
| isneginf | 1,024 elements | 1,150.4 | 304.0 | 3.78× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,097.9 | 289.6 | 3.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,166.5 | 1,625.0 | 3.79× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,584.0 | 416.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,542.0 | 666.0 | 3.82× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,125.0 | 1,604.5 | 3.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,916.0 | 500.0 | 3.83× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,710.4 | 445.8 | 3.84× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,537.5 | 400.0 | 3.84× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,770.5 | 979.5 | 3.85× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,800.0 | 3,308.4 | 3.87× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 516.3 | 133.3 | 3.87× faster |
| Output reuse: prod | 512 × 3, float64 | 3,845.8 | 991.7 | 3.88× faster |
| stack | 3 elements | 1,247.7 | 321.7 | 3.88× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,292.0 | 333.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 333.0 | 3.88× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,489.6 | 1,412.5 | 3.89× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 812.5 | 208.0 | 3.91× faster |
| ones | 1,024 elements | 704.8 | 180.4 | 3.91× faster |
| ravel multi index | 3 elements | 600.4 | 153.5 | 3.91× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,525.0 | 1,412.5 | 3.91× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,589.6 | 406.3 | 3.91× faster |
| expand dims | 3 elements | 916.0 | 234.0 | 3.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,708.0 | 1,458.0 | 3.91× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 522.5 | 133.3 | 3.92× faster |
| around | 1,024 elements | 782.7 | 199.6 | 3.92× faster |
| expand dims | 1,024 elements | 917.7 | 233.7 | 3.93× faster |
| 2D vector addition | indexed row, tuple as left operand | 524.5 | 133.3 | 3.93× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,245.8 | 820.8 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,645.5 | 667.0 | 3.97× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 875.0 | 3.98× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,241.6 | 812.5 | 3.99× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 667.0 | 4.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 666.5 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,810.4 | 702.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| cross | 1,024 × 3 | 14,981.2 | 3,699.8 | 4.05× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.3 | 124.5 | 4.05× faster |
| round | 1,024 elements | 775.4 | 191.2 | 4.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,667.0 | 1,395.5 | 4.06× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,542.0 | 625.0 | 4.07× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,542.0 | 625.0 | 4.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,542.0 | 625.0 | 4.07× faster |
| broadcast shapes | 3 elements | 765.4 | 187.9 | 4.07× faster |
| broadcast shapes | 1,024 elements | 770.0 | 188.1 | 4.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 458.0 | 4.09× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,635.4 | 397.9 | 4.11× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.5 | 833.0 | 4.13× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,375.0 | 333.0 | 4.13× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,654.1 | 400.0 | 4.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,677.1 | 404.1 | 4.15× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 518.5 | 124.6 | 4.16× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,375.0 | 1,291.0 | 4.16× faster |
| Arguments: searchsorted right | 8 elements | 641.6 | 154.1 | 4.16× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 540.7 | 129.7 | 4.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 958.0 | 4.18× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 785.4 | 187.5 | 4.19× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,395.5 | 333.0 | 4.19× faster |
| cumsum | 1,024 elements | 4,463.1 | 1,064.8 | 4.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,396.0 | 333.0 | 4.19× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 501.9 | 119.7 | 4.19× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 834.0 | 4.20× faster |
| integer divide | 3 elements, int64 | 535.5 | 127.6 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,542.0 | 604.5 | 4.21× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 523.6 | 124.5 | 4.21× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 545.2 | 129.5 | 4.21× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.1 | 124.6 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,459.0 | 583.0 | 4.22× faster |
| Arguments: take clip | 512 × 3, float64 | 4,447.9 | 1,054.2 | 4.22× faster |
| 3D vector addition | indexed row, tuple as left operand | 547.1 | 129.5 | 4.22× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 775.0 | 183.3 | 4.23× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,375.0 | 1,270.5 | 4.23× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 529.4 | 125.1 | 4.23× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,277.1 | 1,483.3 | 4.23× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| integer true divide | 3 elements, int64 | 540.2 | 127.4 | 4.24× faster |
| Array method: sum | 3 elements | 374.8 | 88.3 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,416.0 | 333.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 333.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 333.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.5 | 333.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,416.5 | 333.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.5 | 333.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| Array method: mean | 1,024 elements | 1,396.7 | 328.1 | 4.26× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,137.5 | 266.7 | 4.27× faster |
| Output reuse: take | 512 × 3, float64 | 3,908.4 | 914.6 | 4.27× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 179,014.5 | 41,881.2 | 4.27× faster |
| broadcast to | 3 elements | 1,379.2 | 322.3 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,108.4 | 491.7 | 4.29× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,039.6 | 475.0 | 4.29× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 542.8 | 126.4 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 291.0 | 4.30× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 417.0 | 4.30× faster |
| Arguments: full like shape | 8 × 3, float64 | 825.0 | 191.7 | 4.30× faster |
| interp.unordered | 3 elements | 510.0 | 118.5 | 4.30× faster |
| Arguments: ones like shape | 8 × 3, float64 | 808.4 | 187.5 | 4.31× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,520.5 | 583.5 | 4.32× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,520.5 | 583.0 | 4.32× faster |
| broadcast to | 1,024 elements | 1,395.4 | 322.7 | 4.32× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,154.2 | 266.7 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 541.0 | 125.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 541.0 | 125.0 | 4.33× faster |
| identity | 2 × 2 | 929.0 | 214.6 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 125.0 | 4.34× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 792.0 | 4.34× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 792.0 | 4.34× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 792.0 | 4.34× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 792.0 | 4.34× faster |
| 3D vector addition | indexed row, tuple as right operand | 548.9 | 126.4 | 4.34× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,271.0 | 292.0 | 4.35× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.3 | 125.8 | 4.36× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.5 | 4.37× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 602.0 | 137.5 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,375.0 | 312.5 | 4.40× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 312.5 | 4.40× faster |
| interp | 3 elements | 506.0 | 114.8 | 4.41× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,160.4 | 943.8 | 4.41× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 536.8 | 121.7 | 4.41× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,291.0 | 292.0 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,291.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,291.5 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 292.0 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,292.0 | 292.0 | 4.42× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,029.1 | 458.4 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,291.5 | 291.5 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 291.5 | 4.43× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,395.8 | 314.6 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 291.0 | 4.44× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 833.5 | 4.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 833.0 | 4.45× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,112.5 | 470.8 | 4.49× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| meshgrid | two 3-element vectors | 5,947.7 | 1,316.5 | 4.52× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,075.0 | 679.1 | 4.53× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,964.6 | 1,095.8 | 4.53× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,416.5 | 312.5 | 4.53× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,341.7 | 295.8 | 4.54× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,709.0 | 375.0 | 4.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,334.0 | 292.0 | 4.57× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 146.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,479.5 | 542.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,334.0 | 291.5 | 4.58× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 750.0 | 4.58× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,334.0 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 145.5 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 145.5 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 145.5 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 145.5 | 4.58× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 625.0 | 4.60× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 750.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,500.0 | 542.0 | 4.61× faster |
| integer operator.true divide | 3 elements, int64 | 551.6 | 119.4 | 4.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 541.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 541.0 | 4.62× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.7 | 98.1 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,354.5 | 292.0 | 4.64× faster |
| 2D vector subtraction | existing row, tuple as left operand | 451.2 | 97.2 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,520.5 | 541.0 | 4.66× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,333.0 | 500.0 | 4.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 375.0 | 4.67× faster |
| ones like | 1,024 elements | 855.0 | 182.7 | 4.68× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,791.6 | 1,450.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,542.0 | 542.0 | 4.69× faster |
| indices | 32 × 32 | 2,095.2 | 445.2 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 291.5 | 4.72× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,375.0 | 291.5 | 4.72× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.0 | 291.5 | 4.72× faster |
| 2D vector addition | existing row, tuple as left operand | 455.4 | 96.4 | 4.72× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 791.0 | 167.0 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.0 | 167.0 | 4.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,354.5 | 917.0 | 4.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 916.0 | 4.78× faster |
| zeros like | 1,024 elements | 793.6 | 166.0 | 4.78× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,664.6 | 6,825.0 | 4.79× faster |
| full like | 3 elements | 574.4 | 120.0 | 4.79× faster |
| full | 3 elements | 478.7 | 100.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,395.5 | 500.0 | 4.79× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,435.4 | 1,133.4 | 4.80× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,604.5 | 542.0 | 4.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 452.9 | 94.1 | 4.81× faster |
| matmul | 3 elements | 513.7 | 106.7 | 4.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,312.5 | 479.5 | 4.82× faster |
| zeros like: dtype=int | 512 elements | 804.2 | 166.7 | 4.82× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,154.2 | 445.8 | 4.83× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 440.6 | 91.1 | 4.84× faster |
| 2D vector subtraction | existing row, tuple as right operand | 448.9 | 92.8 | 4.84× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,116.6 | 437.5 | 4.84× faster |
| isposinf | 1,024 elements | 1,472.7 | 304.0 | 4.84× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,416.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 541.0 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,625.0 | 541.0 | 4.85× faster |
| zeros like: dtype=float | 512 elements | 808.4 | 166.6 | 4.85× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,646.0 | 750.0 | 4.86× faster |
| std | 1,024 elements | 5,460.8 | 1,122.3 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,191.7 | 450.0 | 4.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 708.0 | 4.88× faster |
| where | 3 elements | 523.3 | 107.1 | 4.89× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,667.0 | 750.0 | 4.89× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,106.3 | 6,762.5 | 4.90× faster |
| 2D vector addition | existing row, tuple as right operand | 453.3 | 92.5 | 4.90× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| sum | 1,024 elements | 1,045.1 | 211.6 | 4.94× faster |
| vecdot | 3 elements | 468.1 | 94.6 | 4.95× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,800.0 | 564.6 | 4.96× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,868.7 | 979.2 | 4.97× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 442.3 | 88.6 | 4.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,916.5 | 583.5 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,875.0 | 375.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 250.0 | 5.00× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,254.2 | 450.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| repeat | 3 elements | 561.5 | 111.9 | 5.02× faster |
| 3D vector subtraction | existing row, tuple as left operand | 476.3 | 94.7 | 5.03× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 466.0 | 92.6 | 5.03× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 478.6 | 95.1 | 5.03× faster |
| 3D vector addition | existing row, tuple as left operand | 479.2 | 95.2 | 5.03× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,520.5 | 500.0 | 5.04× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 792.0 | 5.05× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 792.0 | 5.05× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,479.0 | 292.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,729.2 | 5,862.5 | 5.07× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,959.0 | 583.5 | 5.07× faster |
| 3D vector subtraction | existing row, tuple as right operand | 473.7 | 93.2 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 270.5 | 5.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,906.3 | 4,693.8 | 5.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,333.5 | 458.0 | 5.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 417.0 | 5.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,334.0 | 458.0 | 5.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,979.5 | 584.0 | 5.10× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,889.5 | 4,679.2 | 5.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,917.0 | 375.0 | 5.11× faster |
| rad2deg | 1,024 elements | 1,272.1 | 248.5 | 5.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 584.0 | 5.14× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.7 | 343.7 | 5.14× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 477.8 | 92.8 | 5.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,687.5 | 520.5 | 5.16× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.5 | 250.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,292.0 | 250.0 | 5.17× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,800.0 | 541.6 | 5.17× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 467.5 | 90.3 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 458.0 | 5.19× faster |
| Output reuse: logical xor | 8 × 3, float64 | 929.2 | 179.1 | 5.19× faster |
| 3D vector addition | existing row, tuple as right operand | 477.7 | 92.0 | 5.19× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,958.5 | 1,917.0 | 5.19× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,173.0 | 5,806.3 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 417.0 | 5.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 584.0 | 5.21× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,791.0 | 917.0 | 5.22× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,410.4 | 4,668.7 | 5.23× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 708.5 | 5.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.5 | 541.0 | 5.24× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,412.5 | 4,652.1 | 5.25× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,250.0 | 1,000.0 | 5.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 500.0 | 5.25× faster |
| Output reuse: logical and | 8 × 3, float64 | 941.7 | 179.1 | 5.26× faster |
| integer operator.matmul | 3 elements, int64 | 498.6 | 94.7 | 5.27× faster |
| degrees | 1,024 elements | 1,276.0 | 241.8 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D vector cross product | pre-existing rows | 303.2 | 57.2 | 5.30× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,958.0 | 1,875.0 | 5.31× faster |
| Array method: all | 3 elements | 643.6 | 120.7 | 5.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,333.5 | 437.5 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 125.0 | 5.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,145.9 | 4,691.6 | 5.36× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,293.8 | 4,704.2 | 5.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,291.0 | 792.0 | 5.42× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,591.7 | 1,027.1 | 5.44× faster |
| zeros like: dtype=int | 8 elements | 704.2 | 129.2 | 5.45× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,527.1 | 4,683.3 | 5.45× faster |
| zeros like: dtype=bool | 512 elements | 750.0 | 137.5 | 5.45× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,397.9 | 439.6 | 5.45× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,333.5 | 792.0 | 5.47× faster |
| zeros like: dtype=bool | 8 elements | 708.3 | 129.2 | 5.48× faster |
| zeros like: dtype=float | 8 elements | 708.4 | 129.2 | 5.48× faster |
| Array method: any | 1,024 elements | 1,123.5 | 204.4 | 5.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 250.0 | 5.50× faster |
| linspace: dtype=float64 | 512 samples | 3,025.0 | 550.0 | 5.50× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,535.5 | 279.1 | 5.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,209.0 | 583.0 | 5.50× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,623.0 | 4,652.1 | 5.51× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,375.0 | 792.0 | 5.52× faster |
| ravel multi index | 1,024 elements | 3,614.8 | 652.3 | 5.54× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 458.0 | 5.55× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,529.2 | 275.0 | 5.56× faster |
| interp.unordered | 1,024 elements | 52,234.0 | 9,373.5 | 5.57× faster |
| Output reuse: radians | 512 × 3, float64 | 1,764.6 | 316.6 | 5.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,395.5 | 250.0 | 5.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 917.0 | 5.59× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,041.0 | 541.0 | 5.62× faster |
| inner | 3 elements | 467.5 | 82.9 | 5.64× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 458.0 | 5.64× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.5 | 250.0 | 5.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,833.0 | 500.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.5 | 250.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| Output reuse: amin | 512 × 3, float64 | 6,641.6 | 1,170.9 | 5.67× faster |
| radians | 1,024 elements | 1,271.6 | 223.4 | 5.69× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,406.2 | 770.8 | 5.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,104.5 | 542.0 | 5.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,250.0 | 916.0 | 5.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,541.5 | 792.0 | 5.73× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,077.1 | 533.4 | 5.77× faster |
| searchsorted | 3 elements | 565.8 | 97.9 | 5.78× faster |
| Output reuse: logical or | 8 × 3, float64 | 939.5 | 162.5 | 5.78× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,435.5 | 420.8 | 5.79× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,375.0 | 583.0 | 5.79× faster |
| argmin | 3 elements | 609.8 | 105.0 | 5.81× faster |
| Output reuse: sum | 8 × 3, float64 | 1,164.5 | 200.0 | 5.82× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,475.0 | 425.0 | 5.82× faster |
| deg2rad | 1,024 elements | 1,275.7 | 218.5 | 5.84× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 792.0 | 5.89× faster |
| argwhere | 1,024 elements | 3,762.9 | 637.3 | 5.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,958.0 | 500.0 | 5.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 250.0 | 5.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 250.0 | 5.92× faster |
| tile | 1,024 elements | 1,901.5 | 321.2 | 5.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,458.5 | 584.0 | 5.92× faster |
| fabs | 1,024 elements | 1,288.1 | 217.3 | 5.93× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| argmax | 3 elements | 611.5 | 102.7 | 5.95× faster |
| Array method: mean | 3 elements | 1,192.3 | 200.0 | 5.96× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,525.0 | 420.9 | 6.00× faster |
| operator.matmul | 3 elements | 510.4 | 84.4 | 6.05× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,292.0 | 375.0 | 6.11× faster |
| unique: return index | 512 elements | 13,793.7 | 2,254.2 | 6.12× faster |
| Output reuse: isneginf | 8 × 3, float64 | 816.6 | 133.4 | 6.12× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,400.0 | 391.7 | 6.13× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,291.0 | 209.0 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,834.0 | 458.0 | 6.19× faster |
| linspace: dtype=int64 | 512 samples | 3,756.2 | 606.3 | 6.20× faster |
| hstack | 3 elements | 826.5 | 133.1 | 6.21× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,333.0 | 375.0 | 6.22× faster |
| around | 3 elements | 614.6 | 98.7 | 6.23× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,093.7 | 175.0 | 6.25× faster |
| Output reuse: prod | 8 × 3, float64 | 1,145.9 | 183.3 | 6.25× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,654.2 | 262.5 | 6.30× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 416.5 | 6.30× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,625.0 | 416.0 | 6.31× faster |
| Output reuse: amax | 8 × 3, float64 | 1,225.0 | 191.6 | 6.39× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,334.0 | 208.0 | 6.41× faster |
| argsort | 3 elements, non-monotonic | 735.8 | 114.4 | 6.43× faster |
| mean | 1,024 elements | 1,573.5 | 242.9 | 6.48× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 945.9 | 145.9 | 6.48× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,979.5 | 458.0 | 6.51× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 270.8 | 6.52× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| Output reuse: any | 8 × 3, float64 | 1,156.2 | 175.0 | 6.61× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 458.0 | 6.64× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,042.0 | 458.0 | 6.64× faster |
| unique: return index | 8 elements | 2,635.4 | 395.8 | 6.66× faster |
| dot | 3 elements | 366.4 | 54.9 | 6.67× faster |
| 3D vector dot product | pre-existing rows | 367.2 | 54.9 | 6.69× faster |
| Output reuse: all | 8 × 3, float64 | 1,170.9 | 175.0 | 6.69× faster |
| diagflat | 32 elements | 2,557.7 | 381.3 | 6.71× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,333.0 | 792.0 | 6.73× faster |
| ones | 3 elements | 541.6 | 80.2 | 6.75× faster |
| 2D vector dot product | pre-existing rows | 366.8 | 54.2 | 6.77× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,979.5 | 291.0 | 6.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.0 | 416.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.5 | 208.0 | 6.81× faster |
| Output reuse: amin | 8 × 3, float64 | 1,227.0 | 179.2 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 292.0 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,000.0 | 292.0 | 6.85× faster |
| Output reuse: all | 512 × 3, float64 | 4,512.5 | 658.3 | 6.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,145.5 | 458.5 | 6.86× faster |
| Arguments: unique options | 512 elements | 20,239.6 | 2,929.1 | 6.91× faster |
| ones like | 3 elements | 687.5 | 99.4 | 6.92× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,895.5 | 417.0 | 6.94× faster |
| round | 3 elements | 592.4 | 84.2 | 7.04× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,625.0 | 1,783.4 | 7.08× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 375.0 | 7.11× faster |
| isclose | 1,024 elements | 9,697.3 | 1,362.3 | 7.12× faster |
| 3D vector squared length | pre-existing rows | 382.6 | 53.6 | 7.14× faster |
| linspace: dtype=int64 | 8 samples | 2,989.6 | 418.8 | 7.14× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,271.0 | 458.0 | 7.14× faster |
| squared length | 3 elements | 383.3 | 53.6 | 7.15× faster |
| 2D vector squared length | pre-existing rows | 382.1 | 53.0 | 7.21× faster |
| nansum | 1,024 elements, finite/NaN | 4,140.8 | 573.5 | 7.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,709.0 | 375.0 | 7.22× faster |
| linspace: dtype=bool | 512 samples | 3,441.6 | 475.0 | 7.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,406.2 | 1,683.4 | 7.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,477.1 | 1,691.7 | 7.38× faster |
| outer | 3 elements | 1,065.4 | 144.0 | 7.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 437.5 | 7.43× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,491.6 | 200.0 | 7.46× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,125.0 | 417.0 | 7.49× faster |
| vector norm: ord=1, axis=0 | 8 elements | 937.5 | 125.0 | 7.50× faster |
| allclose | 1,024 elements | 10,696.3 | 1,424.0 | 7.51× faster |
| linspace: dtype=float64 | 8 samples | 2,595.8 | 341.7 | 7.60× faster |
| cumsum | 3 elements | 837.9 | 110.0 | 7.62× faster |
| outer | 1,024 elements | 8,248.5 | 1,074.2 | 7.68× faster |
| Array protocol: contains | 1,024 int64 elements | 1,157.7 | 149.2 | 7.76× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,877.0 | 2,683.3 | 7.78× faster |
| random.uniform | 3 elements | 1,082.7 | 137.3 | 7.89× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.4 | 133.4 | 7.95× faster |
| Arguments: interp period | 8 elements | 5,437.5 | 681.3 | 7.98× faster |
| linspace: retstep=True | 512 samples | 2,847.9 | 354.1 | 8.04× faster |
| prod | 3 elements | 844.8 | 104.8 | 8.06× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,687.5 | 208.0 | 8.11× faster |
| 3D vector squared distance | pre-existing rows | 623.8 | 76.7 | 8.13× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,627.1 | 200.0 | 8.14× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,627.1 | 200.0 | 8.14× faster |
| linspace: endpoint=False | 512 samples | 2,645.8 | 325.0 | 8.14× faster |
| zeros like | 3 elements | 631.1 | 77.4 | 8.15× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,156.3 | 141.7 | 8.16× faster |
| squared distance | 3 elements | 630.7 | 76.6 | 8.23× faster |
| unique: axis=0, return counts | 512 × 2 | 127,941.6 | 15,477.0 | 8.27× faster |
| Output reuse: any | 512 × 3, float64 | 4,168.8 | 504.1 | 8.27× faster |
| indices | 2 × 2 | 1,485.4 | 178.7 | 8.31× faster |
| 2D vector squared distance | pre-existing rows | 621.7 | 74.4 | 8.36× faster |
| linspace: dtype=bool | 8 samples | 2,754.1 | 329.2 | 8.37× faster |
| isneginf | 3 elements | 793.5 | 94.6 | 8.39× faster |
| linspace: retstep=True | 8 samples | 2,414.5 | 287.5 | 8.40× faster |
| diagflat | 3 elements | 2,239.0 | 265.2 | 8.44× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,091.6 | 129.2 | 8.45× faster |
| ptp | 3 elements | 1,297.5 | 153.5 | 8.45× faster |
| cumprod | 3 elements | 803.9 | 94.5 | 8.51× faster |
| linspace: endpoint=False | 8 samples | 2,225.0 | 254.2 | 8.75× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,204.2 | 137.5 | 8.76× faster |
| any | 3 elements | 1,094.6 | 124.4 | 8.80× faster |
| Arguments: index memoryview | 8 × 3, float64 | 975.0 | 108.4 | 8.99× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,179.2 | 129.2 | 9.13× faster |
| unique: axis=0, return index | 512 × 2 | 137,000.0 | 14,966.7 | 9.15× faster |
| 3D vector distance | pre-existing rows | 945.7 | 102.5 | 9.23× faster |
| distance | 3 elements | 945.9 | 102.4 | 9.24× faster |
| interp.periodic | 3 elements | 5,238.1 | 564.6 | 9.28× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 144,114.5 | 15,529.2 | 9.28× faster |
| amax | 3 elements | 817.0 | 88.0 | 9.28× faster |
| linspace | 1,024 elements | 2,938.2 | 311.8 | 9.42× faster |
| sum | 3 elements | 853.6 | 90.2 | 9.46× faster |
| amin | 3 elements | 817.9 | 86.4 | 9.47× faster |
| 2D vector distance | pre-existing rows | 946.7 | 99.5 | 9.51× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,156.2 | 225.0 | 9.58× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,141.6 | 220.9 | 9.69× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,645.8 | 166.6 | 9.88× faster |
| roll | 1,024 elements | 3,497.7 | 353.3 | 9.90× faster |
| Output reuse: mean | 8 × 3, float64 | 2,043.8 | 200.0 | 10.22× faster |
| clip | 3 elements | 1,175.2 | 114.3 | 10.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,083.0 | 583.0 | 10.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,104.5 | 583.5 | 10.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,125.0 | 583.5 | 10.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,146.0 | 583.0 | 10.54× faster |
| isposinf | 3 elements | 1,017.9 | 94.6 | 10.76× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,256.2 | 670.8 | 10.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,354.0 | 583.5 | 10.89× faster |
| 3D vector length (norm) | pre-existing rows | 673.9 | 61.8 | 10.90× faster |
| linalg.norm | 3 elements | 673.8 | 61.7 | 10.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,395.5 | 583.0 | 10.97× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,417.0 | 583.0 | 11.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,458.0 | 584.0 | 11.06× faster |
| random.randint | 3 elements | 2,242.5 | 202.3 | 11.09× faster |
| 2D vector length (norm) | pre-existing rows | 674.5 | 60.7 | 11.11× faster |
| mean | 3 elements | 1,377.1 | 121.9 | 11.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,354.0 | 208.0 | 11.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 208.5 | 11.39× faster |
| nansum | 3 elements, finite/NaN | 2,109.2 | 182.7 | 11.54× faster |
| any | 1,024 elements | 1,489.6 | 124.8 | 11.94× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,727.1 | 1,216.6 | 12.11× faster |
| all | 3 elements | 1,043.9 | 85.5 | 12.21× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,475.0 | 120.8 | 12.21× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,750.0 | 458.0 | 12.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,792.0 | 458.0 | 12.65× faster |
| unique: return counts | 8 elements | 4,437.5 | 345.8 | 12.83× faster |
| Output reuse: var | 8 × 3, float64 | 5,058.4 | 391.7 | 12.91× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,537.5 | 195.8 | 12.96× faster |
| roll | 3 elements | 3,273.1 | 250.8 | 13.05× faster |
| determinant | 3 × 3 | 1,455.6 | 110.9 | 13.13× faster |
| linalg.det | 3 × 3 | 1,453.3 | 110.4 | 13.16× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,125.0 | 458.0 | 13.37× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,333.3 | 172.9 | 13.50× faster |
| Output reuse: std | 8 × 3, float64 | 5,362.5 | 395.8 | 13.55× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,702.0 | 562.5 | 13.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,750.0 | 417.0 | 13.79× faster |
| argwhere | 3 elements | 1,265.7 | 91.4 | 13.85× faster |
| Arguments: unique equal nan | 8 elements | 4,389.5 | 316.6 | 13.86× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,850.0 | 133.3 | 13.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,791.5 | 417.0 | 13.89× faster |
| tile | 3 elements | 1,612.7 | 115.8 | 13.93× faster |
| normalize | 3 elements | 1,072.6 | 76.5 | 14.02× faster |
| linspace | 3 elements | 2,252.4 | 160.0 | 14.08× faster |
| 3D vector normalization | pre-existing rows | 1,097.3 | 76.1 | 14.42× faster |
| 2D vector normalization | pre-existing rows | 1,100.0 | 75.5 | 14.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,125.0 | 417.0 | 14.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,145.5 | 417.0 | 14.74× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,166.0 | 417.0 | 14.79× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,958.0 | 333.0 | 14.89× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,063.0 | 333.0 | 15.20× faster |
| Arguments: unique options | 8 elements | 7,535.4 | 491.7 | 15.33× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,216.7 | 333.3 | 15.65× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,806.3 | 433.3 | 15.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,333.5 | 333.0 | 16.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,354.0 | 334.0 | 16.03× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,458.0 | 334.0 | 16.34× faster |
| Arguments: var correction | 8 × 3, float64 | 5,158.3 | 312.5 | 16.51× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,045.8 | 300.0 | 16.82× faster |
| nanmin | 3 elements, finite/NaN | 1,510.0 | 89.4 | 16.89× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,646.0 | 333.0 | 16.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,666.5 | 333.0 | 17.02× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,666.5 | 333.0 | 17.02× faster |
| nanmax | 3 elements, finite/NaN | 1,511.3 | 88.5 | 17.08× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,516.6 | 320.8 | 17.20× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,410.5 | 300.0 | 18.04× faster |
| Arguments: std correction | 8 × 3, float64 | 5,470.9 | 298.0 | 18.36× faster |
| Array protocol: contains | 3 int64 elements | 963.5 | 50.5 | 19.08× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,414.6 | 687.5 | 19.51× faster |
| unique | 3 elements | 3,833.0 | 183.0 | 20.95× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,933.3 | 577.0 | 27.61× faster |
| std | 3 elements | 4,655.8 | 168.1 | 27.70× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,835.4 | 610.5 | 29.21× faster |
| unique: axis=0, return index | 8 × 2 | 13,062.5 | 435.4 | 30.00× faster |
| unique: axis=0, return counts | 8 × 2 | 14,714.6 | 441.6 | 33.32× faster |
| isclose | 3 elements | 7,413.5 | 215.4 | 34.42× faster |
| allclose | 3 elements | 8,334.2 | 122.3 | 68.15× faster |
| cross | 3 elements | 9,519.4 | 80.9 | 117.67× faster |
| 3D vector cross product | pre-existing rows | 9,552.8 | 80.7 | 118.37× faster |
| Array protocol: repr | 3 int64 elements | 9,996.3 | 81.5 | 122.65× faster |
| coplanar | 4 points | 11,724.4 | 50.0 | 234.49× faster |
| coplanar | 1,024 points | 698,990.0 | 1,082.1 | 645.96× faster |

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

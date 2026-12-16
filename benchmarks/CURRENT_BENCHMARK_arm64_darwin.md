# nvarray full benchmark (arm64, darwin)

**2026-12-15 23:58 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1924/1997**
Median nvarray vs NumPy: **2.75× faster** · Average nvarray vs NumPy: **4.39× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 8,208.5 | 19,791.5 | 2.41× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 8,416.5 | 20,125.0 | 2.39× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,962.5 | 9,091.7 | 2.29× slower |
| exp **NumPy wins** | 1,024 elements | 2,701.3 | 5,982.7 | 2.21× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, contiguous | 2,625.0 | 5,250.0 | 2.00× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,398.1 | 14,369.2 | 1.71× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 834.0 | 1.67× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,781.9 | 5,876.0 | 1.55× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,416.0 | 11,291.5 | 1.52× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 3,500.0 | 5,250.0 | 1.50× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, reversed | 3,500.0 | 5,250.0 | 1.50× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,666.0 | 11,354.5 | 1.48× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,500.0 | 11,083.0 | 1.48× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,792.0 | 11,042.0 | 1.42× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 3,768.7 | 5,104.2 | 1.35× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 308.4 | 412.5 | 1.34× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 3,770.8 | 4,985.4 | 1.32× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 4,708.3 | 6,062.5 | 1.29× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,375.0 | 11,917.0 | 1.27× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,583.5 | 12,083.0 | 1.26× slower |
| log **NumPy wins** | 1,024 elements | 3,187.1 | 3,995.0 | 1.25× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,125.0 | 11,312.5 | 1.24× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,395.5 | 11,417.0 | 1.22× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,375.0 | 11,292.0 | 1.20× slower |
| sin **NumPy wins** | 1,024 elements | 2,771.3 | 3,327.1 | 1.20× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 4,750.0 | 5,685.5 | 1.20× slower |
| cos **NumPy wins** | 1,024 elements | 2,850.9 | 3,407.5 | 1.20× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,625.0 | 11,500.0 | 1.19× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,084.0 | 11,875.0 | 1.18× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, reversed | 709.0 | 833.0 | 1.17× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 5,195.9 | 6,062.5 | 1.17× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 583.0 | 1.17× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,001.3 | 5,807.7 | 1.16× slower |
| log2 **NumPy wins** | 1,024 elements | 3,240.8 | 3,740.8 | 1.15× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,354.5 | 11,917.0 | 1.15× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,354.5 | 11,917.0 | 1.15× slower |
| log10 **NumPy wins** | 1,024 elements | 3,506.0 | 3,996.3 | 1.14× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 4,527.1 | 5,106.2 | 1.13× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 4,704.2 | 5,193.8 | 1.10× slower |
| 2D sin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 458.0 | 500.0 | 1.09× slower |
| 2D cos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 459.0 | 500.0 | 1.09× slower |
| Output reuse: arcsinh **NumPy wins** | 8 × 3, float64 | 416.7 | 452.1 | 1.08× slower |
| expm1 **NumPy wins** | 1,024 elements | 3,171.7 | 3,429.8 | 1.08× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 316.7 | 341.7 | 1.08× slower |
| 2D log2 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.0 | 583.0 | 1.08× slower |
| 2D sinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.5 | 583.0 | 1.08× slower |
| 2D log10 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 542.0 | 583.0 | 1.08× slower |
| Output reuse: log10 **NumPy wins** | 8 × 3, float64 | 322.9 | 341.7 | 1.06× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 22,083.0 | 23,333.0 | 1.06× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, transposed-strided | 2,604.5 | 2,750.0 | 1.06× slower |
| sinh **NumPy wins** | 1,024 elements | 3,430.2 | 3,590.2 | 1.05× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 22,292.0 | 23,292.0 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 917.0 | 958.0 | 1.04× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,120.8 | 8,479.1 | 1.04× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,291.0 | 12,792.0 | 1.04× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,854.5 | 12,333.0 | 1.04× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 10,670.8 | 11,058.4 | 1.04× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 2,625.0 | 2,709.0 | 1.03× slower |
| Output reuse: log2 **NumPy wins** | 8 × 3, float64 | 316.7 | 325.0 | 1.03× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 329.2 | 337.5 | 1.03× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,084.0 | 12,375.0 | 1.02× slower |
| Output reuse: expm1 **NumPy wins** | 8 × 3, float64 | 314.5 | 320.9 | 1.02× slower |
| arcsinh **NumPy wins** | 1,024 elements | 7,128.8 | 7,267.9 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 59.4 | 1.02× slower |
| Output reuse: sinh **NumPy wins** | 8 × 3, float64 | 325.0 | 329.2 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 59.2 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,671.8 | 7,755.3 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,672.7 | 7,754.4 | 1.01× slower |
| sin out **NumPy wins** | 512 elements | 1,770.8 | 1,783.3 | 1.01× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,750.0 | 12,833.5 | 1.01× slower |
| 2D expm1 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.0 | 542.0 | 1.00× slower |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 10,014.6 | 10,008.3 | 1.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 583.0 | 1.00× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,483.3 | 5,437.5 | 1.01× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.9 | 341.7 | 1.01× faster |
| asarray | 3 elements | 59.6 | 58.8 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 38.7 | 38.0 | 1.02× faster |
| asarray | 1,024 elements | 59.6 | 58.5 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 11,870.8 | 1.02× faster |
| Array protocol: reversed | 3 int64 elements | 202.9 | 197.7 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 216.9 | 211.1 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,583.0 | 8,333.0 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,816.6 | 5,608.4 | 1.04× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.5 | 562.5 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 9,458.5 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 9,250.0 | 1.04× faster |
| tan | 1,024 elements | 3,562.0 | 3,410.1 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 12,750.0 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,708.0 | 8,250.0 | 1.06× faster |
| arctan | 1,024 elements | 3,907.5 | 3,701.2 | 1.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 12,833.0 | 1.06× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,229.2 | 5,862.5 | 1.06× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 325.0 | 1.06× faster |
| arccos | 1,024 elements | 4,175.2 | 3,912.2 | 1.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,584.0 | 1.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,845.8 | 7,231.2 | 1.08× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,300.0 | 3,039.5 | 1.09× faster |
| Output reuse: maximum | 512 × 3, float64 | 975.0 | 893.7 | 1.09× faster |
| Output reuse: minimum | 512 × 3, float64 | 972.9 | 891.7 | 1.09× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,470.8 | 3,179.2 | 1.09× faster |
| Array method: tolist | 3 elements | 110.8 | 101.4 | 1.09× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| divmod | 1,024 elements | 5,236.2 | 4,759.2 | 1.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.5 | 1,541.5 | 1.11× faster |
| Array method: tolist | 1,024 elements | 12,004.6 | 10,827.9 | 1.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 2,125.0 | 1.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,584.0 | 9,458.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,805.8 | 47,096.2 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,439.0 | 58,760.4 | 1.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 1,875.0 | 1.13× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 275.0 | 1.14× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 275.0 | 1.14× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.3 | 5,847.9 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 59,022.9 | 51,725.0 | 1.14× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 583.5 | 1.14× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.0 | 11,542.0 | 1.14× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 8,229.5 | 1.15× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 7,895.5 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.5 | 2,125.0 | 1.16× faster |
| Array method: transpose | 1,024 elements | 155.2 | 134.0 | 1.16× faster |
| Array method: transpose | 3 elements | 154.6 | 133.3 | 1.16× faster |
| log1p | 1,024 elements | 4,496.3 | 3,869.0 | 1.16× faster |
| hypot | 1,024 elements | 2,276.7 | 1,958.9 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,910.8 | 38,585.4 | 1.16× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,166.5 | 7,875.0 | 1.16× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,520.5 | 11,583.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,252.0 | 1,072.2 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,437.5 | 2,083.5 | 1.17× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.7 | 291.7 | 1.17× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,520.9 | 1,295.9 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 2,083.5 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 275.0 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| arctan2 | 1,024 elements | 6,821.0 | 5,761.0 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.3 | 7,329.1 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,304.2 | 5,320.8 | 1.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,379.2 | 2,847.9 | 1.19× faster |
| floor divide | 1,024 elements | 5,156.0 | 4,342.7 | 1.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,312.5 | 1,917.0 | 1.21× faster |
| random.seed | seed value | 1,482.3 | 1,225.2 | 1.21× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 7,216.7 | 1.21× faster |
| Output reuse: stack | 512 × 3, float64 | 6,120.8 | 5,037.5 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 958.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,291.0 | 1,875.0 | 1.22× faster |
| Output reuse: isinf | 512 × 3, float64 | 412.5 | 337.5 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,783.3 | 5,545.8 | 1.22× faster |
| vecdot | 1,024 elements | 624.4 | 507.9 | 1.23× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 337.5 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,723.3 | 1,391.9 | 1.24× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,270.5 | 8,292.0 | 1.24× faster |
| Array method: ravel | 3 elements | 97.2 | 77.8 | 1.25× faster |
| Array method: ravel | 1,024 elements | 97.2 | 77.8 | 1.25× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 937.5 | 750.0 | 1.25× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 833.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 608.3 | 1.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,916.5 | 7,875.0 | 1.26× faster |
| fromiter | 1,024 elements | 11,809.2 | 9,313.8 | 1.27× faster |
| Output reuse: square | 512 × 3, float64 | 439.6 | 345.8 | 1.27× faster |
| arcsin | 1,024 elements | 4,424.4 | 3,480.2 | 1.27× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,737.5 | 5,268.7 | 1.28× faster |
| Arguments: fromiter count | 512 Python integers | 6,116.7 | 4,779.2 | 1.28× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,370.8 | 1,070.8 | 1.28× faster |
| concatenate | 3 elements | 382.7 | 298.3 | 1.28× faster |
| mod | 1,024 elements | 5,223.5 | 4,040.2 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.6 | 131.9 | 1.29× faster |
| remainder | 1,024 elements | 5,228.4 | 4,035.4 | 1.30× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,273.0 | 11,591.6 | 1.32× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,337.5 | 11,629.2 | 1.32× faster |
| Array method: reshape | 1,024 elements | 143.8 | 108.9 | 1.32× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,792.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,791.0 | 1.33× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 204.1 | 1.33× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,541.0 | 4,166.5 | 1.33× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,512.5 | 11,645.8 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| zeros | 1,024 elements | 236.7 | 177.6 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 500.0 | 1.33× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 189.5 | 1.34× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.0 | 1,792.0 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.5 | 1,792.0 | 1.35× faster |
| squeeze | 1 × 3 | 190.2 | 140.8 | 1.35× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.9 | 291.7 | 1.36× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 137.3 | 100.8 | 1.36× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 812.5 | 595.8 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 854.5 | 625.0 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,395.5 | 1,750.0 | 1.37× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 816.7 | 595.8 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,476.5 | 1,076.2 | 1.37× faster |
| concatenate | 1,024 elements | 679.4 | 494.8 | 1.37× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,895.5 | 7,916.0 | 1.38× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 542.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 542.0 | 1.38× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,193.7 | 862.5 | 1.38× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.5 | 3,125.0 | 1.39× faster |
| Output reuse: logical not | 512 × 3, float64 | 791.7 | 566.6 | 1.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,145.5 | 1.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 2,125.0 | 1.40× faster |
| operator.right shift | 1,024 elements | 494.9 | 352.9 | 1.40× faster |
| left shift | 1,024 elements | 463.3 | 330.3 | 1.40× faster |
| right shift | 1,024 elements | 491.0 | 349.7 | 1.40× faster |
| float64 | scalar 3 | 85.0 | 60.4 | 1.41× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.3 | 183.3 | 1.41× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,125.0 | 1.41× faster |
| float64 | scalar 1,024 | 85.2 | 60.2 | 1.42× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,750.0 | 3,354.5 | 1.42× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 308.4 | 1.42× faster |
| integer maximum | 1,024 elements, int64 | 507.8 | 357.6 | 1.42× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,020.5 | 2,125.0 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 508.2 | 357.0 | 1.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 3,333.5 | 1.42× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,312.5 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 584.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 2,042.0 | 1.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 6,291.0 | 1.43× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.7 | 308.4 | 1.43× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 6,250.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 2,062.5 | 1.43× faster |
| Output reuse: ceil | 512 × 3, float64 | 437.5 | 304.2 | 1.44× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,250.0 | 1.44× faster |
| true divide | 1,024 elements | 483.3 | 334.1 | 1.45× faster |
| divide | 1,024 elements | 483.2 | 334.0 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,073.1 | 1,429.6 | 1.45× faster |
| Output reuse: round | 512 × 3, float64 | 804.2 | 554.2 | 1.45× faster |
| Output reuse: divmod | 8 × 3, float64 | 825.0 | 564.6 | 1.46× faster |
| nvarray | 1,024 elements | 236.2 | 160.6 | 1.47× faster |
| atleast 1d | 3 elements | 158.1 | 106.9 | 1.48× faster |
| operator.left shift | 1,024 elements | 475.4 | 321.3 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,598.9 | 1,079.9 | 1.48× faster |
| frombuffer.writable | 1,024 elements | 138.5 | 93.5 | 1.48× faster |
| frombuffer.writable | 3 elements | 138.8 | 93.3 | 1.49× faster |
| atleast 1d | 1,024 elements | 158.5 | 106.5 | 1.49× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 250.0 | 167.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 167.0 | 1.50× faster |
| sqrt | 1,024 elements | 595.2 | 397.2 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 875.0 | 583.0 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,720.9 | 2,479.1 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 541.0 | 1.50× faster |
| flip | 1,024 elements | 261.7 | 174.2 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 166.0 | 1.51× faster |
| operator.floordiv | 1,024 elements | 1,625.0 | 1,074.9 | 1.51× faster |
| Output reuse: negative | 512 × 3, float64 | 441.7 | 291.6 | 1.51× faster |
| Array method: reshape | 3 elements | 144.4 | 94.9 | 1.52× faster |
| flip | 3 elements | 265.8 | 174.6 | 1.52× faster |
| Output reuse: sign | 512 × 3, float64 | 1,035.4 | 679.1 | 1.52× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,792.0 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,791.5 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.0 | 2,250.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,458.5 | 2,250.0 | 1.54× faster |
| maximum | 1,024 elements | 495.7 | 322.2 | 1.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.0 | 2,083.0 | 1.54× faster |
| operator.divmod | 1,024 elements | 2,234.4 | 1,447.4 | 1.54× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 6,333.0 | 1.55× faster |
| integer divmod | 1,024 elements, int64 | 2,222.8 | 1,437.6 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 175.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.5 | 1,750.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,292.0 | 2,125.0 | 1.55× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,291.0 | 1.55× faster |
| Output reuse: abs | 512 × 3, float64 | 445.8 | 287.5 | 1.55× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 279.2 | 1.55× faster |
| Output reuse: invert | 512 × 3, int64 | 433.4 | 279.1 | 1.55× faster |
| logical xor | 1,024 elements | 984.7 | 633.7 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| empty | 1,024 elements | 141.3 | 90.7 | 1.56× faster |
| repeat | 1,024 elements | 1,257.7 | 806.0 | 1.56× faster |
| subtract | 1,024 elements | 453.7 | 290.6 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.0 | 1,333.0 | 1.56× faster |
| iterable | 3 elements | 90.8 | 58.1 | 1.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,770.5 | 6,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,084.0 | 1,333.0 | 1.56× faster |
| prod | 1,024 elements | 2,123.7 | 1,357.1 | 1.56× faster |
| add | 1,024 elements | 456.1 | 291.4 | 1.57× faster |
| minimum | 1,024 elements | 495.8 | 316.5 | 1.57× faster |
| multiply | 1,024 elements | 453.6 | 289.3 | 1.57× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.3 | 212.5 | 1.57× faster |
| Arguments: transpose axes | 512 × 3, float64 | 333.3 | 212.5 | 1.57× faster |
| Output reuse: signbit | 512 × 3, float64 | 372.9 | 237.5 | 1.57× faster |
| iterable | 1,024 elements | 90.6 | 57.7 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,750.0 | 1.57× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 3,500.0 | 1.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 854.5 | 542.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 1,958.0 | 1.60× faster |
| Arguments: fromiter count | 8 Python integers | 445.8 | 279.2 | 1.60× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 904.2 | 564.5 | 1.60× faster |
| Array protocol: unpickle | 3 int64 elements | 1,921.6 | 1,192.3 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 1,833.0 | 1.61× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 500.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 500.0 | 1.62× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 270.5 | 166.0 | 1.63× faster |
| isinf | 1,024 elements | 379.8 | 232.7 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,166.0 | 1,937.5 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,833.5 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,833.0 | 1.64× faster |
| isnan | 1,024 elements | 380.2 | 232.1 | 1.64× faster |
| sqrt out | 512 elements | 458.3 | 279.2 | 1.64× faster |
| array | 3 elements | 220.6 | 134.3 | 1.64× faster |
| var | 1,024 elements | 5,134.6 | 3,122.5 | 1.64× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 154.2 | 1.65× faster |
| empty | 3 elements | 116.3 | 70.4 | 1.65× faster |
| Output reuse: power | 8 × 3, float64 | 585.4 | 354.2 | 1.65× faster |
| zeros | 3 elements | 123.6 | 74.5 | 1.66× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 408.4 | 1.66× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,112.5 | 1,266.6 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 250.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 250.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 250.0 | 1.67× faster |
| Array method: flatten | 1,024 elements | 342.0 | 204.7 | 1.67× faster |
| nvarray | 3 elements | 124.0 | 74.2 | 1.67× faster |
| pow | 3 elements | 272.0 | 162.5 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,792.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,791.0 | 1.68× faster |
| power | 3 elements | 272.1 | 162.4 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,500.0 | 6,250.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.5 | 1,834.0 | 1.68× faster |
| var | 3 elements | 4,391.7 | 2,609.2 | 1.68× faster |
| integer mod | 1,024 elements, int64 | 1,815.5 | 1,075.7 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.0 | 2,708.0 | 1.69× faster |
| sin out | 8 elements | 264.6 | 156.2 | 1.69× faster |
| square | 1,024 elements | 400.6 | 236.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 417.0 | 1.70× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,179.1 | 1,283.3 | 1.70× faster |
| square | 3 elements | 232.5 | 136.9 | 1.70× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 652.1 | 383.3 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 416.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 416.0 | 1.70× faster |
| trunc | 3 elements | 232.9 | 136.7 | 1.70× faster |
| integer remainder | 1,024 elements, int64 | 1,824.5 | 1,069.8 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,750.0 | 1.71× faster |
| trunc | 1,024 elements | 402.5 | 234.4 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,583.5 | 2,667.0 | 1.72× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 656.2 | 379.2 | 1.73× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 729.2 | 420.9 | 1.73× faster |
| ndim | 1,024 elements | 119.2 | 68.8 | 1.73× faster |
| ndim | 3 elements | 119.2 | 68.7 | 1.74× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,822.2 | 1,048.3 | 1.74× faster |
| fromiter | 3 elements | 347.5 | 199.6 | 1.74× faster |
| Arguments: take clip | 8 × 3, float64 | 733.3 | 420.9 | 1.74× faster |
| frombuffer | 3 elements | 160.8 | 92.1 | 1.75× faster |
| Array method: copy | 1,024 elements | 344.6 | 197.1 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 292.0 | 167.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 670.9 | 383.3 | 1.75× faster |
| frombuffer | 1,024 elements | 161.0 | 91.9 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,417.0 | 5,375.0 | 1.75× faster |
| around.decimals | 1,024 elements | 1,923.1 | 1,096.7 | 1.75× faster |
| round.decimals | 1,024 elements | 1,929.2 | 1,099.4 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,542.0 | 2,584.0 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,038.6 | 1,728.4 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 166.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,625.0 | 2,625.0 | 1.76× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 245.8 | 1.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,416.5 | 5,334.0 | 1.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 11,187.5 | 6,333.5 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,791.5 | 5,542.0 | 1.77× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 145.8 | 1.77× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 375.0 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 375.0 | 1.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,812.5 | 5,520.5 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.7 | 304.1 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,983.3 | 5,600.0 | 1.78× faster |
| interp | 1,024 elements | 4,849.8 | 2,720.0 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,689.6 | 17,147.9 | 1.79× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 395.5 | 1.79× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 395.5 | 1.79× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 895.5 | 500.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,208.0 | 1.79× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 329.2 | 183.3 | 1.80× faster |
| floor | 1,024 elements | 399.9 | 222.6 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.9 | 289.6 | 1.80× faster |
| logical not | 1,024 elements | 633.3 | 351.4 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 416.0 | 1.80× faster |
| sqrt out | 8 elements | 241.7 | 133.3 | 1.81× faster |
| isfinite | 1,024 elements | 372.5 | 205.0 | 1.82× faster |
| linalg.norm | 1,024 elements | 822.1 | 451.8 | 1.82× faster |
| Output reuse: positive | 8 × 3, float64 | 258.4 | 141.7 | 1.82× faster |
| Array method: flatten | 3 elements | 176.5 | 96.7 | 1.83× faster |
| Output reuse: right shift | 512 × 3, int64 | 654.2 | 358.4 | 1.83× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.2 | 358.3 | 1.83× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,275.0 | 697.9 | 1.83× faster |
| fmin | 1,024 elements | 497.9 | 271.9 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 916.0 | 500.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 375.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| Output reuse: take | 8 × 3, float64 | 1,018.7 | 554.2 | 1.84× faster |
| Array method: copy | 3 elements | 169.4 | 92.0 | 1.84× faster |
| fmax | 1,024 elements | 497.3 | 270.0 | 1.84× faster |
| Output reuse: rint | 8 × 3, float64 | 245.9 | 133.4 | 1.84× faster |
| Arguments: bincount weights | 8 elements | 345.9 | 187.5 | 1.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,542.0 | 2,458.5 | 1.85× faster |
| Output reuse: sqrt | 8 × 3, float64 | 254.1 | 137.5 | 1.85× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 137.5 | 1.85× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 308.4 | 166.7 | 1.85× faster |
| arange | 1,024 elements | 425.0 | 229.7 | 1.85× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 416.0 | 1.85× faster |
| where(condition): 1d | 8 elements | 262.5 | 141.7 | 1.85× faster |
| Output reuse: abs | 8 × 3, float64 | 262.5 | 141.7 | 1.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,479.5 | 2,417.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.0 | 1,166.5 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,209.0 | 1.86× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,279.1 | 16,795.9 | 1.86× faster |
| Output reuse: fmax | 512 × 3, float64 | 816.7 | 437.5 | 1.87× faster |
| Output reuse: sign | 8 × 3, float64 | 264.6 | 141.7 | 1.87× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 895.5 | 479.5 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,145.5 | 5,417.0 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 133.3 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 133.3 | 1.88× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| diagonal | 1 × 3 | 395.8 | 210.8 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,550.0 | 825.0 | 1.88× faster |
| diagonal | 32 × 32 | 393.8 | 209.4 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 354.5 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 354.5 | 1.88× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 829.1 | 439.6 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 829.1 | 439.6 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 375.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,479.5 | 5,541.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,375.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 417.0 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,125.0 | 5,333.5 | 1.90× faster |
| ceil | 1,024 elements | 404.3 | 212.8 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 416.0 | 1.90× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 395.5 | 208.0 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.5 | 416.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,625.0 | 5,584.0 | 1.90× faster |
| mod | 3 elements | 269.9 | 141.7 | 1.90× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 135.4 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 458.5 | 1.91× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 275.0 | 1.91× faster |
| remainder | 3 elements | 270.7 | 141.7 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 458.0 | 1.91× faster |
| Arguments: take wrap | 8 × 3, float64 | 756.3 | 395.8 | 1.91× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,229.5 | 1,166.0 | 1.91× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.8 | 245.8 | 1.92× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.8 | 245.8 | 1.92× faster |
| integer add | 1,024 elements, int64 | 449.4 | 234.6 | 1.92× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.9 | 245.8 | 1.92× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 312.5 | 1.92× faster |
| Output reuse: isinf | 8 × 3, float64 | 256.2 | 133.4 | 1.92× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.1 | 158.3 | 1.92× faster |
| fmin.different | 1,024 elements | 474.0 | 246.7 | 1.92× faster |
| rint | 1,024 elements | 395.4 | 205.6 | 1.92× faster |
| integer operator.matmul | 1,024 elements, int64 | 844.6 | 439.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,583.0 | 2,375.0 | 1.93× faster |
| Output reuse: subtract | 512 × 3, float64 | 595.9 | 308.4 | 1.93× faster |
| Output reuse: ceil | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.4 | 133.4 | 1.94× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,520.5 | 2,333.0 | 1.94× faster |
| atleast 2d | 1,024 elements | 302.3 | 156.0 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,270.5 | 1,687.5 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,270.5 | 1,687.5 | 1.94× faster |
| atleast 2d | 3 elements | 302.5 | 156.0 | 1.94× faster |
| Output reuse: multiply | 512 × 3, float64 | 600.0 | 308.4 | 1.95× faster |
| bitwise and | 1,024 elements | 450.1 | 230.3 | 1.95× faster |
| integer subtract | 1,024 elements, int64 | 449.8 | 230.1 | 1.95× faster |
| subtract | 3 elements | 257.0 | 131.4 | 1.96× faster |
| bincount | 3 elements | 229.4 | 117.1 | 1.96× faster |
| add | 3 elements | 259.0 | 132.2 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,042.0 | 1.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,689.6 | 17,150.0 | 1.96× faster |
| empty like | 3 elements | 179.6 | 91.3 | 1.97× faster |
| bitwise xor | 1,024 elements | 451.7 | 229.6 | 1.97× faster |
| copysign | 3 elements | 254.2 | 129.2 | 1.97× faster |
| normalize | 1,024 elements | 1,470.5 | 746.9 | 1.97× faster |
| multiply | 3 elements | 258.0 | 131.0 | 1.97× faster |
| bitwise or | 1,024 elements | 452.4 | 229.6 | 1.97× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.9 | 162.5 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.5 | 1,792.0 | 1.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,541.0 | 1,791.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,084.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,084.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,084.0 | 1.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,945.8 | 17,110.4 | 1.98× faster |
| invert | 1,024 elements | 401.3 | 202.1 | 1.99× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 564.6 | 283.4 | 1.99× faster |
| Output reuse: concatenate | 8 × 3, float64 | 564.6 | 283.4 | 1.99× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 334.0 | 1.99× faster |
| interp.periodic | 1,024 elements | 21,580.0 | 10,813.5 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| size | 1,024 elements | 144.4 | 72.3 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 958.0 | 479.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.5 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| size | 3 elements | 144.6 | 72.3 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,770.5 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,020.5 | 1,500.0 | 2.01× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,708.0 | 2,333.0 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 1,917.0 | 2.02× faster |
| log1p | 3 elements | 238.1 | 117.7 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,542.0 | 1,750.0 | 2.02× faster |
| integer less equal | 1,024 elements, int64 | 430.4 | 212.6 | 2.02× faster |
| where(condition): 2d | 512 × 2 | 4,435.4 | 2,187.5 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 1,458.5 | 2.03× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.9 | 133.4 | 2.03× faster |
| arcsinh | 3 elements | 248.3 | 122.1 | 2.03× faster |
| integer less | 1,024 elements, int64 | 432.1 | 212.2 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,209.0 | 1,084.0 | 2.04× faster |
| fabs | 3 elements | 233.7 | 114.6 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 2,805.0 | 1,375.3 | 2.04× faster |
| integer equal | 1,024 elements, int64 | 432.0 | 211.8 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 1,000.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 1,000.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 1,959.0 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| signbit | 1,024 elements | 349.4 | 171.0 | 2.04× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 465.1 | 227.6 | 2.04× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 465.9 | 227.9 | 2.04× faster |
| integer operator.add | 1,024 elements, int64 | 462.6 | 225.9 | 2.05× faster |
| bitwise not | 1,024 elements | 401.4 | 195.9 | 2.05× faster |
| fmax | 3 elements | 263.3 | 128.5 | 2.05× faster |
| integer abs | 1,024 elements, int64 | 410.1 | 200.0 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 833.0 | 2.05× faster |
| integer greater equal | 1,024 elements, int64 | 435.7 | 212.3 | 2.05× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,241.7 | 1,091.7 | 2.05× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 375.0 | 2.05× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 770.5 | 375.0 | 2.05× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 375.0 | 2.05× faster |
| integer greater | 1,024 elements, int64 | 435.2 | 211.8 | 2.05× faster |
| integer positive | 1,024 elements, int64 | 406.7 | 197.9 | 2.06× faster |
| integer multiply | 1,024 elements, int64 | 730.5 | 355.4 | 2.06× faster |
| fmin | 3 elements | 264.0 | 128.3 | 2.06× faster |
| operator.xor | 1,024 elements | 467.6 | 227.2 | 2.06× faster |
| bitwise invert | 1,024 elements | 406.5 | 197.4 | 2.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,595.6 | 774.6 | 2.06× faster |
| degrees | 3 elements | 227.8 | 110.5 | 2.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,645.5 | 2,250.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,958.0 | 1,917.0 | 2.06× faster |
| integer operator.subtract | 1,024 elements, int64 | 462.7 | 224.1 | 2.06× faster |
| abs | 1,024 elements | 405.1 | 196.1 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 1,875.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,459.0 | 5,542.0 | 2.07× faster |
| integer absolute | 1,024 elements, int64 | 408.4 | 197.5 | 2.07× faster |
| nanmin | 1,024 elements, finite/NaN | 1,599.0 | 773.1 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,167.0 | 2.07× faster |
| negative | 1,024 elements | 410.8 | 198.3 | 2.07× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 600.0 | 289.6 | 2.07× faster |
| arange | 3 elements | 257.1 | 123.9 | 2.08× faster |
| absolute | 1,024 elements | 407.1 | 196.1 | 2.08× faster |
| integer not equal | 1,024 elements, int64 | 441.6 | 212.7 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,459.0 | 1,666.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| rad2deg | 3 elements | 230.0 | 110.5 | 2.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,041.0 | 1,459.0 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 979.5 | 2.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 1,459.0 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,833.0 | 5,667.0 | 2.09× faster |
| arcsin | 3 elements | 237.9 | 113.7 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.5 | 458.0 | 2.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.0 | 1,750.0 | 2.09× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,917.0 | 5,687.5 | 2.10× faster |
| copy | 1,024 elements | 447.3 | 213.3 | 2.10× faster |
| deg2rad | 3 elements | 228.0 | 108.6 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 833.0 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 416.5 | 2.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,187.5 | 1,041.0 | 2.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 228.1 | 108.4 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,499.5 | 5,458.5 | 2.11× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| radians | 3 elements | 229.9 | 108.6 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 334.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 334.0 | 2.12× faster |
| Array method: astype | 3 elements | 212.1 | 100.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,375.0 | 2.12× faster |
| Arguments: index range | 512 × 3, float64 | 16,829.1 | 7,925.0 | 2.12× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.2 | 166.7 | 2.12× faster |
| logical xor | 3 elements | 252.9 | 119.0 | 2.13× faster |
| logical or | 3 elements | 261.9 | 123.2 | 2.13× faster |
| integer negative | 1,024 elements, int64 | 412.0 | 193.8 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.5 | 333.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,625.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,458.5 | 1,625.0 | 2.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 709.0 | 333.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,729.5 | 1,750.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,708.0 | 2,208.0 | 2.13× faster |
| integer operator.less equal | 1,024 elements, int64 | 449.9 | 210.8 | 2.13× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,806.2 | 845.8 | 2.14× faster |
| integer operator.less | 1,024 elements, int64 | 449.9 | 210.6 | 2.14× faster |
| Output reuse: sum | 512 × 3, float64 | 4,222.9 | 1,975.0 | 2.14× faster |
| integer operator.equal | 1,024 elements, int64 | 450.9 | 210.5 | 2.14× faster |
| integer operator.multiply | 1,024 elements, int64 | 746.6 | 348.2 | 2.14× faster |
| floor divide | 3 elements | 269.0 | 125.4 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,416.5 | 5,312.5 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 2,208.5 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.5 | 1,375.0 | 2.15× faster |
| integer operator.greater equal | 1,024 elements, int64 | 453.0 | 210.5 | 2.15× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.7 | 216.6 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,770.5 | 5,459.0 | 2.16× faster |
| integer operator.greater | 1,024 elements, int64 | 453.9 | 210.5 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,417.0 | 1,583.0 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,875.0 | 5,500.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 1,041.5 | 2.16× faster |
| 3D vector subtraction | pre-existing rows | 273.1 | 126.4 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,395.5 | 5,271.0 | 2.16× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 758.4 | 350.0 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,792.0 | 5,437.5 | 2.17× faster |
| integer operator.negative | 1,024 elements, int64 | 410.9 | 189.4 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,896.0 | 1,333.0 | 2.17× faster |
| sinh | 3 elements | 235.8 | 108.5 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 770.5 | 354.5 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 5,291.0 | 2.17× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.8 | 216.6 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,791.5 | 5,416.0 | 2.18× faster |
| integer operator.not equal | 1,024 elements, int64 | 459.9 | 211.1 | 2.18× faster |
| 2D vector subtraction | pre-existing rows | 271.5 | 124.6 | 2.18× faster |
| rint | 3 elements | 228.1 | 104.6 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,604.5 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,458.5 | 5,250.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,583.0 | 2.19× faster |
| log10 | 3 elements | 236.7 | 108.1 | 2.19× faster |
| sign | 1,024 elements | 979.2 | 447.0 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,416.5 | 5,208.0 | 2.19× faster |
| integer operator.positive | 1,024 elements, int64 | 409.8 | 186.7 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 208.5 | 2.20× faster |
| 3D vector component-wise multiplication | pre-existing rows | 276.7 | 125.9 | 2.20× faster |
| integer operator.absolute | 1,024 elements, int64 | 419.9 | 190.9 | 2.20× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 280.6 | 127.5 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 1,333.0 | 2.20× faster |
| arctan | 3 elements | 236.9 | 107.5 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,583.0 | 2.21× faster |
| Array method: max | 1,024 elements | 467.1 | 211.2 | 2.21× faster |
| 2D vector addition | pre-existing rows | 276.9 | 125.0 | 2.22× faster |
| Array method: min | 1,024 elements | 467.3 | 210.9 | 2.22× faster |
| log | 3 elements | 236.0 | 106.5 | 2.22× faster |
| 3D vector addition | pre-existing rows | 277.8 | 125.3 | 2.22× faster |
| log2 | 3 elements | 235.2 | 106.0 | 2.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D vector component-wise multiplication | pre-existing rows | 275.4 | 123.9 | 2.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 354.5 | 2.23× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 995.8 | 445.8 | 2.23× faster |
| expm1 | 3 elements | 235.0 | 105.2 | 2.23× faster |
| empty like | 1,024 elements | 204.4 | 91.5 | 2.23× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 354.5 | 2.23× faster |
| unique | 1,024 elements | 13,612.9 | 6,091.8 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,750.0 | 5,250.0 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 198.1 | 88.5 | 2.24× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.5 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 750.0 | 333.5 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| squared distance | 1,024 elements | 966.7 | 429.2 | 2.25× faster |
| integer operator.invert | 1,024 elements, int64 | 413.1 | 183.2 | 2.25× faster |
| fmin.different | 3 elements | 240.2 | 106.5 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,479.5 | 1,541.0 | 2.26× faster |
| logical and | 1,024 elements | 1,055.3 | 466.5 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,791.5 | 5,209.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,687.5 | 3,833.0 | 2.27× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,125.0 | 8,866.6 | 2.27× faster |
| Output reuse: vecdot | 8 × 3, float64 | 595.9 | 262.5 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,458.0 | 5,041.0 | 2.27× faster |
| floor | 3 elements | 231.4 | 101.8 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.5 | 458.0 | 2.27× faster |
| exp | 3 elements | 235.0 | 103.3 | 2.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,084.0 | 916.0 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 750.0 | 2.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 750.0 | 2.28× faster |
| Output reuse: var | 512 × 3, float64 | 12,979.1 | 5,693.8 | 2.28× faster |
| shape | 3 elements | 132.1 | 57.9 | 2.28× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 1,167.0 | 2.29× faster |
| shape | 1,024 elements | 131.9 | 57.7 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 1,000.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 1,000.0 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,083.0 | 3,959.0 | 2.29× faster |
| divide | 3 elements | 251.3 | 109.5 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,708.5 | 3,791.0 | 2.30× faster |
| true divide | 3 elements | 251.6 | 109.5 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,104.5 | 3,958.5 | 2.30× faster |
| vstack | 1,024 elements | 1,448.5 | 629.4 | 2.30× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,112.5 | 916.7 | 2.30× faster |
| integer true divide | 1,024 elements, int64 | 1,571.1 | 681.3 | 2.31× faster |
| integer divide | 1,024 elements, int64 | 1,571.7 | 681.4 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 1,208.0 | 2.31× faster |
| operator.divmod | 3 elements | 613.0 | 265.1 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 770.5 | 333.0 | 2.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 1,042.0 | 2.32× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 1,042.0 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 1,167.0 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 1,167.0 | 2.32× faster |
| Array method: all | 1,024 elements | 1,081.9 | 465.1 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,000.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 375.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 584.0 | 250.0 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| Arguments: var correction | 512 × 3, float64 | 13,064.6 | 5,583.3 | 2.34× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.5 | 1,208.0 | 2.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,137.5 | 5,595.8 | 2.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,068.7 | 5,558.3 | 2.35× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 292.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 1,750.0 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 229.5 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 687.5 | 291.0 | 2.36× faster |
| Output reuse: std | 512 × 3, float64 | 13,498.0 | 5,706.3 | 2.37× faster |
| Output reuse: hypot | 8 × 3, float64 | 443.8 | 187.5 | 2.37× faster |
| signbit | 3 elements | 228.1 | 96.3 | 2.37× faster |
| integer divmod | 3 elements, int64 | 601.3 | 253.6 | 2.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 334.0 | 2.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 334.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 334.0 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 334.0 | 2.37× faster |
| maximum | 3 elements | 259.7 | 109.4 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| minimum | 3 elements | 259.9 | 109.4 | 2.38× faster |
| Output reuse: divide | 8 × 3, float64 | 395.9 | 166.6 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,592.3 | 669.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,083.0 | 2.39× faster |
| Arguments: tobytes order | 8 × 3, float64 | 258.3 | 108.3 | 2.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 854.0 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 209.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,167.0 | 2.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,187.5 | 1,750.0 | 2.39× faster |
| arctan2 | 3 elements | 266.1 | 111.2 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 416.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.5 | 1,750.0 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 2,250.0 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,812.5 | 1,167.0 | 2.41× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 1,000.0 | 2.42× faster |
| Output reuse: add | 8 × 3, float64 | 404.1 | 166.7 | 2.42× faster |
| copy | 3 elements | 282.1 | 116.3 | 2.43× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 164.6 | 2.43× faster |
| isfinite | 3 elements | 239.4 | 98.5 | 2.43× faster |
| isnan | 3 elements | 236.2 | 97.1 | 2.43× faster |
| integer pow | 3 elements, int64 | 256.7 | 105.5 | 2.43× faster |
| integer power | 3 elements, int64 | 256.6 | 105.4 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 812.5 | 333.5 | 2.44× faster |
| isinf | 3 elements | 236.3 | 96.9 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 812.5 | 333.0 | 2.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,270.5 | 1,750.0 | 2.44× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,581.2 | 5,562.5 | 2.44× faster |
| Arguments: std correction | 512 × 3, float64 | 13,604.2 | 5,566.6 | 2.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,020.5 | 417.0 | 2.45× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 591.6 | 241.7 | 2.45× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,275.0 | 520.8 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.5 | 833.5 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,083.0 | 3,708.0 | 2.45× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,695.8 | 5,579.2 | 2.45× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,383.3 | 562.5 | 2.46× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 162.5 | 2.46× faster |
| integer negative | 3 elements, int64 | 228.8 | 92.8 | 2.47× faster |
| transpose | 1 × 3 | 234.4 | 95.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,750.0 | 3,541.0 | 2.47× faster |
| transpose | 16 × 64 | 234.6 | 94.8 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,083.0 | 3,667.0 | 2.48× faster |
| unravel index | 3 elements | 457.3 | 184.6 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,542.0 | 1,833.0 | 2.48× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 1,041.0 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,562.5 | 1,834.0 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,541.0 | 1,417.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,541.0 | 1,417.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,052.0 | 420.8 | 2.50× faster |
| integer add | 3 elements, int64 | 255.1 | 102.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| Arguments: interp period | 512 elements | 9,483.3 | 3,787.5 | 2.50× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.3 | 162.5 | 2.51× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.4 | 162.5 | 2.51× faster |
| Output reuse: fmax | 8 × 3, float64 | 408.4 | 162.5 | 2.51× faster |
| column stack | 1,024 elements | 1,844.0 | 733.5 | 2.51× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,456.3 | 579.2 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,750.0 | 3,479.5 | 2.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,041.5 | 1,208.5 | 2.52× faster |
| arccos | 3 elements | 235.0 | 93.2 | 2.52× faster |
| Arguments: reshape copy | 512 × 3, float64 | 935.4 | 370.8 | 2.52× faster |
| tan | 3 elements | 234.9 | 93.1 | 2.52× faster |
| unique: return counts | 512 elements | 7,508.3 | 2,975.0 | 2.52× faster |
| Output reuse: round | 8 × 3, float64 | 620.8 | 245.8 | 2.53× faster |
| integer floor divide | 3 elements, int64 | 255.7 | 101.1 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,958.5 | 2,354.5 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,020.5 | 2.53× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,900.0 | 2,708.3 | 2.55× faster |
| logical and | 3 elements | 261.7 | 102.7 | 2.55× faster |
| ceil | 3 elements | 234.2 | 91.8 | 2.55× faster |
| Output reuse: clip | 512 × 3, float64 | 2,222.9 | 870.8 | 2.55× faster |
| count nonzero | 3 elements | 164.6 | 64.4 | 2.56× faster |
| integer positive | 3 elements, int64 | 230.8 | 90.2 | 2.56× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 425.0 | 2.56× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,041.0 | 2.56× faster |
| sin | 3 elements | 233.9 | 91.1 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| integer remainder | 3 elements, int64 | 258.1 | 100.4 | 2.57× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 875.0 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,166.5 | 2.57× faster |
| bincount | 1,024 elements | 1,520.0 | 590.2 | 2.58× faster |
| integer mod | 3 elements, int64 | 258.4 | 100.3 | 2.58× faster |
| nonzero | 3 elements | 337.1 | 130.8 | 2.58× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.0 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 645.5 | 250.0 | 2.58× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,000.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,000.0 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 1,000.0 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 541.5 | 209.0 | 2.59× faster |
| cos | 3 elements | 236.1 | 91.1 | 2.59× faster |
| Output reuse: fmin | 8 × 3, float64 | 410.4 | 158.3 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,542.0 | 1,750.0 | 2.60× faster |
| bitwise not | 3 elements | 230.2 | 88.6 | 2.60× faster |
| sign | 3 elements | 235.6 | 90.6 | 2.60× faster |
| integer less | 3 elements, int64 | 255.9 | 98.4 | 2.60× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,041.0 | 2.60× faster |
| hypot | 3 elements | 258.9 | 99.5 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 208.0 | 2.61× faster |
| integer abs | 3 elements, int64 | 236.1 | 90.6 | 2.61× faster |
| integer multiply | 3 elements, int64 | 261.4 | 100.3 | 2.61× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 95.9 | 2.61× faster |
| integer subtract | 3 elements, int64 | 257.2 | 98.6 | 2.61× faster |
| bitwise invert | 3 elements | 231.0 | 88.5 | 2.61× faster |
| integer absolute | 3 elements, int64 | 236.3 | 90.5 | 2.61× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,020.5 | 2.61× faster |
| right shift | 3 elements | 254.3 | 97.3 | 2.61× faster |
| integer greater equal | 3 elements, int64 | 257.7 | 98.4 | 2.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 875.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,645.5 | 5,208.0 | 2.62× faster |
| integer not equal | 3 elements, int64 | 257.4 | 98.2 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,334.0 | 5,083.0 | 2.62× faster |
| positive | 3 elements | 234.3 | 89.3 | 2.62× faster |
| copysign | 1,024 elements | 690.6 | 263.1 | 2.62× faster |
| integer equal | 3 elements, int64 | 257.5 | 98.1 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 1,000.0 | 2.62× faster |
| invert | 3 elements | 232.6 | 88.6 | 2.63× faster |
| result type | 1,024 elements | 134.5 | 51.2 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,792.0 | 5,250.0 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 333.0 | 2.63× faster |
| logical not | 3 elements | 235.2 | 89.5 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,604.5 | 1,750.0 | 2.63× faster |
| integer less equal | 3 elements, int64 | 258.2 | 98.1 | 2.63× faster |
| result type | 3 elements | 134.8 | 51.2 | 2.63× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 1,020.5 | 2.63× faster |
| left shift | 3 elements | 255.5 | 96.9 | 2.64× faster |
| integer greater | 3 elements, int64 | 258.0 | 97.6 | 2.64× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 375.0 | 141.6 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,354.5 | 5,042.0 | 2.65× faster |
| 3D vector component-wise division | pre-existing rows | 267.9 | 101.1 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.0 | 2,291.0 | 2.66× faster |
| unravel index | 1,024 elements | 1,847.5 | 695.8 | 2.66× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 420.8 | 158.4 | 2.66× faster |
| Output reuse: mean | 512 × 3, float64 | 5,260.5 | 1,979.1 | 2.66× faster |
| integer maximum | 3 elements, int64 | 255.5 | 96.1 | 2.66× faster |
| bitwise xor | 3 elements | 256.9 | 96.4 | 2.66× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 312.5 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 312.5 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 312.5 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 312.5 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 416.6 | 156.2 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| count nonzero | 1,024 elements | 502.9 | 188.3 | 2.67× faster |
| sqrt | 3 elements | 226.8 | 84.9 | 2.67× faster |
| isscalar | 1,024 elements | 461.9 | 172.9 | 2.67× faster |
| searchsorted | 1,024 elements | 7,950.4 | 2,976.0 | 2.67× faster |
| integer minimum | 3 elements, int64 | 256.1 | 95.8 | 2.67× faster |
| integer operator.power | 3 elements, int64 | 268.6 | 100.4 | 2.68× faster |
| bitwise or | 3 elements | 259.2 | 96.8 | 2.68× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.5 | 1,104.5 | 2.68× faster |
| greater equal | 3 elements | 262.0 | 97.8 | 2.68× faster |
| bitwise and | 3 elements | 259.0 | 96.6 | 2.68× faster |
| less | 3 elements | 262.5 | 97.9 | 2.68× faster |
| reshape | 1,024 elements | 398.5 | 148.3 | 2.69× faster |
| not equal | 3 elements | 263.6 | 97.9 | 2.69× faster |
| less equal | 3 elements | 262.8 | 97.5 | 2.70× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,831.3 | 679.1 | 2.70× faster |
| 2D vector component-wise division | pre-existing rows | 266.5 | 98.8 | 2.70× faster |
| greater | 3 elements | 262.1 | 97.1 | 2.70× faster |
| equal | 3 elements | 264.4 | 97.9 | 2.70× faster |
| isscalar | 3 elements | 464.0 | 171.7 | 2.70× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 2,250.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,000.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 791.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.5 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 398.0 | 145.8 | 2.73× faster |
| Array method: sum | 1,024 elements | 573.0 | 209.5 | 2.74× faster |
| column stack | 3 elements | 1,043.3 | 381.2 | 2.74× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 791.5 | 2.74× faster |
| abs | 3 elements | 233.4 | 85.1 | 2.74× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 334.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,625.0 | 4,958.5 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 916.0 | 333.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 916.0 | 333.0 | 2.75× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,720.8 | 625.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 333.0 | 2.75× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 941.7 | 341.6 | 2.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,712.5 | 620.8 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,042.0 | 2.76× faster |
| vstack | 3 elements | 1,118.1 | 405.0 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,187.5 | 792.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,708.0 | 4,958.5 | 2.76× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 166.0 | 2.77× faster |
| operator.floordiv | 3 elements | 273.9 | 99.0 | 2.77× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 287.5 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,292.0 | 4,791.0 | 2.77× faster |
| negative | 3 elements | 234.2 | 84.4 | 2.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.0 | 375.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,250.0 | 4,770.5 | 2.78× faster |
| integer power | 1,024 elements, int64 | 1,813.4 | 652.7 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| integer pow | 1,024 elements, int64 | 1,814.6 | 652.8 | 2.78× faster |
| absolute | 3 elements | 235.8 | 84.8 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 292.0 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 292.0 | 2.78× faster |
| diff | 1,024 elements | 1,295.6 | 465.4 | 2.78× faster |
| diag | 32 elements | 900.8 | 322.5 | 2.79× faster |
| 2D vector absolute value | pre-existing rows | 236.5 | 84.6 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,916.0 | 1,042.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,916.0 | 1,042.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,416.5 | 4,792.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,417.0 | 4,791.0 | 2.80× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,004.2 | 358.3 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| Array method: astype | 1,024 elements | 646.9 | 230.0 | 2.81× faster |
| integer operator.power | 1,024 elements, int64 | 1,828.3 | 649.5 | 2.81× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,229.5 | 792.0 | 2.82× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.5 | 145.8 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,291.5 | 812.5 | 2.82× faster |
| integer operator.greater equal | 3 elements, int64 | 273.6 | 97.0 | 2.82× faster |
| integer operator.less | 3 elements, int64 | 273.7 | 97.0 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 236.8 | 83.7 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 273.6 | 96.7 | 2.83× faster |
| operator.right shift | 3 elements | 266.3 | 94.1 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,104.0 | 4,625.0 | 2.83× faster |
| integer operator.less equal | 3 elements, int64 | 274.1 | 96.6 | 2.84× faster |
| Output reuse: copysign | 8 × 3, float64 | 402.0 | 141.6 | 2.84× faster |
| round.decimals | 3 elements | 1,385.8 | 487.7 | 2.84× faster |
| integer operator.equal | 3 elements, int64 | 274.9 | 96.7 | 2.84× faster |
| Arguments: bincount weights | 512 elements | 1,629.1 | 572.9 | 2.84× faster |
| integer operator.greater | 3 elements, int64 | 274.3 | 96.4 | 2.85× faster |
| operator.left shift | 3 elements | 272.6 | 95.8 | 2.85× faster |
| bool | scalar 3 | 157.9 | 55.4 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| Arguments: tobytes order | 512 × 3, float64 | 891.7 | 312.5 | 2.85× faster |
| Output reuse: equal | 8 × 3, float64 | 416.6 | 145.8 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| integer operator.positive | 3 elements, int64 | 239.6 | 83.7 | 2.86× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 770.5 | 2.87× faster |
| operator.xor | 3 elements | 275.1 | 95.8 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,166.5 | 4,584.0 | 2.87× faster |
| integer operator.negative | 3 elements, int64 | 237.6 | 82.6 | 2.88× faster |
| integer operator.remainder | 3 elements, int64 | 266.7 | 92.7 | 2.88× faster |
| distance | 1,024 elements | 1,305.0 | 453.3 | 2.88× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,042.0 | 2.88× faster |
| bool | scalar 1,024 | 159.0 | 55.2 | 2.88× faster |
| Output reuse: less | 8 × 3, float64 | 408.3 | 141.7 | 2.88× faster |
| Output reuse: greater | 8 × 3, float64 | 408.4 | 141.7 | 2.88× faster |
| around.decimals | 3 elements | 1,407.5 | 488.1 | 2.88× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,239.5 | 429.2 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 958.0 | 2.89× faster |
| integer operator.bitwise and | 3 elements, int64 | 273.8 | 94.6 | 2.89× faster |
| stack | 1,024 elements | 1,579.8 | 545.8 | 2.89× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.4 | 141.7 | 2.90× faster |
| matmul | 1,024 elements | 656.0 | 225.9 | 2.90× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 141.7 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 959.0 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 959.0 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 959.0 | 2.91× faster |
| integer operator.invert | 3 elements, int64 | 241.7 | 83.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 958.5 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 958.0 | 2.91× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,420.9 | 487.5 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,000.0 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 812.5 | 2.92× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 240.2 | 82.1 | 2.93× faster |
| Arguments: searchsorted right | 512 elements | 658.4 | 225.0 | 2.93× faster |
| Output reuse: stack | 8 × 3, float64 | 1,500.0 | 512.5 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 270.5 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,542.0 | 1,208.5 | 2.93× faster |
| 2D vector unary plus | pre-existing rows | 244.5 | 83.3 | 2.94× faster |
| 3D vector unary plus | pre-existing rows | 245.6 | 83.6 | 2.94× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,029.2 | 350.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,209.0 | 750.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.5 | 792.0 | 2.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,187.5 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 875.0 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 959.0 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 959.0 | 2.95× faster |
| Array protocol: iter | 1,024 int64 elements | 20,105.6 | 6,804.4 | 2.95× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,859.2 | 6,704.1 | 2.96× faster |
| integer operator.bitwise or | 3 elements, int64 | 278.6 | 94.0 | 2.96× faster |
| fliplr | 1,024 elements | 225.4 | 75.8 | 2.97× faster |
| integer operator.subtract | 3 elements, int64 | 270.4 | 90.9 | 2.97× faster |
| integer operator.add | 3 elements, int64 | 272.2 | 91.5 | 2.97× faster |
| fliplr | 3 elements | 225.4 | 75.6 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,417.0 | 4,500.0 | 2.98× faster |
| dot | 1,024 elements | 504.9 | 169.3 | 2.98× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| array | 1,024 elements | 20,040.8 | 6,686.4 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 333.5 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,437.5 | 4,479.5 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,083.0 | 3.00× faster |
| take | 1,024 elements | 2,852.1 | 950.2 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place bitwise xor | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place right shift | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.0 | 3.01× faster |
| integer operator.absolute | 3 elements, int64 | 246.2 | 81.8 | 3.01× faster |
| Arguments: index range | 8 × 3, float64 | 1,266.7 | 420.8 | 3.01× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,493.7 | 495.8 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,062.0 | 4,333.0 | 3.01× faster |
| linalg.det | 32 × 32 | 4,805.6 | 1,593.5 | 3.02× faster |
| determinant | 32 × 32 | 4,807.2 | 1,593.7 | 3.02× faster |
| reshape | 3 elements | 410.0 | 135.8 | 3.02× faster |
| integer operator.multiply | 3 elements, int64 | 279.0 | 92.0 | 3.03× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,895.5 | 625.0 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,042.0 | 4,292.0 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,729.2 | 1,556.3 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,166.5 | 3.04× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,812.5 | 595.8 | 3.04× faster |
| random.rand | 3 elements | 353.8 | 116.2 | 3.04× faster |
| Array method: max | 3 elements | 374.3 | 122.8 | 3.05× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,145.5 | 3.06× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,075.0 | 3,943.7 | 3.06× faster |
| Arguments: unique equal nan | 512 elements | 7,502.0 | 2,450.0 | 3.06× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 754.2 | 245.9 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,209.0 | 1,042.0 | 3.08× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,645.8 | 533.3 | 3.09× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 695.9 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.5 | 3.09× faster |
| Array method: min | 3 elements | 374.9 | 121.2 | 3.09× faster |
| sort | 3 elements, non-monotonic | 507.7 | 163.3 | 3.11× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 225.0 | 3.11× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 947.9 | 304.2 | 3.12× faster |
| flatnonzero | 3 elements | 570.0 | 182.9 | 3.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,250.0 | 1,042.0 | 3.12× faster |
| Arguments: full like shape | 512 × 3, float64 | 975.0 | 312.5 | 3.12× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,229.1 | 712.5 | 3.13× faster |
| inner | 1,024 elements | 600.0 | 191.7 | 3.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,437.5 | 459.0 | 3.13× faster |
| variable-count repeat | 8 elements, float64, reversed | 916.0 | 292.0 | 3.14× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,660.4 | 529.2 | 3.14× faster |
| broadcast arrays | 3 elements | 750.6 | 239.2 | 3.14× faster |
| diag | 3 elements | 651.9 | 207.7 | 3.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,354.5 | 750.0 | 3.14× faster |
| array equiv | 3 elements | 925.0 | 294.6 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,667.0 | 1,167.0 | 3.14× faster |
| less | 1,024 elements | 666.5 | 211.7 | 3.15× faster |
| not equal | 1,024 elements | 667.2 | 211.8 | 3.15× faster |
| less equal | 1,024 elements | 667.2 | 211.7 | 3.15× faster |
| broadcast arrays | 1,024 elements | 750.8 | 238.1 | 3.15× faster |
| Array method: prod | 3 elements | 431.9 | 136.9 | 3.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,708.5 | 541.0 | 3.16× faster |
| greater | 1,024 elements | 667.1 | 211.2 | 3.16× faster |
| greater equal | 1,024 elements | 667.8 | 211.4 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 791.5 | 250.0 | 3.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| equal | 1,024 elements | 669.4 | 211.2 | 3.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 959.0 | 3.17× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 959.0 | 3.17× faster |
| frombuffer.offset | 3 elements | 311.7 | 97.7 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 209.0 | 3.19× faster |
| Arguments: ones like shape | 512 × 3, float64 | 964.6 | 302.1 | 3.19× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,312.5 | 1,975.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 834.0 | 3.20× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,172.9 | 679.2 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,167.0 | 3.21× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,006.3 | 312.5 | 3.22× faster |
| 3D vector negation | pre-existing rows | 246.3 | 76.2 | 3.23× faster |
| positive | 1,024 elements | 632.4 | 195.2 | 3.24× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 167.0 | 3.25× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,652.1 | 816.7 | 3.25× faster |
| frombuffer.offset | 1,024 elements | 317.3 | 97.7 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.5 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 541.0 | 166.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 541.5 | 166.0 | 3.26× faster |
| squared length | 1,024 elements | 523.3 | 160.3 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D vector negation | pre-existing rows | 246.7 | 75.5 | 3.27× faster |
| eye | 32 × 32 | 977.9 | 299.0 | 3.27× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.8 | 341.7 | 3.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,916.5 | 583.5 | 3.28× faster |
| cumprod | 1,024 elements | 4,405.4 | 1,340.1 | 3.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 1,041.5 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,167.0 | 959.0 | 3.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.0 | 959.0 | 3.30× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.0 | 958.5 | 3.30× faster |
| moveaxis | 16 × 64 | 1,531.5 | 463.3 | 3.31× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,179.2 | 1,566.7 | 3.31× faster |
| moveaxis | 1 × 3 | 1,531.7 | 463.3 | 3.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 458.5 | 3.32× faster |
| hstack | 1,024 elements | 1,178.1 | 355.0 | 3.32× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,041.0 | 3.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,041.0 | 3.32× faster |
| ix  | 1,024 elements | 1,313.3 | 395.0 | 3.32× faster |
| Output reuse: clip | 8 × 3, float64 | 1,220.8 | 366.6 | 3.33× faster |
| Array protocol: repr | 1,024 int64 elements | 14,019.6 | 4,200.2 | 3.34× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,145.8 | 2,137.5 | 3.34× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,208.5 | 958.5 | 3.35× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,166.7 | 2,137.5 | 3.35× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 459.0 | 3.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,042.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 459.0 | 3.36× faster |
| Arguments: index tuple | 512 × 3, float64 | 966.7 | 287.5 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,542.0 | 458.5 | 3.36× faster |
| array equal | 3 elements | 765.0 | 227.3 | 3.37× faster |
| Array protocol: iter | 3 int64 elements | 425.8 | 126.4 | 3.37× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,181.3 | 350.0 | 3.38× faster |
| full | 1,024 elements | 624.0 | 184.8 | 3.38× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,225.0 | 658.3 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 541.0 | 3.39× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,020.5 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,834.0 | 541.0 | 3.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,979.5 | 583.0 | 3.40× faster |
| rollaxis | 1 × 3 | 382.5 | 112.5 | 3.40× faster |
| Arguments: index tuple | 8 × 3, float64 | 950.0 | 279.2 | 3.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,218.7 | 1,533.4 | 3.40× faster |
| array equiv | 1,024 elements | 1,380.6 | 405.4 | 3.41× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,741.6 | 1,391.6 | 3.41× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.5 | 500.0 | 3.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 1,000.0 | 3.42× faster |
| all | 1,024 elements | 1,481.6 | 433.1 | 3.42× faster |
| intp | scalar 3 | 184.8 | 54.0 | 3.42× faster |
| int64 | scalar 3 | 185.0 | 54.0 | 3.43× faster |
| int64 | scalar 1,024 | 185.2 | 54.0 | 3.43× faster |
| intp | scalar 1,024 | 184.6 | 53.8 | 3.43× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,145.9 | 333.3 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,584.0 | 1,042.0 | 3.44× faster |
| Output reuse: not equal | 512 × 3, float64 | 975.0 | 283.3 | 3.44× faster |
| logical or | 1,024 elements | 1,036.9 | 301.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,084.0 | 604.5 | 3.45× faster |
| rollaxis | 16 × 64 | 387.3 | 112.3 | 3.45× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 542.0 | 3.46× faster |
| in-place power | 3 elements | 291.0 | 84.0 | 3.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,020.5 | 583.0 | 3.47× faster |
| operator.matmul | 1,024 elements | 655.8 | 189.2 | 3.47× faster |
| diff | 3 elements | 1,094.2 | 314.2 | 3.48× faster |
| trace | 32 × 32 | 684.6 | 196.5 | 3.48× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.8 | 285.5 | 3.49× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,354.0 | 959.0 | 3.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,646.0 | 1,042.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,833.0 | 1,667.0 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,125.0 | 1,750.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,895.5 | 541.5 | 3.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,291.0 | 1,792.0 | 3.51× faster |
| ix  | 3 elements | 1,299.5 | 369.3 | 3.52× faster |
| eye | 2 × 2 | 682.9 | 193.3 | 3.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,916.0 | 542.0 | 3.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,833.5 | 1,084.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,750.0 | 1,625.0 | 3.54× faster |
| Output reuse: argmin | 8 × 3, float64 | 620.8 | 175.0 | 3.55× faster |
| full like | 1,024 elements | 731.9 | 206.3 | 3.55× faster |
| Output reuse: argmax | 8 × 3, float64 | 620.9 | 175.0 | 3.55× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 458.0 | 3.55× faster |
| Array method: any | 3 elements | 707.9 | 199.4 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,083.0 | 1,708.0 | 3.56× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,416.5 | 958.5 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,104.5 | 1,708.5 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,687.5 | 1,583.5 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,396.0 | 1,500.0 | 3.60× faster |
| array equal | 1,024 elements | 1,219.8 | 338.5 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.5 | 542.0 | 3.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 1,417.0 | 3.62× faster |
| where | 1,024 elements | 1,047.5 | 289.6 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,125.0 | 1,416.5 | 3.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 437.5 | 3.62× faster |
| divmod | 3 elements | 612.4 | 169.1 | 3.62× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,754.2 | 1,308.3 | 3.63× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,929.1 | 6,577.1 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 584.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 584.0 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,313.0 | 1,458.0 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,770.5 | 1,583.0 | 3.65× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,995.9 | 6,577.0 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,083.0 | 1,667.0 | 3.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 541.0 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,437.5 | 1,750.0 | 3.68× faster |
| Arguments: astype dtype | 512 × 3, float64 | 889.6 | 241.7 | 3.68× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,916.0 | 520.5 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,641.7 | 1,804.1 | 3.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,687.5 | 1,542.0 | 3.69× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,683.3 | 456.2 | 3.69× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 260.5 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 417.0 | 3.70× faster |
| trace | 1 × 3 | 675.8 | 182.7 | 3.70× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.6 | 260.5 | 3.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,400.0 | 6,575.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,417.0 | 1,729.0 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,187.5 | 3.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 750.0 | 3.72× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,552.0 | 416.7 | 3.72× faster |
| Output reuse: greater | 512 × 3, float64 | 970.8 | 260.5 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,438.0 | 1,458.5 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,750.0 | 1,542.0 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,541.0 | 3.73× faster |
| Output reuse: less | 512 × 3, float64 | 966.7 | 258.4 | 3.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,483.3 | 6,541.6 | 3.74× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,708.5 | 1,520.5 | 3.75× faster |
| meshgrid | two 32-element vectors | 6,270.2 | 1,670.0 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,416.5 | 1,708.0 | 3.76× faster |
| Output reuse: equal | 512 × 3, float64 | 970.8 | 258.4 | 3.76× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.5 | 520.5 | 3.76× faster |
| ones | 1,024 elements | 699.1 | 185.5 | 3.77× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,854.2 | 491.7 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,625.5 | 959.0 | 3.78× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,077.1 | 1,870.8 | 3.78× faster |
| take | 3 elements | 580.8 | 153.3 | 3.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,895.5 | 500.0 | 3.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,791.5 | 1,000.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.5 | 417.0 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 791.0 | 208.0 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 791.5 | 208.0 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.5 | 208.0 | 3.81× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,066.6 | 6,579.2 | 3.81× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,521.0 | 1,709.0 | 3.82× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,204.2 | 6,600.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,458.0 | 1,416.0 | 3.85× faster |
| identity | 32 × 32 | 1,223.5 | 317.3 | 3.86× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,479.2 | 1,420.8 | 3.86× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,470.9 | 1,416.6 | 3.86× faster |
| isneginf | 1,024 elements | 1,120.2 | 290.0 | 3.86× faster |
| Output reuse: prod | 512 × 3, float64 | 3,843.7 | 991.7 | 3.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,462.5 | 6,552.1 | 3.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,667.0 | 1,458.0 | 3.89× faster |
| stack | 3 elements | 1,239.5 | 318.6 | 3.89× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,245.8 | 833.3 | 3.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,560.5 | 6,556.3 | 3.90× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,241.7 | 829.2 | 3.91× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 458.0 | 3.91× faster |
| expand dims | 1,024 elements | 897.7 | 228.3 | 3.93× faster |
| ravel multi index | 3 elements | 588.5 | 149.6 | 3.93× faster |
| around | 1,024 elements | 786.2 | 199.8 | 3.93× faster |
| expand dims | 3 elements | 896.3 | 227.7 | 3.94× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,102.1 | 279.2 | 3.95× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,125.0 | 1,041.0 | 3.96× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 509.3 | 128.4 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,125.0 | 1,542.0 | 3.97× faster |
| Arguments: searchsorted right | 8 elements | 645.8 | 162.5 | 3.97× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 452.5 | 113.8 | 3.98× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,662.5 | 416.6 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 666.5 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 187.5 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 150.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 333.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 333.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.5 | 4.01× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,104.5 | 1,520.5 | 4.01× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,187.5 | 1,541.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,709.0 | 1,417.0 | 4.03× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 545.2 | 135.0 | 4.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,062.0 | 1,500.0 | 4.04× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,616.7 | 400.0 | 4.04× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,820.8 | 695.9 | 4.05× faster |
| round | 1,024 elements | 777.5 | 191.8 | 4.05× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,658.4 | 408.4 | 4.06× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 521.9 | 128.5 | 4.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,229.0 | 1,041.0 | 4.06× faster |
| integer divide | 3 elements, int64 | 526.4 | 129.0 | 4.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,270.5 | 1,291.0 | 4.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.5 | 1,000.0 | 4.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,375.0 | 1,312.5 | 4.10× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 521.7 | 127.2 | 4.10× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,104.5 | 1,000.0 | 4.10× faster |
| Arguments: full like shape | 8 × 3, float64 | 804.2 | 195.8 | 4.11× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 534.3 | 129.9 | 4.11× faster |
| 2D vector addition | indexed row, tuple as left operand | 527.6 | 127.9 | 4.13× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| integer true divide | 3 elements, int64 | 527.7 | 127.7 | 4.13× faster |
| 2D vector addition | indexed row, tuple as right operand | 527.8 | 127.5 | 4.14× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,123.0 | 512.5 | 4.14× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 527.9 | 127.4 | 4.14× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 529.4 | 127.7 | 4.15× faster |
| broadcast shapes | 1,024 elements | 762.1 | 183.5 | 4.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,333.0 | 1,041.0 | 4.16× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,334.0 | 1,041.0 | 4.16× faster |
| Arguments: take clip | 512 × 3, float64 | 4,468.7 | 1,072.9 | 4.17× faster |
| broadcast shapes | 3 elements | 763.5 | 183.1 | 4.17× faster |
| argmax | 1,024 elements | 1,273.1 | 305.0 | 4.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,052.1 | 491.6 | 4.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.5 | 458.0 | 4.18× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 544.7 | 130.1 | 4.19× faster |
| cumsum | 1,024 elements | 4,387.7 | 1,045.4 | 4.20× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 787.5 | 187.5 | 4.20× faster |
| 3D vector addition | indexed row, tuple as left operand | 551.5 | 131.1 | 4.21× faster |
| Output reuse: take | 512 × 3, float64 | 3,891.7 | 925.0 | 4.21× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 958.0 | 4.22× faster |
| Arguments: ones like shape | 8 × 3, float64 | 791.7 | 187.5 | 4.22× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 551.1 | 130.5 | 4.22× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 516.5 | 122.3 | 4.22× faster |
| 3D vector addition | indexed row, tuple as right operand | 550.3 | 129.9 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.5 | 1,000.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 166.5 | 4.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 708.0 | 166.5 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,208.5 | 1,458.0 | 4.26× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 551.1 | 129.3 | 4.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,270.5 | 1,000.0 | 4.27× faster |
| Array method: sum | 3 elements | 379.5 | 88.8 | 4.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,958.0 | 458.0 | 4.28× faster |
| array split | 1,024 elements | 3,440.6 | 800.0 | 4.30× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,054.2 | 477.0 | 4.31× faster |
| ptp | 1,024 elements | 1,485.0 | 344.8 | 4.31× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 791.7 | 183.4 | 4.32× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,135.4 | 262.5 | 4.33× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,154.1 | 266.7 | 4.33× faster |
| interp.unordered | 3 elements | 498.1 | 115.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 125.0 | 4.34× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 540.4 | 124.2 | 4.35× faster |
| identity | 2 × 2 | 900.6 | 206.9 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,541.0 | 583.0 | 4.36× faster |
| Array method: mean | 1,024 elements | 1,364.8 | 313.1 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,542.0 | 583.0 | 4.36× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| interp | 3 elements | 498.3 | 113.3 | 4.40× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,431.3 | 325.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,583.0 | 584.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.0 | 583.5 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.5 | 583.5 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 562.5 | 4.44× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,541.5 | 1,020.5 | 4.45× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,239.6 | 950.0 | 4.46× faster |
| split | 1,024 elements | 3,811.9 | 851.7 | 4.48× faster |
| integer operator.true divide | 3 elements, int64 | 535.2 | 119.2 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,312.5 | 292.0 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,312.5 | 292.0 | 4.49× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 312.5 | 4.53× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,997.9 | 1,097.9 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.5 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,334.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 291.5 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 583.0 | 4.57× faster |
| broadcast to | 1,024 elements | 1,356.5 | 296.3 | 4.58× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,333.0 | 291.0 | 4.58× faster |
| array split | 3 elements | 2,969.0 | 647.7 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 145.5 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 145.5 | 4.58× faster |
| broadcast to | 3 elements | 1,361.0 | 296.0 | 4.60× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 439.8 | 95.5 | 4.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 750.0 | 4.61× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,085.4 | 668.7 | 4.61× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,108.3 | 456.2 | 4.62× faster |
| ones like | 1,024 elements | 858.5 | 185.6 | 4.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,110.4 | 456.2 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,370.8 | 295.9 | 4.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,895.5 | 625.0 | 4.63× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,354.5 | 292.0 | 4.64× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,354.5 | 291.0 | 4.65× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 375.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,541.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,541.5 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,542.0 | 542.0 | 4.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,542.0 | 542.0 | 4.69× faster |
| indices | 32 × 32 | 2,040.2 | 435.0 | 4.69× faster |
| full | 3 elements | 472.5 | 100.6 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,541.0 | 541.0 | 4.70× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,831.2 | 1,452.1 | 4.70× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| split | 3 elements | 3,290.0 | 698.5 | 4.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 291.5 | 4.72× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,375.0 | 291.5 | 4.72× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 458.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,562.5 | 541.5 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 791.0 | 167.0 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 792.0 | 167.0 | 4.74× faster |
| where | 3 elements | 517.9 | 109.2 | 4.74× faster |
| 2D vector subtraction | existing row, tuple as left operand | 450.7 | 95.0 | 4.74× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,593.8 | 545.8 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,268.8 | 477.0 | 4.76× faster |
| matmul | 3 elements | 514.2 | 108.0 | 4.76× faster |
| meshgrid | two 3-element vectors | 5,769.6 | 1,210.8 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 917.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,584.0 | 541.5 | 4.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 916.0 | 4.78× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,395.5 | 292.0 | 4.78× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 454.1 | 95.0 | 4.78× faster |
| in-place bitwise xor | 3 elements | 500.0 | 104.5 | 4.78× faster |
| full like | 3 elements | 576.5 | 120.4 | 4.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,396.0 | 500.0 | 4.79× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 464.0 | 96.8 | 4.79× faster |
| 2D vector addition | existing row, tuple as left operand | 454.8 | 94.8 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,604.5 | 334.0 | 4.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 416.0 | 4.81× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,733.3 | 6,781.2 | 4.83× faster |
| zeros like: dtype=float | 512 elements | 825.0 | 170.9 | 4.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,625.5 | 750.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D vector subtraction | existing row, tuple as right operand | 447.1 | 92.3 | 4.84× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,870.9 | 1,004.2 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 959.0 | 4.87× faster |
| flatnonzero | 1,024 elements | 2,581.0 | 530.2 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| zeros like | 1,024 elements | 813.9 | 166.9 | 4.88× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,587.5 | 325.0 | 4.88× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 450.7 | 92.2 | 4.89× faster |
| nonzero | 1,024 elements | 2,344.4 | 479.2 | 4.89× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,000.0 | 6,737.5 | 4.90× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 441.5 | 89.9 | 4.91× faster |
| 3D vector subtraction | existing row, tuple as left operand | 474.9 | 96.6 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.0 | 542.0 | 4.92× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,875.0 | 583.3 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,881.3 | 583.3 | 4.94× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| 2D vector addition | existing row, tuple as right operand | 452.4 | 91.5 | 4.94× faster |
| zeros like: dtype=int | 512 elements | 825.0 | 166.7 | 4.95× faster |
| 3D vector addition | existing row, tuple as left operand | 478.1 | 96.5 | 4.95× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,895.5 | 584.0 | 4.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 477.7 | 96.2 | 4.97× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 584.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 625.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.5 | 291.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,667.0 | 333.0 | 5.01× faster |
| 3D vector subtraction | existing row, tuple as right operand | 471.6 | 94.2 | 5.01× faster |
| integer operator.matmul | 3 elements, int64 | 499.0 | 99.6 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.3 | 92.7 | 5.03× faster |
| vecdot | 3 elements | 461.9 | 91.7 | 5.04× faster |
| repeat | 3 elements | 555.8 | 110.2 | 5.04× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| sum | 1,024 elements | 1,068.7 | 210.7 | 5.07× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 541.0 | 5.08× faster |
| std | 1,024 elements | 5,427.7 | 1,067.3 | 5.09× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,708.3 | 5,825.0 | 5.10× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,810.4 | 550.0 | 5.11× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 474.6 | 92.6 | 5.13× faster |
| 3D vector addition | existing row, tuple as right operand | 475.2 | 92.7 | 5.13× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,833.0 | 1,916.5 | 5.13× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,500.0 | 292.0 | 5.14× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,854.0 | 1,917.0 | 5.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,145.5 | 417.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 583.0 | 5.15× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,262.5 | 439.6 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,764.5 | 341.7 | 5.16× faster |
| Output reuse: logical xor | 8 × 3, float64 | 925.0 | 179.1 | 5.16× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 458.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 458.0 | 5.19× faster |
| degrees | 1,024 elements | 1,270.9 | 244.3 | 5.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,395.5 | 459.0 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,959.0 | 375.0 | 5.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,521.0 | 291.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,395.5 | 458.0 | 5.23× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,291.7 | 5,789.6 | 5.23× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 270.5 | 5.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 334.0 | 5.24× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,312.5 | 250.0 | 5.25× faster |
| amax | 1,024 elements | 924.3 | 176.0 | 5.25× faster |
| clip | 1,024 elements | 1,882.7 | 357.9 | 5.26× faster |
| rad2deg | 1,024 elements | 1,272.5 | 241.9 | 5.26× faster |
| Output reuse: logical and | 8 × 3, float64 | 933.3 | 177.1 | 5.27× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,833.4 | 537.5 | 5.27× faster |
| amin | 1,024 elements | 927.0 | 175.8 | 5.27× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,681.3 | 316.7 | 5.31× faster |
| 2D vector cross product | pre-existing rows | 303.9 | 57.2 | 5.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 250.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,333.0 | 437.5 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.5 | 250.0 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,125.0 | 584.0 | 5.35× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,620.9 | 1,047.9 | 5.36× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,504.1 | 279.1 | 5.39× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 541.0 | 5.39× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 541.0 | 5.39× faster |
| zeros like: dtype=float | 8 elements | 708.3 | 131.2 | 5.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,479.5 | 458.0 | 5.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,583.0 | 292.0 | 5.42× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,516.7 | 279.2 | 5.43× faster |
| Array method: all | 3 elements | 647.5 | 119.0 | 5.44× faster |
| zeros like: dtype=int | 8 elements | 708.3 | 129.2 | 5.48× faster |
| zeros like: dtype=bool | 512 elements | 754.2 | 137.5 | 5.49× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.5 | 583.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,770.5 | 500.0 | 5.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,000.0 | 541.0 | 5.55× faster |
| Array method: any | 1,024 elements | 1,101.0 | 198.1 | 5.56× faster |
| ravel multi index | 1,024 elements | 3,549.6 | 638.5 | 5.56× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,104.0 | 917.0 | 5.57× faster |
| interp.unordered | 1,024 elements | 52,025.0 | 9,337.1 | 5.57× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,391.7 | 429.2 | 5.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.0 | 500.0 | 5.58× faster |
| zeros like: dtype=bool | 8 elements | 725.0 | 129.2 | 5.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,041.0 | 541.0 | 5.62× faster |
| radians | 1,024 elements | 1,271.7 | 225.7 | 5.63× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 458.0 | 5.64× faster |
| Output reuse: radians | 512 × 3, float64 | 1,764.6 | 312.5 | 5.65× faster |
| linspace: dtype=float64 | 512 samples | 3,014.6 | 533.4 | 5.65× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,558.3 | 275.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,437.5 | 604.0 | 5.69× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,458.0 | 958.5 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,375.0 | 417.0 | 5.70× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 458.0 | 5.73× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,429.2 | 770.8 | 5.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,271.0 | 917.0 | 5.75× faster |
| Output reuse: logical or | 8 × 3, float64 | 937.5 | 162.5 | 5.77× faster |
| Output reuse: amin | 512 × 3, float64 | 6,650.0 | 1,150.0 | 5.78× faster |
| deg2rad | 1,024 elements | 1,270.5 | 219.7 | 5.78× faster |
| tile | 1,024 elements | 1,835.4 | 316.3 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 250.0 | 5.84× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 250.0 | 5.84× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,459.0 | 250.0 | 5.84× faster |
| argmax | 3 elements | 599.6 | 102.5 | 5.85× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,417.0 | 583.5 | 5.86× faster |
| fabs | 1,024 elements | 1,264.0 | 215.8 | 5.86× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,091.7 | 527.1 | 5.87× faster |
| argmin | 3 elements | 602.5 | 102.7 | 5.87× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,187.5 | 542.0 | 5.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,416.5 | 750.0 | 5.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,459.0 | 417.0 | 5.90× faster |
| unique: return index | 512 elements | 13,566.6 | 2,287.5 | 5.93× faster |
| Array method: mean | 3 elements | 1,155.0 | 194.4 | 5.94× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| searchsorted | 3 elements | 562.1 | 94.4 | 5.95× faster |
| linspace: dtype=int64 | 512 samples | 3,737.5 | 625.0 | 5.98× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,193.7 | 366.7 | 5.98× faster |
| Output reuse: sum | 8 × 3, float64 | 1,200.0 | 200.0 | 6.00× faster |
| argwhere | 1,024 elements | 3,827.1 | 635.6 | 6.02× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,166.6 | 358.4 | 6.05× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,395.8 | 395.8 | 6.05× faster |
| hstack | 3 elements | 831.5 | 136.5 | 6.09× faster |
| operator.matmul | 3 elements | 505.4 | 82.9 | 6.10× faster |
| inner | 3 elements | 459.8 | 75.4 | 6.10× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.0 | 375.0 | 6.11× faster |
| Output reuse: isneginf | 8 × 3, float64 | 814.6 | 133.3 | 6.11× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,522.9 | 412.5 | 6.12× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 945.9 | 154.2 | 6.13× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,312.5 | 375.0 | 6.17× faster |
| around | 3 elements | 602.7 | 97.7 | 6.17× faster |
| in-place left shift | 3 elements | 520.5 | 84.0 | 6.20× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,091.7 | 175.0 | 6.24× faster |
| unique: return index | 8 elements | 2,637.5 | 420.8 | 6.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 458.0 | 6.28× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,791.5 | 916.0 | 6.32× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.6 | 279.2 | 6.33× faster |
| Output reuse: prod | 8 × 3, float64 | 1,162.5 | 183.3 | 6.34× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,670.8 | 262.5 | 6.36× faster |
| Output reuse: amax | 8 × 3, float64 | 1,220.8 | 191.7 | 6.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,917.0 | 458.0 | 6.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 416.5 | 6.40× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,334.0 | 208.0 | 6.41× faster |
| argsort | 3 elements, non-monotonic | 737.3 | 114.6 | 6.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.5 | 458.5 | 6.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,709.0 | 416.0 | 6.51× faster |
| mean | 1,024 elements | 1,550.8 | 237.5 | 6.53× faster |
| 3D vector dot product | pre-existing rows | 361.5 | 55.0 | 6.57× faster |
| dot | 3 elements | 361.0 | 54.9 | 6.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| diagflat | 32 elements | 2,494.8 | 376.9 | 6.62× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,520.5 | 229.5 | 6.63× faster |
| 2D vector dot product | pre-existing rows | 360.9 | 54.3 | 6.65× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,770.5 | 416.0 | 6.66× faster |
| Output reuse: any | 8 × 3, float64 | 1,166.7 | 175.0 | 6.67× faster |
| ones | 3 elements | 538.6 | 80.5 | 6.69× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,395.5 | 208.0 | 6.71× faster |
| Output reuse: amin | 8 × 3, float64 | 1,239.6 | 183.3 | 6.76× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| ones like | 3 elements | 693.1 | 101.9 | 6.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| Arguments: unique options | 512 elements | 20,302.1 | 2,966.6 | 6.84× faster |
| linspace: dtype=int64 | 8 samples | 2,995.8 | 437.5 | 6.85× faster |
| Output reuse: all | 8 × 3, float64 | 1,172.9 | 170.9 | 6.86× faster |
| Output reuse: all | 512 × 3, float64 | 4,520.9 | 658.3 | 6.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,895.5 | 417.0 | 6.94× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,479.5 | 500.0 | 6.96× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.5 | 208.5 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 416.0 | 7.01× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 208.0 | 7.01× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,042.0 | 291.0 | 7.02× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.0 | 437.5 | 7.05× faster |
| linspace: dtype=bool | 512 samples | 3,379.2 | 479.2 | 7.05× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,504.2 | 1,766.7 | 7.08× faster |
| round | 3 elements | 587.8 | 82.8 | 7.10× faster |
| squared length | 3 elements | 380.8 | 53.6 | 7.10× faster |
| 3D vector squared length | pre-existing rows | 382.1 | 53.7 | 7.12× faster |
| isclose | 1,024 elements | 9,570.6 | 1,339.2 | 7.15× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,292.0 | 459.0 | 7.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,291.5 | 458.5 | 7.18× faster |
| 2D vector squared length | pre-existing rows | 381.2 | 53.1 | 7.18× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,216.6 | 1,695.8 | 7.20× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,258.4 | 1,700.0 | 7.21× faster |
| argmin | 1,024 elements | 1,274.2 | 176.7 | 7.21× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,520.5 | 208.0 | 7.31× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,473.0 | 337.5 | 7.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 375.0 | 7.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.5 | 417.0 | 7.39× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,464.6 | 333.3 | 7.39× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,708.5 | 1,583.0 | 7.40× faster |
| outer | 3 elements | 1,046.0 | 140.6 | 7.44× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,020.5 | 270.5 | 7.47× faster |
| linspace: dtype=float64 | 8 samples | 2,587.5 | 345.8 | 7.48× faster |
| allclose | 1,024 elements | 10,506.5 | 1,399.8 | 7.51× faster |
| ptp | 3 elements | 1,279.0 | 170.2 | 7.51× faster |
| vector norm: ord=1, axis=0 | 8 elements | 941.7 | 125.0 | 7.53× faster |
| isposinf | 1,024 elements | 1,439.0 | 190.6 | 7.55× faster |
| cumsum | 3 elements | 835.6 | 109.8 | 7.61× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 375.0 | 7.67× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,891.7 | 2,716.7 | 7.69× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,508.4 | 195.8 | 7.70× faster |
| Array protocol: contains | 1,024 int64 elements | 1,136.7 | 147.1 | 7.73× faster |
| random.uniform | 3 elements | 1,042.5 | 134.2 | 7.77× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,043.7 | 133.4 | 7.82× faster |
| nansum | 1,024 elements, finite/NaN | 4,085.2 | 521.7 | 7.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,958.0 | 250.0 | 7.83× faster |
| Arguments: interp period | 8 elements | 5,470.9 | 687.5 | 7.96× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,666.0 | 208.0 | 8.01× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,639.6 | 204.1 | 8.03× faster |
| outer | 1,024 elements | 8,454.8 | 1,050.4 | 8.05× faster |
| squared distance | 3 elements | 622.5 | 76.8 | 8.11× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,625.0 | 200.0 | 8.12× faster |
| zeros like | 3 elements | 634.4 | 78.0 | 8.13× faster |
| linspace: endpoint=False | 512 samples | 2,645.8 | 325.0 | 8.14× faster |
| 3D vector squared distance | pre-existing rows | 631.3 | 77.0 | 8.20× faster |
| Arguments: index memoryview | 8 × 3, float64 | 975.0 | 118.8 | 8.21× faster |
| linspace: retstep=True | 512 samples | 2,847.9 | 345.8 | 8.24× faster |
| prod | 3 elements | 829.6 | 100.2 | 8.28× faster |
| Output reuse: any | 512 × 3, float64 | 4,191.6 | 504.1 | 8.32× faster |
| isneginf | 3 elements | 783.7 | 94.2 | 8.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| linspace: dtype=bool | 8 samples | 2,747.9 | 329.2 | 8.35× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,220.9 | 145.9 | 8.37× faster |
| cross | 1,024 × 3 | 15,020.2 | 1,789.9 | 8.39× faster |
| 2D vector squared distance | pre-existing rows | 625.8 | 74.5 | 8.40× faster |
| cumprod | 3 elements | 811.3 | 96.1 | 8.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,167.0 | 375.0 | 8.45× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,093.7 | 129.2 | 8.47× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,504.1 | 650.0 | 8.47× faster |
| diagflat | 3 elements | 2,189.8 | 258.3 | 8.48× faster |
| indices | 2 × 2 | 1,477.1 | 172.7 | 8.55× faster |
| linspace: endpoint=False | 8 samples | 2,222.9 | 258.3 | 8.61× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,150.0 | 133.4 | 8.62× faster |
| linspace: retstep=True | 8 samples | 2,420.8 | 279.1 | 8.67× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,584.0 | 1,334.0 | 8.68× faster |
| any | 3 elements | 1,080.4 | 124.4 | 8.68× faster |
| 3D vector distance | pre-existing rows | 947.2 | 103.6 | 9.14× faster |
| interp.periodic | 3 elements | 5,182.9 | 562.5 | 9.21× faster |
| distance | 3 elements | 953.7 | 103.5 | 9.21× faster |
| amax | 3 elements | 825.3 | 87.6 | 9.42× faster |
| linspace | 1,024 elements | 2,958.9 | 313.4 | 9.44× faster |
| sum | 3 elements | 850.0 | 89.5 | 9.50× faster |
| 2D vector distance | pre-existing rows | 953.6 | 100.1 | 9.53× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,191.7 | 125.0 | 9.53× faster |
| amin | 3 elements | 827.8 | 86.0 | 9.63× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,204.1 | 225.0 | 9.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,125.0 | 625.0 | 9.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,125.0 | 625.0 | 9.80× faster |
| clip | 3 elements | 1,153.7 | 117.2 | 9.84× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,175.0 | 220.9 | 9.85× faster |
| Output reuse: mean | 8 × 3, float64 | 2,068.7 | 204.1 | 10.14× faster |
| roll | 1,024 elements | 3,467.5 | 341.3 | 10.16× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,021.0 | 583.0 | 10.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,459.0 | 625.0 | 10.33× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,304.1 | 706.2 | 10.34× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,042.0 | 584.0 | 10.35× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,835.4 | 175.0 | 10.49× faster |
| isposinf | 3 elements | 993.3 | 94.4 | 10.52× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,679.2 | 158.3 | 10.61× faster |
| random.randint | 3 elements | 2,113.8 | 199.0 | 10.62× faster |
| 3D vector length (norm) | pre-existing rows | 672.1 | 63.0 | 10.67× faster |
| linalg.norm | 3 elements | 677.7 | 63.2 | 10.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,417.0 | 584.0 | 10.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,417.0 | 583.0 | 11.01× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,437.5 | 584.0 | 11.02× faster |
| 2D vector length (norm) | pre-existing rows | 674.2 | 60.7 | 11.11× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,333.5 | 208.0 | 11.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,354.5 | 209.0 | 11.27× faster |
| mean | 3 elements | 1,352.9 | 118.3 | 11.44× faster |
| nansum | 3 elements, finite/NaN | 2,075.8 | 177.9 | 11.67× faster |
| any | 1,024 elements | 1,476.0 | 124.2 | 11.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,997.9 | 1,258.3 | 11.92× faster |
| all | 3 elements | 1,053.5 | 85.2 | 12.37× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,495.8 | 120.8 | 12.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,729.0 | 458.0 | 12.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,771.0 | 459.0 | 12.57× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,792.0 | 459.0 | 12.62× faster |
| unique: return counts | 8 elements | 4,429.2 | 350.0 | 12.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,833.0 | 458.5 | 12.72× faster |
| determinant | 3 × 3 | 1,421.3 | 110.4 | 12.87× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,577.0 | 200.0 | 12.88× faster |
| linalg.det | 3 × 3 | 1,424.3 | 110.4 | 12.90× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,708.3 | 595.9 | 12.94× faster |
| Output reuse: var | 8 × 3, float64 | 5,068.8 | 391.7 | 12.94× faster |
| roll | 3 elements | 3,243.5 | 244.8 | 13.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,104.5 | 459.0 | 13.30× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,104.5 | 458.0 | 13.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,125.0 | 458.0 | 13.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,167.0 | 458.0 | 13.47× faster |
| Output reuse: std | 8 × 3, float64 | 5,358.3 | 397.9 | 13.47× faster |
| argwhere | 3 elements | 1,255.0 | 93.1 | 13.48× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,352.1 | 172.9 | 13.60× faster |
| Arguments: unique equal nan | 8 elements | 4,375.0 | 320.9 | 13.63× faster |
| normalize | 3 elements | 1,074.1 | 77.6 | 13.84× faster |
| tile | 3 elements | 1,582.9 | 113.5 | 13.95× faster |
| linspace | 3 elements | 2,257.9 | 161.6 | 13.97× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,870.8 | 133.4 | 14.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,312.5 | 375.0 | 14.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,333.0 | 375.0 | 14.22× faster |
| 3D vector normalization | pre-existing rows | 1,102.8 | 77.5 | 14.23× faster |
| Arguments: unique options | 8 elements | 7,537.5 | 522.9 | 14.41× faster |
| 2D vector normalization | pre-existing rows | 1,112.4 | 76.4 | 14.56× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,533.4 | 1,870.9 | 14.72× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,810.5 | 1,870.8 | 14.87× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,583.3 | 1,841.7 | 14.98× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,831.3 | 1,845.9 | 15.08× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,041.5 | 333.0 | 15.14× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,210.5 | 337.5 | 15.44× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,856.3 | 439.6 | 15.60× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,816.7 | 816.7 | 15.69× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,333.5 | 333.0 | 16.02× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,629.1 | 1,600.0 | 16.02× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,021.0 | 312.5 | 16.07× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,952.1 | 1,604.1 | 16.18× faster |
| Arguments: var correction | 8 × 3, float64 | 5,166.7 | 316.7 | 16.31× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,239.6 | 1,667.7 | 16.33× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,458.5 | 334.0 | 16.34× faster |
| nanmax | 3 elements, finite/NaN | 1,489.4 | 90.4 | 16.48× faster |
| nanmin | 3 elements, finite/NaN | 1,488.1 | 89.2 | 16.68× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,108.3 | 304.1 | 16.80× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,646.0 | 333.5 | 16.93× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,693.7 | 1,575.0 | 16.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,646.0 | 333.0 | 16.95× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,700.1 | 1,570.8 | 17.00× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,535.4 | 325.0 | 17.03× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,771.0 | 334.0 | 17.28× faster |
| Arguments: std correction | 8 × 3, float64 | 5,470.8 | 304.2 | 17.98× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,400.0 | 300.0 | 18.00× faster |
| Array protocol: contains | 3 int64 elements | 937.9 | 50.6 | 18.54× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,341.7 | 687.5 | 19.41× faster |
| unique | 3 elements | 3,834.0 | 182.5 | 21.01× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,879.1 | 572.9 | 27.72× faster |
| std | 3 elements | 4,685.6 | 168.5 | 27.81× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,226.7 | 1,307.9 | 28.46× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,114.6 | 612.5 | 29.57× faster |
| unique: axis=0, return index | 8 × 2 | 13,016.7 | 439.6 | 29.61× faster |
| unique: axis=0, return counts | 512 × 2 | 125,985.4 | 3,966.6 | 31.76× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,120.9 | 5,408.3 | 31.83× faster |
| unique: axis=0, return counts | 8 × 2 | 14,708.3 | 445.8 | 32.99× faster |
| isclose | 3 elements | 7,266.5 | 211.3 | 34.39× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,243.8 | 4,029.1 | 35.06× faster |
| unique: axis=0, return index | 512 × 2 | 134,120.8 | 3,418.7 | 39.23× faster |
| allclose | 3 elements | 8,162.5 | 121.7 | 67.07× faster |
| 3D vector cross product | pre-existing rows | 9,501.0 | 81.9 | 116.01× faster |
| cross | 3 elements | 9,503.7 | 81.4 | 116.75× faster |
| Array protocol: repr | 3 int64 elements | 10,021.2 | 81.5 | 122.96× faster |
| coplanar | 4 points | 11,531.0 | 48.3 | 238.74× faster |
| coplanar | 1,024 points | 682,100.2 | 1,082.7 | 630.00× faster |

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

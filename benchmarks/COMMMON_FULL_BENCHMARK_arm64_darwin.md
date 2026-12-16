# nvarray common-path full benchmark (arm64, darwin)

**2026-12-15 18:21 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1958/1997**
Median nvarray vs NumPy: **2.71× faster** · Average nvarray vs NumPy: **4.25× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| random.randint **NumPy wins** | 1,024 elements | 8,419.4 | 14,987.7 | 1.78× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,761.9 | 5,870.2 | 1.56× slower |
| Array method: max **NumPy wins** | 1,024 elements | 467.0 | 629.1 | 1.35× slower |
| Array method: min **NumPy wins** | 1,024 elements | 468.1 | 629.4 | 1.34× slower |
| divide **NumPy wins** | 1,024 elements | 480.8 | 646.2 | 1.34× slower |
| true divide **NumPy wins** | 1,024 elements | 482.0 | 646.8 | 1.34× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,584.0 | 11,354.5 | 1.32× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,708.0 | 11,417.0 | 1.31× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 800.0 | 975.0 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 11,104.5 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,187.5 | 10,875.0 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,520.5 | 11,209.0 | 1.18× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,094.6 | 5,909.2 | 1.16× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 11,000.0 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,166.5 | 11,187.5 | 1.10× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 9,645.5 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,020.5 | 9,666.0 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,917.0 | 9,500.0 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,000.0 | 9,500.0 | 1.06× slower |
| fmin.different **NumPy wins** | 1,024 elements | 487.5 | 514.2 | 1.05× slower |
| fmax **NumPy wins** | 1,024 elements | 511.0 | 535.6 | 1.05× slower |
| fmin **NumPy wins** | 1,024 elements | 512.1 | 535.4 | 1.05× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,110.5 | 8,475.0 | 1.04× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 2,250.0 | 1.04× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 2,250.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.8 | 60.8 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.2 | 61.0 | 1.03× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 2,250.0 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 2,250.0 | 1.02× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,625.0 | 10,791.5 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 58.7 | 59.6 | 1.02× slower |
| power **NumPy wins** | 1,024 elements | 7,676.5 | 7,758.1 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,676.7 | 7,757.9 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 58.8 | 59.4 | 1.01× slower |
| maximum **NumPy wins** | 1,024 elements | 494.9 | 496.9 | 1.00× slower |
| minimum **NumPy wins** | 1,024 elements | 494.8 | 496.7 | 1.00× slower |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,250.0 | 13,250.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 12,291.5 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.6 | 9,958.4 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,834.0 | 11,708.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.5 | 21,833.0 | 1.01× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,781.2 | 6,700.0 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,675.0 | 10,545.9 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,375.0 | 13,208.0 | 1.01× faster |
| Array protocol: reversed | 3 int64 elements | 201.5 | 198.6 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 9,958.0 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,097.9 | 11,883.3 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,660.4 | 6,531.3 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 211.1 | 207.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,292.0 | 21,854.5 | 1.02× faster |
| arctan2 | 1,024 elements | 6,845.2 | 6,692.2 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,459.0 | 13,125.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,542.0 | 13,187.5 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,083.0 | 11,750.0 | 1.03× faster |
| arcsinh | 1,024 elements | 7,273.5 | 7,072.9 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,687.5 | 12,334.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,245.8 | 6,070.9 | 1.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,483.3 | 5,325.0 | 1.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.5 | 9,542.0 | 1.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 9,500.0 | 1.03× faster |
| arcsin | 1,024 elements | 4,511.5 | 4,374.2 | 1.03× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,812.5 | 9,500.0 | 1.03× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,291.7 | 3,183.3 | 1.03× faster |
| logical not | 1,024 elements | 635.0 | 613.7 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,375.0 | 10,000.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 9,250.0 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.0 | 9,209.0 | 1.04× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,460.4 | 3,322.9 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 9,958.5 | 1.04× faster |
| log1p | 1,024 elements | 4,588.1 | 4,399.4 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,395.5 | 8,979.5 | 1.05× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,833.3 | 5,560.4 | 1.05× faster |
| arccos | 1,024 elements | 4,190.0 | 3,968.7 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,209.0 | 7,771.0 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,458.0 | 8,000.0 | 1.06× faster |
| tan | 1,024 elements | 3,559.0 | 3,365.7 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,666.5 | 7,229.5 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 8,583.0 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 8,833.0 | 1.07× faster |
| sinh | 1,024 elements | 3,500.8 | 3,269.2 | 1.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,209.0 | 2,062.5 | 1.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,198.0 | 4,845.8 | 1.07× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,775.0 | 7,229.2 | 1.08× faster |
| arctan | 1,024 elements | 3,989.6 | 3,700.6 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 3,966.7 | 3,677.0 | 1.08× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,752.1 | 4,400.0 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 4,712.5 | 4,354.2 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,395.5 | 6,812.5 | 1.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,706.3 | 4,329.2 | 1.09× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Array method: tolist | 3 elements | 110.3 | 101.1 | 1.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,229.5 | 2,042.0 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 8,792.0 | 1.09× faster |
| Output reuse: tan | 512 × 3, float64 | 4,531.2 | 4,133.3 | 1.10× faster |
| log10 | 1,024 elements | 3,579.0 | 3,256.7 | 1.10× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 8,479.5 | 1.11× faster |
| divmod | 1,024 elements | 5,278.4 | 4,768.7 | 1.11× faster |
| log2 | 1,024 elements | 3,306.0 | 2,983.8 | 1.11× faster |
| Array method: tolist | 1,024 elements | 11,985.4 | 10,795.0 | 1.11× faster |
| log | 1,024 elements | 3,252.7 | 2,929.0 | 1.11× faster |
| Output reuse: cos | 512 × 3, float64 | 3,768.7 | 3,377.0 | 1.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,417.0 | 9,333.0 | 1.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 9,479.5 | 1.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,437.5 | 9,333.0 | 1.12× faster |
| expm1 | 1,024 elements | 3,238.3 | 2,894.6 | 1.12× faster |
| exp | 1,024 elements | 2,755.6 | 2,460.8 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,563.5 | 46,864.4 | 1.12× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,181.2 | 1,050.0 | 1.12× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 812.5 | 1.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,166.5 | 1,916.0 | 1.13× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,792.0 | 3,334.0 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 67,565.4 | 59,350.2 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 2,083.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,957.7 | 51,555.0 | 1.14× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.0 | 6,562.0 | 1.15× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 816.7 | 710.4 | 1.15× faster |
| sin | 1,024 elements | 2,768.3 | 2,407.8 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,248.4 | 1,083.5 | 1.15× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 816.7 | 708.4 | 1.15× faster |
| sin out | 512 elements | 1,770.9 | 1,535.4 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 541.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,416.5 | 2,084.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 2,083.0 | 1.16× faster |
| hypot | 1,024 elements | 2,273.3 | 1,954.6 | 1.16× faster |
| cos | 1,024 elements | 2,847.8 | 2,447.9 | 1.16× faster |
| logical xor | 1,024 elements | 967.4 | 829.9 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,808.1 | 38,434.0 | 1.17× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 500.0 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 1,917.0 | 1.17× faster |
| Array method: transpose | 3 elements | 152.9 | 129.6 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,275.0 | 5,316.7 | 1.18× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,459.0 | 2,083.0 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,537.5 | 1,300.0 | 1.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,379.2 | 2,856.3 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.3 | 7,333.3 | 1.18× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,250.0 | 1,895.5 | 1.19× faster |
| floor divide | 1,024 elements | 5,137.9 | 4,327.5 | 1.19× faster |
| Array method: transpose | 1,024 elements | 154.2 | 129.4 | 1.19× faster |
| argmin | 1,024 elements | 1,298.1 | 1,088.1 | 1.19× faster |
| Output reuse: isfinite | 512 × 3, float64 | 398.0 | 333.4 | 1.19× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 417.0 | 1.20× faster |
| argmax | 1,024 elements | 1,306.5 | 1,089.0 | 1.20× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.8 | 3,141.7 | 1.20× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,791.0 | 6,459.0 | 1.21× faster |
| random.seed | seed value | 1,510.6 | 1,246.5 | 1.21× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,745.9 | 7,216.7 | 1.21× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,737.5 | 5,547.9 | 1.21× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.4 | 620.8 | 1.22× faster |
| Output reuse: stack | 512 × 3, float64 | 6,172.9 | 5,043.8 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,541.0 | 3,708.5 | 1.22× faster |
| Arguments: asarray copy | 512 × 3, float64 | 112.5 | 91.7 | 1.23× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 542.0 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 1,792.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,751.0 | 1,417.7 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 169.4 | 136.3 | 1.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,520.5 | 3,625.0 | 1.25× faster |
| Array method: ravel | 3 elements | 97.2 | 77.8 | 1.25× faster |
| Array method: ravel | 1,024 elements | 97.2 | 77.8 | 1.25× faster |
| right shift | 1,024 elements | 487.5 | 390.1 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 2,292.0 | 1.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 1,792.0 | 1.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 2,291.5 | 1.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.0 | 3,625.0 | 1.26× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 416.6 | 329.2 | 1.27× faster |
| fromiter | 1,024 elements | 11,789.2 | 9,312.5 | 1.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,375.0 | 1.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 458.0 | 1.28× faster |
| vecdot | 1,024 elements | 626.5 | 491.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,520.5 | 3,542.0 | 1.28× faster |
| Arguments: fromiter count | 512 Python integers | 6,108.3 | 4,775.0 | 1.28× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,370.8 | 1,070.9 | 1.28× faster |
| ptp | 1,024 elements | 1,524.2 | 1,185.8 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 2,291.0 | 1.29× faster |
| logical and | 1,024 elements | 1,053.8 | 815.1 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 133.7 | 103.3 | 1.29× faster |
| remainder | 1,024 elements | 5,224.2 | 4,033.5 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 2,312.5 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.5 | 417.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 541.5 | 417.0 | 1.30× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 416.0 | 1.30× faster |
| mod | 1,024 elements | 5,276.9 | 4,039.0 | 1.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,334.0 | 1.31× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 266.7 | 1.31× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 333.3 | 1.31× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,354.5 | 1,791.5 | 1.31× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 316.7 | 1.32× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 316.7 | 1.32× faster |
| Output reuse: degrees | 8 × 3, float64 | 268.7 | 204.1 | 1.32× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 1,834.0 | 1.32× faster |
| concatenate | 3 elements | 398.1 | 301.5 | 1.32× faster |
| Array method: reshape | 1,024 elements | 144.0 | 108.5 | 1.33× faster |
| operator.right shift | 1,024 elements | 511.3 | 384.6 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.9 | 258.3 | 1.34× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,487.5 | 11,558.3 | 1.34× faster |
| squeeze | 1 × 3 | 195.8 | 145.2 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 1,792.0 | 1.35× faster |
| zeros | 1,024 elements | 240.8 | 178.5 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,416.5 | 1,791.0 | 1.35× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,476.5 | 1,093.5 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,547.9 | 11,508.3 | 1.35× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 770.5 | 1.35× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 187.5 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,845.8 | 11,652.1 | 1.36× faster |
| Output reuse: sinh | 8 × 3, float64 | 329.1 | 241.7 | 1.36× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.5 | 395.5 | 1.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,458.0 | 1,792.0 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.0 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.0 | 1.38× faster |
| Output reuse: arctan | 8 × 3, float64 | 333.3 | 241.7 | 1.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 814.6 | 589.6 | 1.38× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 225.0 | 1.39× faster |
| float64 | scalar 1,024 | 86.9 | 62.3 | 1.39× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 312.5 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.5 | 833.0 | 1.40× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 822.9 | 587.5 | 1.40× faster |
| concatenate | 1,024 elements | 699.8 | 499.4 | 1.40× faster |
| Output reuse: right shift | 512 × 3, int64 | 654.2 | 466.6 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 2,125.0 | 1.40× faster |
| float64 | scalar 3 | 87.1 | 62.1 | 1.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 2,166.5 | 1.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,458.5 | 1,750.0 | 1.40× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.7 | 225.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,125.0 | 1.41× faster |
| integer minimum | 1,024 elements, int64 | 506.7 | 358.3 | 1.41× faster |
| integer maximum | 1,024 elements, int64 | 506.9 | 357.9 | 1.42× faster |
| Output reuse: log | 8 × 3, float64 | 316.7 | 222.9 | 1.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 3,333.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.0 | 2,041.5 | 1.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 2,125.0 | 1.43× faster |
| Output reuse: exp | 8 × 3, float64 | 304.2 | 212.5 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 268.8 | 187.5 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,083.0 | 1.44× faster |
| nvarray | 1,024 elements | 234.8 | 161.9 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 1,666.5 | 1.45× faster |
| bincount | 1,024 elements | 1,553.5 | 1,069.8 | 1.45× faster |
| Output reuse: log10 | 8 × 3, float64 | 333.3 | 229.2 | 1.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,667.0 | 3,208.0 | 1.45× faster |
| sqrt out | 512 elements | 420.8 | 287.5 | 1.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,645.5 | 3,166.0 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,067.4 | 1,405.5 | 1.47× faster |
| Output reuse: round | 512 × 3, float64 | 816.6 | 554.2 | 1.47× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 254.2 | 1.48× faster |
| sqrt | 1,024 elements | 596.0 | 402.4 | 1.48× faster |
| in-place mod | 1,024 elements | 1,979.5 | 1,333.0 | 1.48× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.0 | 1,458.5 | 1.49× faster |
| integer floor divide | 1,024 elements, int64 | 1,604.3 | 1,078.4 | 1.49× faster |
| Output reuse: divmod | 8 × 3, float64 | 833.3 | 558.4 | 1.49× faster |
| flip | 1,024 elements | 266.5 | 178.5 | 1.49× faster |
| Output reuse: negative | 512 × 3, float64 | 441.7 | 295.8 | 1.49× faster |
| atleast 1d | 1,024 elements | 163.3 | 109.2 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 167.0 | 1.50× faster |
| flip | 3 elements | 267.1 | 178.3 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,610.0 | 1,074.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,500.0 | 1.50× faster |
| atleast 1d | 3 elements | 162.3 | 108.1 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,737.5 | 2,487.5 | 1.50× faster |
| frombuffer.writable | 3 elements | 142.7 | 94.8 | 1.51× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 166.0 | 1.51× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 250.0 | 166.0 | 1.51× faster |
| Output reuse: abs | 512 × 3, float64 | 445.8 | 295.8 | 1.51× faster |
| frombuffer.writable | 1,024 elements | 143.3 | 94.8 | 1.51× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 1,458.0 | 1.51× faster |
| Output reuse: sign | 512 × 3, float64 | 1,035.4 | 683.3 | 1.52× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.6 | 225.0 | 1.52× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 216.7 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,479.5 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,729.5 | 1,792.0 | 1.52× faster |
| iterable | 3 elements | 91.7 | 60.0 | 1.53× faster |
| Arguments: transpose axes | 512 × 3, float64 | 331.2 | 216.7 | 1.53× faster |
| Output reuse: floor | 512 × 3, float64 | 439.6 | 287.5 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,292.0 | 7,375.0 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,792.0 | 1.53× faster |
| amax | 1,024 elements | 913.0 | 594.8 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,791.0 | 1.54× faster |
| integer divmod | 1,024 elements, int64 | 2,217.6 | 1,443.8 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,334.0 | 7,375.0 | 1.54× faster |
| operator.divmod | 1,024 elements | 2,238.1 | 1,455.8 | 1.54× faster |
| amin | 1,024 elements | 915.4 | 595.3 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,729.0 | 7,625.0 | 1.54× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 833.0 | 541.0 | 1.54× faster |
| repeat | 1,024 elements | 1,265.0 | 820.8 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,375.0 | 7,375.0 | 1.54× faster |
| Output reuse: fmax | 512 × 3, float64 | 816.7 | 529.2 | 1.54× faster |
| Output reuse: fmin | 512 × 3, float64 | 816.7 | 529.2 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,541.0 | 2,291.5 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,479.5 | 2,250.0 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 175.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,375.0 | 7,333.0 | 1.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,000.0 | 5,791.5 | 1.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,646.0 | 5,562.5 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,750.0 | 7,542.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 1,792.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 2,083.0 | 1.56× faster |
| prod | 1,024 elements | 2,159.2 | 1,382.5 | 1.56× faster |
| iterable | 1,024 elements | 93.1 | 59.6 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 2,000.0 | 1.56× faster |
| Output reuse: rint | 512 × 3, float64 | 437.5 | 279.2 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,792.0 | 7,520.5 | 1.57× faster |
| Output reuse: invert | 512 × 3, int64 | 425.0 | 270.8 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,291.0 | 1,458.5 | 1.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.5 | 2,042.0 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,708.0 | 5,542.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,750.0 | 7,458.0 | 1.58× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 279.1 | 1.58× faster |
| Arguments: fromiter count | 8 Python integers | 435.4 | 272.9 | 1.60× faster |
| Array method: reshape | 3 elements | 150.5 | 94.3 | 1.60× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 195.8 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,125.0 | 5,708.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 2,000.0 | 1.60× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 158.3 | 1.61× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,250.0 | 2,020.5 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.5 | 1,833.0 | 1.61× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,541.6 | 954.2 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,166.5 | 1,958.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 1,312.5 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,125.0 | 6,250.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.5 | 1,834.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,979.5 | 1,833.0 | 1.63× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 908.4 | 558.3 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,104.5 | 6,208.0 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,479.5 | 6,437.5 | 1.63× faster |
| Output reuse: power | 8 × 3, float64 | 577.1 | 354.2 | 1.63× faster |
| isfinite | 1,024 elements | 378.3 | 231.9 | 1.63× faster |
| empty | 1,024 elements | 145.0 | 88.8 | 1.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,459.0 | 2,729.5 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,416.0 | 6,375.0 | 1.63× faster |
| Array protocol: unpickle | 3 int64 elements | 1,927.3 | 1,171.4 | 1.65× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,079.2 | 1,262.5 | 1.65× faster |
| nvarray | 3 elements | 123.9 | 75.2 | 1.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,229.5 | 1,958.5 | 1.65× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,002.1 | 6,062.5 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.5 | 1,791.5 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,542.0 | 2,750.0 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 675.0 | 408.3 | 1.65× faster |
| var | 1,024 elements | 5,183.5 | 3,129.2 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.0 | 1,834.0 | 1.66× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 195.8 | 1.66× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,979.5 | 1,792.0 | 1.66× faster |
| zeros | 3 elements | 123.0 | 73.9 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 500.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 833.5 | 500.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.5 | 500.0 | 1.67× faster |
| empty | 3 elements | 117.1 | 70.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,542.0 | 2,709.0 | 1.68× faster |
| pow | 3 elements | 272.0 | 161.9 | 1.68× faster |
| array | 3 elements | 220.9 | 131.4 | 1.68× faster |
| power | 3 elements | 272.4 | 161.8 | 1.68× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,667.0 | 1,584.0 | 1.68× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 645.9 | 383.3 | 1.69× faster |
| var | 3 elements | 4,414.4 | 2,608.3 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 1,917.0 | 1.70× faster |
| square | 3 elements | 240.6 | 141.9 | 1.70× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 650.0 | 383.3 | 1.70× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 720.8 | 425.0 | 1.70× faster |
| Array method: flatten | 1,024 elements | 340.5 | 200.4 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 417.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 417.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,645.5 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 416.5 | 1.70× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,191.7 | 1,287.5 | 1.70× faster |
| Array method: copy | 1,024 elements | 335.5 | 197.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 416.0 | 1.70× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 183.3 | 1.70× faster |
| multiply | 1,024 elements | 456.7 | 267.8 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,750.0 | 1.71× faster |
| frombuffer | 3 elements | 160.2 | 93.3 | 1.72× faster |
| subtract | 1,024 elements | 453.3 | 264.0 | 1.72× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 652.0 | 379.2 | 1.72× faster |
| ndim | 1,024 elements | 122.1 | 71.0 | 1.72× faster |
| frombuffer | 1,024 elements | 160.6 | 93.3 | 1.72× faster |
| ndim | 3 elements | 122.5 | 71.0 | 1.73× faster |
| add | 1,024 elements | 454.3 | 263.2 | 1.73× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 937.5 | 542.0 | 1.73× faster |
| isinf | 1,024 elements | 391.9 | 226.5 | 1.73× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,739.6 | 17,610.5 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 166.5 | 1.75× faster |
| diagonal | 1 × 3 | 402.7 | 230.4 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 166.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 166.0 | 1.75× faster |
| diagonal | 32 × 32 | 403.1 | 229.6 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,708.0 | 1,542.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,541.5 | 2,583.5 | 1.76× faster |
| integer mod | 1,024 elements, int64 | 1,837.2 | 1,043.7 | 1.76× faster |
| integer remainder | 1,024 elements, int64 | 1,837.2 | 1,043.7 | 1.76× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 245.8 | 1.76× faster |
| sin out | 8 elements | 264.5 | 150.0 | 1.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,479.5 | 5,375.0 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,500.0 | 1,417.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,562.5 | 2,584.0 | 1.77× faster |
| isnan | 1,024 elements | 391.5 | 221.7 | 1.77× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,881.2 | 1,629.1 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,729.5 | 5,500.0 | 1.77× faster |
| trunc | 3 elements | 240.6 | 136.0 | 1.77× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,883.4 | 1,629.1 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,042.5 | 1,717.4 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,750.0 | 5,500.0 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,250.0 | 1,833.0 | 1.77× faster |
| square | 1,024 elements | 411.9 | 231.9 | 1.78× faster |
| around.decimals | 1,024 elements | 1,971.7 | 1,109.6 | 1.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,479.5 | 3,083.0 | 1.78× faster |
| Arguments: take clip | 8 × 3, float64 | 733.3 | 412.5 | 1.78× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,250.0 | 17,575.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,849.7 | 1,039.0 | 1.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,458.5 | 5,312.5 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| round.decimals | 1,024 elements | 1,986.7 | 1,111.3 | 1.79× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,252.1 | 700.0 | 1.79× faster |
| interp | 1,024 elements | 4,959.8 | 2,771.5 | 1.79× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 395.5 | 1.79× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 395.5 | 1.79× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 395.5 | 1.79× faster |
| linalg.norm | 1,024 elements | 809.8 | 451.7 | 1.79× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 185.5 | 1.80× faster |
| Output reuse: positive | 8 × 3, float64 | 258.4 | 143.8 | 1.80× faster |
| Output reuse: maximum | 512 × 3, float64 | 966.7 | 537.5 | 1.80× faster |
| Output reuse: minimum | 512 × 3, float64 | 966.7 | 537.5 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 417.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 539.6 | 300.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 1,666.0 | 1.80× faster |
| fromiter | 3 elements | 351.3 | 195.0 | 1.80× faster |
| array split | 1,024 elements | 3,521.0 | 1,953.7 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 416.0 | 1.80× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.9 | 287.5 | 1.81× faster |
| sqrt out | 8 elements | 241.7 | 133.3 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 1,792.0 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 1,791.0 | 1.81× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 459.0 | 1.81× faster |
| Array method: flatten | 3 elements | 174.7 | 95.9 | 1.82× faster |
| Arguments: bincount weights | 8 elements | 341.7 | 187.5 | 1.82× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 141.7 | 1.82× faster |
| where(condition): 1d | 8 elements | 258.4 | 141.7 | 1.82× faster |
| Output reuse: abs | 8 × 3, float64 | 258.4 | 141.6 | 1.82× faster |
| trunc | 1,024 elements | 416.5 | 227.9 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 375.0 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,250.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 917.0 | 500.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 917.0 | 500.0 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 917.0 | 500.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,687.5 | 1,458.0 | 1.84× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 141.7 | 1.85× faster |
| Array method: copy | 3 elements | 170.1 | 91.8 | 1.85× faster |
| Output reuse: left shift | 512 × 3, int64 | 650.0 | 350.0 | 1.86× faster |
| Output reuse: add | 512 × 3, float64 | 595.9 | 320.8 | 1.86× faster |
| mod | 3 elements | 266.1 | 143.0 | 1.86× faster |
| arange | 1,024 elements | 426.8 | 229.1 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.5 | 1,916.0 | 1.87× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 133.3 | 1.88× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 133.3 | 1.88× faster |
| remainder | 3 elements | 265.9 | 141.6 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 354.5 | 1.88× faster |
| nanmin | 1,024 elements, finite/NaN | 1,615.6 | 856.7 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,145.5 | 1,667.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,479.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 709.0 | 375.0 | 1.89× faster |
| Output reuse: sqrt | 8 × 3, float64 | 252.1 | 133.3 | 1.89× faster |
| nanmax | 1,024 elements, finite/NaN | 1,625.2 | 858.1 | 1.89× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 308.3 | 162.5 | 1.90× faster |
| Output reuse: take | 8 × 3, float64 | 1,020.8 | 537.5 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,667.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,166.0 | 1,666.0 | 1.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,854.5 | 1,500.0 | 1.90× faster |
| left shift | 1,024 elements | 455.9 | 239.2 | 1.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,541.0 | 1,333.0 | 1.91× faster |
| Output reuse: subtract | 512 × 3, float64 | 595.9 | 312.5 | 1.91× faster |
| Output reuse: multiply | 512 × 3, float64 | 595.9 | 312.5 | 1.91× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,959.0 | 3,125.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,104.5 | 1,625.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 1,875.0 | 1.91× faster |
| dot | 1,024 elements | 505.4 | 264.3 | 1.91× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 2,875.0 | 1.91× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.0 | 1,458.0 | 1.91× faster |
| Arguments: take wrap | 8 × 3, float64 | 745.9 | 389.6 | 1.91× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,743.8 | 17,620.9 | 1.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 958.0 | 500.0 | 1.92× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 958.0 | 500.0 | 1.92× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 958.0 | 500.0 | 1.92× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 304.2 | 158.3 | 1.92× faster |
| rint | 1,024 elements | 409.4 | 212.5 | 1.93× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,771.0 | 1,437.5 | 1.93× faster |
| size | 3 elements | 142.7 | 74.0 | 1.93× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 475.0 | 245.8 | 1.93× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 475.0 | 245.8 | 1.93× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,625.0 | 7,041.5 | 1.93× faster |
| Output reuse: clip | 512 × 3, float64 | 2,275.0 | 1,175.0 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,056.2 | 17,583.4 | 1.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 133.3 | 1.94× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.4 | 133.3 | 1.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,250.0 | 6,833.0 | 1.94× faster |
| split | 1,024 elements | 3,897.1 | 2,008.3 | 1.94× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 477.0 | 245.8 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 1,459.0 | 1.94× faster |
| bitwise and | 1,024 elements | 446.0 | 229.3 | 1.95× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 375.0 | 1.95× faster |
| atleast 2d | 1,024 elements | 309.8 | 159.2 | 1.95× faster |
| atleast 2d | 3 elements | 310.0 | 159.2 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,604.5 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,625.0 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,625.0 | 1.95× faster |
| Output reuse: invert | 8 × 3, int64 | 252.0 | 129.2 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,417.0 | 1,750.0 | 1.95× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,291.5 | 6,792.0 | 1.96× faster |
| bitwise or | 1,024 elements | 447.0 | 228.4 | 1.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,625.0 | 6,959.0 | 1.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,084.0 | 2,083.0 | 1.96× faster |
| squared distance | 1,024 elements | 987.5 | 502.8 | 1.96× faster |
| integer add | 1,024 elements, int64 | 447.2 | 227.5 | 1.97× faster |
| integer operator.matmul | 1,024 elements, int64 | 851.8 | 433.0 | 1.97× faster |
| normalize | 1,024 elements | 1,457.4 | 740.6 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 1,667.0 | 1.97× faster |
| integer subtract | 1,024 elements, int64 | 448.6 | 226.7 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,083.5 | 1.98× faster |
| Output reuse: remainder | 8 × 3, float64 | 545.8 | 275.0 | 1.98× faster |
| Output reuse: fabs | 8 × 3, float64 | 273.0 | 137.5 | 1.99× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,937.5 | 1,479.5 | 1.99× faster |
| Arguments: empty like shape | 512 × 3, float64 | 306.3 | 154.2 | 1.99× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,145.5 | 1,583.0 | 1.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,479.5 | 1,750.0 | 1.99× faster |
| array split | 3 elements | 3,039.8 | 1,528.5 | 1.99× faster |
| integer absolute | 1,024 elements, int64 | 401.2 | 201.6 | 1.99× faster |
| size | 1,024 elements | 146.9 | 73.7 | 1.99× faster |
| bitwise xor | 1,024 elements | 455.9 | 228.6 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 209.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 209.0 | 2.00× faster |
| bincount | 3 elements | 237.5 | 119.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| Arguments: bincount weights | 512 elements | 1,635.4 | 818.7 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 917.0 | 459.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.5 | 354.5 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 258.3 | 129.2 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 258.3 | 129.2 | 2.00× faster |
| squared length | 1,024 elements | 526.2 | 263.2 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 1,459.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.5 | 1,042.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,916.5 | 1,958.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 458.5 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 416.5 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 917.0 | 458.5 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.5 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.5 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.5 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 875.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,125.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 1,020.5 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 416.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 416.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| fabs | 3 elements | 239.2 | 119.2 | 2.01× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 579.1 | 287.5 | 2.01× faster |
| empty like | 3 elements | 182.5 | 90.6 | 2.01× faster |
| interp.periodic | 1,024 elements | 22,209.6 | 11,013.1 | 2.02× faster |
| signbit | 1,024 elements | 361.2 | 179.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 1,770.5 | 2.02× faster |
| integer less | 1,024 elements, int64 | 427.7 | 211.1 | 2.03× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 6,416.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.0 | 1,500.0 | 2.03× faster |
| integer equal | 1,024 elements, int64 | 428.5 | 211.3 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.0 | 1,458.5 | 2.03× faster |
| integer less equal | 1,024 elements, int64 | 429.2 | 211.5 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,443.8 | 2,189.6 | 2.03× faster |
| Array protocol: pickle | 3 int64 elements | 2,816.4 | 1,386.5 | 2.03× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,220.8 | 1,091.7 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 577.1 | 283.4 | 2.04× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,375.0 | 6,562.5 | 2.04× faster |
| copysign | 3 elements | 261.5 | 128.3 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 1,000.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 1,000.0 | 2.04× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,354.0 | 6,542.0 | 2.04× faster |
| ceil | 1,024 elements | 408.1 | 199.9 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| integer greater equal | 1,024 elements, int64 | 432.9 | 211.9 | 2.04× faster |
| fmax | 3 elements | 269.2 | 131.7 | 2.04× faster |
| integer greater | 1,024 elements, int64 | 433.6 | 211.6 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 834.0 | 2.05× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 854.5 | 417.0 | 2.05× faster |
| arcsinh | 3 elements | 253.5 | 123.7 | 2.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,041.5 | 6,354.5 | 2.05× faster |
| degrees | 3 elements | 226.7 | 110.4 | 2.05× faster |
| integer multiply | 1,024 elements, int64 | 723.7 | 352.4 | 2.05× faster |
| integer abs | 1,024 elements, int64 | 402.1 | 195.6 | 2.06× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 334.0 | 2.06× faster |
| rad2deg | 3 elements | 227.6 | 110.5 | 2.06× faster |
| fmin | 3 elements | 270.4 | 131.2 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,520.5 | 1,708.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,041.5 | 1,959.0 | 2.06× faster |
| arange | 3 elements | 257.4 | 124.6 | 2.07× faster |
| operator.left shift | 1,024 elements | 481.0 | 232.7 | 2.07× faster |
| integer not equal | 1,024 elements, int64 | 438.7 | 211.8 | 2.07× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 466.3 | 224.9 | 2.07× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 465.1 | 224.1 | 2.08× faster |
| deg2rad | 3 elements | 227.3 | 109.5 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| negative | 1,024 elements | 412.8 | 198.5 | 2.08× faster |
| radians | 3 elements | 227.9 | 109.5 | 2.08× faster |
| bitwise not | 1,024 elements | 403.9 | 194.0 | 2.08× faster |
| floor divide | 3 elements | 263.8 | 126.7 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| copy | 1,024 elements | 451.7 | 216.7 | 2.08× faster |
| bitwise invert | 1,024 elements | 406.0 | 194.7 | 2.09× faster |
| matmul | 1,024 elements | 662.3 | 317.5 | 2.09× faster |
| Arguments: index range | 512 × 3, float64 | 16,827.1 | 8,062.5 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 958.0 | 459.0 | 2.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,437.5 | 1,167.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 958.5 | 458.0 | 2.09× faster |
| floor | 1,024 elements | 421.4 | 201.2 | 2.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,667.0 | 1,750.0 | 2.10× faster |
| invert | 1,024 elements | 404.6 | 193.0 | 2.10× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 350.0 | 166.7 | 2.10× faster |
| absolute | 1,024 elements | 410.7 | 195.2 | 2.10× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 395.5 | 2.11× faster |
| integer operator.subtract | 1,024 elements, int64 | 469.9 | 223.1 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| abs | 1,024 elements | 418.7 | 198.2 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,666.0 | 2,208.0 | 2.11× faster |
| subtract | 3 elements | 253.0 | 119.7 | 2.11× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 750.0 | 354.5 | 2.12× faster |
| operator.xor | 1,024 elements | 474.6 | 224.2 | 2.12× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 334.0 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 334.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 334.0 | 2.12× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 334.0 | 2.12× faster |
| multiply | 3 elements | 254.8 | 120.0 | 2.12× faster |
| add | 3 elements | 256.1 | 120.6 | 2.12× faster |
| integer operator.add | 1,024 elements, int64 | 472.5 | 222.5 | 2.12× faster |
| Output reuse: sum | 512 × 3, float64 | 4,197.9 | 1,975.0 | 2.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 333.0 | 2.13× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 333.0 | 2.13× faster |
| logical xor | 3 elements | 254.9 | 119.8 | 2.13× faster |
| arcsin | 3 elements | 243.5 | 114.4 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.5 | 959.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 709.0 | 333.0 | 2.13× faster |
| inner | 1,024 elements | 613.7 | 288.1 | 2.13× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 604.2 | 283.4 | 2.13× faster |
| integer positive | 1,024 elements, int64 | 400.6 | 187.8 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,688.0 | 791.0 | 2.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 312.5 | 2.13× faster |
| split | 3 elements | 3,387.3 | 1,584.4 | 2.14× faster |
| integer operator.multiply | 1,024 elements, int64 | 742.6 | 347.2 | 2.14× faster |
| integer operator.less | 1,024 elements, int64 | 447.7 | 209.2 | 2.14× faster |
| integer negative | 1,024 elements, int64 | 424.2 | 197.8 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,625.0 | 5,417.0 | 2.15× faster |
| integer operator.equal | 1,024 elements, int64 | 448.7 | 208.9 | 2.15× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,791.7 | 833.4 | 2.15× faster |
| Array method: astype | 3 elements | 213.0 | 99.0 | 2.15× faster |
| Output reuse: right shift | 8 × 3, int64 | 470.8 | 218.7 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,770.5 | 1,750.0 | 2.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 450.0 | 208.8 | 2.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,687.5 | 2,167.0 | 2.16× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 762.5 | 352.1 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,375.0 | 5,250.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,625.0 | 750.0 | 2.17× faster |
| integer operator.greater equal | 1,024 elements, int64 | 451.6 | 208.4 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| integer operator.greater | 1,024 elements, int64 | 453.1 | 208.8 | 2.17× faster |
| logical or | 3 elements | 257.6 | 118.4 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,812.0 | 5,416.5 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.5 | 2.18× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.4 | 209.1 | 2.18× faster |
| sign | 1,024 elements | 976.0 | 446.7 | 2.18× faster |
| log1p | 3 elements | 244.6 | 111.9 | 2.19× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 729.5 | 333.5 | 2.19× faster |
| arctan | 3 elements | 243.1 | 111.0 | 2.19× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,004.1 | 458.3 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,458.0 | 5,208.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,833.0 | 5,375.0 | 2.20× faster |
| unique | 1,024 elements | 13,576.3 | 6,159.6 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.5 | 208.0 | 2.20× faster |
| integer operator.positive | 1,024 elements, int64 | 417.5 | 189.4 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,770.5 | 5,334.0 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 208.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,520.5 | 5,209.0 | 2.21× faster |
| log | 3 elements | 240.4 | 108.5 | 2.22× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.6 | 104.0 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,458.0 | 5,167.0 | 2.22× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| rint | 3 elements | 233.7 | 105.2 | 2.22× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 282.9 | 127.3 | 2.22× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 833.5 | 375.0 | 2.22× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 833.5 | 375.0 | 2.22× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 834.0 | 375.0 | 2.22× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 834.0 | 375.0 | 2.22× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 834.0 | 375.0 | 2.22× faster |
| fmin.different | 3 elements | 244.4 | 109.6 | 2.23× faster |
| log2 | 3 elements | 241.0 | 107.9 | 2.23× faster |
| Output reuse: left shift | 8 × 3, int64 | 475.0 | 212.5 | 2.24× faster |
| sinh | 3 elements | 242.1 | 108.3 | 2.24× faster |
| expm1 | 3 elements | 241.9 | 108.1 | 2.24× faster |
| Output reuse: vecdot | 8 × 3, float64 | 587.5 | 262.5 | 2.24× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,708.0 | 1,209.0 | 2.24× faster |
| log10 | 3 elements | 241.7 | 107.7 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 203.8 | 90.8 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 334.0 | 2.25× faster |
| divide | 3 elements | 248.1 | 110.2 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| true divide | 3 elements | 248.2 | 110.2 | 2.25× faster |
| Array method: all | 1,024 elements | 1,052.6 | 466.7 | 2.26× faster |
| integer operator.absolute | 1,024 elements, int64 | 423.6 | 187.3 | 2.26× faster |
| Output reuse: var | 512 × 3, float64 | 12,931.3 | 5,716.7 | 2.26× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 917.0 | 2.27× faster |
| operator.matmul | 1,024 elements | 665.6 | 292.5 | 2.28× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,095.9 | 920.8 | 2.28× faster |
| integer operator.invert | 1,024 elements, int64 | 416.7 | 182.8 | 2.28× faster |
| exp | 3 elements | 239.2 | 104.8 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,292.0 | 1,000.0 | 2.29× faster |
| in-place right shift | 1,024 elements | 667.0 | 291.0 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 417.0 | 2.30× faster |
| empty like | 1,024 elements | 208.7 | 90.8 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 417.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,166.0 | 1,375.0 | 2.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,312.5 | 1,000.0 | 2.31× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,331.3 | 8,772.9 | 2.32× faster |
| shape | 3 elements | 137.7 | 59.4 | 2.32× faster |
| 3D vector subtraction | pre-existing rows | 268.9 | 115.9 | 2.32× faster |
| signbit | 3 elements | 234.8 | 101.2 | 2.32× faster |
| shape | 1,024 elements | 138.3 | 59.4 | 2.33× faster |
| 2D vector component-wise multiplication | pre-existing rows | 271.2 | 116.3 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| Arguments: tobytes order | 8 × 3, float64 | 262.5 | 112.5 | 2.33× faster |
| 2D vector subtraction | pre-existing rows | 267.7 | 114.7 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.5 | 250.0 | 2.33× faster |
| operator.divmod | 3 elements | 610.5 | 261.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,292.0 | 1,834.0 | 2.34× faster |
| vstack | 1,024 elements | 1,484.2 | 634.2 | 2.34× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,060.4 | 5,579.2 | 2.34× faster |
| Output reuse: std | 512 × 3, float64 | 13,425.0 | 5,725.0 | 2.34× faster |
| integer divide | 1,024 elements, int64 | 1,594.8 | 680.0 | 2.35× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,916.5 | 2.35× faster |
| arctan2 | 3 elements | 263.7 | 112.3 | 2.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,158.3 | 5,600.0 | 2.35× faster |
| integer true divide | 1,024 elements, int64 | 1,597.0 | 679.6 | 2.35× faster |
| Arguments: var correction | 512 × 3, float64 | 13,127.1 | 5,575.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 1,750.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,458.0 | 1,042.0 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.0 | 229.5 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 229.5 | 2.36× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.5 | 1,145.5 | 2.36× faster |
| Output reuse: minimum | 8 × 3, float64 | 404.2 | 170.8 | 2.37× faster |
| Output reuse: hypot | 8 × 3, float64 | 443.8 | 187.5 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 334.0 | 2.37× faster |
| 3D vector component-wise multiplication | pre-existing rows | 272.6 | 115.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 334.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 334.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 334.0 | 2.37× faster |
| Output reuse: divide | 8 × 3, float64 | 395.9 | 166.7 | 2.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,333.0 | 2.38× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 333.0 | 2.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 333.0 | 2.38× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 333.0 | 2.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 333.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 3D vector addition | pre-existing rows | 273.7 | 115.0 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 1,750.0 | 2.38× faster |
| 2D vector addition | pre-existing rows | 272.4 | 114.0 | 2.39× faster |
| integer divmod | 3 elements, int64 | 598.6 | 250.4 | 2.39× faster |
| copy | 3 elements | 280.2 | 117.1 | 2.39× faster |
| integer operator.negative | 1,024 elements, int64 | 442.0 | 184.5 | 2.40× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 166.7 | 2.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 312.5 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 833.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.5 | 1,750.0 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 1,125.0 | 2.41× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,609.3 | 668.5 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 2,250.0 | 2.41× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,254.1 | 520.8 | 2.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.0 | 1,729.5 | 2.41× faster |
| isinf | 3 elements | 240.8 | 99.6 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 1,084.0 | 2.42× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,041.6 | 429.2 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,542.0 | 1,458.0 | 2.43× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,377.1 | 566.7 | 2.43× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,591.7 | 5,587.5 | 2.43× faster |
| isfinite | 3 elements | 240.6 | 98.8 | 2.44× faster |
| isnan | 3 elements | 242.1 | 99.2 | 2.44× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,670.9 | 5,600.0 | 2.44× faster |
| count nonzero | 3 elements | 167.3 | 68.5 | 2.44× faster |
| Arguments: std correction | 512 × 3, float64 | 13,635.4 | 5,581.2 | 2.44× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,029.2 | 420.9 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.5 | 834.0 | 2.45× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 162.5 | 2.46× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 162.5 | 2.46× faster |
| maximum | 3 elements | 257.1 | 104.4 | 2.46× faster |
| minimum | 3 elements | 257.4 | 104.5 | 2.46× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.8 | 241.7 | 2.47× faster |
| Arguments: interp period | 512 elements | 9,337.6 | 3,785.5 | 2.47× faster |
| transpose | 16 × 64 | 238.3 | 96.5 | 2.47× faster |
| distance | 1,024 elements | 1,307.1 | 529.3 | 2.47× faster |
| arccos | 3 elements | 233.1 | 94.2 | 2.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,479.5 | 1,000.0 | 2.48× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,687.5 | 1,083.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,000.0 | 3,625.0 | 2.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,208.0 | 2.48× faster |
| transpose | 1 × 3 | 238.5 | 96.0 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,520.5 | 1,417.0 | 2.48× faster |
| Output reuse: maximum | 8 × 3, float64 | 404.2 | 162.5 | 2.49× faster |
| unravel index | 3 elements | 468.5 | 187.9 | 2.49× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 334.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,041.0 | 3,625.0 | 2.49× faster |
| tan | 3 elements | 233.7 | 93.6 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.5 | 417.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 333.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,709.0 | 3,479.5 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.5 | 333.0 | 2.50× faster |
| cos | 3 elements | 233.7 | 93.2 | 2.51× faster |
| column stack | 1,024 elements | 1,876.7 | 747.7 | 2.51× faster |
| integer pow | 3 elements, int64 | 254.2 | 101.2 | 2.51× faster |
| hypot | 3 elements | 253.6 | 100.8 | 2.52× faster |
| ceil | 3 elements | 230.2 | 91.4 | 2.52× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,625.0 | 1,042.0 | 2.52× faster |
| floor | 3 elements | 230.8 | 91.6 | 2.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,417.0 | 959.0 | 2.52× faster |
| integer power | 3 elements, int64 | 255.4 | 101.3 | 2.52× faster |
| unique: return counts | 512 elements | 7,504.2 | 2,972.9 | 2.52× faster |
| sin | 3 elements | 233.2 | 92.3 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,687.5 | 3,437.5 | 2.53× faster |
| logical and | 3 elements | 257.0 | 101.5 | 2.53× faster |
| Output reuse: fmax | 8 × 3, float64 | 406.3 | 160.4 | 2.53× faster |
| sign | 3 elements | 234.2 | 92.4 | 2.53× faster |
| Output reuse: round | 8 × 3, float64 | 629.2 | 247.9 | 2.54× faster |
| Arguments: reshape copy | 512 × 3, float64 | 941.7 | 370.8 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,167.0 | 2,417.0 | 2.55× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.2 | 158.4 | 2.55× faster |
| invert | 3 elements | 229.1 | 89.7 | 2.55× faster |
| positive | 3 elements | 231.0 | 90.3 | 2.56× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 425.0 | 2.56× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 95.9 | 2.56× faster |
| integer not equal | 3 elements, int64 | 253.8 | 99.0 | 2.56× faster |
| integer greater equal | 3 elements, int64 | 254.9 | 99.2 | 2.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,167.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,750.0 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| integer equal | 3 elements, int64 | 253.9 | 98.7 | 2.57× faster |
| integer negative | 3 elements, int64 | 227.8 | 88.5 | 2.57× faster |
| bitwise invert | 3 elements | 229.3 | 89.0 | 2.58× faster |
| integer floor divide | 3 elements, int64 | 255.5 | 99.1 | 2.58× faster |
| Output reuse: fmin | 8 × 3, float64 | 408.3 | 158.3 | 2.58× faster |
| integer less equal | 3 elements, int64 | 254.6 | 98.7 | 2.58× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,483.4 | 575.0 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 645.5 | 250.0 | 2.58× faster |
| integer less | 3 elements, int64 | 255.0 | 98.7 | 2.58× faster |
| integer greater | 3 elements, int64 | 254.4 | 98.4 | 2.59× faster |
| right shift | 3 elements | 250.6 | 96.8 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| bitwise not | 3 elements | 229.6 | 88.5 | 2.59× faster |
| bitwise and | 3 elements | 251.6 | 96.9 | 2.60× faster |
| integer positive | 3 elements, int64 | 230.9 | 88.7 | 2.60× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,991.6 | 2,685.4 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,562.5 | 1,750.0 | 2.61× faster |
| nonzero | 3 elements | 341.0 | 130.6 | 2.61× faster |
| 2D vector component-wise division | pre-existing rows | 262.2 | 100.4 | 2.61× faster |
| 3D vector component-wise division | pre-existing rows | 263.0 | 100.7 | 2.61× faster |
| bitwise xor | 3 elements | 251.7 | 96.3 | 2.61× faster |
| bitwise or | 3 elements | 251.8 | 96.3 | 2.61× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.9 | 141.7 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,854.5 | 708.0 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.0 | 1,209.0 | 2.62× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.1 | 154.2 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 333.5 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 333.0 | 2.63× faster |
| greater equal | 3 elements | 259.9 | 98.9 | 2.63× faster |
| less | 3 elements | 259.7 | 98.8 | 2.63× faster |
| left shift | 3 elements | 253.2 | 96.3 | 2.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,125.0 | 2.63× faster |
| result type | 3 elements | 134.6 | 51.1 | 2.63× faster |
| result type | 1,024 elements | 134.6 | 51.1 | 2.63× faster |
| isscalar | 1,024 elements | 468.7 | 177.9 | 2.63× faster |
| count nonzero | 1,024 elements | 512.7 | 194.6 | 2.63× faster |
| integer maximum | 3 elements, int64 | 252.8 | 95.9 | 2.64× faster |
| less equal | 3 elements | 259.4 | 98.3 | 2.64× faster |
| logical not | 3 elements | 236.9 | 89.7 | 2.64× faster |
| equal | 3 elements | 260.3 | 98.5 | 2.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 291.5 | 2.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 291.5 | 2.64× faster |
| greater | 3 elements | 260.0 | 98.3 | 2.64× faster |
| integer mod | 3 elements, int64 | 255.2 | 96.4 | 2.65× faster |
| not equal | 3 elements | 260.6 | 98.4 | 2.65× faster |
| isscalar | 3 elements | 472.5 | 178.3 | 2.65× faster |
| integer remainder | 3 elements, int64 | 255.5 | 96.4 | 2.65× faster |
| integer abs | 3 elements, int64 | 232.3 | 87.4 | 2.66× faster |
| Output reuse: mean | 512 × 3, float64 | 5,250.0 | 1,975.0 | 2.66× faster |
| where | 1,024 elements | 1,045.3 | 393.0 | 2.66× faster |
| unravel index | 1,024 elements | 1,881.5 | 707.1 | 2.66× faster |
| integer add | 3 elements, int64 | 251.8 | 94.6 | 2.66× faster |
| integer multiply | 3 elements, int64 | 256.2 | 96.2 | 2.66× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 312.5 | 2.67× faster |
| integer absolute | 3 elements, int64 | 232.2 | 87.1 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 250.0 | 2.67× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,112.5 | 416.7 | 2.67× faster |
| Output reuse: positive | 512 × 3, float64 | 795.9 | 298.0 | 2.67× faster |
| integer minimum | 3 elements, int64 | 253.5 | 94.8 | 2.67× faster |
| searchsorted | 1,024 elements | 8,124.8 | 3,032.7 | 2.68× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 2,270.5 | 2.68× faster |
| variable-count repeat | 8 elements, float64, reversed | 895.5 | 333.0 | 2.69× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,816.7 | 675.0 | 2.69× faster |
| diag | 32 elements | 891.9 | 330.4 | 2.70× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 383.3 | 141.6 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| integer subtract | 3 elements, int64 | 254.7 | 93.9 | 2.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,104.5 | 2,250.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 291.5 | 2.71× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,210.4 | 445.9 | 2.71× faster |
| reshape | 1,024 elements | 411.9 | 151.7 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.5 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| copysign | 1,024 elements | 708.1 | 259.4 | 2.73× faster |
| Array method: sum | 1,024 elements | 571.5 | 208.9 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,167.0 | 792.0 | 2.74× faster |
| integer operator.power | 3 elements, int64 | 267.0 | 97.5 | 2.74× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,041.6 | 4,387.5 | 2.74× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 833.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 333.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 333.0 | 2.75× faster |
| negative | 3 elements | 232.6 | 84.4 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,104.5 | 1,125.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,959.0 | 709.0 | 2.76× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.8 | 341.7 | 2.77× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 812.5 | 2.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,708.3 | 616.6 | 2.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,687.5 | 608.4 | 2.77× faster |
| absolute | 3 elements | 233.4 | 84.1 | 2.78× faster |
| sqrt | 3 elements | 225.4 | 81.2 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,541.5 | 4,875.0 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| abs | 3 elements | 234.6 | 84.4 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 812.5 | 292.0 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| in-place power | 3 elements | 291.0 | 104.5 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 209.0 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.0 | 209.0 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,333.0 | 834.0 | 2.80× faster |
| column stack | 3 elements | 1,079.4 | 385.6 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,917.0 | 1,042.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,917.0 | 1,042.0 | 2.80× faster |
| 3D vector absolute value | pre-existing rows | 233.4 | 83.3 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,667.0 | 4,875.0 | 2.80× faster |
| integer operator.less | 3 elements, int64 | 272.3 | 97.0 | 2.81× faster |
| round.decimals | 3 elements | 1,421.0 | 506.0 | 2.81× faster |
| integer operator.equal | 3 elements, int64 | 269.1 | 95.8 | 2.81× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 709.0 | 2.82× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 141.6 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 234.3 | 82.8 | 2.83× faster |
| in-place power | 1,024 elements | 708.0 | 250.0 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 1,000.0 | 2.83× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 991.7 | 350.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,229.0 | 4,667.0 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 272.4 | 96.0 | 2.84× faster |
| operator.floordiv | 3 elements | 272.2 | 95.9 | 2.84× faster |
| integer operator.greater equal | 3 elements, int64 | 273.1 | 96.2 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 792.0 | 2.84× faster |
| integer power | 1,024 elements, int64 | 1,815.9 | 639.1 | 2.84× faster |
| integer pow | 1,024 elements, int64 | 1,816.2 | 638.7 | 2.84× faster |
| broadcast arrays | 1,024 elements | 741.9 | 260.8 | 2.84× faster |
| integer operator.less equal | 3 elements, int64 | 272.7 | 95.8 | 2.85× faster |
| Arguments: tobytes order | 512 × 3, float64 | 866.7 | 304.1 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| broadcast arrays | 3 elements | 745.0 | 260.8 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,334.0 | 4,667.0 | 2.86× faster |
| vstack | 3 elements | 1,169.8 | 409.4 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 291.5 | 2.86× faster |
| Arguments: searchsorted right | 512 elements | 666.7 | 233.3 | 2.86× faster |
| integer operator.greater | 3 elements, int64 | 273.3 | 95.4 | 2.86× faster |
| integer operator.power | 1,024 elements, int64 | 1,827.7 | 637.9 | 2.87× faster |
| around.decimals | 3 elements | 1,453.5 | 507.1 | 2.87× faster |
| 2D vector unary plus | pre-existing rows | 242.1 | 84.2 | 2.88× faster |
| 3D vector unary plus | pre-existing rows | 243.1 | 84.5 | 2.88× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,042.0 | 2.88× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.4 | 141.7 | 2.88× faster |
| Array method: astype | 1,024 elements | 650.1 | 224.4 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.0 | 2.90× faster |
| integer operator.remainder | 3 elements, int64 | 266.3 | 91.9 | 2.90× faster |
| bool | scalar 3 | 164.0 | 56.5 | 2.90× faster |
| operator.right shift | 3 elements | 267.8 | 92.2 | 2.90× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,256.3 | 775.0 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 959.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 959.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 959.0 | 2.91× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,602.5 | 6,732.7 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.5 | 2.91× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 141.6 | 2.91× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 141.6 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.0 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,000.0 | 2.92× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 239.6 | 82.1 | 2.92× faster |
| stack | 1,024 elements | 1,582.2 | 541.9 | 2.92× faster |
| operator.xor | 3 elements | 272.9 | 93.4 | 2.92× faster |
| integer operator.positive | 3 elements, int64 | 242.9 | 82.9 | 2.93× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,441.6 | 491.6 | 2.93× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 312.5 | 2.93× faster |
| Output reuse: greater | 8 × 3, float64 | 410.4 | 139.6 | 2.94× faster |
| Output reuse: not equal | 8 × 3, float64 | 416.6 | 141.7 | 2.94× faster |
| operator.left shift | 3 elements | 270.0 | 91.8 | 2.94× faster |
| integer operator.bitwise or | 3 elements, int64 | 271.5 | 92.1 | 2.95× faster |
| fliplr | 1,024 elements | 228.7 | 77.5 | 2.95× faster |
| diff | 1,024 elements | 1,331.0 | 450.6 | 2.95× faster |
| bool | scalar 1,024 | 166.9 | 56.5 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 959.0 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 958.5 | 2.96× faster |
| integer operator.bitwise and | 3 elements, int64 | 272.1 | 91.9 | 2.96× faster |
| fliplr | 3 elements | 229.8 | 77.5 | 2.97× faster |
| Array protocol: iter | 1,024 int64 elements | 19,894.2 | 6,706.4 | 2.97× faster |
| integer operator.multiply | 3 elements, int64 | 272.6 | 91.5 | 2.98× faster |
| Arguments: index range | 8 × 3, float64 | 1,266.6 | 425.0 | 2.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,208.0 | 2,083.0 | 2.98× faster |
| Output reuse: equal | 8 × 3, float64 | 410.5 | 137.5 | 2.99× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,312.5 | 4,458.0 | 2.99× faster |
| integer operator.subtract | 3 elements, int64 | 269.7 | 90.1 | 2.99× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 875.0 | 292.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 791.5 | 3.00× faster |
| take | 1,024 elements | 2,904.6 | 967.9 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| Output reuse: stack | 8 × 3, float64 | 1,539.5 | 512.5 | 3.00× faster |
| array | 1,024 elements | 20,062.9 | 6,670.6 | 3.01× faster |
| Array method: max | 3 elements | 374.6 | 124.5 | 3.01× faster |
| random.rand | 3 elements | 347.3 | 115.4 | 3.01× faster |
| integer operator.negative | 3 elements, int64 | 241.7 | 80.3 | 3.01× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,312.5 | 4,417.0 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,020.5 | 4,312.5 | 3.02× faster |
| integer operator.add | 3 elements, int64 | 271.5 | 89.8 | 3.02× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,512.5 | 500.0 | 3.02× faster |
| integer operator.invert | 3 elements, int64 | 242.4 | 80.1 | 3.03× faster |
| linalg.det | 32 × 32 | 4,831.1 | 1,593.0 | 3.03× faster |
| determinant | 32 × 32 | 4,835.2 | 1,593.2 | 3.03× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,581.2 | 850.0 | 3.04× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,000.0 | 3,291.0 | 3.04× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.0 | 1,042.0 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,737.5 | 1,558.3 | 3.04× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 1,000.0 | 3.04× faster |
| integer operator.absolute | 3 elements, int64 | 243.5 | 79.7 | 3.06× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,000.0 | 4,250.0 | 3.06× faster |
| diag | 3 elements | 647.7 | 211.7 | 3.06× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,822.9 | 595.8 | 3.06× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,145.5 | 3.06× faster |
| array equiv | 3 elements | 914.6 | 298.1 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,979.5 | 3,250.0 | 3.07× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,654.2 | 537.5 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 270.5 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 770.5 | 3.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 1,000.0 | 3.08× faster |
| Array method: min | 3 elements | 375.5 | 121.6 | 3.09× faster |
| Arguments: reshape copy | 8 × 3, float64 | 702.1 | 227.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,937.5 | 625.0 | 3.10× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,658.3 | 533.4 | 3.11× faster |
| Array method: prod | 3 elements | 437.7 | 140.4 | 3.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,708.0 | 1,187.5 | 3.12× faster |
| not equal | 1,024 elements | 668.2 | 213.7 | 3.13× faster |
| reshape | 3 elements | 433.5 | 138.3 | 3.13× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 770.9 | 245.8 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 916.5 | 292.0 | 3.14× faster |
| eye | 32 × 32 | 994.6 | 316.7 | 3.14× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 968.8 | 308.3 | 3.14× faster |
| Arguments: unique equal nan | 512 elements | 7,491.7 | 2,383.3 | 3.14× faster |
| variable-count repeat | 8 elements, int64, reversed | 916.5 | 291.5 | 3.14× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.5 | 979.5 | 3.15× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,216.7 | 704.1 | 3.15× faster |
| sort | 3 elements, non-monotonic | 522.1 | 165.8 | 3.15× faster |
| greater equal | 1,024 elements | 666.8 | 211.7 | 3.15× faster |
| less equal | 1,024 elements | 667.5 | 211.7 | 3.15× faster |
| equal | 1,024 elements | 666.5 | 211.3 | 3.15× faster |
| flatnonzero | 3 elements | 585.0 | 185.4 | 3.16× faster |
| less | 1,024 elements | 666.5 | 211.1 | 3.16× faster |
| greater | 1,024 elements | 667.1 | 211.2 | 3.16× faster |
| Arguments: full like shape | 512 × 3, float64 | 975.0 | 308.4 | 3.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 3D vector negation | pre-existing rows | 243.8 | 77.0 | 3.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 959.0 | 3.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 958.5 | 3.17× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.5 | 958.0 | 3.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 677.1 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.0 | 458.0 | 3.18× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 209.0 | 3.19× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 959.0 | 3.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,333.0 | 1,042.0 | 3.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,333.0 | 1,042.0 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 833.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| Arguments: ones like shape | 512 × 3, float64 | 975.0 | 304.2 | 3.21× faster |
| in-place bitwise and | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,167.0 | 3.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 959.0 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 583.0 | 3.22× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,006.3 | 312.5 | 3.22× faster |
| positive | 1,024 elements | 629.6 | 195.3 | 3.22× faster |
| 2D vector negation | pre-existing rows | 244.1 | 75.7 | 3.22× faster |
| hstack | 1,024 elements | 1,157.2 | 358.4 | 3.23× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.4 | 668.7 | 3.23× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,837.5 | 566.7 | 3.24× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 833.0 | 3.25× faster |
| moveaxis | 1 × 3 | 1,553.1 | 477.3 | 3.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 792.0 | 3.26× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 792.0 | 3.26× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 792.0 | 3.26× faster |
| moveaxis | 16 × 64 | 1,556.2 | 476.5 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,041.5 | 625.0 | 3.27× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 453.1 | 138.7 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,770.5 | 541.0 | 3.27× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,166.7 | 1,575.0 | 3.28× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,683.3 | 816.7 | 3.29× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,917.0 | 583.0 | 3.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,291.0 | 1,000.0 | 3.29× faster |
| frombuffer.offset | 3 elements | 327.7 | 99.4 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,167.0 | 958.0 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 14,117.9 | 4,265.4 | 3.31× faster |
| all | 1,024 elements | 1,437.2 | 432.9 | 3.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,959.0 | 1,791.0 | 3.33× faster |
| frombuffer.offset | 1,024 elements | 330.2 | 99.2 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 562.5 | 3.33× faster |
| Output reuse: argmax | 8 × 3, float64 | 625.0 | 187.5 | 3.33× faster |
| array equiv | 1,024 elements | 1,375.8 | 411.7 | 3.34× faster |
| nonzero | 1,024 elements | 2,388.7 | 714.8 | 3.34× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 833.0 | 3.35× faster |
| Output reuse: argmin | 8 × 3, float64 | 629.2 | 187.5 | 3.36× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,177.0 | 2,137.5 | 3.36× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.0 | 583.0 | 3.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,042.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 459.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,502.8 | 1,340.3 | 3.36× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,187.5 | 2,137.5 | 3.36× faster |
| rollaxis | 1 × 3 | 387.5 | 114.6 | 3.38× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,197.9 | 354.1 | 3.38× faster |
| array equal | 3 elements | 785.0 | 231.7 | 3.39× faster |
| rollaxis | 16 × 64 | 389.4 | 114.8 | 3.39× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,512.5 | 445.9 | 3.39× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 792.0 | 3.39× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 792.0 | 3.39× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 792.0 | 3.39× faster |
| Output reuse: clip | 8 × 3, float64 | 1,245.9 | 366.7 | 3.40× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,866.7 | 7,608.3 | 3.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,229.1 | 1,537.5 | 3.40× faster |
| Array protocol: iter | 3 int64 elements | 425.9 | 125.2 | 3.40× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,739.6 | 1,391.7 | 3.41× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,008.4 | 7,610.5 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,125.0 | 1,792.0 | 3.42× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 792.0 | 3.42× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 792.0 | 3.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,709.0 | 792.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,854.5 | 542.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,708.5 | 1,666.0 | 3.43× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,214.6 | 645.8 | 3.43× faster |
| full | 1,024 elements | 641.9 | 186.9 | 3.43× faster |
| int64 | scalar 3 | 189.0 | 55.0 | 3.44× faster |
| intp | scalar 3 | 189.2 | 55.0 | 3.44× faster |
| flatnonzero | 1,024 elements | 2,647.3 | 769.0 | 3.44× faster |
| clip | 1,024 elements | 1,886.9 | 547.6 | 3.45× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,150.0 | 7,579.2 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,584.0 | 459.0 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,042.0 | 1,750.0 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 458.0 | 3.46× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,584.0 | 458.0 | 3.46× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,283.4 | 7,883.3 | 3.46× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,233.3 | 7,579.2 | 3.46× faster |
| trace | 32 × 32 | 690.0 | 199.2 | 3.46× faster |
| intp | scalar 1,024 | 191.3 | 55.2 | 3.47× faster |
| ix  | 1,024 elements | 1,305.0 | 376.1 | 3.47× faster |
| int64 | scalar 1,024 | 192.3 | 55.4 | 3.47× faster |
| logical or | 1,024 elements | 1,054.9 | 303.8 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,083.0 | 1,750.0 | 3.48× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,406.2 | 7,883.3 | 3.48× faster |
| eye | 2 × 2 | 685.6 | 197.1 | 3.48× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,625.0 | 1,042.0 | 3.48× faster |
| Output reuse: not equal | 512 × 3, float64 | 972.9 | 279.1 | 3.49× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.7 | 283.4 | 3.50× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,537.5 | 7,854.2 | 3.51× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 583.0 | 166.0 | 3.51× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 583.0 | 166.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,791.5 | 1,645.5 | 3.52× faster |
| array equal | 1,024 elements | 1,244.4 | 352.3 | 3.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,917.0 | 542.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,625.0 | 3.54× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,139.6 | 320.8 | 3.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,792.0 | 1,625.0 | 3.56× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,039.6 | 7,854.2 | 3.57× faster |
| meshgrid | two 32-element vectors | 6,465.6 | 1,805.2 | 3.58× faster |
| Output reuse: greater | 512 × 3, float64 | 962.5 | 268.7 | 3.58× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,537.5 | 429.2 | 3.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,792.0 | 500.0 | 3.58× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,687.5 | 1,583.0 | 3.59× faster |
| ix  | 3 elements | 1,296.4 | 360.6 | 3.60× faster |
| Array method: any | 3 elements | 750.8 | 208.8 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.5 | 3.60× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 625.0 | 3.60× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 625.0 | 3.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,458.5 | 1,791.5 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,737.5 | 1,312.5 | 3.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 1,417.0 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,125.0 | 1,417.0 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,729.0 | 1,583.5 | 3.62× faster |
| Arguments: index tuple | 512 × 3, float64 | 950.0 | 262.5 | 3.62× faster |
| divmod | 3 elements | 613.4 | 168.9 | 3.63× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,375.0 | 1,479.5 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,437.0 | 1,770.5 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,833.5 | 1,604.5 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 583.5 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,771.0 | 1,584.0 | 3.64× faster |
| full like | 1,024 elements | 752.7 | 205.4 | 3.66× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.5 | 625.0 | 3.67× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 262.5 | 3.67× faster |
| Output reuse: greater equal | 512 × 3, float64 | 962.5 | 262.5 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 500.0 | 3.67× faster |
| diff | 3 elements | 1,130.0 | 307.5 | 3.67× faster |
| Arguments: index tuple | 8 × 3, float64 | 950.0 | 258.4 | 3.68× faster |
| Output reuse: less | 512 × 3, float64 | 966.7 | 262.5 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,375.0 | 1,459.0 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,375.0 | 1,459.0 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,654.1 | 1,804.2 | 3.69× faster |
| trace | 1 × 3 | 686.7 | 186.0 | 3.69× faster |
| Output reuse: equal | 512 × 3, float64 | 970.8 | 262.5 | 3.70× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,683.3 | 454.2 | 3.71× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 416.0 | 3.71× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,822.9 | 491.7 | 3.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 145.5 | 3.73× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 145.5 | 3.73× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 145.5 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,375.0 | 1,708.0 | 3.73× faster |
| identity | 32 × 32 | 1,225.0 | 327.1 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| Arguments: astype dtype | 512 × 3, float64 | 891.7 | 237.5 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,417.0 | 1,708.5 | 3.76× faster |
| take | 3 elements | 596.7 | 158.5 | 3.76× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,087.5 | 1,879.1 | 3.77× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,145.5 | 1,625.0 | 3.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.0 | 1,167.0 | 3.78× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,541.5 | 1,459.0 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| isneginf | 1,024 elements | 1,161.9 | 304.8 | 3.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 458.0 | 3.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.0 | 500.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,917.0 | 500.0 | 3.83× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,083.0 | 1,583.5 | 3.84× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,460.5 | 1,416.6 | 3.85× faster |
| Output reuse: prod | 512 × 3, float64 | 3,833.3 | 991.7 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,125.0 | 1,584.0 | 3.87× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,481.3 | 1,414.6 | 3.87× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,775.0 | 3,295.8 | 3.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,583.0 | 666.0 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,166.0 | 1,584.0 | 3.89× faster |
| stack | 3 elements | 1,243.7 | 318.4 | 3.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,625.0 | 416.0 | 3.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 416.0 | 3.91× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 812.5 | 208.0 | 3.91× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,579.2 | 404.2 | 3.91× faster |
| expand dims | 1,024 elements | 918.5 | 234.8 | 3.91× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,959.0 | 500.0 | 3.92× faster |
| ones | 1,024 elements | 710.1 | 180.7 | 3.93× faster |
| expand dims | 3 elements | 916.3 | 233.1 | 3.93× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,543.8 | 391.7 | 3.94× faster |
| broadcast shapes | 3 elements | 739.6 | 187.3 | 3.95× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 500.0 | 3.96× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,291.7 | 829.2 | 3.97× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,150.0 | 289.6 | 3.97× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,304.1 | 829.2 | 3.98× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 503.4 | 126.1 | 3.99× faster |
| round | 1,024 elements | 769.1 | 192.6 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 667.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 333.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.5 | 4.01× faster |
| around | 1,024 elements | 794.8 | 198.3 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 666.0 | 166.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 666.5 | 166.0 | 4.02× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,687.5 | 1,416.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| broadcast shapes | 1,024 elements | 752.7 | 187.3 | 4.02× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,708.0 | 1,416.5 | 4.03× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 520.2 | 129.0 | 4.03× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,847.9 | 704.2 | 4.04× faster |
| ravel multi index | 3 elements | 603.5 | 149.2 | 4.04× faster |
| cross | 1,024 × 3 | 14,974.6 | 3,699.4 | 4.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 667.0 | 4.06× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 667.0 | 4.06× faster |
| 2D vector addition | indexed row, tuple as left operand | 523.2 | 128.7 | 4.07× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,541.0 | 625.0 | 4.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,541.5 | 625.0 | 4.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,542.0 | 625.0 | 4.07× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 583.0 | 4.07× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 526.3 | 128.7 | 4.09× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 522.0 | 127.5 | 4.09× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,487.5 | 42,006.3 | 4.11× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 526.2 | 127.7 | 4.12× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 526.4 | 127.6 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.0 | 625.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,584.0 | 625.0 | 4.13× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,664.6 | 402.1 | 4.14× faster |
| 2D vector addition | indexed row, tuple as right operand | 528.4 | 127.5 | 4.14× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 795.8 | 191.7 | 4.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.5 | 833.0 | 4.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 833.0 | 4.15× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,645.8 | 395.9 | 4.16× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 544.7 | 130.3 | 4.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 458.0 | 4.19× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,235.5 | 1,487.5 | 4.19× faster |
| Arguments: ones like shape | 8 × 3, float64 | 804.2 | 191.7 | 4.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 834.0 | 4.20× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 546.6 | 130.2 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 833.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,480.2 | 1,065.6 | 4.20× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 509.8 | 120.9 | 4.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,041.0 | 958.0 | 4.22× faster |
| Arguments: full like shape | 8 × 3, float64 | 808.3 | 191.6 | 4.22× faster |
| 3D vector addition | indexed row, tuple as left operand | 550.8 | 130.2 | 4.23× faster |
| Output reuse: take | 512 × 3, float64 | 3,900.0 | 920.9 | 4.23× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,158.3 | 272.9 | 4.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,089.6 | 491.7 | 4.25× faster |
| Arguments: take clip | 512 × 3, float64 | 4,462.5 | 1,050.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 812.5 | 4.26× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.0 | 875.0 | 4.29× faster |
| integer divide | 3 elements, int64 | 537.7 | 125.4 | 4.29× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,670.8 | 389.6 | 4.29× faster |
| identity | 2 × 2 | 906.9 | 211.3 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,250.0 | 291.0 | 4.30× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,458.0 | 1,270.5 | 4.30× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 417.0 | 4.30× faster |
| Array method: sum | 3 elements | 379.5 | 88.3 | 4.30× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 546.0 | 126.7 | 4.31× faster |
| Arguments: searchsorted right | 8 elements | 664.6 | 154.2 | 4.31× faster |
| 3D vector addition | indexed row, tuple as right operand | 547.8 | 127.1 | 4.31× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 475.0 | 4.32× faster |
| integer true divide | 3 elements, int64 | 541.7 | 125.5 | 4.32× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,152.1 | 266.7 | 4.32× faster |
| Array method: mean | 1,024 elements | 1,393.5 | 321.9 | 4.33× faster |
| broadcast to | 1,024 elements | 1,392.9 | 321.5 | 4.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,417.0 | 1,250.0 | 4.33× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 551.1 | 127.1 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 125.0 | 4.34× faster |
| interp.unordered | 3 elements | 507.9 | 117.1 | 4.34× faster |
| broadcast to | 3 elements | 1,396.2 | 321.9 | 4.34× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 533.9 | 123.0 | 4.34× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,158.3 | 954.1 | 4.36× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 137.5 | 4.36× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,400.0 | 320.8 | 4.36× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 333.5 | 4.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 804.1 | 183.3 | 4.39× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 792.0 | 4.39× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 792.0 | 4.39× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 312.5 | 4.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 312.5 | 4.40× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,037.5 | 462.5 | 4.41× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 792.0 | 4.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 792.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,583.0 | 584.0 | 4.42× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,345.9 | 304.2 | 4.42× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,667.0 | 375.0 | 4.45× faster |
| interp | 3 elements | 513.5 | 115.0 | 4.47× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 166.0 | 4.52× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,770.5 | 834.0 | 4.52× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,960.5 | 1,095.9 | 4.53× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| integer operator.true divide | 3 elements, int64 | 545.4 | 120.1 | 4.54× faster |
| meshgrid | two 3-element vectors | 5,847.1 | 1,284.4 | 4.55× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,708.0 | 375.0 | 4.55× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,108.3 | 462.5 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.0 | 292.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.5 | 292.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,521.0 | 333.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,334.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 291.5 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,127.0 | 679.1 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 333.5 | 4.62× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.5 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| ones like | 1,024 elements | 865.6 | 186.0 | 4.65× faster |
| indices | 32 × 32 | 2,074.0 | 445.2 | 4.66× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 750.0 | 4.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 750.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,459.0 | 312.5 | 4.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,793.8 | 1,454.2 | 4.67× faster |
| full | 3 elements | 471.9 | 100.8 | 4.68× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,520.5 | 750.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,541.5 | 541.0 | 4.70× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,959.0 | 416.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 291.0 | 4.73× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,087.5 | 441.7 | 4.73× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,583.0 | 334.0 | 4.74× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,583.0 | 333.5 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.5 | 333.5 | 4.75× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 435.0 | 91.6 | 4.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,375.0 | 500.0 | 4.75× faster |
| where | 3 elements | 518.8 | 109.2 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,584.0 | 333.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 917.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 541.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.0 | 541.0 | 4.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 916.0 | 4.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,441.6 | 1,137.5 | 4.78× faster |
| full like | 3 elements | 588.7 | 122.7 | 4.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 448.0 | 93.3 | 4.80× faster |
| 2D vector subtraction | existing row, tuple as left operand | 446.6 | 92.9 | 4.81× faster |
| zeros like | 1,024 elements | 803.2 | 166.9 | 4.81× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,208.0 | 458.0 | 4.82× faster |
| 2D vector subtraction | existing row, tuple as right operand | 444.1 | 92.1 | 4.82× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,741.7 | 6,783.4 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,416.0 | 500.0 | 4.83× faster |
| matmul | 3 elements | 519.6 | 107.5 | 4.83× faster |
| 2D vector addition | existing row, tuple as left operand | 449.0 | 92.8 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 457.8 | 94.3 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,417.0 | 291.5 | 4.86× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 446.0 | 91.7 | 4.86× faster |
| isposinf | 1,024 elements | 1,483.1 | 304.8 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| std | 1,024 elements | 5,469.6 | 1,124.0 | 4.87× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,150.0 | 441.6 | 4.87× faster |
| 2D vector addition | existing row, tuple as right operand | 447.1 | 91.6 | 4.88× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,095.8 | 6,727.1 | 4.92× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,858.3 | 987.5 | 4.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| sum | 1,024 elements | 1,040.9 | 210.8 | 4.94× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 750.0 | 4.94× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 437.6 | 88.5 | 4.94× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.5 | 750.0 | 4.94× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 395.5 | 4.95× faster |
| zeros like: dtype=int | 512 elements | 829.2 | 166.7 | 4.97× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,764.6 | 354.1 | 4.98× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,202.1 | 441.7 | 4.99× faster |
| zeros like: dtype=float | 512 elements | 831.2 | 166.7 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,917.0 | 584.0 | 4.99× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,917.0 | 584.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,459.0 | 292.0 | 5.00× faster |
| 3D vector subtraction | existing row, tuple as left operand | 471.9 | 94.4 | 5.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.0 | 750.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.5 | 541.5 | 5.00× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,231.2 | 445.8 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,354.5 | 270.5 | 5.01× faster |
| 3D vector subtraction | existing row, tuple as right operand | 468.5 | 93.5 | 5.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 473.1 | 94.4 | 5.01× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| vecdot | 3 elements | 473.3 | 94.4 | 5.01× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 812.5 | 5.03× faster |
| 3D vector addition | existing row, tuple as left operand | 473.9 | 94.3 | 5.03× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,827.0 | 560.4 | 5.04× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.5 | 312.5 | 5.07× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,820.9 | 556.2 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,541.0 | 500.0 | 5.08× faster |
| repeat | 3 elements | 570.8 | 112.3 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 461.9 | 90.7 | 5.09× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,691.7 | 5,829.1 | 5.09× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 792.0 | 5.10× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 792.0 | 5.10× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 792.0 | 5.10× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 470.6 | 91.9 | 5.12× faster |
| 3D vector addition | existing row, tuple as right operand | 471.1 | 91.8 | 5.13× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,918.8 | 4,660.4 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,016.7 | 4,675.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 792.0 | 5.16× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.5 | 792.0 | 5.16× faster |
| rad2deg | 1,024 elements | 1,269.1 | 245.7 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 459.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 459.0 | 5.17× faster |
| degrees | 1,024 elements | 1,269.7 | 245.0 | 5.18× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.5 | 417.0 | 5.20× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,959.0 | 1,916.0 | 5.20× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,979.5 | 1,917.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,521.0 | 292.0 | 5.21× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,521.0 | 292.0 | 5.21× faster |
| integer operator.matmul | 3 elements, int64 | 506.1 | 97.0 | 5.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,792.0 | 917.0 | 5.23× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,241.7 | 5,775.0 | 5.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,062.5 | 583.0 | 5.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 333.0 | 5.26× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,568.7 | 4,662.5 | 5.27× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,564.6 | 4,647.9 | 5.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 291.5 | 5.29× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,291.0 | 1,000.0 | 5.29× faster |
| 2D vector cross product | pre-existing rows | 302.7 | 57.2 | 5.29× faster |
| Output reuse: logical and | 8 × 3, float64 | 952.1 | 179.1 | 5.32× faster |
| Array method: all | 3 elements | 638.8 | 120.0 | 5.32× faster |
| Output reuse: logical xor | 8 × 3, float64 | 954.2 | 179.1 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 250.0 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 500.0 | 5.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,129.1 | 4,697.9 | 5.35× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,125.0 | 584.0 | 5.35× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,518.7 | 283.4 | 5.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,125.0 | 583.0 | 5.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,389.6 | 443.8 | 5.38× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,295.8 | 4,695.8 | 5.39× faster |
| interp.unordered | 1,024 elements | 51,999.6 | 9,634.0 | 5.40× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,529.2 | 283.3 | 5.40× faster |
| linspace: dtype=float64 | 512 samples | 3,041.7 | 562.5 | 5.41× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,354.5 | 250.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,583.5 | 292.0 | 5.42× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,358.4 | 4,668.7 | 5.43× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,470.8 | 4,670.8 | 5.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.5 | 500.0 | 5.46× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,604.2 | 1,025.0 | 5.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 250.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.5 | 583.0 | 5.50× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.6 | 320.8 | 5.51× faster |
| Array method: any | 1,024 elements | 1,146.9 | 207.9 | 5.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,084.0 | 917.0 | 5.54× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 270.5 | 5.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 584.0 | 5.57× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,479.5 | 625.0 | 5.57× faster |
| ravel multi index | 1,024 elements | 3,615.2 | 648.5 | 5.57× faster |
| zeros like: dtype=bool | 512 elements | 766.7 | 137.5 | 5.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 917.0 | 5.59× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 417.0 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,333.5 | 417.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,334.0 | 417.0 | 5.60× faster |
| zeros like: dtype=int | 8 elements | 725.0 | 129.2 | 5.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,041.5 | 541.5 | 5.62× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,687.5 | 833.0 | 5.63× faster |
| Output reuse: amin | 512 × 3, float64 | 6,654.1 | 1,175.0 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| zeros like: dtype=float | 8 elements | 733.3 | 129.2 | 5.68× faster |
| zeros like: dtype=bool | 8 elements | 733.3 | 129.2 | 5.68× faster |
| deg2rad | 1,024 elements | 1,269.9 | 223.2 | 5.69× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,400.0 | 770.8 | 5.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,458.0 | 604.5 | 5.72× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 458.0 | 5.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 458.0 | 5.73× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 500.0 | 5.75× faster |
| radians | 1,024 elements | 1,269.9 | 219.6 | 5.78× faster |
| fabs | 1,024 elements | 1,292.5 | 222.7 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 250.0 | 5.83× faster |
| argmax | 3 elements | 618.5 | 106.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 250.0 | 5.84× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 250.0 | 5.84× faster |
| Output reuse: sum | 8 × 3, float64 | 1,168.7 | 200.0 | 5.84× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,042.0 | 520.5 | 5.84× faster |
| tile | 1,024 elements | 1,882.1 | 321.9 | 5.85× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,437.5 | 416.7 | 5.85× faster |
| argwhere | 1,024 elements | 3,755.2 | 639.0 | 5.88× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,085.4 | 525.0 | 5.88× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,404.2 | 408.4 | 5.89× faster |
| argmin | 3 elements | 618.5 | 105.0 | 5.89× faster |
| Output reuse: logical or | 8 × 3, float64 | 958.3 | 162.5 | 5.90× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,531.2 | 429.1 | 5.90× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 500.0 | 5.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,208.0 | 542.0 | 5.92× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place left shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| operator.matmul | 3 elements | 516.0 | 86.5 | 5.97× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,437.5 | 408.3 | 5.97× faster |
| Array method: mean | 3 elements | 1,197.3 | 200.4 | 5.97× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,000.0 | 333.0 | 6.01× faster |
| inner | 3 elements | 471.7 | 78.5 | 6.01× faster |
| unique: return index | 512 elements | 13,720.8 | 2,266.7 | 6.05× faster |
| Output reuse: isneginf | 8 × 3, float64 | 812.5 | 133.3 | 6.10× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,292.0 | 375.0 | 6.11× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,095.8 | 179.1 | 6.12× faster |
| searchsorted | 3 elements | 587.5 | 95.6 | 6.15× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 285.5 | 6.19× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,333.0 | 375.0 | 6.22× faster |
| Output reuse: prod | 8 × 3, float64 | 1,143.7 | 183.3 | 6.24× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,675.0 | 266.7 | 6.28× faster |
| argsort | 3 elements, non-monotonic | 734.4 | 116.5 | 6.30× faster |
| around | 3 elements | 625.4 | 99.2 | 6.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,583.0 | 250.0 | 6.33× faster |
| hstack | 3 elements | 848.9 | 133.6 | 6.35× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 208.5 | 6.39× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,333.0 | 833.0 | 6.40× faster |
| mean | 1,024 elements | 1,567.3 | 242.7 | 6.46× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,959.0 | 458.0 | 6.46× faster |
| Output reuse: amax | 8 × 3, float64 | 1,241.7 | 191.7 | 6.48× faster |
| linspace: dtype=int64 | 512 samples | 3,810.4 | 587.5 | 6.49× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 416.5 | 6.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,709.0 | 416.0 | 6.51× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 950.0 | 145.8 | 6.52× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 209.0 | 6.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| dot | 3 elements | 364.0 | 55.2 | 6.59× faster |
| 3D vector dot product | pre-existing rows | 365.0 | 55.3 | 6.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 416.0 | 6.61× faster |
| unique: return index | 8 elements | 2,637.5 | 395.9 | 6.66× faster |
| 2D vector dot product | pre-existing rows | 364.1 | 54.6 | 6.67× faster |
| diagflat | 32 elements | 2,507.7 | 374.8 | 6.69× faster |
| ones | 3 elements | 538.3 | 80.2 | 6.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,104.5 | 458.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| Output reuse: all | 512 × 3, float64 | 4,491.7 | 662.5 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.5 | 6.80× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,834.0 | 417.0 | 6.80× faster |
| isclose | 1,024 elements | 9,682.9 | 1,424.0 | 6.80× faster |
| Output reuse: any | 8 × 3, float64 | 1,164.6 | 170.9 | 6.81× faster |
| Output reuse: amin | 8 × 3, float64 | 1,250.0 | 183.3 | 6.82× faster |
| ones like | 3 elements | 697.7 | 101.9 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 292.0 | 6.85× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,166.5 | 458.0 | 6.91× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,020.5 | 292.0 | 6.92× faster |
| Arguments: unique options | 512 elements | 20,295.9 | 2,931.3 | 6.92× faster |
| Output reuse: all | 8 × 3, float64 | 1,185.4 | 170.9 | 6.94× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,895.5 | 417.0 | 6.94× faster |
| round | 3 elements | 590.0 | 84.9 | 6.95× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 208.0 | 7.01× faster |
| squared length | 3 elements | 381.4 | 54.2 | 7.04× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,479.0 | 209.0 | 7.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 416.0 | 7.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,270.5 | 458.0 | 7.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 3D vector squared length | pre-existing rows | 385.7 | 53.7 | 7.18× faster |
| 2D vector squared length | pre-existing rows | 383.6 | 53.4 | 7.18× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.5 | 7.19× faster |
| linspace: dtype=int64 | 8 samples | 3,002.1 | 416.7 | 7.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,658.4 | 1,754.2 | 7.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.5 | 375.0 | 7.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,312.5 | 458.0 | 7.23× faster |
| linspace: dtype=bool | 512 samples | 3,395.8 | 466.7 | 7.28× faster |
| nansum | 1,024 elements, finite/NaN | 4,186.0 | 570.2 | 7.34× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,958.0 | 1,625.0 | 7.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,452.1 | 1,691.7 | 7.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,497.9 | 1,683.4 | 7.42× faster |
| allclose | 1,024 elements | 10,650.8 | 1,425.8 | 7.47× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,958.0 | 395.5 | 7.48× faster |
| outer | 3 elements | 1,076.5 | 143.7 | 7.49× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,512.5 | 200.0 | 7.56× faster |
| linspace: dtype=float64 | 8 samples | 2,589.6 | 341.7 | 7.58× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,167.0 | 417.0 | 7.59× faster |
| cumsum | 3 elements | 842.7 | 110.8 | 7.61× faster |
| Arguments: interp period | 8 elements | 5,366.7 | 697.9 | 7.69× faster |
| Array protocol: contains | 1,024 int64 elements | 1,153.9 | 149.1 | 7.74× faster |
| random.uniform | 3 elements | 1,066.3 | 136.7 | 7.80× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,041.6 | 133.4 | 7.81× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,279.1 | 2,685.4 | 7.92× faster |
| vector norm: ord=1, axis=0 | 8 elements | 960.5 | 120.9 | 7.94× faster |
| outer | 1,024 elements | 8,514.4 | 1,070.8 | 7.95× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,641.7 | 204.1 | 8.04× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,645.8 | 204.2 | 8.06× faster |
| unique: axis=0, return counts | 512 × 2 | 125,875.0 | 15,602.1 | 8.07× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,156.2 | 141.7 | 8.16× faster |
| squared distance | 3 elements | 631.1 | 76.9 | 8.21× faster |
| prod | 3 elements | 844.2 | 102.1 | 8.27× faster |
| diagflat | 3 elements | 2,198.1 | 264.4 | 8.31× faster |
| zeros like | 3 elements | 643.5 | 77.4 | 8.31× faster |
| linspace: retstep=True | 512 samples | 2,841.6 | 339.6 | 8.37× faster |
| 3D vector squared distance | pre-existing rows | 645.3 | 77.1 | 8.37× faster |
| Output reuse: any | 512 × 3, float64 | 4,191.6 | 500.0 | 8.38× faster |
| isneginf | 3 elements | 806.0 | 95.8 | 8.41× faster |
| 2D vector squared distance | pre-existing rows | 631.0 | 74.6 | 8.46× faster |
| indices | 2 × 2 | 1,489.2 | 176.0 | 8.46× faster |
| linspace: endpoint=False | 512 samples | 2,647.9 | 312.5 | 8.47× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,095.8 | 129.2 | 8.48× faster |
| linspace: dtype=bool | 8 samples | 2,768.7 | 325.0 | 8.52× faster |
| ptp | 3 elements | 1,321.9 | 153.7 | 8.60× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,833.5 | 1,375.0 | 8.61× faster |
| any | 3 elements | 1,100.6 | 126.7 | 8.69× faster |
| unique: axis=0, return index | 512 × 2 | 133,458.4 | 15,093.7 | 8.84× faster |
| cumprod | 3 elements | 833.0 | 94.2 | 8.84× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,227.1 | 137.5 | 8.92× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.8 | 108.4 | 8.96× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 140,691.7 | 15,675.0 | 8.98× faster |
| linspace: retstep=True | 8 samples | 2,439.6 | 270.8 | 9.01× faster |
| 3D vector distance | pre-existing rows | 956.1 | 105.7 | 9.05× faster |
| linspace: endpoint=False | 8 samples | 2,229.2 | 245.9 | 9.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.0 | 187.5 | 9.11× faster |
| distance | 3 elements | 953.5 | 103.2 | 9.24× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,200.0 | 129.2 | 9.29× faster |
| interp.periodic | 3 elements | 5,296.7 | 570.0 | 9.29× faster |
| amax | 3 elements | 819.4 | 87.6 | 9.35× faster |
| sum | 3 elements | 845.9 | 90.1 | 9.39× faster |
| amin | 3 elements | 820.7 | 86.7 | 9.47× faster |
| 2D vector distance | pre-existing rows | 951.2 | 100.2 | 9.49× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,141.7 | 225.0 | 9.52× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,160.5 | 225.0 | 9.60× faster |
| linspace | 1,024 elements | 3,012.2 | 311.8 | 9.66× faster |
| roll | 1,024 elements | 3,472.1 | 353.7 | 9.82× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,641.7 | 166.7 | 9.85× faster |
| clip | 3 elements | 1,159.6 | 115.8 | 10.01× faster |
| Output reuse: mean | 8 × 3, float64 | 2,070.9 | 200.0 | 10.35× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,083.0 | 583.0 | 10.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,083.0 | 583.0 | 10.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,104.5 | 584.0 | 10.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,125.0 | 583.0 | 10.51× faster |
| random.randint | 3 elements | 2,149.0 | 202.7 | 10.60× faster |
| isposinf | 3 elements | 1,020.4 | 96.0 | 10.63× faster |
| linalg.norm | 3 elements | 668.5 | 61.7 | 10.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,437.5 | 683.4 | 10.88× faster |
| 3D vector length (norm) | pre-existing rows | 672.5 | 61.7 | 10.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,375.0 | 583.0 | 10.93× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,396.0 | 584.0 | 10.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,416.0 | 583.0 | 11.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,438.0 | 583.0 | 11.04× faster |
| 2D vector length (norm) | pre-existing rows | 672.5 | 60.7 | 11.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,334.0 | 208.5 | 11.19× faster |
| mean | 3 elements | 1,374.4 | 121.9 | 11.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 209.0 | 11.36× faster |
| any | 1,024 elements | 1,498.3 | 126.0 | 11.89× faster |
| nansum | 3 elements, finite/NaN | 2,162.7 | 180.2 | 12.00× faster |
| all | 3 elements | 1,042.2 | 85.7 | 12.16× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,004.2 | 1,231.2 | 12.19× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,487.5 | 120.8 | 12.31× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,791.5 | 458.0 | 12.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,792.0 | 458.0 | 12.65× faster |
| roll | 3 elements | 3,250.2 | 252.9 | 12.85× faster |
| unique: return counts | 8 elements | 4,454.2 | 345.8 | 12.88× faster |
| linalg.det | 3 × 3 | 1,421.8 | 109.8 | 12.95× faster |
| determinant | 3 × 3 | 1,430.7 | 109.9 | 13.02× faster |
| Output reuse: var | 8 × 3, float64 | 5,079.2 | 387.5 | 13.11× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,562.5 | 191.7 | 13.37× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,362.5 | 175.0 | 13.50× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,689.5 | 562.5 | 13.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,709.0 | 417.0 | 13.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,270.5 | 458.0 | 13.69× faster |
| argwhere | 3 elements | 1,258.5 | 91.4 | 13.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,791.5 | 417.0 | 13.89× faster |
| tile | 3 elements | 1,609.2 | 115.4 | 13.94× faster |
| Arguments: unique equal nan | 8 elements | 4,360.5 | 312.5 | 13.95× faster |
| normalize | 3 elements | 1,073.0 | 76.8 | 13.97× faster |
| Output reuse: std | 8 × 3, float64 | 5,418.7 | 387.5 | 13.98× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,847.9 | 129.2 | 14.30× faster |
| linspace | 3 elements | 2,303.7 | 160.5 | 14.35× faster |
| 3D vector normalization | pre-existing rows | 1,110.1 | 76.8 | 14.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,104.5 | 417.0 | 14.64× faster |
| 2D vector normalization | pre-existing rows | 1,103.9 | 75.3 | 14.66× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,146.0 | 417.0 | 14.74× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,187.5 | 417.0 | 14.84× faster |
| Arguments: unique options | 8 elements | 7,491.7 | 504.2 | 14.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,375.0 | 354.5 | 15.16× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,864.6 | 443.8 | 15.47× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,227.1 | 329.2 | 15.88× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,041.5 | 312.5 | 16.13× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,062.5 | 312.5 | 16.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,416.5 | 333.0 | 16.27× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,431.5 | 1,677.3 | 16.35× faster |
| Arguments: var correction | 8 × 3, float64 | 5,141.6 | 312.5 | 16.45× faster |
| nanmin | 3 elements, finite/NaN | 1,513.3 | 90.2 | 16.78× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,604.0 | 333.5 | 16.80× faster |
| nanmax | 3 elements, finite/NaN | 1,516.7 | 90.2 | 16.81× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,666.0 | 333.0 | 17.02× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,667.0 | 333.0 | 17.02× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,106.3 | 300.0 | 17.02× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,527.1 | 320.8 | 17.23× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,750.0 | 333.0 | 17.27× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,391.7 | 295.8 | 18.23× faster |
| Arguments: std correction | 8 × 3, float64 | 5,462.5 | 295.8 | 18.47× faster |
| Array protocol: contains | 3 int64 elements | 958.4 | 50.4 | 19.02× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,762.5 | 702.0 | 19.60× faster |
| unique | 3 elements | 3,604.0 | 180.9 | 19.92× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,062.5 | 600.0 | 26.77× faster |
| std | 3 elements | 4,729.2 | 170.6 | 27.72× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,931.0 | 1,302.1 | 29.13× faster |
| unique: axis=0, return index | 8 × 2 | 13,125.0 | 437.5 | 30.00× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,125.0 | 600.0 | 30.21× faster |
| unique: axis=0, return counts | 8 × 2 | 14,850.0 | 445.8 | 33.31× faster |
| isclose | 3 elements | 7,379.6 | 216.9 | 34.02× faster |
| allclose | 3 elements | 8,267.7 | 123.3 | 67.05× faster |
| 3D vector cross product | pre-existing rows | 9,522.4 | 80.9 | 117.71× faster |
| cross | 3 elements | 9,576.6 | 81.0 | 118.23× faster |
| Array protocol: repr | 3 int64 elements | 10,018.3 | 80.8 | 123.99× faster |
| coplanar | 4 points | 11,786.0 | 49.2 | 239.55× faster |
| coplanar | 1,024 points | 697,847.9 | 1,080.6 | 645.80× faster |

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

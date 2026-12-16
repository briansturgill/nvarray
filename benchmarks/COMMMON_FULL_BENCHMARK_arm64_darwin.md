# nvarray common-path full benchmark (arm64, darwin)

**2026-12-15 17:07 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1951/1997**
Median nvarray vs NumPy: **2.71× faster** · Average nvarray vs NumPy: **4.22× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| fmin.different **NumPy wins** | 1,024 elements | 483.3 | 1,298.3 | 2.69× slower |
| fmin **NumPy wins** | 1,024 elements | 509.4 | 1,321.9 | 2.60× slower |
| fmax **NumPy wins** | 1,024 elements | 508.3 | 1,318.8 | 2.59× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 966.7 | 2,454.2 | 2.54× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 972.9 | 2,445.8 | 2.51× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 816.7 | 1,500.0 | 1.84× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 816.7 | 1,495.8 | 1.83× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,442.1 | 14,630.6 | 1.73× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 816.7 | 1,312.5 | 1.61× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 816.7 | 1,312.5 | 1.61× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,778.5 | 5,871.9 | 1.55× slower |
| Array method: max **NumPy wins** | 1,024 elements | 468.9 | 630.8 | 1.35× slower |
| Array method: min **NumPy wins** | 1,024 elements | 469.3 | 630.1 | 1.34× slower |
| true divide **NumPy wins** | 1,024 elements | 482.3 | 645.4 | 1.34× slower |
| divide **NumPy wins** | 1,024 elements | 485.7 | 645.5 | 1.33× slower |
| unique with inverse indices **NumPy wins** | 512 elements, float64, contiguous | 11,792.0 | 15,520.5 | 1.32× slower |
| unique with inverse indices **NumPy wins** | 512 elements, float64, reversed | 11,833.0 | 15,541.5 | 1.31× slower |
| maximum **NumPy wins** | 1,024 elements | 496.2 | 625.2 | 1.26× slower |
| minimum **NumPy wins** | 1,024 elements | 496.6 | 625.0 | 1.26× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,708.0 | 10,708.0 | 1.23× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 795.8 | 975.0 | 1.23× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,708.5 | 10,666.0 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 11,084.0 | 1.21× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,166.0 | 10,875.0 | 1.19× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,121.0 | 5,903.3 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 10,500.0 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 10,937.5 | 1.10× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.5 | 9,667.0 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 9,666.0 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,958.0 | 9,500.0 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,000.0 | 9,500.0 | 1.06× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,108.3 | 8,472.9 | 1.04× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.0 | 2,250.0 | 1.04× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.0 | 2,291.0 | 1.04× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.5 | 2,270.5 | 1.03× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.5 | 2,270.5 | 1.03× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 1,708.5 | 1,729.5 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 59.2 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 58.8 | 59.4 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,676.0 | 7,752.1 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,675.7 | 7,751.5 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 59.0 | 59.4 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.0 | 59.2 | 1.00× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,209.0 | 13,229.0 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 10,012.5 | 9,962.5 | 1.01× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,758.3 | 6,685.4 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.5 | 21,833.0 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,854.0 | 11,708.5 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,375.0 | 13,208.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 12,125.0 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,675.0 | 10,529.1 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 9,979.0 | 1.01× faster |
| arctan2 | 1,024 elements | 6,855.6 | 6,739.5 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,095.8 | 11,870.8 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.3 | 6,529.2 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,312.5 | 21,875.0 | 1.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,708.0 | 9,500.0 | 1.02× faster |
| Array protocol: reversed | 3 int64 elements | 206.5 | 201.6 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,021.0 | 10,750.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 13,125.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 6,070.9 | 1.03× faster |
| arcsinh | 1,024 elements | 7,266.5 | 7,076.9 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,083.5 | 11,750.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 13,208.0 | 1.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.1 | 5,320.8 | 1.03× faster |
| arcsin | 1,024 elements | 4,506.7 | 4,374.2 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,709.0 | 12,333.5 | 1.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.5 | 9,500.0 | 1.03× faster |
| logical not | 1,024 elements | 633.4 | 613.8 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.5 | 10,000.0 | 1.03× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,297.9 | 3,189.5 | 1.03× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,604.5 | 9,250.0 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 9,458.5 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 9,979.5 | 1.04× faster |
| log1p | 1,024 elements | 4,582.7 | 4,399.8 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 219.5 | 210.7 | 1.04× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,450.0 | 3,308.4 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,604.5 | 9,208.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 8,959.0 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 7,812.5 | 1.05× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,845.9 | 5,560.4 | 1.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,625.0 | 1.05× faster |
| arccos | 1,024 elements | 4,175.5 | 3,969.3 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 8,000.0 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 11,125.0 | 10,541.5 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 7,209.0 | 1.06× faster |
| tan | 1,024 elements | 3,563.1 | 3,365.1 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 8,604.5 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,417.0 | 8,833.0 | 1.07× faster |
| sinh | 1,024 elements | 3,499.2 | 3,268.1 | 1.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,197.9 | 4,841.6 | 1.07× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,783.4 | 7,229.2 | 1.08× faster |
| arctan | 1,024 elements | 3,983.3 | 3,699.0 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 3,966.7 | 3,677.1 | 1.08× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 4,397.9 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 4,704.2 | 4,350.0 | 1.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 2,041.0 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,417.0 | 6,833.0 | 1.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.2 | 4,327.1 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,645.5 | 8,833.0 | 1.09× faster |
| log10 | 1,024 elements | 3,574.6 | 3,253.8 | 1.10× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| Output reuse: tan | 512 × 3, float64 | 4,525.0 | 4,112.5 | 1.10× faster |
| divmod | 1,024 elements | 5,276.1 | 4,767.3 | 1.11× faster |
| log2 | 1,024 elements | 3,303.1 | 2,983.5 | 1.11× faster |
| Array method: tolist | 1,024 elements | 12,048.3 | 10,878.7 | 1.11× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 8,459.0 | 1.11× faster |
| log | 1,024 elements | 3,247.3 | 2,927.5 | 1.11× faster |
| Array method: tolist | 3 elements | 112.2 | 101.1 | 1.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,270.5 | 2,042.0 | 1.11× faster |
| floor divide | 1,024 elements | 5,147.2 | 4,612.0 | 1.12× faster |
| Output reuse: cos | 512 × 3, float64 | 3,766.7 | 3,375.0 | 1.12× faster |
| expm1 | 1,024 elements | 3,234.8 | 2,894.6 | 1.12× faster |
| exp | 1,024 elements | 2,752.3 | 2,460.4 | 1.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 9,459.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,423.5 | 46,680.8 | 1.12× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 937.5 | 833.0 | 1.13× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,185.4 | 1,050.0 | 1.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,167.0 | 1,917.0 | 1.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 2,125.0 | 1.14× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,791.5 | 3,333.0 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,612.3 | 58,289.6 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,504.4 | 51,153.1 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,687.5 | 9,333.0 | 1.15× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,520.5 | 6,562.5 | 1.15× faster |
| sin | 1,024 elements | 2,773.4 | 2,409.9 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,247.7 | 1,083.5 | 1.15× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,792.0 | 3,292.0 | 1.15× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,500.0 | 1,300.0 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 541.0 | 1.16× faster |
| sin out | 512 elements | 1,773.0 | 1,533.4 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.0 | 2,083.0 | 1.16× faster |
| hypot | 1,024 elements | 2,277.0 | 1,963.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 2,083.0 | 1.16× faster |
| logical xor | 1,024 elements | 965.8 | 830.7 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,790.8 | 38,480.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 2,125.0 | 1.18× faster |
| cos | 1,024 elements | 2,888.3 | 2,450.8 | 1.18× faster |
| Array method: transpose | 3 elements | 152.1 | 129.0 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,277.0 | 5,316.7 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.3 | 7,337.5 | 1.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,375.0 | 2,845.9 | 1.19× faster |
| Array method: transpose | 1,024 elements | 153.1 | 128.7 | 1.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 11,104.5 | 9,333.0 | 1.19× faster |
| argmax | 1,024 elements | 1,296.7 | 1,085.0 | 1.20× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,479.5 | 1.20× faster |
| argmin | 1,024 elements | 1,299.0 | 1,084.8 | 1.20× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.8 | 3,141.6 | 1.20× faster |
| vecdot | 1,024 elements | 627.3 | 520.6 | 1.20× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 331.3 | 1.21× faster |
| random.seed | seed value | 1,513.5 | 1,247.5 | 1.21× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,762.5 | 7,212.5 | 1.21× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,333.5 | 1,917.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.5 | 1,917.0 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,752.1 | 5,545.8 | 1.22× faster |
| Output reuse: stack | 512 × 3, float64 | 6,137.5 | 5,037.5 | 1.22× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.3 | 620.8 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 667.0 | 542.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,753.5 | 1,419.6 | 1.24× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 171.9 | 138.1 | 1.24× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 625.0 | 500.0 | 1.25× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 329.2 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 2,291.0 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 2,291.0 | 1.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 1,791.0 | 1.26× faster |
| right shift | 1,024 elements | 491.3 | 390.4 | 1.26× faster |
| Array method: ravel | 3 elements | 98.1 | 77.8 | 1.26× faster |
| Array method: ravel | 1,024 elements | 98.1 | 77.8 | 1.26× faster |
| fromiter | 1,024 elements | 11,810.0 | 9,310.4 | 1.27× faster |
| ptp | 1,024 elements | 1,510.0 | 1,186.9 | 1.27× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 91.6 | 1.27× faster |
| Arguments: fromiter count | 512 Python integers | 6,104.2 | 4,779.2 | 1.28× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,370.8 | 1,070.8 | 1.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 2,292.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 2,292.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,625.0 | 3,604.5 | 1.28× faster |
| Output reuse: arcsin | 8 × 3, float64 | 343.7 | 266.7 | 1.29× faster |
| remainder | 1,024 elements | 5,228.8 | 4,056.7 | 1.29× faster |
| logical and | 1,024 elements | 1,054.6 | 816.7 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 320.9 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 135.6 | 104.4 | 1.30× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,333.5 | 1,792.0 | 1.30× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 542.0 | 416.0 | 1.30× faster |
| mod | 1,024 elements | 5,258.4 | 4,033.1 | 1.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,625.0 | 3,542.0 | 1.31× faster |
| operator.right shift | 1,024 elements | 505.6 | 386.1 | 1.31× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.6 | 316.6 | 1.32× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 1,834.0 | 1.32× faster |
| Array method: reshape | 1,024 elements | 143.0 | 108.4 | 1.32× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,792.0 | 1.33× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 191.7 | 1.33× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 329.2 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| concatenate | 3 elements | 399.4 | 299.2 | 1.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,395.5 | 1,792.0 | 1.34× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 258.3 | 1.34× faster |
| Output reuse: sinh | 8 × 3, float64 | 329.2 | 245.8 | 1.34× faster |
| zeros | 1,024 elements | 241.3 | 180.0 | 1.34× faster |
| squeeze | 1 × 3 | 194.2 | 144.6 | 1.34× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,062.5 | 791.0 | 1.34× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.4 | 191.7 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.5 | 1,792.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,562.5 | 3,375.0 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 200.0 | 1.35× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 808.3 | 595.8 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,478.9 | 1,089.1 | 1.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,731.3 | 11,575.0 | 1.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,706.2 | 11,537.4 | 1.36× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 459.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,542.0 | 3,333.5 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,939.6 | 11,629.2 | 1.37× faster |
| Output reuse: expm1 | 8 × 3, float64 | 314.6 | 229.1 | 1.37× faster |
| Output reuse: log10 | 8 × 3, float64 | 320.8 | 233.3 | 1.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,750.0 | 1.38× faster |
| Output reuse: arctan | 8 × 3, float64 | 339.6 | 245.8 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,479.0 | 1,792.0 | 1.38× faster |
| float64 | scalar 1,024 | 86.9 | 62.7 | 1.39× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 2,125.0 | 1.39× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 583.0 | 417.0 | 1.40× faster |
| Output reuse: log | 8 × 3, float64 | 314.6 | 225.0 | 1.40× faster |
| float64 | scalar 3 | 86.9 | 62.1 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 833.0 | 1.40× faster |
| integer maximum | 1,024 elements, int64 | 506.5 | 361.8 | 1.40× faster |
| Output reuse: right shift | 512 × 3, int64 | 648.0 | 462.5 | 1.40× faster |
| Output reuse: log2 | 8 × 3, float64 | 312.5 | 222.9 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 2,125.0 | 1.40× faster |
| Output reuse: exp | 8 × 3, float64 | 304.1 | 216.6 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 2,166.0 | 1.40× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 837.5 | 591.7 | 1.42× faster |
| concatenate | 1,024 elements | 709.2 | 500.0 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 514.0 | 362.1 | 1.42× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 2,125.0 | 1.43× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.5 | 375.0 | 1.44× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.5 | 1,667.0 | 1.45× faster |
| Output reuse: round | 512 × 3, float64 | 804.2 | 552.0 | 1.46× faster |
| nvarray | 1,024 elements | 234.8 | 161.0 | 1.46× faster |
| Output reuse: signbit | 512 × 3, float64 | 370.9 | 254.1 | 1.46× faster |
| bincount | 1,024 elements | 1,551.5 | 1,062.7 | 1.46× faster |
| sqrt out | 512 elements | 429.2 | 291.6 | 1.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,591.0 | 1,079.4 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,021.0 | 2,042.0 | 1.48× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 3,208.0 | 1.48× faster |
| sqrt | 1,024 elements | 596.5 | 402.8 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,074.5 | 1,397.7 | 1.48× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,458.5 | 1.49× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,708.0 | 3,167.0 | 1.49× faster |
| operator.floordiv | 1,024 elements | 1,601.0 | 1,073.5 | 1.49× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.6 | 295.8 | 1.49× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,500.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 1,500.0 | 1.50× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 225.0 | 1.50× faster |
| Output reuse: divmod | 8 × 3, float64 | 837.5 | 558.3 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,727.0 | 2,475.0 | 1.51× faster |
| atleast 1d | 3 elements | 162.9 | 108.1 | 1.51× faster |
| atleast 1d | 1,024 elements | 162.9 | 108.1 | 1.51× faster |
| frombuffer.writable | 1,024 elements | 143.3 | 95.0 | 1.51× faster |
| frombuffer.writable | 3 elements | 143.1 | 94.8 | 1.51× faster |
| Array method: reshape | 3 elements | 143.0 | 94.4 | 1.51× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,209.0 | 1,458.0 | 1.52× faster |
| flip | 3 elements | 268.8 | 177.1 | 1.52× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.1 | 216.7 | 1.52× faster |
| Output reuse: sign | 512 × 3, float64 | 1,033.4 | 679.2 | 1.52× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,792.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,792.0 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,792.0 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,708.0 | 5,666.0 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 542.0 | 1.54× faster |
| amin | 1,024 elements | 917.1 | 595.3 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,666.5 | 5,625.0 | 1.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,000.0 | 5,834.0 | 1.54× faster |
| amax | 1,024 elements | 920.6 | 596.6 | 1.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,458.0 | 1.54× faster |
| integer divmod | 1,024 elements, int64 | 2,229.7 | 1,443.3 | 1.54× faster |
| Output reuse: invert | 512 × 3, int64 | 425.0 | 275.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,541.5 | 2,291.5 | 1.55× faster |
| operator.divmod | 1,024 elements | 2,252.0 | 1,456.9 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,770.5 | 1,792.0 | 1.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,959.0 | 5,791.0 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 175.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,417.0 | 7,375.0 | 1.55× faster |
| flip | 1,024 elements | 272.5 | 176.0 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,292.0 | 2,125.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,458.0 | 7,395.5 | 1.55× faster |
| repeat | 1,024 elements | 1,272.7 | 820.2 | 1.55× faster |
| Output reuse: negative | 512 × 3, float64 | 443.8 | 285.5 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,875.0 | 7,625.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,542.0 | 2,270.5 | 1.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 2,083.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,833.5 | 7,583.5 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.5 | 1,333.0 | 1.56× faster |
| prod | 1,024 elements | 2,161.9 | 1,382.5 | 1.56× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 459.0 | 292.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,083.0 | 1,958.0 | 1.57× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 275.0 | 1.58× faster |
| subtract | 1,024 elements | 454.0 | 287.5 | 1.58× faster |
| iterable | 3 elements | 93.7 | 59.2 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,416.0 | 7,208.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| iterable | 1,024 elements | 94.0 | 59.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 1,333.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 1,958.5 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,813.0 | 7,395.5 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,333.0 | 2,083.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,417.0 | 7,125.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,604.5 | 1,625.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 416.0 | 1.60× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 158.3 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,792.0 | 7,333.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,458.5 | 6,500.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,125.0 | 6,292.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 1,833.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,229.5 | 2,000.0 | 1.61× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 541.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,167.0 | 6,270.5 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,479.5 | 6,458.0 | 1.62× faster |
| var | 1,024 elements | 5,099.0 | 3,137.7 | 1.63× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 270.5 | 166.0 | 1.63× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 191.7 | 1.63× faster |
| in-place mod | 1,024 elements | 2,041.0 | 1,250.0 | 1.63× faster |
| Arguments: fromiter count | 8 Python integers | 456.3 | 279.2 | 1.63× faster |
| Output reuse: tan | 8 × 3, float64 | 320.9 | 195.8 | 1.64× faster |
| empty | 1,024 elements | 145.6 | 88.8 | 1.64× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 266.7 | 1.64× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,020.9 | 6,100.0 | 1.64× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,100.0 | 1,277.0 | 1.64× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 918.7 | 558.3 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 412.5 | 1.65× faster |
| Output reuse: abs | 512 × 3, float64 | 460.4 | 279.2 | 1.65× faster |
| isfinite | 1,024 elements | 383.8 | 232.3 | 1.65× faster |
| Output reuse: power | 8 × 3, float64 | 585.4 | 354.2 | 1.65× faster |
| multiply | 1,024 elements | 454.9 | 275.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,812.5 | 1.66× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 895.5 | 541.0 | 1.66× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 266.7 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.0 | 1,834.0 | 1.66× faster |
| add | 1,024 elements | 459.0 | 275.6 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.5 | 500.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 834.0 | 500.0 | 1.67× faster |
| pow | 3 elements | 271.8 | 162.4 | 1.67× faster |
| power | 3 elements | 272.0 | 162.4 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,791.0 | 1.68× faster |
| square | 3 elements | 237.1 | 141.5 | 1.68× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 1,562.5 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.0 | 1,833.0 | 1.68× faster |
| Array method: flatten | 1,024 elements | 338.2 | 200.7 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,270.5 | 1,937.5 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 1,956.8 | 1,158.2 | 1.69× faster |
| Output reuse: sin | 8 × 3, float64 | 310.4 | 183.3 | 1.69× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,170.8 | 1,281.3 | 1.69× faster |
| var | 3 elements | 4,383.5 | 2,587.1 | 1.69× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 541.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,666.0 | 2,750.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 1,792.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,604.5 | 2,709.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 416.5 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 416.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,979.5 | 1,750.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 416.0 | 1.70× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 645.9 | 379.2 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 416.0 | 1.70× faster |
| nvarray | 3 elements | 127.8 | 74.8 | 1.71× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 854.5 | 500.0 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 292.0 | 1.71× faster |
| empty | 3 elements | 119.5 | 69.7 | 1.71× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,839.0 | 1,072.0 | 1.72× faster |
| square | 1,024 elements | 405.2 | 236.2 | 1.72× faster |
| array | 3 elements | 225.3 | 131.2 | 1.72× faster |
| frombuffer | 3 elements | 160.6 | 93.5 | 1.72× faster |
| ndim | 3 elements | 120.6 | 70.0 | 1.72× faster |
| ndim | 1,024 elements | 120.8 | 70.0 | 1.73× faster |
| diagonal | 32 × 32 | 401.2 | 231.9 | 1.73× faster |
| sin out | 8 elements | 266.7 | 154.1 | 1.73× faster |
| frombuffer | 1,024 elements | 161.0 | 92.9 | 1.73× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 375.0 | 1.73× faster |
| zeros | 3 elements | 127.7 | 73.5 | 1.74× faster |
| Array method: copy | 1,024 elements | 341.5 | 196.2 | 1.74× faster |
| diagonal | 1 × 3 | 401.2 | 230.4 | 1.74× faster |
| integer mod | 1,024 elements, int64 | 1,827.1 | 1,049.0 | 1.74× faster |
| integer remainder | 1,024 elements, int64 | 1,826.4 | 1,047.9 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,458.0 | 5,417.0 | 1.75× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 652.1 | 373.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 166.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 291.0 | 166.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 166.5 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,791.5 | 5,583.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,500.0 | 5,416.5 | 1.75× faster |
| trunc | 1,024 elements | 407.7 | 232.3 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 292.0 | 166.0 | 1.76× faster |
| trunc | 3 elements | 238.3 | 135.4 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,833.0 | 5,583.0 | 1.76× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,851.3 | 15,792.5 | 1.76× faster |
| around.decimals | 1,024 elements | 1,945.4 | 1,101.2 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,166.5 | 1,791.0 | 1.77× faster |
| isnan | 1,024 elements | 392.3 | 221.5 | 1.77× faster |
| isinf | 1,024 elements | 392.7 | 221.5 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,250.0 | 1,833.0 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,250.0 | 1,833.0 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,079.3 | 1,733.9 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,520.5 | 1,417.0 | 1.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,187.5 | 1,791.0 | 1.78× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,881.3 | 1,614.6 | 1.78× faster |
| interp | 1,024 elements | 4,948.1 | 2,771.0 | 1.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,125.0 | 1,750.0 | 1.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,750.0 | 1.79× faster |
| sqrt out | 8 elements | 245.8 | 137.5 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.5 | 1,792.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,625.0 | 2,583.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,625.0 | 2,583.0 | 1.79× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 895.5 | 500.0 | 1.79× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,743.8 | 17,137.5 | 1.79× faster |
| fromiter | 3 elements | 350.2 | 195.2 | 1.79× faster |
| round.decimals | 1,024 elements | 1,982.7 | 1,103.8 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 417.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,879.2 | 1,600.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 416.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 416.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 416.0 | 1.80× faster |
| Output reuse: rint | 8 × 3, float64 | 247.9 | 137.5 | 1.80× faster |
| Output reuse: floor divide | 8 × 3, float64 | 522.9 | 289.6 | 1.81× faster |
| Output reuse: abs | 8 × 3, float64 | 256.2 | 141.7 | 1.81× faster |
| where(condition): 2d | 8 × 2 | 437.5 | 241.7 | 1.81× faster |
| Arguments: empty like shape | 8 × 3, float64 | 279.2 | 154.2 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 1,770.5 | 1.81× faster |
| Arguments: take clip | 8 × 3, float64 | 725.0 | 400.0 | 1.81× faster |
| Output reuse: positive | 8 × 3, float64 | 258.3 | 141.7 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 1,645.5 | 1.82× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 141.6 | 1.82× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 143.8 | 1.83× faster |
| array split | 1,024 elements | 3,572.7 | 1,956.9 | 1.83× faster |
| linalg.norm | 1,024 elements | 828.4 | 452.9 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 1,458.0 | 1.83× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,327.0 | 17,097.9 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,250.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 3,000.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| where(condition): 1d | 8 elements | 260.4 | 141.6 | 1.84× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 337.5 | 183.4 | 1.84× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,283.4 | 695.8 | 1.84× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.1 | 354.2 | 1.85× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 554.2 | 300.0 | 1.85× faster |
| Array method: copy | 3 elements | 169.1 | 91.4 | 1.85× faster |
| arange | 1,024 elements | 425.3 | 229.6 | 1.85× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 775.0 | 416.6 | 1.86× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 187.5 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 133.3 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 354.5 | 1.88× faster |
| mod | 3 elements | 268.1 | 142.6 | 1.88× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 279.2 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 354.5 | 1.88× faster |
| remainder | 3 elements | 268.7 | 142.7 | 1.88× faster |
| nanmax | 1,024 elements, finite/NaN | 1,614.8 | 856.7 | 1.88× faster |
| Array method: flatten | 3 elements | 178.4 | 94.5 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| Output reuse: take | 8 × 3, float64 | 1,022.9 | 541.7 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.0 | 1,500.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 1,500.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.0 | 1,500.0 | 1.89× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,558.3 | 825.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 1,500.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 709.0 | 375.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,625.0 | 1,917.0 | 1.89× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,542.0 | 2,916.0 | 1.90× faster |
| nanmin | 1,024 elements, finite/NaN | 1,626.9 | 856.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,166.5 | 1,666.0 | 1.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 416.0 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 416.0 | 1.90× faster |
| Output reuse: sqrt | 8 × 3, float64 | 254.1 | 133.3 | 1.91× faster |
| squared distance | 1,024 elements | 985.2 | 516.8 | 1.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,520.5 | 7,083.0 | 1.91× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,208.5 | 6,917.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 1,875.0 | 1.91× faster |
| Output reuse: clip | 512 × 3, float64 | 2,254.2 | 1,179.2 | 1.91× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,145.5 | 6,875.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,542.0 | 2,375.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,625.0 | 2,416.0 | 1.91× faster |
| dot | 1,024 elements | 505.8 | 263.9 | 1.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,604.5 | 7,083.5 | 1.92× faster |
| atleast 2d | 1,024 elements | 308.5 | 160.6 | 1.92× faster |
| deg2rad | 3 elements | 229.9 | 119.6 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 1,625.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,625.0 | 1.92× faster |
| split | 1,024 elements | 3,885.8 | 2,015.2 | 1.93× faster |
| integer add | 1,024 elements, int64 | 445.2 | 230.6 | 1.93× faster |
| Output reuse: subtract | 512 × 3, float64 | 595.8 | 308.4 | 1.93× faster |
| Output reuse: add | 512 × 3, float64 | 595.9 | 308.4 | 1.93× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.4 | 133.4 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 133.3 | 1.94× faster |
| left shift | 1,024 elements | 463.3 | 239.0 | 1.94× faster |
| radians | 3 elements | 230.7 | 119.0 | 1.94× faster |
| subtract | 3 elements | 254.6 | 131.0 | 1.94× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 729.5 | 375.0 | 1.95× faster |
| Output reuse: multiply | 512 × 3, float64 | 600.0 | 308.4 | 1.95× faster |
| integer subtract | 1,024 elements, int64 | 447.3 | 229.7 | 1.95× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 395.5 | 1.95× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 316.6 | 162.5 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,625.0 | 1.95× faster |
| atleast 2d | 3 elements | 310.4 | 159.2 | 1.95× faster |
| rint | 1,024 elements | 400.6 | 205.2 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 843.0 | 430.9 | 1.96× faster |
| bitwise and | 1,024 elements | 450.4 | 230.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,271.0 | 1,667.0 | 1.96× faster |
| add | 3 elements | 257.6 | 131.1 | 1.96× faster |
| bitwise xor | 1,024 elements | 451.8 | 229.9 | 1.97× faster |
| Output reuse: invert | 8 × 3, int64 | 254.1 | 129.2 | 1.97× faster |
| bitwise or | 1,024 elements | 452.2 | 229.9 | 1.97× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,697.9 | 17,131.3 | 1.97× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 129.2 | 1.97× faster |
| Output reuse: floor | 8 × 3, float64 | 258.3 | 131.2 | 1.97× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 1,458.0 | 1.97× faster |
| Arguments: empty like shape | 512 × 3, float64 | 308.4 | 156.3 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,166.5 | 1,604.5 | 1.97× faster |
| multiply | 3 elements | 256.8 | 130.1 | 1.97× faster |
| normalize | 1,024 elements | 1,463.7 | 741.2 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,062.5 | 1,042.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.8 | 237.5 | 1.98× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.8 | 237.5 | 1.98× faster |
| bincount | 3 elements | 236.3 | 119.2 | 1.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,145.5 | 1,584.0 | 1.99× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,958.0 | 3,000.0 | 1.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,312.5 | 1,667.0 | 1.99× faster |
| squared length | 1,024 elements | 522.3 | 262.8 | 1.99× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,033.4 | 17,091.6 | 1.99× faster |
| copysign | 3 elements | 260.0 | 130.4 | 1.99× faster |
| empty like | 3 elements | 180.4 | 90.4 | 2.00× faster |
| array split | 3 elements | 3,059.0 | 1,532.7 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| Arguments: bincount weights | 512 elements | 1,631.2 | 816.7 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 416.0 | 208.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 145.5 | 2.00× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 475.0 | 237.5 | 2.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,916.5 | 6,458.0 | 2.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,292.0 | 6,645.5 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,917.0 | 1,958.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,583.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 333.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| Arguments: take wrap | 8 × 3, float64 | 743.7 | 370.9 | 2.01× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,292.0 | 6,625.0 | 2.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,958.5 | 6,458.0 | 2.01× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 568.7 | 283.3 | 2.01× faster |
| interp.periodic | 1,024 elements | 22,138.5 | 11,015.4 | 2.01× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,979.5 | 1,979.5 | 2.01× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 310.4 | 154.2 | 2.01× faster |
| integer less equal | 1,024 elements, int64 | 431.2 | 214.1 | 2.01× faster |
| integer less | 1,024 elements, int64 | 430.1 | 213.4 | 2.02× faster |
| integer equal | 1,024 elements, int64 | 430.6 | 213.3 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 1,000.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,750.0 | 2.02× faster |
| ceil | 1,024 elements | 404.7 | 199.7 | 2.03× faster |
| floor | 1,024 elements | 406.0 | 199.9 | 2.03× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.9 | 133.3 | 2.03× faster |
| operator.left shift | 1,024 elements | 478.3 | 235.2 | 2.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,167.0 | 2.04× faster |
| fmin | 3 elements | 269.0 | 132.1 | 2.04× faster |
| integer greater | 1,024 elements, int64 | 434.4 | 213.3 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,209.0 | 1,084.0 | 2.04× faster |
| integer multiply | 1,024 elements, int64 | 725.0 | 355.4 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| integer greater equal | 1,024 elements, int64 | 435.2 | 213.0 | 2.04× faster |
| fabs | 3 elements | 237.5 | 116.2 | 2.04× faster |
| copy | 1,024 elements | 446.2 | 218.3 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,667.0 | 1,791.0 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.5 | 833.5 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 833.0 | 2.05× faster |
| arcsinh | 3 elements | 252.5 | 123.1 | 2.05× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,231.2 | 1,087.5 | 2.05× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 770.5 | 375.0 | 2.05× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 375.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,458.5 | 2.06× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 469.3 | 228.1 | 2.06× faster |
| arange | 3 elements | 257.2 | 124.9 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,520.5 | 1,709.0 | 2.06× faster |
| integer not equal | 1,024 elements, int64 | 440.9 | 214.0 | 2.06× faster |
| fmax | 3 elements | 268.1 | 130.0 | 2.06× faster |
| signbit | 1,024 elements | 361.9 | 175.2 | 2.07× faster |
| operator.xor | 1,024 elements | 467.7 | 226.3 | 2.07× faster |
| matmul | 1,024 elements | 654.8 | 316.7 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| integer operator.subtract | 1,024 elements, int64 | 465.6 | 224.6 | 2.07× faster |
| Output reuse: concatenate | 8 × 3, float64 | 579.2 | 279.2 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 469.6 | 225.9 | 2.08× faster |
| bitwise not | 1,024 elements | 410.5 | 197.3 | 2.08× faster |
| Arguments: index range | 512 × 3, float64 | 16,823.0 | 8,083.3 | 2.08× faster |
| size | 3 elements | 153.1 | 73.5 | 2.08× faster |
| size | 1,024 elements | 153.1 | 73.5 | 2.08× faster |
| invert | 1,024 elements | 406.6 | 195.0 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 958.0 | 459.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 459.0 | 2.09× faster |
| integer absolute | 1,024 elements, int64 | 411.3 | 196.7 | 2.09× faster |
| bitwise invert | 1,024 elements | 405.8 | 193.8 | 2.09× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,062.5 | 1,459.0 | 2.10× faster |
| degrees | 3 elements | 229.9 | 109.4 | 2.10× faster |
| integer abs | 1,024 elements, int64 | 405.2 | 192.8 | 2.10× faster |
| integer operator.add | 1,024 elements, int64 | 470.2 | 223.6 | 2.10× faster |
| integer positive | 1,024 elements, int64 | 401.5 | 190.8 | 2.10× faster |
| negative | 1,024 elements | 408.9 | 194.3 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 959.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 791.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,020.5 | 958.0 | 2.11× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 375.0 | 2.11× faster |
| rad2deg | 3 elements | 231.1 | 109.4 | 2.11× faster |
| arcsin | 3 elements | 242.3 | 114.6 | 2.11× faster |
| floor divide | 3 elements | 267.2 | 126.2 | 2.12× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 600.0 | 283.3 | 2.12× faster |
| integer operator.multiply | 1,024 elements, int64 | 743.0 | 350.7 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,750.0 | 2.12× faster |
| Array protocol: pickle | 3 int64 elements | 2,879.9 | 1,357.1 | 2.12× faster |
| split | 3 elements | 3,389.8 | 1,596.9 | 2.12× faster |
| integer operator.equal | 1,024 elements, int64 | 446.5 | 210.3 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| logical xor | 3 elements | 257.1 | 120.9 | 2.13× faster |
| integer operator.less | 1,024 elements, int64 | 446.9 | 210.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 709.0 | 333.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 958.0 | 2.13× faster |
| inner | 1,024 elements | 612.3 | 286.5 | 2.14× faster |
| Array method: astype | 3 elements | 212.6 | 99.1 | 2.15× faster |
| Output reuse: sum | 512 × 3, float64 | 4,233.3 | 1,970.9 | 2.15× faster |
| log1p | 3 elements | 242.5 | 112.9 | 2.15× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 358.4 | 166.7 | 2.15× faster |
| integer operator.greater equal | 1,024 elements, int64 | 450.9 | 209.6 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,750.0 | 2,208.0 | 2.15× faster |
| integer operator.greater | 1,024 elements, int64 | 452.0 | 209.8 | 2.15× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.2 | 350.0 | 2.15× faster |
| absolute | 1,024 elements | 421.6 | 195.5 | 2.16× faster |
| abs | 1,024 elements | 414.9 | 192.1 | 2.16× faster |
| 3D vector subtraction | pre-existing rows | 272.6 | 126.1 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,812.5 | 5,459.0 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,458.0 | 5,291.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.9 | 210.7 | 2.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 228.1 | 105.1 | 2.17× faster |
| Output reuse: right shift | 8 × 3, int64 | 470.9 | 216.7 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,521.0 | 5,291.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| where(condition): 2d | 512 × 2 | 4,435.4 | 2,031.3 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,833.5 | 5,417.0 | 2.18× faster |
| integer operator.less equal | 1,024 elements, int64 | 459.1 | 210.1 | 2.19× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.8 | 126.1 | 2.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,833.0 | 2,208.5 | 2.19× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 729.5 | 333.0 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 458.0 | 209.0 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,835.4 | 837.5 | 2.19× faster |
| sign | 1,024 elements | 981.0 | 447.3 | 2.19× faster |
| logical or | 3 elements | 261.6 | 119.2 | 2.19× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 417.0 | 2.20× faster |
| integer operator.absolute | 1,024 elements, int64 | 419.0 | 190.5 | 2.20× faster |
| expm1 | 3 elements | 241.7 | 109.8 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 458.0 | 208.0 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 458.0 | 208.0 | 2.20× faster |
| 3D vector addition | pre-existing rows | 276.2 | 125.4 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.5 | 208.0 | 2.20× faster |
| arctan | 3 elements | 241.2 | 109.4 | 2.20× faster |
| 2D vector subtraction | pre-existing rows | 271.9 | 123.3 | 2.21× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 459.0 | 208.0 | 2.21× faster |
| rint | 3 elements | 232.7 | 105.4 | 2.21× faster |
| squeeze | 1 × 16 × 64 | 202.9 | 91.9 | 2.21× faster |
| integer negative | 1,024 elements, int64 | 427.8 | 193.7 | 2.21× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.9 | 212.5 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 770.5 | 2.22× faster |
| Output reuse: vecdot | 8 × 3, float64 | 591.7 | 266.7 | 2.22× faster |
| sinh | 3 elements | 241.5 | 108.8 | 2.22× faster |
| 2D vector component-wise multiplication | pre-existing rows | 274.2 | 123.4 | 2.22× faster |
| log10 | 3 elements | 239.8 | 107.9 | 2.22× faster |
| log2 | 3 elements | 239.6 | 107.7 | 2.22× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,004.1 | 450.0 | 2.23× faster |
| log | 3 elements | 240.2 | 107.5 | 2.23× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 285.0 | 127.5 | 2.24× faster |
| unique | 1,024 elements | 13,727.1 | 6,139.0 | 2.24× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 354.0 | 2.24× faster |
| 2D vector addition | pre-existing rows | 275.1 | 122.7 | 2.24× faster |
| integer operator.positive | 1,024 elements, int64 | 415.2 | 184.7 | 2.25× faster |
| Array method: all | 1,024 elements | 1,054.0 | 468.1 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,833.5 | 5,250.0 | 2.25× faster |
| Output reuse: maximum | 8 × 3, float64 | 404.2 | 179.2 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,375.0 | 5,042.0 | 2.26× faster |
| fmin.different | 3 elements | 245.2 | 108.5 | 2.26× faster |
| exp | 3 elements | 237.9 | 104.8 | 2.27× faster |
| empty like | 1,024 elements | 205.8 | 90.6 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,833.5 | 5,208.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,458.0 | 5,042.0 | 2.27× faster |
| divide | 3 elements | 250.1 | 110.0 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,042.0 | 2.28× faster |
| operator.matmul | 1,024 elements | 670.6 | 294.0 | 2.28× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,143.8 | 8,820.9 | 2.28× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 292.0 | 2.28× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 1,167.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 437.5 | 2.29× faster |
| Output reuse: var | 512 × 3, float64 | 12,933.4 | 5,654.1 | 2.29× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,100.0 | 916.7 | 2.29× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,176.7 | 16,225.8 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 958.0 | 417.0 | 2.30× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,104.5 | 916.0 | 2.30× faster |
| Output reuse: minimum | 8 × 3, float64 | 412.5 | 179.2 | 2.30× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 770.5 | 333.0 | 2.31× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 333.0 | 2.31× faster |
| shape | 3 elements | 137.5 | 59.4 | 2.31× faster |
| shape | 1,024 elements | 137.5 | 59.2 | 2.32× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,312.5 | 1,854.5 | 2.33× faster |
| operator.divmod | 3 elements | 613.5 | 263.6 | 2.33× faster |
| integer divide | 1,024 elements, int64 | 1,588.2 | 681.8 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,000.0 | 2.33× faster |
| true divide | 3 elements | 252.0 | 108.0 | 2.33× faster |
| integer true divide | 1,024 elements, int64 | 1,591.1 | 681.2 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 584.0 | 250.0 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,906.2 | 5,520.8 | 2.34× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,479.5 | 1,916.0 | 2.34× faster |
| arctan2 | 3 elements | 264.3 | 112.9 | 2.34× faster |
| Output reuse: divide | 8 × 3, float64 | 391.7 | 166.7 | 2.35× faster |
| Arguments: tobytes order | 8 × 3, float64 | 264.5 | 112.5 | 2.35× faster |
| Arguments: var correction | 512 × 3, float64 | 12,985.5 | 5,522.9 | 2.35× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,354.5 | 1,000.0 | 2.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,064.6 | 5,533.3 | 2.36× faster |
| integer operator.negative | 1,024 elements, int64 | 441.5 | 186.9 | 2.36× faster |
| unique: return counts | 512 elements | 7,516.6 | 3,175.0 | 2.37× faster |
| vstack | 1,024 elements | 1,500.4 | 632.9 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 334.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 791.5 | 333.5 | 2.37× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,593.5 | 671.2 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.5 | 2.37× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| Output reuse: std | 512 × 3, float64 | 13,477.1 | 5,660.4 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 1,750.0 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,458.0 | 2,291.0 | 2.38× faster |
| Output reuse: add | 8 × 3, float64 | 398.0 | 166.7 | 2.39× faster |
| signbit | 3 elements | 232.7 | 97.1 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 833.0 | 2.40× faster |
| copy | 3 elements | 282.3 | 117.5 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.0 | 1,750.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,209.0 | 1,750.0 | 2.41× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,037.5 | 431.3 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 1,125.0 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,709.0 | 1,125.0 | 2.41× faster |
| distance | 1,024 elements | 1,314.4 | 544.5 | 2.41× faster |
| integer operator.invert | 1,024 elements, int64 | 432.3 | 179.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,958.0 | 3,708.0 | 2.42× faster |
| Output reuse: hypot | 8 × 3, float64 | 443.8 | 183.4 | 2.42× faster |
| integer divmod | 3 elements, int64 | 604.5 | 249.7 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 1,083.0 | 2.42× faster |
| in-place right shift | 1,024 elements | 708.0 | 292.0 | 2.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 1,750.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,021.0 | 3,708.0 | 2.43× faster |
| in-place power | 1,024 elements | 708.0 | 291.0 | 2.43× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,035.4 | 425.0 | 2.44× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,445.8 | 5,514.5 | 2.44× faster |
| isinf | 3 elements | 240.2 | 98.5 | 2.44× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,542.0 | 1,042.0 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 333.0 | 2.44× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,533.3 | 5,541.7 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,604.5 | 3,520.5 | 2.44× faster |
| isnan | 3 elements | 239.8 | 98.1 | 2.44× faster |
| integer power | 3 elements, int64 | 254.4 | 103.9 | 2.45× faster |
| Arguments: std correction | 512 × 3, float64 | 13,483.3 | 5,504.2 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.5 | 2.45× faster |
| integer pow | 3 elements, int64 | 255.1 | 104.0 | 2.45× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,279.2 | 520.9 | 2.46× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 162.5 | 2.46× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 162.5 | 2.46× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,418.8 | 575.0 | 2.47× faster |
| isfinite | 3 elements | 244.6 | 99.0 | 2.47× faster |
| Arguments: interp period | 512 elements | 9,362.5 | 3,787.5 | 2.47× faster |
| minimum | 3 elements | 258.9 | 104.5 | 2.48× faster |
| maximum | 3 elements | 259.1 | 104.5 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,687.5 | 3,500.0 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 416.5 | 167.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 416.5 | 167.0 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 334.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 417.0 | 167.0 | 2.50× faster |
| transpose | 1 × 3 | 241.5 | 96.7 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,541.0 | 1,416.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,542.0 | 1,416.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| unravel index | 3 elements | 471.9 | 188.5 | 2.50× faster |
| transpose | 16 × 64 | 240.4 | 96.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,041.0 | 1,208.0 | 2.52× faster |
| arccos | 3 elements | 236.8 | 93.9 | 2.52× faster |
| Output reuse: round | 8 × 3, float64 | 620.9 | 245.8 | 2.53× faster |
| column stack | 1,024 elements | 1,894.6 | 748.5 | 2.53× faster |
| logical and | 3 elements | 261.0 | 103.0 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,167.0 | 2.53× faster |
| hypot | 3 elements | 257.5 | 101.4 | 2.54× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 614.6 | 241.6 | 2.54× faster |
| sin | 3 elements | 235.6 | 92.5 | 2.55× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.2 | 158.4 | 2.55× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.2 | 158.4 | 2.55× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.2 | 158.4 | 2.55× faster |
| cos | 3 elements | 236.1 | 92.4 | 2.56× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,667.0 | 1,042.0 | 2.56× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 95.9 | 2.56× faster |
| count nonzero | 3 elements | 167.9 | 65.4 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| integer floor divide | 3 elements, int64 | 254.2 | 98.9 | 2.57× faster |
| integer positive | 3 elements, int64 | 229.6 | 89.3 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| sign | 3 elements | 237.6 | 92.3 | 2.57× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,860.5 | 2,664.5 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.0 | 2.58× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.3 | 158.4 | 2.58× faster |
| integer mod | 3 elements, int64 | 255.2 | 99.0 | 2.58× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,483.4 | 575.0 | 2.58× faster |
| integer less | 3 elements, int64 | 256.5 | 99.3 | 2.58× faster |
| Arguments: reshape copy | 512 × 3, float64 | 941.7 | 364.5 | 2.58× faster |
| integer negative | 3 elements, int64 | 228.8 | 88.5 | 2.59× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,479.5 | 959.0 | 2.59× faster |
| nonzero | 3 elements | 337.5 | 130.4 | 2.59× faster |
| integer maximum | 3 elements, int64 | 252.3 | 97.4 | 2.59× faster |
| integer remainder | 3 elements, int64 | 255.7 | 98.7 | 2.59× faster |
| tan | 3 elements | 236.6 | 91.3 | 2.59× faster |
| where(condition): 1d | 512 elements | 1,091.6 | 420.9 | 2.59× faster |
| integer equal | 3 elements, int64 | 256.5 | 98.9 | 2.59× faster |
| integer not equal | 3 elements, int64 | 256.7 | 98.9 | 2.60× faster |
| integer add | 3 elements, int64 | 252.6 | 97.3 | 2.60× faster |
| less | 3 elements | 260.7 | 100.4 | 2.60× faster |
| greater equal | 3 elements | 261.6 | 100.7 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,145.5 | 1,209.0 | 2.60× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 368.7 | 141.7 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 208.0 | 2.61× faster |
| integer greater equal | 3 elements, int64 | 258.5 | 99.1 | 2.61× faster |
| ceil | 3 elements | 234.4 | 89.8 | 2.61× faster |
| floor | 3 elements | 234.4 | 89.8 | 2.61× faster |
| integer multiply | 3 elements, int64 | 253.8 | 97.2 | 2.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,312.5 | 2,417.0 | 2.61× faster |
| right shift | 3 elements | 254.5 | 97.4 | 2.61× faster |
| integer less equal | 3 elements, int64 | 257.9 | 98.6 | 2.62× faster |
| integer subtract | 3 elements, int64 | 252.5 | 96.4 | 2.62× faster |
| integer greater | 3 elements, int64 | 257.2 | 98.1 | 2.62× faster |
| less equal | 3 elements | 260.9 | 99.5 | 2.62× faster |
| not equal | 3 elements | 262.1 | 99.9 | 2.62× faster |
| result type | 3 elements | 134.3 | 51.1 | 2.63× faster |
| 3D vector component-wise division | pre-existing rows | 266.6 | 101.4 | 2.63× faster |
| result type | 1,024 elements | 134.4 | 51.1 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,604.5 | 1,750.0 | 2.63× faster |
| left shift | 3 elements | 255.3 | 96.9 | 2.63× faster |
| positive | 3 elements | 234.8 | 89.1 | 2.64× faster |
| bitwise xor | 3 elements | 255.9 | 97.0 | 2.64× faster |
| bitwise and | 3 elements | 256.1 | 97.0 | 2.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 708.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,645.5 | 1,750.0 | 2.65× faster |
| logical not | 3 elements | 234.4 | 88.3 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,084.0 | 2,291.0 | 2.66× faster |
| integer minimum | 3 elements, int64 | 255.7 | 96.2 | 2.66× faster |
| unravel index | 1,024 elements | 1,882.3 | 707.3 | 2.66× faster |
| invert | 3 elements | 232.4 | 87.3 | 2.66× faster |
| bitwise invert | 3 elements | 233.0 | 87.5 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 666.0 | 250.0 | 2.66× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,104.5 | 2,291.0 | 2.66× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.5 | 416.7 | 2.66× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 312.5 | 2.67× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,200.0 | 450.0 | 2.67× faster |
| reshape | 1,024 elements | 404.6 | 151.7 | 2.67× faster |
| isscalar | 1,024 elements | 469.0 | 175.8 | 2.67× faster |
| bitwise not | 3 elements | 232.1 | 87.0 | 2.67× faster |
| Output reuse: mean | 512 × 3, float64 | 5,258.3 | 1,970.9 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 250.0 | 2.67× faster |
| bitwise or | 3 elements | 257.7 | 96.5 | 2.67× faster |
| searchsorted | 1,024 elements | 8,132.9 | 3,034.4 | 2.68× faster |
| isscalar | 3 elements | 469.0 | 174.8 | 2.68× faster |
| copysign | 1,024 elements | 704.8 | 262.5 | 2.68× faster |
| count nonzero | 1,024 elements | 512.3 | 190.6 | 2.69× faster |
| 2D vector component-wise division | pre-existing rows | 266.1 | 98.6 | 2.70× faster |
| equal | 3 elements | 260.7 | 96.5 | 2.70× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 383.3 | 141.6 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,937.5 | 1,084.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| where | 1,024 elements | 1,052.7 | 388.1 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,208.0 | 812.5 | 2.72× faster |
| greater | 3 elements | 261.7 | 96.3 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,541.0 | 4,979.5 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 1,042.0 | 2.72× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,020.5 | 375.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 291.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,500.0 | 4,958.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,062.5 | 4,791.5 | 2.73× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,831.3 | 670.8 | 2.73× faster |
| Array method: sum | 1,024 elements | 571.6 | 208.9 | 2.74× faster |
| integer operator.power | 3 elements, int64 | 268.3 | 97.9 | 2.74× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 834.0 | 2.75× faster |
| integer abs | 3 elements, int64 | 232.5 | 84.6 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 917.0 | 333.5 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 833.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 333.0 | 2.75× faster |
| integer absolute | 3 elements, int64 | 233.4 | 84.7 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,208.0 | 4,792.0 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 709.0 | 2.76× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 958.3 | 345.8 | 2.77× faster |
| 3D vector absolute value | pre-existing rows | 234.5 | 84.5 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 209.0 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.0 | 209.0 | 2.79× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,733.4 | 620.8 | 2.79× faster |
| around.decimals | 3 elements | 1,422.9 | 509.4 | 2.79× faster |
| diag | 32 elements | 917.3 | 327.9 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 979.5 | 2.81× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 208.0 | 2.81× faster |
| Output reuse: positive | 512 × 3, float64 | 795.9 | 283.4 | 2.81× faster |
| Output reuse: copysign | 8 × 3, float64 | 398.0 | 141.7 | 2.81× faster |
| sqrt | 3 elements | 228.2 | 81.2 | 2.81× faster |
| column stack | 3 elements | 1,103.8 | 392.7 | 2.81× faster |
| round.decimals | 3 elements | 1,424.6 | 506.3 | 2.81× faster |
| negative | 3 elements | 235.0 | 83.4 | 2.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 709.0 | 2.82× faster |
| integer operator.less | 3 elements, int64 | 272.5 | 96.6 | 2.82× faster |
| abs | 3 elements | 234.8 | 83.2 | 2.82× faster |
| integer operator.not equal | 3 elements, int64 | 273.0 | 96.7 | 2.82× faster |
| integer operator.equal | 3 elements, int64 | 272.2 | 96.3 | 2.83× faster |
| integer operator.greater equal | 3 elements, int64 | 273.9 | 96.7 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 1,000.0 | 2.83× faster |
| integer pow | 1,024 elements, int64 | 1,816.8 | 640.6 | 2.84× faster |
| absolute | 3 elements | 237.2 | 83.6 | 2.84× faster |
| 2D vector absolute value | pre-existing rows | 235.8 | 83.1 | 2.84× faster |
| integer operator.less equal | 3 elements, int64 | 273.6 | 96.3 | 2.84× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,768.8 | 620.8 | 2.85× faster |
| integer power | 1,024 elements, int64 | 1,818.2 | 638.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 833.0 | 2.85× faster |
| Arguments: tobytes order | 512 × 3, float64 | 879.2 | 308.3 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| integer operator.remainder | 3 elements, int64 | 265.7 | 93.1 | 2.85× faster |
| integer operator.greater | 3 elements, int64 | 274.0 | 96.0 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.5 | 292.0 | 2.85× faster |
| bool | scalar 1,024 | 162.5 | 56.9 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 292.0 | 2.86× faster |
| operator.floordiv | 3 elements | 272.3 | 95.3 | 2.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,979.5 | 1,042.0 | 2.86× faster |
| stack | 1,024 elements | 1,593.1 | 556.9 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.0 | 2.86× faster |
| integer operator.power | 1,024 elements, int64 | 1,832.8 | 640.0 | 2.86× faster |
| vstack | 3 elements | 1,174.2 | 410.0 | 2.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 834.0 | 291.0 | 2.87× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 958.0 | 334.0 | 2.87× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 993.8 | 345.8 | 2.87× faster |
| Output reuse: equal | 8 × 3, float64 | 408.3 | 141.7 | 2.88× faster |
| Output reuse: not equal | 8 × 3, float64 | 408.4 | 141.6 | 2.88× faster |
| diff | 1,024 elements | 1,330.2 | 461.0 | 2.89× faster |
| bool | scalar 3 | 162.5 | 56.3 | 2.89× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,408.3 | 487.5 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.0 | 2.90× faster |
| broadcast arrays | 1,024 elements | 757.7 | 261.2 | 2.90× faster |
| operator.right shift | 3 elements | 270.6 | 93.1 | 2.91× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,254.1 | 775.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 959.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 959.0 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 959.0 | 2.91× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 141.6 | 2.91× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 141.6 | 2.91× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 141.6 | 2.91× faster |
| integer operator.positive | 3 elements, int64 | 241.5 | 82.6 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 270.5 | 2.92× faster |
| broadcast arrays | 3 elements | 766.5 | 261.7 | 2.93× faster |
| operator.left shift | 3 elements | 272.1 | 92.8 | 2.93× faster |
| reshape | 3 elements | 405.0 | 137.9 | 2.94× faster |
| 2D vector unary plus | pre-existing rows | 243.4 | 82.6 | 2.95× faster |
| 3D vector unary plus | pre-existing rows | 244.9 | 83.0 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,916.5 | 4,375.0 | 2.95× faster |
| operator.xor | 3 elements | 274.9 | 93.1 | 2.95× faster |
| Array method: astype | 1,024 elements | 664.8 | 225.1 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,291.5 | 4,500.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,292.0 | 4,500.0 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 959.0 | 2.95× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,958.0 | 1,000.0 | 2.96× faster |
| fliplr | 1,024 elements | 229.0 | 77.3 | 2.96× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,858.8 | 6,692.0 | 2.97× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 243.3 | 81.9 | 2.97× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,354.0 | 792.0 | 2.97× faster |
| fliplr | 3 elements | 229.8 | 77.3 | 2.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,354.5 | 792.0 | 2.97× faster |
| integer operator.bitwise and | 3 elements, int64 | 274.1 | 92.2 | 2.97× faster |
| integer operator.bitwise or | 3 elements, int64 | 274.8 | 92.3 | 2.98× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,229.0 | 1,084.0 | 2.98× faster |
| take | 1,024 elements | 2,896.0 | 970.2 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,937.0 | 4,333.0 | 2.99× faster |
| integer operator.negative | 3 elements, int64 | 239.9 | 80.3 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 625.0 | 209.0 | 2.99× faster |
| integer operator.multiply | 3 elements, int64 | 273.1 | 91.3 | 2.99× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| Output reuse: stack | 8 × 3, float64 | 1,535.4 | 512.5 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,209.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,208.0 | 3.00× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 220.8 | 3.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,250.0 | 2,083.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| determinant | 32 × 32 | 4,783.5 | 1,592.2 | 3.00× faster |
| integer operator.subtract | 3 elements, int64 | 270.9 | 90.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| array | 1,024 elements | 20,044.6 | 6,652.3 | 3.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,333.0 | 770.5 | 3.03× faster |
| Array method: max | 3 elements | 374.4 | 123.6 | 3.03× faster |
| Output reuse: less equal | 8 × 3, float64 | 416.6 | 137.5 | 3.03× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,021.0 | 666.5 | 3.03× faster |
| integer operator.invert | 3 elements, int64 | 242.9 | 80.1 | 3.03× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,062.5 | 3,970.9 | 3.04× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,291.5 | 3.04× faster |
| Array protocol: iter | 1,024 int64 elements | 20,104.4 | 6,616.9 | 3.04× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,570.9 | 845.9 | 3.04× faster |
| Arguments: index range | 8 × 3, float64 | 1,266.7 | 416.7 | 3.04× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.0 | 1,000.0 | 3.04× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 1,000.0 | 3.04× faster |
| linalg.det | 32 × 32 | 4,848.0 | 1,592.6 | 3.04× faster |
| integer operator.add | 3 elements, int64 | 274.4 | 90.1 | 3.05× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,745.8 | 1,554.2 | 3.05× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,000.0 | 3,270.5 | 3.06× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 758.3 | 247.9 | 3.06× faster |
| integer operator.absolute | 3 elements, int64 | 243.4 | 79.5 | 3.06× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 950.0 | 308.3 | 3.08× faster |
| Array method: min | 3 elements | 375.3 | 121.6 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,831.2 | 591.7 | 3.09× faster |
| Array method: prod | 3 elements | 440.4 | 142.1 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 833.0 | 3.10× faster |
| array equiv | 3 elements | 936.2 | 301.9 | 3.10× faster |
| random.rand | 3 elements | 354.2 | 114.2 | 3.10× faster |
| Arguments: reshape copy | 8 × 3, float64 | 697.9 | 225.0 | 3.10× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 833.0 | 3.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,166.5 | 3.11× faster |
| less | 1,024 elements | 664.7 | 213.0 | 3.12× faster |
| equal | 1,024 elements | 666.2 | 213.2 | 3.12× faster |
| not equal | 1,024 elements | 666.3 | 213.2 | 3.13× faster |
| greater equal | 1,024 elements | 667.8 | 213.4 | 3.13× faster |
| less equal | 1,024 elements | 665.4 | 212.6 | 3.13× faster |
| greater | 1,024 elements | 667.2 | 212.5 | 3.14× faster |
| Arguments: ones like shape | 512 × 3, float64 | 975.0 | 310.5 | 3.14× faster |
| variable-count repeat | 8 elements, float64, reversed | 917.0 | 292.0 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 917.0 | 292.0 | 3.14× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,677.1 | 533.4 | 3.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,833.5 | 583.0 | 3.14× faster |
| Arguments: unique equal nan | 512 elements | 7,525.0 | 2,391.7 | 3.15× faster |
| flatnonzero | 3 elements | 582.5 | 185.0 | 3.15× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,666.7 | 529.2 | 3.15× faster |
| diag | 3 elements | 671.5 | 213.1 | 3.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.0 | 1,042.0 | 3.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 791.5 | 250.0 | 3.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,570.9 | 495.8 | 3.17× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,004.2 | 316.7 | 3.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.0 | 459.0 | 3.18× faster |
| sort | 3 elements, non-monotonic | 520.8 | 163.5 | 3.19× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,806.3 | 566.7 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 834.0 | 3.20× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 834.0 | 3.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 312.5 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 792.0 | 3.21× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,200.0 | 685.4 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 583.5 | 3.21× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,167.0 | 3.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 700.0 | 3.21× faster |
| eye | 32 × 32 | 1,017.7 | 316.2 | 3.22× faster |
| positive | 1,024 elements | 635.9 | 196.8 | 3.23× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 792.0 | 3.24× faster |
| frombuffer.offset | 3 elements | 322.1 | 99.4 | 3.24× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,187.5 | 675.0 | 3.24× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 250.0 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,895.5 | 583.0 | 3.25× faster |
| 3D vector negation | pre-existing rows | 247.2 | 76.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.5 | 3.26× faster |
| Output reuse: clip | 8 × 3, float64 | 1,208.4 | 370.9 | 3.26× faster |
| frombuffer.offset | 1,024 elements | 324.0 | 99.4 | 3.26× faster |
| Arguments: full like shape | 512 × 3, float64 | 991.6 | 304.1 | 3.26× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 792.0 | 3.26× faster |
| moveaxis | 1 × 3 | 1,553.1 | 476.0 | 3.26× faster |
| hstack | 1,024 elements | 1,183.9 | 362.7 | 3.26× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,668.8 | 814.6 | 3.28× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 455.1 | 138.9 | 3.28× faster |
| 2D vector negation | pre-existing rows | 247.3 | 75.4 | 3.28× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 958.0 | 292.0 | 3.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.5 | 584.0 | 3.28× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 812.5 | 3.28× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 959.0 | 292.0 | 3.28× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,291.0 | 1,000.0 | 3.29× faster |
| cumprod | 1,024 elements | 4,499.9 | 1,365.3 | 3.30× faster |
| moveaxis | 16 × 64 | 1,562.7 | 474.0 | 3.30× faster |
| array equal | 3 elements | 778.3 | 235.8 | 3.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,175.0 | 1,566.7 | 3.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,791.5 | 541.0 | 3.31× faster |
| nonzero | 1,024 elements | 2,382.5 | 716.5 | 3.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 833.0 | 3.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| Output reuse: argmax | 8 × 3, float64 | 625.0 | 187.5 | 3.33× faster |
| Array protocol: repr | 1,024 int64 elements | 14,236.7 | 4,266.7 | 3.34× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,645.5 | 792.0 | 3.34× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,125.0 | 1,833.0 | 3.34× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,209.0 | 959.0 | 3.35× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,812.5 | 541.5 | 3.35× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,170.8 | 2,135.4 | 3.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,042.0 | 3.36× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 792.0 | 3.37× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 458.0 | 3.37× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| Array protocol: iter | 3 int64 elements | 424.3 | 125.9 | 3.37× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,197.9 | 2,133.3 | 3.37× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,181.3 | 350.0 | 3.38× faster |
| Output reuse: argmin | 8 × 3, float64 | 633.4 | 187.5 | 3.38× faster |
| intp | scalar 1,024 | 188.5 | 55.8 | 3.38× faster |
| rollaxis | 1 × 3 | 389.0 | 115.0 | 3.38× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,737.5 | 1,397.9 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.5 | 541.0 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,791.0 | 1,708.0 | 3.39× faster |
| int64 | scalar 1,024 | 188.3 | 55.4 | 3.40× faster |
| array equiv | 1,024 elements | 1,395.8 | 410.6 | 3.40× faster |
| all | 1,024 elements | 1,478.3 | 434.7 | 3.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,917.0 | 562.5 | 3.41× faster |
| rollaxis | 16 × 64 | 389.2 | 114.0 | 3.41× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 1,529.2 | 3.41× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,027.1 | 7,616.6 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,125.0 | 1,792.0 | 3.42× faster |
| flatnonzero | 1,024 elements | 2,632.7 | 770.2 | 3.42× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,525.0 | 445.8 | 3.42× faster |
| intp | scalar 3 | 188.3 | 55.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,708.5 | 1,666.5 | 3.43× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,106.3 | 7,612.5 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,146.0 | 1,791.0 | 3.43× faster |
| int64 | scalar 3 | 189.0 | 55.0 | 3.44× faster |
| Output reuse: not equal | 512 × 3, float64 | 962.5 | 279.1 | 3.45× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,227.1 | 645.8 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,583.0 | 459.0 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,667.0 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 458.5 | 3.45× faster |
| ix  | 1,024 elements | 1,295.1 | 374.7 | 3.46× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,604.5 | 1,042.0 | 3.46× faster |
| logical or | 1,024 elements | 1,054.9 | 304.9 | 3.46× faster |
| in-place power | 3 elements | 291.0 | 84.0 | 3.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,166.0 | 625.0 | 3.47× faster |
| full | 1,024 elements | 650.8 | 186.7 | 3.49× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,812.5 | 1,667.0 | 3.49× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,489.6 | 7,883.3 | 3.49× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,604.5 | 459.0 | 3.50× faster |
| clip | 1,024 elements | 1,916.2 | 547.8 | 3.50× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,610.4 | 7,883.3 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 583.0 | 166.0 | 3.51× faster |
| eye | 2 × 2 | 690.6 | 196.5 | 3.51× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,129.1 | 320.9 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,167.0 | 1,750.0 | 3.52× faster |
| trace | 32 × 32 | 693.3 | 196.5 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,458.5 | 1,542.0 | 3.54× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,395.5 | 959.0 | 3.54× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,396.0 | 959.0 | 3.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.0 | 541.0 | 3.54× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,833.0 | 3.55× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 458.0 | 3.55× faster |
| meshgrid | two 32-element vectors | 6,404.8 | 1,804.4 | 3.55× faster |
| divmod | 3 elements | 607.3 | 170.9 | 3.55× faster |
| Arguments: index tuple | 512 × 3, float64 | 950.0 | 266.7 | 3.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,791.5 | 1,625.0 | 3.56× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,416.5 | 958.0 | 3.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,229.5 | 625.0 | 3.57× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,085.4 | 7,585.5 | 3.57× faster |
| ix  | 3 elements | 1,291.5 | 361.6 | 3.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.5 | 1,042.0 | 3.58× faster |
| diff | 3 elements | 1,143.3 | 319.0 | 3.58× faster |
| Output reuse: less equal | 512 × 3, float64 | 970.9 | 270.8 | 3.59× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 625.0 | 3.60× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 625.0 | 3.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,854.0 | 1,625.0 | 3.60× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,335.4 | 7,585.4 | 3.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,458.5 | 1,792.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.6 | 275.0 | 3.61× faster |
| array equal | 1,024 elements | 1,251.5 | 346.7 | 3.61× faster |
| Arguments: index tuple | 8 × 3, float64 | 948.0 | 262.5 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,479.0 | 1,792.0 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 1,417.0 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,125.0 | 1,417.0 | 3.62× faster |
| Output reuse: less | 512 × 3, float64 | 964.6 | 266.7 | 3.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,479.5 | 1,791.0 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 541.0 | 3.62× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.6 | 266.7 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,437.5 | 1,500.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,438.0 | 1,500.0 | 3.63× faster |
| Array method: any | 3 elements | 740.2 | 204.0 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,833.5 | 1,604.5 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,458.0 | 1,500.0 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,916.0 | 1,625.0 | 3.64× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,752.0 | 1,304.2 | 3.64× faster |
| Output reuse: equal | 512 × 3, float64 | 958.4 | 262.5 | 3.65× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.5 | 500.0 | 3.67× faster |
| full like | 1,024 elements | 753.3 | 205.2 | 3.67× faster |
| Output reuse: greater | 512 × 3, float64 | 964.6 | 262.5 | 3.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,458.0 | 1,209.0 | 3.69× faster |
| Arguments: astype dtype | 512 × 3, float64 | 891.7 | 241.7 | 3.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,554.2 | 420.9 | 3.69× faster |
| Output reuse: amax | 512 × 3, float64 | 6,666.7 | 1,804.2 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 417.0 | 3.70× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,093.7 | 7,858.3 | 3.70× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 770.5 | 208.0 | 3.70× faster |
| take | 3 elements | 579.8 | 156.5 | 3.70× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,150.0 | 7,858.3 | 3.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,562.0 | 958.5 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 145.5 | 3.73× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 145.5 | 3.73× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,833.3 | 491.7 | 3.73× faster |
| trace | 1 × 3 | 686.7 | 183.5 | 3.74× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 417.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| isneginf | 1,024 elements | 1,151.0 | 304.6 | 3.78× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,066.7 | 1,866.7 | 3.79× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.5 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 791.5 | 208.0 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| identity | 32 × 32 | 1,253.1 | 329.0 | 3.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,208.5 | 1,625.0 | 3.82× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,209.0 | 1,625.0 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 458.0 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 458.0 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.5 | 500.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,917.0 | 500.0 | 3.83× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,727.1 | 450.0 | 3.84× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,768.8 | 3,322.9 | 3.84× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 519.8 | 134.7 | 3.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 583.0 | 3.86× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 522.2 | 135.1 | 3.87× faster |
| 2D vector addition | indexed row, tuple as left operand | 522.2 | 134.8 | 3.87× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 687.5 | 3.88× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 687.5 | 3.88× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,504.1 | 1,416.7 | 3.89× faster |
| around | 1,024 elements | 780.4 | 200.6 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,625.0 | 416.5 | 3.90× faster |
| Output reuse: prod | 512 × 3, float64 | 3,858.3 | 987.5 | 3.91× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 458.0 | 3.91× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,550.0 | 1,416.6 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,208.0 | 1,584.0 | 3.92× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,202.1 | 816.7 | 3.92× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,602.1 | 408.3 | 3.92× faster |
| ones | 1,024 elements | 708.5 | 180.5 | 3.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,770.5 | 959.0 | 3.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,229.5 | 1,584.0 | 3.93× faster |
| stack | 3 elements | 1,241.3 | 315.1 | 3.94× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,579.2 | 400.0 | 3.95× faster |
| expand dims | 3 elements | 918.1 | 232.3 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,791.5 | 958.5 | 3.96× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,247.9 | 820.8 | 3.96× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,771.0 | 1,458.0 | 3.96× faster |
| expand dims | 1,024 elements | 918.3 | 231.7 | 3.96× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 667.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 333.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.5 | 4.01× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,854.5 | 1,459.0 | 4.01× faster |
| Arguments: searchsorted right | 8 elements | 652.1 | 162.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 510.8 | 127.1 | 4.02× faster |
| ravel multi index | 3 elements | 604.2 | 150.2 | 4.02× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.3 | 128.5 | 4.04× faster |
| 2D vector addition | indexed row, tuple as right operand | 522.0 | 128.6 | 4.06× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,829.2 | 695.8 | 4.07× faster |
| cross | 1,024 × 3 | 14,964.2 | 3,676.7 | 4.07× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,120.8 | 275.0 | 4.08× faster |
| broadcast shapes | 3 elements | 768.1 | 187.9 | 4.09× faster |
| broadcast shapes | 1,024 elements | 771.7 | 188.1 | 4.10× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,016.6 | 41,891.7 | 4.11× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 522.9 | 127.3 | 4.11× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 542.2 | 131.8 | 4.11× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 789.5 | 191.7 | 4.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 834.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,666.0 | 645.5 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,583.0 | 625.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.0 | 625.0 | 4.13× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 687.5 | 166.0 | 4.14× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 544.4 | 131.4 | 4.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 833.5 | 4.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 833.0 | 4.15× faster |
| 3D vector addition | indexed row, tuple as left operand | 546.4 | 131.6 | 4.15× faster |
| round | 1,024 elements | 808.2 | 194.6 | 4.15× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 528.1 | 126.6 | 4.17× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,704.2 | 408.4 | 4.17× faster |
| Arguments: take clip | 512 × 3, float64 | 4,462.5 | 1,066.7 | 4.18× faster |
| cumsum | 1,024 elements | 4,462.1 | 1,066.5 | 4.18× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,647.9 | 393.7 | 4.19× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,695.8 | 404.2 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 625.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 510.4 | 120.9 | 4.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,458.5 | 1,291.5 | 4.23× faster |
| broadcast to | 3 elements | 1,385.6 | 327.5 | 4.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,133.3 | 504.2 | 4.23× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 542.9 | 128.2 | 4.23× faster |
| 3D vector addition | indexed row, tuple as right operand | 544.6 | 128.5 | 4.24× faster |
| Output reuse: take | 512 × 3, float64 | 3,895.8 | 918.7 | 4.24× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,479.5 | 1,292.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,416.5 | 333.0 | 4.25× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,314.6 | 1,483.3 | 4.26× faster |
| integer true divide | 3 elements, int64 | 539.3 | 126.6 | 4.26× faster |
| interp.unordered | 3 elements | 508.1 | 119.2 | 4.26× faster |
| Arguments: ones like shape | 8 × 3, float64 | 808.3 | 189.6 | 4.26× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,095.8 | 491.6 | 4.26× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 708.0 | 166.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,667.0 | 625.0 | 4.27× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.5 | 312.5 | 4.27× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 783.3 | 183.4 | 4.27× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,160.4 | 270.9 | 4.28× faster |
| broadcast to | 1,024 elements | 1,395.6 | 325.2 | 4.29× faster |
| integer divide | 3 elements, int64 | 548.1 | 127.6 | 4.30× faster |
| Array method: sum | 3 elements | 379.5 | 88.3 | 4.30× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,147.9 | 266.7 | 4.30× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,041.0 | 937.5 | 4.31× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 554.3 | 128.3 | 4.32× faster |
| Array method: mean | 1,024 elements | 1,384.0 | 320.2 | 4.32× faster |
| in-place left shift | 3 elements | 541.0 | 125.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 125.0 | 4.34× faster |
| in-place right shift | 3 elements | 542.0 | 125.0 | 4.34× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 792.0 | 4.34× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 533.7 | 122.6 | 4.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 792.0 | 4.37× faster |
| interp | 3 elements | 509.6 | 116.5 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 602.1 | 137.5 | 4.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.5 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 729.5 | 166.0 | 4.39× faster |
| identity | 2 × 2 | 926.5 | 210.6 | 4.40× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,200.0 | 950.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,291.0 | 292.0 | 4.42× faster |
| Arguments: full like shape | 8 × 3, float64 | 829.2 | 187.5 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,584.0 | 583.5 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 291.5 | 4.43× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,073.0 | 466.7 | 4.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,667.0 | 375.0 | 4.45× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,312.5 | 292.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 166.0 | 4.52× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,104.2 | 683.3 | 4.54× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,458.5 | 541.0 | 4.54× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,791.5 | 833.0 | 4.55× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,425.0 | 312.5 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.5 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,334.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,334.0 | 292.0 | 4.57× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,970.8 | 1,087.5 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,333.5 | 291.5 | 4.57× faster |
| meshgrid | two 3-element vectors | 5,894.8 | 1,287.9 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| integer operator.true divide | 3 elements, int64 | 546.3 | 118.9 | 4.59× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 450.1 | 97.9 | 4.60× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 750.0 | 4.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 750.0 | 4.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 750.0 | 4.61× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,141.6 | 460.4 | 4.65× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 375.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 312.5 | 4.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,791.7 | 1,454.2 | 4.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,562.5 | 333.0 | 4.69× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 416.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 291.5 | 4.72× faster |
| full | 3 elements | 480.8 | 101.9 | 4.72× faster |
| indices | 32 × 32 | 2,087.3 | 442.3 | 4.72× faster |
| 2D vector subtraction | existing row, tuple as right operand | 448.0 | 94.9 | 4.72× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 436.9 | 92.5 | 4.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,334.0 | 917.0 | 4.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,333.0 | 916.5 | 4.73× faster |
| ones like | 1,024 elements | 880.2 | 186.0 | 4.73× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,400.0 | 295.8 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.0 | 167.0 | 4.74× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,958.5 | 834.0 | 4.75× faster |
| matmul | 3 elements | 511.7 | 107.7 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.5 | 333.0 | 4.76× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,584.0 | 333.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,584.0 | 542.0 | 4.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,187.5 | 458.0 | 4.78× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 270.5 | 4.78× faster |
| 2D vector addition | existing row, tuple as right operand | 449.9 | 94.0 | 4.79× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,895.5 | 604.5 | 4.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,137.5 | 445.8 | 4.79× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,687.5 | 6,795.9 | 4.81× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,452.1 | 1,133.3 | 4.81× faster |
| std | 1,024 elements | 5,412.9 | 1,124.2 | 4.81× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,866.7 | 1,008.3 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 541.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| full like | 3 elements | 592.3 | 121.9 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| zeros like: dtype=float | 512 elements | 810.4 | 166.7 | 4.86× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 708.0 | 145.5 | 4.87× faster |
| isposinf | 1,024 elements | 1,485.0 | 304.6 | 4.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,438.0 | 500.0 | 4.88× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,064.6 | 6,777.1 | 4.88× faster |
| 2D vector subtraction | existing row, tuple as left operand | 450.0 | 92.2 | 4.88× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 439.5 | 90.0 | 4.88× faster |
| zeros like | 1,024 elements | 802.5 | 164.3 | 4.88× faster |
| vecdot | 3 elements | 472.5 | 96.7 | 4.89× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,160.4 | 441.6 | 4.89× faster |
| 2D vector addition | existing row, tuple as left operand | 450.7 | 92.1 | 4.89× faster |
| zeros like: dtype=int | 512 elements | 816.7 | 166.7 | 4.90× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 448.9 | 91.6 | 4.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 475.3 | 96.8 | 4.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,666.0 | 542.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.0 | 542.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,667.0 | 542.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 461.1 | 93.6 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,667.0 | 541.0 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 541.0 | 4.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| where | 3 elements | 533.3 | 107.8 | 4.95× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,937.5 | 2,000.0 | 4.97× faster |
| 3D vector subtraction | existing row, tuple as right operand | 472.2 | 94.9 | 4.98× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,208.3 | 443.8 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,916.0 | 584.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,708.0 | 542.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 625.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,458.0 | 291.5 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.5 | 291.5 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,250.0 | 445.8 | 5.05× faster |
| 3D vector subtraction | existing row, tuple as left operand | 474.3 | 93.9 | 5.05× faster |
| 3D vector addition | existing row, tuple as left operand | 475.3 | 93.9 | 5.06× faster |
| 3D vector addition | existing row, tuple as right operand | 475.4 | 93.9 | 5.06× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.0 | 292.0 | 5.07× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,852.0 | 4,708.3 | 5.07× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 463.6 | 91.4 | 5.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,020.5 | 792.0 | 5.08× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,906.2 | 4,706.3 | 5.08× faster |
| sum | 1,024 elements | 1,071.0 | 210.8 | 5.08× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 472.6 | 92.9 | 5.09× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,735.4 | 5,837.5 | 5.09× faster |
| repeat | 3 elements | 575.0 | 112.5 | 5.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 375.0 | 5.11× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,837.5 | 554.2 | 5.12× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 584.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,764.6 | 341.7 | 5.16× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.5 | 584.0 | 5.21× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,220.9 | 5,793.7 | 5.22× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 334.0 | 5.24× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,606.3 | 4,691.6 | 5.24× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,187.5 | 417.0 | 5.25× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,166.5 | 1,937.5 | 5.25× faster |
| integer operator.matmul | 3 elements, int64 | 496.6 | 94.6 | 5.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,625.0 | 500.0 | 5.25× faster |
| Output reuse: logical and | 8 × 3, float64 | 941.6 | 179.2 | 5.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 459.0 | 5.27× faster |
| 2D vector cross product | pre-existing rows | 301.2 | 57.1 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,416.0 | 458.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| rad2deg | 1,024 elements | 1,274.3 | 241.1 | 5.29× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,291.5 | 1,000.0 | 5.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,208.0 | 417.0 | 5.29× faster |
| Output reuse: logical xor | 8 × 3, float64 | 929.1 | 175.0 | 5.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 541.0 | 5.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,722.9 | 4,650.0 | 5.32× faster |
| linspace: dtype=float64 | 512 samples | 3,012.5 | 566.6 | 5.32× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,104.5 | 583.0 | 5.33× faster |
| degrees | 1,024 elements | 1,275.2 | 239.2 | 5.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 750.0 | 5.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,333.5 | 812.5 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 125.0 | 5.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,104.2 | 4,700.0 | 5.34× faster |
| Array method: all | 3 elements | 639.1 | 119.6 | 5.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,020.5 | 750.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,458.0 | 458.5 | 5.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,425.0 | 452.0 | 5.37× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,862.5 | 533.4 | 5.37× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 291.0 | 5.37× faster |
| zeros like: dtype=int | 8 elements | 716.7 | 133.3 | 5.38× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 542.0 | 5.38× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,604.1 | 1,039.5 | 5.39× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,256.3 | 4,683.4 | 5.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 833.5 | 5.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,437.5 | 4,702.1 | 5.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 500.0 | 5.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.0 | 500.0 | 5.42× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,291.5 | 792.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.5 | 292.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.5 | 292.0 | 5.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 750.0 | 5.44× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,608.3 | 4,679.2 | 5.47× faster |
| zeros like: dtype=float | 8 elements | 708.3 | 129.2 | 5.48× faster |
| zeros like: dtype=bool | 512 elements | 754.2 | 137.5 | 5.49× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 687.5 | 125.0 | 5.50× faster |
| Array method: any | 1,024 elements | 1,123.5 | 203.5 | 5.52× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,375.0 | 792.0 | 5.52× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,000.0 | 541.0 | 5.55× faster |
| zeros like: dtype=bool | 8 elements | 716.6 | 129.2 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,611.5 | 649.0 | 5.56× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,416.5 | 792.0 | 5.58× faster |
| interp.unordered | 1,024 elements | 51,938.7 | 9,304.4 | 5.58× faster |
| deg2rad | 1,024 elements | 1,275.0 | 228.3 | 5.58× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,583.3 | 281.2 | 5.63× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 458.0 | 5.64× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,708.0 | 833.0 | 5.65× faster |
| radians | 1,024 elements | 1,274.6 | 225.2 | 5.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.0 | 250.0 | 5.66× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,402.1 | 777.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| Output reuse: amin | 512 × 3, float64 | 6,662.5 | 1,170.8 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| isclose | 1,024 elements | 9,608.7 | 1,686.9 | 5.70× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 308.4 | 5.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 459.0 | 5.72× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,602.1 | 279.1 | 5.74× faster |
| Output reuse: logical or | 8 × 3, float64 | 937.5 | 162.5 | 5.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,145.5 | 542.0 | 5.80× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,089.6 | 531.2 | 5.82× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| tile | 1,024 elements | 1,887.9 | 323.3 | 5.84× faster |
| fabs | 1,024 elements | 1,286.7 | 220.0 | 5.85× faster |
| argwhere | 1,024 elements | 3,753.1 | 640.5 | 5.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,417.0 | 583.0 | 5.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,187.5 | 542.0 | 5.88× faster |
| argmin | 3 elements | 607.7 | 103.1 | 5.89× faster |
| operator.matmul | 3 elements | 518.7 | 87.9 | 5.90× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,688.0 | 792.0 | 5.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,458.0 | 584.0 | 5.92× faster |
| argmax | 3 elements | 611.9 | 103.1 | 5.94× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| Array method: mean | 3 elements | 1,189.4 | 199.8 | 5.95× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,487.5 | 416.7 | 5.97× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,539.6 | 425.0 | 5.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 916.0 | 6.00× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,477.1 | 412.5 | 6.01× faster |
| unique: return index | 512 elements | 13,604.2 | 2,264.6 | 6.01× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,541.0 | 917.0 | 6.04× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,542.0 | 917.0 | 6.04× faster |
| Output reuse: sum | 8 × 3, float64 | 1,210.5 | 200.0 | 6.05× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,416.7 | 397.9 | 6.07× faster |
| Output reuse: isneginf | 8 × 3, float64 | 810.5 | 133.4 | 6.08× faster |
| inner | 3 elements | 470.4 | 77.3 | 6.09× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.0 | 375.0 | 6.11× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.5 | 250.0 | 6.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,542.0 | 250.0 | 6.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| searchsorted | 3 elements | 588.3 | 95.2 | 6.18× faster |
| hstack | 3 elements | 830.1 | 133.4 | 6.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 459.0 | 6.26× faster |
| around | 3 elements | 626.7 | 98.5 | 6.36× faster |
| linspace: dtype=int64 | 512 samples | 3,793.8 | 595.9 | 6.37× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 458.0 | 6.37× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,188.0 | 500.0 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 417.0 | 6.40× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 275.0 | 6.42× faster |
| Output reuse: prod | 8 × 3, float64 | 1,154.2 | 179.2 | 6.44× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,687.5 | 417.0 | 6.44× faster |
| mean | 1,024 elements | 1,584.0 | 245.2 | 6.46× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,959.0 | 458.0 | 6.46× faster |
| argsort | 3 elements, non-monotonic | 749.0 | 115.8 | 6.47× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,137.5 | 175.0 | 6.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,166.0 | 333.0 | 6.50× faster |
| Output reuse: amax | 8 × 3, float64 | 1,254.1 | 191.7 | 6.54× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 956.3 | 145.8 | 6.56× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,375.0 | 209.0 | 6.58× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,333.0 | 354.5 | 6.58× faster |
| unique: return index | 8 elements | 2,608.3 | 395.9 | 6.59× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 417.0 | 6.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| diagflat | 32 elements | 2,557.5 | 384.8 | 6.65× faster |
| 3D vector dot product | pre-existing rows | 365.8 | 54.9 | 6.66× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,695.8 | 254.2 | 6.67× faster |
| dot | 3 elements | 367.8 | 54.9 | 6.70× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 458.0 | 6.73× faster |
| 2D vector dot product | pre-existing rows | 366.1 | 54.2 | 6.75× faster |
| ones | 3 elements | 541.5 | 79.9 | 6.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 209.0 | 6.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 395.5 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 292.0 | 6.85× faster |
| Output reuse: all | 512 × 3, float64 | 4,512.5 | 658.3 | 6.85× faster |
| Arguments: unique options | 512 elements | 20,287.5 | 2,952.1 | 6.87× faster |
| Output reuse: amin | 8 × 3, float64 | 1,237.5 | 179.2 | 6.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,646.0 | 812.5 | 6.95× faster |
| Output reuse: all | 8 × 3, float64 | 1,187.5 | 170.8 | 6.95× faster |
| ones like | 3 elements | 704.4 | 101.0 | 6.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| Output reuse: any | 8 × 3, float64 | 1,202.0 | 170.9 | 7.03× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 417.0 | 7.04× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,083.0 | 437.5 | 7.05× faster |
| linspace: dtype=int64 | 8 samples | 3,010.4 | 425.0 | 7.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,479.5 | 208.5 | 7.10× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 208.0 | 7.11× faster |
| squared length | 3 elements | 381.5 | 53.6 | 7.12× faster |
| 3D vector squared length | pre-existing rows | 381.8 | 53.6 | 7.12× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,291.0 | 459.0 | 7.17× faster |
| linspace: dtype=bool | 512 samples | 3,406.2 | 475.0 | 7.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,292.0 | 458.0 | 7.19× faster |
| 2D vector squared length | pre-existing rows | 381.2 | 53.0 | 7.19× faster |
| outer | 1,024 elements | 7,788.5 | 1,075.2 | 7.24× faster |
| round | 3 elements | 605.9 | 83.1 | 7.29× faster |
| nansum | 1,024 elements, finite/NaN | 4,181.0 | 572.7 | 7.30× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,885.4 | 1,762.5 | 7.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,145.5 | 292.0 | 7.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 395.5 | 7.38× faster |
| outer | 3 elements | 1,085.4 | 146.9 | 7.39× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,614.6 | 1,700.0 | 7.42× faster |
| linspace: dtype=float64 | 8 samples | 2,602.0 | 350.0 | 7.43× faster |
| allclose | 1,024 elements | 10,610.4 | 1,425.4 | 7.44× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,600.0 | 1,691.7 | 7.45× faster |
| cumsum | 3 elements | 844.6 | 111.9 | 7.55× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,537.5 | 200.0 | 7.69× faster |
| Array protocol: contains | 1,024 int64 elements | 1,152.6 | 149.1 | 7.73× faster |
| vector norm: ord=1, axis=0 | 8 elements | 966.7 | 125.0 | 7.73× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,054.2 | 135.4 | 7.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,250.0 | 417.0 | 7.79× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,058.4 | 2,695.8 | 7.81× faster |
| random.uniform | 3 elements | 1,080.8 | 137.5 | 7.86× faster |
| Arguments: interp period | 8 elements | 5,458.3 | 693.7 | 7.87× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,141.7 | 141.7 | 8.06× faster |
| 3D vector squared distance | pre-existing rows | 623.0 | 76.6 | 8.13× faster |
| linspace: endpoint=False | 512 samples | 2,645.8 | 325.0 | 8.14× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,631.2 | 200.0 | 8.16× faster |
| squared distance | 3 elements | 623.3 | 76.4 | 8.16× faster |
| zeros like | 3 elements | 632.2 | 77.1 | 8.20× faster |
| linspace: retstep=True | 512 samples | 2,847.9 | 345.9 | 8.23× faster |
| unique: axis=0, return counts | 512 × 2 | 127,239.6 | 15,400.0 | 8.26× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,637.5 | 197.9 | 8.27× faster |
| linspace: dtype=bool | 8 samples | 2,764.6 | 333.4 | 8.29× faster |
| prod | 3 elements | 853.1 | 102.5 | 8.32× faster |
| Output reuse: any | 512 × 3, float64 | 4,189.6 | 500.0 | 8.38× faster |
| 2D vector squared distance | pre-existing rows | 620.5 | 73.8 | 8.41× faster |
| isneginf | 3 elements | 802.3 | 95.4 | 8.41× faster |
| indices | 2 × 2 | 1,486.0 | 175.6 | 8.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,770.5 | 208.5 | 8.49× faster |
| diagflat | 3 elements | 2,252.9 | 263.5 | 8.55× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,118.8 | 129.2 | 8.66× faster |
| ptp | 3 elements | 1,336.9 | 153.8 | 8.69× faster |
| linspace: retstep=True | 8 samples | 2,433.3 | 279.2 | 8.72× faster |
| Arguments: index memoryview | 8 × 3, float64 | 972.9 | 110.5 | 8.80× faster |
| cumprod | 3 elements | 827.9 | 93.5 | 8.85× faster |
| unique: axis=0, return index | 512 × 2 | 133,783.4 | 15,079.1 | 8.87× faster |
| any | 3 elements | 1,117.9 | 124.6 | 8.97× faster |
| linspace: endpoint=False | 8 samples | 2,208.3 | 245.8 | 8.98× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,258.4 | 15,623.0 | 9.04× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,250.0 | 137.5 | 9.09× faster |
| amax | 3 elements | 823.1 | 89.0 | 9.25× faster |
| distance | 3 elements | 949.7 | 102.5 | 9.27× faster |
| interp.periodic | 3 elements | 5,255.4 | 566.7 | 9.27× faster |
| 3D vector distance | pre-existing rows | 961.5 | 102.5 | 9.38× faster |
| 2D vector distance | pre-existing rows | 944.4 | 99.6 | 9.48× faster |
| amin | 3 elements | 824.3 | 86.4 | 9.54× faster |
| linspace | 1,024 elements | 2,983.3 | 311.1 | 9.59× faster |
| sum | 3 elements | 866.1 | 90.2 | 9.60× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,200.0 | 225.0 | 9.78× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,170.8 | 220.9 | 9.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,167.0 | 625.0 | 9.87× faster |
| roll | 1,024 elements | 3,486.0 | 350.6 | 9.94× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,291.7 | 129.2 | 10.00× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,733.4 | 166.6 | 10.40× faster |
| Output reuse: mean | 8 × 3, float64 | 2,087.5 | 200.0 | 10.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,104.5 | 583.0 | 10.47× faster |
| clip | 3 elements | 1,189.5 | 113.5 | 10.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,125.5 | 584.0 | 10.49× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,167.0 | 583.5 | 10.57× faster |
| random.randint | 3 elements | 2,141.7 | 202.3 | 10.59× faster |
| isposinf | 3 elements | 1,020.4 | 95.2 | 10.72× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,377.1 | 683.3 | 10.80× faster |
| 3D vector length (norm) | pre-existing rows | 673.8 | 61.7 | 10.92× faster |
| linalg.norm | 3 elements | 674.0 | 61.7 | 10.92× faster |
| mean | 3 elements | 1,375.0 | 125.6 | 10.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,458.5 | 584.0 | 11.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,458.5 | 583.0 | 11.08× faster |
| 2D vector length (norm) | pre-existing rows | 673.8 | 60.7 | 11.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,521.0 | 583.0 | 11.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,542.0 | 584.0 | 11.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,416.0 | 208.0 | 11.62× faster |
| nansum | 3 elements, finite/NaN | 2,137.7 | 183.7 | 11.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,479.5 | 209.0 | 11.86× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,777.1 | 1,231.3 | 12.00× faster |
| any | 1,024 elements | 1,513.5 | 125.0 | 12.11× faster |
| all | 3 elements | 1,047.3 | 85.8 | 12.21× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,512.5 | 120.8 | 12.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,791.0 | 458.0 | 12.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,854.0 | 458.0 | 12.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,854.0 | 458.0 | 12.78× faster |
| linalg.det | 3 × 3 | 1,412.0 | 110.3 | 12.80× faster |
| determinant | 3 × 3 | 1,424.8 | 110.3 | 12.92× faster |
| Output reuse: var | 8 × 3, float64 | 5,091.7 | 391.6 | 13.00× faster |
| unique: return counts | 8 elements | 4,500.0 | 345.8 | 13.01× faster |
| roll | 3 elements | 3,287.7 | 251.5 | 13.07× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,329.1 | 175.0 | 13.31× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,595.8 | 191.7 | 13.54× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,208.0 | 458.0 | 13.55× faster |
| argwhere | 3 elements | 1,265.9 | 92.5 | 13.69× faster |
| Output reuse: std | 8 × 3, float64 | 5,366.7 | 391.7 | 13.70× faster |
| tile | 3 elements | 1,615.2 | 117.1 | 13.79× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,677.1 | 552.1 | 13.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,812.5 | 417.0 | 13.94× faster |
| Arguments: unique equal nan | 8 elements | 4,423.0 | 316.7 | 13.97× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,866.7 | 133.3 | 14.00× faster |
| normalize | 3 elements | 1,084.4 | 76.2 | 14.23× faster |
| linspace | 3 elements | 2,290.9 | 159.9 | 14.33× faster |
| 3D vector normalization | pre-existing rows | 1,101.9 | 76.4 | 14.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,125.0 | 417.0 | 14.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,167.0 | 417.0 | 14.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,209.0 | 417.0 | 14.89× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,958.5 | 333.0 | 14.89× faster |
| 2D vector normalization | pre-existing rows | 1,121.4 | 74.9 | 14.97× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,062.5 | 333.0 | 15.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,729.5 | 375.0 | 15.28× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,925.0 | 441.6 | 15.68× faster |
| Arguments: unique options | 8 elements | 7,839.6 | 491.7 | 15.94× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,314.6 | 325.0 | 16.35× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,458.5 | 333.5 | 16.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,458.0 | 333.0 | 16.39× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,458.5 | 333.0 | 16.39× faster |
| Arguments: var correction | 8 × 3, float64 | 5,135.5 | 312.5 | 16.43× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,625.0 | 333.0 | 16.89× faster |
| nanmax | 3 elements, finite/NaN | 1,513.1 | 89.4 | 16.93× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,079.2 | 300.0 | 16.93× faster |
| nanmin | 3 elements, finite/NaN | 1,512.9 | 89.2 | 16.96× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,608.3 | 325.0 | 17.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,792.0 | 334.0 | 17.34× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,431.3 | 300.0 | 18.10× faster |
| Arguments: std correction | 8 × 3, float64 | 5,445.9 | 300.0 | 18.15× faster |
| Array protocol: contains | 3 int64 elements | 959.8 | 50.4 | 19.04× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,577.1 | 700.0 | 19.40× faster |
| unique | 3 elements | 3,792.0 | 182.1 | 20.82× faster |
| std | 3 elements | 4,677.1 | 170.0 | 27.51× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,006.3 | 564.6 | 28.35× faster |
| unique: axis=0, return index | 8 × 2 | 13,068.8 | 429.2 | 30.45× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,237.5 | 583.3 | 31.27× faster |
| isclose | 3 elements | 7,377.1 | 217.7 | 33.89× faster |
| unique: axis=0, return counts | 8 × 2 | 14,902.1 | 435.4 | 34.23× faster |
| allclose | 3 elements | 8,307.3 | 122.7 | 67.70× faster |
| cross | 3 elements | 9,595.4 | 81.3 | 118.02× faster |
| 3D vector cross product | pre-existing rows | 9,639.2 | 81.6 | 118.13× faster |
| Array protocol: repr | 3 int64 elements | 10,051.9 | 81.5 | 123.34× faster |
| coplanar | 4 points | 11,780.2 | 49.4 | 238.47× faster |
| coplanar | 1,024 points | 699,442.3 | 1,082.3 | 646.26× faster |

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

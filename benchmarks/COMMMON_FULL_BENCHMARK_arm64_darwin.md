# nvarray common-path full benchmark (arm64, darwin)

**2026-12-16 00:00 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1961/1997**
Median nvarray vs NumPy: **2.71× faster** · Average nvarray vs NumPy: **4.26× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| random.randint **NumPy wins** | 1,024 elements | 8,520.2 | 14,659.8 | 1.72× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,781.2 | 5,872.9 | 1.55× slower |
| true divide **NumPy wins** | 1,024 elements | 484.5 | 638.5 | 1.32× slower |
| divide **NumPy wins** | 1,024 elements | 484.7 | 638.4 | 1.32× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,687.5 | 11,333.5 | 1.30× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,708.5 | 11,354.0 | 1.30× slower |
| Array method: max **NumPy wins** | 1,024 elements | 466.2 | 580.4 | 1.24× slower |
| Array method: min **NumPy wins** | 1,024 elements | 471.7 | 581.2 | 1.23× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 795.8 | 979.2 | 1.23× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 11,042.0 | 1.21× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,167.0 | 10,833.0 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 11,166.5 | 1.18× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,111.0 | 5,902.1 | 1.15× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,916.0 | 10,958.0 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,166.5 | 11,208.0 | 1.10× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,084.0 | 2,250.0 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 9,666.0 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 9,625.0 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,917.0 | 9,500.0 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,958.0 | 9,500.0 | 1.06× slower |
| fmin.different **NumPy wins** | 1,024 elements | 484.2 | 509.8 | 1.05× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,125.0 | 8,470.8 | 1.04× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 2,250.0 | 1.04× slower |
| fmax **NumPy wins** | 1,024 elements | 515.0 | 534.2 | 1.04× slower |
| fmin **NumPy wins** | 1,024 elements | 514.4 | 532.3 | 1.03× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.5 | 2,250.0 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,209.0 | 2,250.0 | 1.02× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,604.5 | 10,770.5 | 1.02× slower |
| power **NumPy wins** | 1,024 elements | 7,677.5 | 7,745.5 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,678.4 | 7,745.2 | 1.01× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,167.0 | 13,250.0 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 59.2 | 59.4 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| maximum | 1,024 elements | 497.5 | 497.5 | same speed |
| ascontiguousarray | 1,024 elements | 59.6 | 59.6 | same speed |
| minimum | 1,024 elements | 498.0 | 496.9 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,020.9 | 9,966.7 | 1.01× faster |
| asarray | 3 elements | 59.4 | 59.0 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,854.5 | 11,771.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 13,208.0 | 1.01× faster |
| ascontiguousarray | 3 elements | 60.0 | 59.4 | 1.01× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,758.3 | 6,683.4 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.0 | 21,834.0 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,668.8 | 10,525.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 12,125.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 9,979.5 | 1.01× faster |
| arctan2 | 1,024 elements | 6,846.8 | 6,722.6 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.4 | 6,529.2 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,104.2 | 11,866.7 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,292.0 | 21,854.0 | 1.02× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 6,093.8 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 209.0 | 204.4 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,459.0 | 13,125.0 | 1.03× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 9,500.0 | 1.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 9,500.0 | 1.03× faster |
| logical not | 1,024 elements | 631.6 | 615.1 | 1.03× faster |
| arcsinh | 1,024 elements | 7,271.2 | 7,076.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 13,187.5 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,709.0 | 12,333.0 | 1.03× faster |
| arcsin | 1,024 elements | 4,516.5 | 4,378.1 | 1.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,489.5 | 5,320.9 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 11,750.0 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,375.0 | 10,042.0 | 1.03× faster |
| Array protocol: reversed | 3 int64 elements | 204.2 | 196.9 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,333.5 | 9,959.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 9,250.0 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.0 | 9,208.5 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,354.5 | 8,979.5 | 1.04× faster |
| log1p | 1,024 elements | 4,591.5 | 4,399.4 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,875.0 | 9,458.5 | 1.04× faster |
| arccos | 1,024 elements | 4,171.8 | 3,968.8 | 1.05× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,843.8 | 5,558.4 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 7,792.0 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,458.0 | 8,000.0 | 1.06× faster |
| tan | 1,024 elements | 3,558.9 | 3,366.0 | 1.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,166.0 | 2,042.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 8,584.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,666.0 | 7,208.0 | 1.06× faster |
| log10 | 1,024 elements | 3,581.7 | 3,367.5 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,395.5 | 8,833.0 | 1.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,208.0 | 2,062.5 | 1.07× faster |
| sinh | 1,024 elements | 3,504.6 | 3,269.8 | 1.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,200.0 | 4,841.7 | 1.07× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,793.8 | 7,233.3 | 1.08× faster |
| arctan | 1,024 elements | 3,992.1 | 3,700.8 | 1.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,583.0 | 1.08× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,752.1 | 4,400.0 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 3,970.8 | 3,675.0 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.3 | 4,352.1 | 1.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.1 | 4,335.4 | 1.09× faster |
| Output reuse: tan | 512 × 3, float64 | 4,525.0 | 4,164.6 | 1.09× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,306.2 | 3,037.5 | 1.09× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,462.5 | 3,179.2 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 8,833.0 | 1.09× faster |
| Array method: tolist | 3 elements | 110.3 | 101.1 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,417.0 | 6,792.0 | 1.09× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 833.0 | 1.10× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 8,500.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 11,957.1 | 10,790.8 | 1.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,542.0 | 1.11× faster |
| log2 | 1,024 elements | 3,309.8 | 2,985.0 | 1.11× faster |
| divmod | 1,024 elements | 5,279.6 | 4,759.7 | 1.11× faster |
| Output reuse: cos | 512 × 3, float64 | 3,768.7 | 3,395.8 | 1.11× faster |
| log | 1,024 elements | 3,253.5 | 2,928.3 | 1.11× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,375.0 | 9,312.5 | 1.11× faster |
| expm1 | 1,024 elements | 3,240.0 | 2,893.5 | 1.12× faster |
| exp | 1,024 elements | 2,757.9 | 2,462.1 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,268.5 | 46,614.6 | 1.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,375.0 | 9,250.0 | 1.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,625.0 | 9,459.0 | 1.12× faster |
| sin out | 512 elements | 1,766.7 | 1,562.5 | 1.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,167.0 | 1,916.5 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,682.1 | 58,882.1 | 1.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,416.5 | 2,125.0 | 1.14× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,195.8 | 1,050.0 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 2,084.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,327.1 | 51,012.7 | 1.14× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,520.5 | 6,562.5 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,395.5 | 2,083.0 | 1.15× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,395.5 | 2,083.0 | 1.15× faster |
| sin | 1,024 elements | 2,769.9 | 2,408.3 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,245.1 | 1,080.5 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,479.5 | 2,145.5 | 1.16× faster |
| hypot | 1,024 elements | 2,274.1 | 1,956.4 | 1.16× faster |
| Array method: transpose | 1,024 elements | 152.3 | 131.0 | 1.16× faster |
| cos | 1,024 elements | 2,847.2 | 2,448.5 | 1.16× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,508.3 | 1,295.8 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,694.2 | 38,325.6 | 1.17× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 827.1 | 708.3 | 1.17× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 500.0 | 1.17× faster |
| Array method: transpose | 3 elements | 153.8 | 131.3 | 1.17× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 825.0 | 704.2 | 1.17× faster |
| logical xor | 1,024 elements | 973.7 | 830.0 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 1,916.5 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.4 | 645.9 | 1.17× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| vecdot | 1,024 elements | 620.8 | 524.6 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,687.5 | 7,327.1 | 1.19× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,304.2 | 5,316.6 | 1.19× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,383.4 | 2,850.0 | 1.19× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 416.7 | 350.0 | 1.19× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.8 | 3,158.3 | 1.19× faster |
| floor divide | 1,024 elements | 5,157.3 | 4,315.6 | 1.20× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,458.0 | 1.20× faster |
| random.seed | seed value | 1,512.1 | 1,246.9 | 1.21× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,754.2 | 7,208.4 | 1.21× faster |
| Output reuse: stack | 512 × 3, float64 | 6,135.5 | 5,037.5 | 1.22× faster |
| Array method: ravel | 3 elements | 97.2 | 79.7 | 1.22× faster |
| Array method: ravel | 1,024 elements | 97.2 | 79.7 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,775.0 | 5,545.9 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,291.5 | 1,875.0 | 1.22× faster |
| Arguments: array copy | 512 × 3, float64 | 112.5 | 91.6 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: prod | 1,024 elements | 1,761.0 | 1,417.5 | 1.24× faster |
| right shift | 1,024 elements | 490.9 | 389.4 | 1.26× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 395.5 | 1.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 2,270.5 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,270.5 | 1,792.0 | 1.27× faster |
| fromiter | 1,024 elements | 11,812.3 | 9,312.3 | 1.27× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,366.7 | 1,070.8 | 1.28× faster |
| Arguments: fromiter count | 512 Python integers | 6,110.4 | 4,779.1 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.5 | 3,583.0 | 1.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 2,291.5 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 1,750.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,583.0 | 3,562.5 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.6 | 136.0 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 132.9 | 102.7 | 1.29× faster |
| mod | 1,024 elements | 5,252.7 | 4,056.0 | 1.30× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 266.7 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.5 | 417.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| operator.right shift | 1,024 elements | 502.0 | 386.2 | 1.30× faster |
| logical and | 1,024 elements | 1,059.8 | 815.1 | 1.30× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 416.0 | 1.30× faster |
| remainder | 1,024 elements | 5,263.1 | 4,034.9 | 1.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 2,250.0 | 1.31× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 333.3 | 1.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,354.5 | 1,791.0 | 1.31× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 604.5 | 459.0 | 1.32× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,791.0 | 1.33× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 204.1 | 1.33× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 260.4 | 1.33× faster |
| Array method: reshape | 1,024 elements | 144.5 | 108.8 | 1.33× faster |
| concatenate | 3 elements | 392.3 | 294.8 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,458.5 | 3,333.5 | 1.34× faster |
| Output reuse: arctan | 8 × 3, float64 | 329.2 | 245.8 | 1.34× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 241.7 | 1.34× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,083.0 | 2,292.0 | 1.35× faster |
| Output reuse: square | 8 × 3, float64 | 258.3 | 191.7 | 1.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.5 | 1,791.0 | 1.35× faster |
| zeros | 1,024 elements | 239.1 | 176.9 | 1.35× faster |
| squeeze | 1 × 3 | 193.3 | 142.7 | 1.35× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,473.1 | 1,086.3 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,583.0 | 3,375.0 | 1.36× faster |
| sqrt out | 512 elements | 425.0 | 312.5 | 1.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,752.1 | 11,560.5 | 1.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,797.9 | 11,572.9 | 1.37× faster |
| float64 | scalar 1,024 | 87.1 | 63.8 | 1.37× faster |
| float64 | scalar 3 | 86.7 | 63.5 | 1.37× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 395.5 | 1.37× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 812.5 | 593.8 | 1.37× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 812.5 | 593.7 | 1.37× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 191.6 | 1.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,458.5 | 1,792.0 | 1.37× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 245.8 | 1.37× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,666.5 | 3,395.5 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.0 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,000.0 | 11,614.5 | 1.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 2,145.5 | 1.38× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,062.5 | 770.5 | 1.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 1,750.0 | 1.38× faster |
| ptp | 1,024 elements | 1,507.5 | 1,090.0 | 1.38× faster |
| Output reuse: log | 8 × 3, float64 | 312.5 | 225.0 | 1.39× faster |
| Output reuse: log2 | 8 × 3, float64 | 312.5 | 225.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 3,416.0 | 1.39× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 2,125.0 | 1.39× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 833.0 | 1.40× faster |
| Output reuse: exp | 8 × 3, float64 | 304.2 | 216.7 | 1.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 2,166.0 | 1.40× faster |
| concatenate | 1,024 elements | 704.4 | 501.0 | 1.41× faster |
| Output reuse: expm1 | 8 × 3, float64 | 316.7 | 225.0 | 1.41× faster |
| Output reuse: right shift | 512 × 3, int64 | 654.2 | 462.5 | 1.41× faster |
| integer maximum | 1,024 elements, int64 | 506.4 | 357.4 | 1.42× faster |
| Output reuse: log10 | 8 × 3, float64 | 325.0 | 229.2 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 506.3 | 356.8 | 1.42× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,020.5 | 2,125.0 | 1.42× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,019.0 | 1,418.0 | 1.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,750.0 | 3,334.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,917.0 | 2,042.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 2,042.0 | 1.44× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 216.6 | 1.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 3,292.0 | 1.44× faster |
| Output reuse: round | 512 × 3, float64 | 808.3 | 558.3 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 1,667.0 | 1.45× faster |
| bincount | 1,024 elements | 1,552.7 | 1,069.8 | 1.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,600.6 | 1,099.0 | 1.46× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 220.8 | 1.47× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.7 | 300.0 | 1.47× faster |
| sqrt | 1,024 elements | 594.6 | 402.4 | 1.48× faster |
| frombuffer.writable | 1,024 elements | 141.0 | 95.2 | 1.48× faster |
| nvarray | 1,024 elements | 239.6 | 161.7 | 1.48× faster |
| frombuffer.writable | 3 elements | 141.5 | 95.4 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 837.5 | 562.5 | 1.49× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 1,500.0 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,718.7 | 2,479.1 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,613.5 | 1,073.3 | 1.50× faster |
| Output reuse: signbit | 512 × 3, float64 | 373.0 | 247.9 | 1.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,666.5 | 5,750.0 | 1.51× faster |
| flip | 1,024 elements | 267.3 | 177.3 | 1.51× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 687.5 | 1.51× faster |
| Output reuse: sin | 8 × 3, float64 | 308.4 | 204.2 | 1.51× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 1,791.0 | 1.51× faster |
| flip | 3 elements | 266.5 | 176.2 | 1.51× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,812.5 | 1.52× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 216.7 | 1.52× faster |
| atleast 1d | 3 elements | 164.4 | 108.1 | 1.52× faster |
| Array method: reshape | 3 elements | 144.5 | 95.0 | 1.52× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 520.5 | 1.52× faster |
| Output reuse: ceil | 512 × 3, float64 | 437.5 | 287.5 | 1.52× faster |
| atleast 1d | 1,024 elements | 164.8 | 108.1 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,291.5 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,291.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,229.5 | 1,458.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,417.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,792.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,791.5 | 1.54× faster |
| sin out | 8 elements | 262.5 | 170.9 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.0 | 2,250.0 | 1.54× faster |
| operator.divmod | 1,024 elements | 2,240.1 | 1,455.8 | 1.54× faster |
| repeat | 1,024 elements | 1,263.5 | 820.6 | 1.54× faster |
| integer divmod | 1,024 elements, int64 | 2,223.9 | 1,444.3 | 1.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,062.5 | 5,875.0 | 1.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,187.5 | 1,417.0 | 1.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,083.0 | 5,875.0 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 175.0 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,542.0 | 7,437.5 | 1.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,875.0 | 5,708.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,541.5 | 7,416.5 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,209.0 | 1,417.0 | 1.56× faster |
| prod | 1,024 elements | 2,161.5 | 1,385.0 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,187.5 | 6,520.5 | 1.56× faster |
| Output reuse: invert | 512 × 3, int64 | 425.0 | 270.8 | 1.57× faster |
| Output reuse: negative | 512 × 3, float64 | 441.7 | 281.2 | 1.57× faster |
| Output reuse: fmax | 512 × 3, float64 | 825.0 | 525.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 292.0 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 445.9 | 283.3 | 1.57× faster |
| Output reuse: floor | 512 × 3, float64 | 439.6 | 279.2 | 1.57× faster |
| Output reuse: fmin | 512 × 3, float64 | 827.0 | 525.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,959.0 | 7,583.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,917.0 | 7,542.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,291.5 | 2,083.0 | 1.58× faster |
| in-place mod | 1,024 elements | 2,042.0 | 1,292.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| Output reuse: rint | 512 × 3, float64 | 429.2 | 270.9 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,083.0 | 1,312.5 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 1,833.5 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,083.0 | 1,937.5 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 1,833.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 1,958.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,520.5 | 7,208.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,458.5 | 7,166.0 | 1.60× faster |
| Arguments: fromiter count | 8 Python integers | 450.0 | 281.2 | 1.60× faster |
| empty | 1,024 elements | 143.3 | 89.5 | 1.60× faster |
| var | 1,024 elements | 5,175.2 | 3,227.3 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,499.5 | 6,541.5 | 1.61× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 158.3 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.5 | 1,292.0 | 1.61× faster |
| iterable | 3 elements | 95.8 | 59.4 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,291.0 | 6,375.0 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,916.5 | 7,375.0 | 1.62× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 541.0 | 1.62× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 541.0 | 1.62× faster |
| iterable | 1,024 elements | 97.1 | 60.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,520.5 | 6,500.0 | 1.62× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 912.5 | 562.5 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 500.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,917.0 | 7,333.0 | 1.63× faster |
| var | 3 elements | 4,395.8 | 2,702.5 | 1.63× faster |
| add | 1,024 elements | 456.8 | 279.9 | 1.63× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,333.0 | 2,042.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.5 | 1,812.5 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,833.5 | 1.64× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 458.0 | 1.64× faster |
| isfinite | 1,024 elements | 381.7 | 232.7 | 1.64× faster |
| nvarray | 3 elements | 122.2 | 74.4 | 1.64× faster |
| zeros | 3 elements | 122.0 | 74.2 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 500.0 | 1.67× faster |
| subtract | 1,024 elements | 455.6 | 273.4 | 1.67× faster |
| multiply | 1,024 elements | 456.0 | 273.2 | 1.67× faster |
| empty | 3 elements | 118.0 | 70.6 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,792.0 | 1.67× faster |
| square | 3 elements | 236.3 | 141.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,541.5 | 2,708.0 | 1.68× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 1,562.5 | 1.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,292.0 | 1,958.5 | 1.68× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,129.1 | 1,266.6 | 1.68× faster |
| array | 3 elements | 223.2 | 132.7 | 1.68× faster |
| Output reuse: power | 8 × 3, float64 | 595.9 | 354.2 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 687.5 | 408.3 | 1.68× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 237.5 | 1.68× faster |
| Array method: flatten | 1,024 elements | 339.4 | 201.1 | 1.69× faster |
| power | 3 elements | 272.5 | 161.2 | 1.69× faster |
| pow | 3 elements | 272.5 | 161.1 | 1.69× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 542.0 | 1.69× faster |
| integer mod | 1,024 elements, int64 | 1,832.7 | 1,081.1 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 1,917.0 | 1.70× faster |
| isnan | 1,024 elements | 395.4 | 233.1 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,179.2 | 1,283.3 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 417.0 | 1.70× faster |
| amin | 1,024 elements | 927.2 | 545.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 154.2 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,687.0 | 2,750.0 | 1.70× faster |
| sqrt out | 8 elements | 241.7 | 141.7 | 1.71× faster |
| Array method: copy | 1,024 elements | 340.6 | 199.6 | 1.71× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 654.1 | 383.3 | 1.71× faster |
| Output reuse: isinf | 512 × 3, float64 | 412.5 | 241.7 | 1.71× faster |
| frombuffer | 3 elements | 159.6 | 93.5 | 1.71× faster |
| amax | 1,024 elements | 930.8 | 545.1 | 1.71× faster |
| Array protocol: unpickle | 3 int64 elements | 1,919.1 | 1,120.3 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,750.0 | 1.71× faster |
| frombuffer | 1,024 elements | 159.6 | 93.1 | 1.71× faster |
| integer remainder | 1,024 elements, int64 | 1,832.3 | 1,065.5 | 1.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 375.0 | 1.72× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 654.2 | 379.2 | 1.73× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 459.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,020.5 | 1,750.0 | 1.73× faster |
| Output reuse: sqrt | 8 × 3, float64 | 252.1 | 145.8 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,667.0 | 1,542.0 | 1.73× faster |
| ndim | 1,024 elements | 122.5 | 70.6 | 1.74× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 658.4 | 379.2 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,479.5 | 5,459.0 | 1.74× faster |
| ndim | 3 elements | 122.3 | 70.2 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,333.0 | 5,354.5 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 292.0 | 167.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,209.0 | 1,833.0 | 1.75× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 237.5 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 1,708.5 | 1.76× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 739.6 | 420.8 | 1.76× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,848.3 | 1,051.5 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,541.5 | 2,583.5 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 166.0 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 166.0 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 292.0 | 166.0 | 1.76× faster |
| square | 1,024 elements | 412.9 | 234.2 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,854.5 | 5,583.5 | 1.76× faster |
| Arguments: take clip | 8 × 3, float64 | 725.0 | 410.4 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,875.0 | 5,584.0 | 1.77× faster |
| where(condition): 2d | 8 × 2 | 435.4 | 245.8 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,250.0 | 1,833.0 | 1.77× faster |
| trunc | 3 elements | 237.7 | 134.0 | 1.77× faster |
| fromiter | 3 elements | 351.7 | 198.1 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 375.0 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 375.0 | 1.78× faster |
| isinf | 1,024 elements | 395.2 | 222.3 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 3,083.0 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,995.9 | 5,587.5 | 1.79× faster |
| interp | 1,024 elements | 4,961.5 | 2,772.5 | 1.79× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,645.8 | 17,123.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 1,792.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 1,792.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,625.0 | 2,583.0 | 1.79× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,875.0 | 1,604.2 | 1.79× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,879.2 | 1,606.2 | 1.79× faster |
| argmax | 1,024 elements | 1,302.3 | 726.5 | 1.79× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 1,458.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.5 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.5 | 1.80× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 300.0 | 166.6 | 1.80× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,245.8 | 691.7 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.0 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,729.5 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,166.5 | 1,750.0 | 1.81× faster |
| Array method: flatten | 3 elements | 174.4 | 96.3 | 1.81× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 459.0 | 1.81× faster |
| round.decimals | 1,024 elements | 2,024.6 | 1,113.8 | 1.82× faster |
| Array method: copy | 3 elements | 169.5 | 93.2 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 337.5 | 185.4 | 1.82× faster |
| around.decimals | 1,024 elements | 2,021.0 | 1,109.8 | 1.82× faster |
| Output reuse: maximum | 512 × 3, float64 | 979.1 | 537.5 | 1.82× faster |
| Output reuse: minimum | 512 × 3, float64 | 979.1 | 537.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,708.0 | 2,583.5 | 1.82× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 141.7 | 1.82× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 141.7 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,583.5 | 1,417.0 | 1.82× faster |
| trunc | 1,024 elements | 416.0 | 227.5 | 1.83× faster |
| diagonal | 1 × 3 | 396.0 | 216.5 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 1,458.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 1,708.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 458.0 | 250.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 458.0 | 250.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 458.0 | 250.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 687.5 | 375.0 | 1.83× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,352.1 | 17,087.5 | 1.83× faster |
| where(condition): 1d | 8 elements | 260.5 | 141.7 | 1.84× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,085.0 | 1,673.4 | 1.84× faster |
| Output reuse: rint | 8 × 3, float64 | 245.9 | 133.3 | 1.84× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 770.5 | 417.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,542.0 | 1,916.5 | 1.85× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 137.5 | 1.85× faster |
| Output reuse: positive | 8 × 3, float64 | 262.5 | 141.7 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,166.0 | 1,708.0 | 1.85× faster |
| Output reuse: floor divide | 8 × 3, float64 | 533.3 | 287.5 | 1.85× faster |
| Output reuse: remainder | 8 × 3, float64 | 533.4 | 287.5 | 1.86× faster |
| linalg.norm | 1,024 elements | 838.3 | 451.4 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 1,750.0 | 1.86× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 550.0 | 295.9 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 854.5 | 459.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 310.4 | 166.7 | 1.86× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 187.5 | 1.87× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,584.0 | 7,270.5 | 1.87× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,291.5 | 7,104.5 | 1.87× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 334.0 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 133.3 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 133.3 | 1.88× faster |
| diagonal | 32 × 32 | 402.9 | 214.8 | 1.88× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 312.5 | 166.5 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 258.3 | 137.5 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 137.5 | 1.88× faster |
| arange | 1,024 elements | 432.6 | 230.2 | 1.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,562.0 | 7,208.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 354.5 | 1.88× faster |
| Output reuse: left shift | 512 × 3, int64 | 662.5 | 352.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,458.0 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.5 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| squared distance | 1,024 elements | 1,000.5 | 528.1 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 395.5 | 1.90× faster |
| nanmin | 1,024 elements, finite/NaN | 1,628.7 | 858.5 | 1.90× faster |
| nanmax | 1,024 elements, finite/NaN | 1,641.0 | 861.9 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 459.0 | 1.91× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,570.8 | 823.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 1,875.0 | 1.91× faster |
| mod | 3 elements | 268.9 | 140.7 | 1.91× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 2,875.0 | 1.91× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,854.0 | 7,229.0 | 1.92× faster |
| Output reuse: clip | 512 × 3, float64 | 2,252.1 | 1,173.0 | 1.92× faster |
| remainder | 3 elements | 269.1 | 140.1 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,208.0 | 1,666.5 | 1.92× faster |
| left shift | 1,024 elements | 458.8 | 237.9 | 1.93× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,459.0 | 1,791.0 | 1.93× faster |
| Output reuse: add | 512 × 3, float64 | 604.2 | 312.5 | 1.93× faster |
| Output reuse: subtract | 512 × 3, float64 | 604.2 | 312.5 | 1.93× faster |
| bitwise and | 1,024 elements | 449.3 | 232.3 | 1.93× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| Arguments: take wrap | 8 × 3, float64 | 758.4 | 391.6 | 1.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.4 | 133.4 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 1,459.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,834.0 | 1,459.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,542.0 | 2,333.5 | 1.95× faster |
| Output reuse: multiply | 512 × 3, float64 | 604.2 | 310.4 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,625.0 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 841.4 | 431.6 | 1.95× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 479.2 | 245.8 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,291.5 | 1,687.5 | 1.95× faster |
| atleast 2d | 3 elements | 309.4 | 158.5 | 1.95× faster |
| subtract | 3 elements | 256.4 | 131.3 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,791.0 | 1.95× faster |
| atleast 2d | 1,024 elements | 309.8 | 158.5 | 1.95× faster |
| add | 3 elements | 258.7 | 132.3 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,729.0 | 2,417.0 | 1.96× faster |
| integer subtract | 1,024 elements, int64 | 449.8 | 229.7 | 1.96× faster |
| bitwise or | 1,024 elements | 448.9 | 229.1 | 1.96× faster |
| bitwise xor | 1,024 elements | 449.2 | 229.1 | 1.96× faster |
| integer add | 1,024 elements, int64 | 451.6 | 230.3 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,041.0 | 1.96× faster |
| dot | 1,024 elements | 519.1 | 264.5 | 1.96× faster |
| empty like | 3 elements | 177.5 | 90.4 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,584.0 | 2,334.0 | 1.96× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 475.0 | 241.7 | 1.97× faster |
| rint | 1,024 elements | 407.5 | 207.3 | 1.97× faster |
| size | 3 elements | 146.0 | 74.2 | 1.97× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,766.7 | 17,125.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 1,458.0 | 1.97× faster |
| size | 1,024 elements | 147.5 | 74.8 | 1.97× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.2 | 154.2 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,583.5 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,166.5 | 1,604.5 | 1.97× faster |
| multiply | 3 elements | 258.7 | 131.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.0 | 1,750.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,084.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,042.0 | 6,583.0 | 1.98× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 479.1 | 241.7 | 1.98× faster |
| normalize | 1,024 elements | 1,482.5 | 744.5 | 1.99× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 334.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 334.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 334.0 | 2.00× faster |
| integer less equal | 1,024 elements, int64 | 430.2 | 215.5 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,135.5 | 17,087.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| interp.periodic | 1,024 elements | 22,030.8 | 11,021.5 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,917.0 | 2,959.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.5 | 1,479.5 | 2.00× faster |
| Output reuse: take | 8 × 3, float64 | 1,041.7 | 520.9 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,166.0 | 2,083.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 417.0 | 208.5 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,166.0 | 1,583.0 | 2.00× faster |
| fmax | 3 elements | 266.3 | 133.1 | 2.00× faster |
| integer less | 1,024 elements, int64 | 432.6 | 216.2 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 333.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 333.0 | 166.0 | 2.01× faster |
| integer equal | 1,024 elements, int64 | 428.5 | 213.5 | 2.01× faster |
| Arguments: bincount weights | 512 elements | 1,639.6 | 816.7 | 2.01× faster |
| bincount | 3 elements | 235.8 | 117.3 | 2.01× faster |
| fabs | 3 elements | 235.4 | 116.9 | 2.01× faster |
| operator.left shift | 1,024 elements | 472.3 | 234.3 | 2.02× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,375.0 | 6,625.0 | 2.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 6,438.0 | 2.02× faster |
| floor | 1,024 elements | 409.2 | 202.6 | 2.02× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,313.0 | 6,583.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,541.0 | 1,750.0 | 2.02× faster |
| integer greater | 1,024 elements, int64 | 435.0 | 214.9 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,166.0 | 1,562.5 | 2.03× faster |
| copysign | 3 elements | 257.7 | 126.9 | 2.03× faster |
| fmin | 3 elements | 266.2 | 131.0 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,445.8 | 2,187.5 | 2.03× faster |
| integer greater equal | 1,024 elements, int64 | 435.4 | 214.0 | 2.03× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 460.7 | 226.4 | 2.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,167.0 | 2.04× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 462.6 | 227.0 | 2.04× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,220.8 | 1,089.5 | 2.04× faster |
| arcsinh | 3 elements | 252.5 | 123.7 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 1,000.0 | 2.04× faster |
| bitwise invert | 1,024 elements | 401.8 | 196.8 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| integer multiply | 1,024 elements, int64 | 726.1 | 354.9 | 2.05× faster |
| ceil | 1,024 elements | 405.8 | 198.2 | 2.05× faster |
| integer operator.subtract | 1,024 elements, int64 | 460.3 | 224.8 | 2.05× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 854.5 | 417.0 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 833.0 | 2.05× faster |
| integer positive | 1,024 elements, int64 | 400.1 | 194.9 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,166.5 | 1,541.5 | 2.05× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 770.5 | 375.0 | 2.05× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 375.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,459.0 | 2.06× faster |
| invert | 1,024 elements | 408.2 | 198.5 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,229.5 | 1,084.0 | 2.06× faster |
| integer not equal | 1,024 elements, int64 | 441.6 | 214.7 | 2.06× faster |
| integer abs | 1,024 elements, int64 | 405.2 | 197.0 | 2.06× faster |
| signbit | 1,024 elements | 363.5 | 176.7 | 2.06× faster |
| integer operator.add | 1,024 elements, int64 | 462.3 | 224.4 | 2.06× faster |
| operator.xor | 1,024 elements | 464.0 | 225.1 | 2.06× faster |
| degrees | 3 elements | 228.3 | 110.7 | 2.06× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 133.3 | 2.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,041.0 | 1,958.5 | 2.06× faster |
| bitwise not | 1,024 elements | 397.4 | 192.6 | 2.06× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 312.5 | 2.07× faster |
| squared length | 1,024 elements | 543.2 | 262.8 | 2.07× faster |
| arcsin | 3 elements | 240.4 | 116.2 | 2.07× faster |
| copy | 1,024 elements | 453.5 | 219.0 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| rad2deg | 3 elements | 229.2 | 110.6 | 2.07× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 579.2 | 279.2 | 2.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,979.5 | 1,917.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,209.0 | 1,062.5 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 2,792.5 | 1,342.5 | 2.08× faster |
| integer negative | 1,024 elements, int64 | 403.7 | 193.7 | 2.08× faster |
| integer absolute | 1,024 elements, int64 | 404.8 | 194.2 | 2.08× faster |
| argmin | 1,024 elements | 1,303.5 | 625.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 958.0 | 2.09× faster |
| radians | 3 elements | 228.1 | 109.2 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 459.0 | 2.09× faster |
| deg2rad | 3 elements | 228.5 | 109.1 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 834.0 | 2.10× faster |
| Output reuse: concatenate | 8 × 3, float64 | 581.3 | 277.0 | 2.10× faster |
| abs | 1,024 elements | 411.7 | 196.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 791.0 | 2.11× faster |
| matmul | 1,024 elements | 670.9 | 318.2 | 2.11× faster |
| arange | 3 elements | 267.0 | 126.6 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| integer operator.less equal | 1,024 elements, int64 | 447.4 | 212.1 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 354.5 | 2.12× faster |
| integer operator.equal | 1,024 elements, int64 | 445.0 | 210.3 | 2.12× faster |
| floor divide | 3 elements | 266.2 | 125.7 | 2.12× faster |
| integer operator.multiply | 1,024 elements, int64 | 739.4 | 349.1 | 2.12× faster |
| Array method: astype | 3 elements | 210.9 | 99.4 | 2.12× faster |
| integer operator.less | 1,024 elements, int64 | 448.9 | 211.4 | 2.12× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 708.5 | 333.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.5 | 959.0 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,195.8 | 1,970.8 | 2.13× faster |
| integer operator.greater | 1,024 elements, int64 | 450.5 | 211.6 | 2.13× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,104.5 | 1,458.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 958.0 | 2.13× faster |
| integer operator.greater equal | 1,024 elements, int64 | 449.5 | 210.8 | 2.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 312.5 | 2.13× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 312.5 | 2.13× faster |
| absolute | 1,024 elements | 421.5 | 197.3 | 2.14× faster |
| 3D vector subtraction | pre-existing rows | 269.5 | 125.9 | 2.14× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 598.0 | 279.2 | 2.14× faster |
| inner | 1,024 elements | 615.4 | 287.3 | 2.14× faster |
| integer operator.not equal | 1,024 elements, int64 | 455.5 | 212.5 | 2.14× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 358.3 | 166.7 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 792.0 | 2.16× faster |
| negative | 1,024 elements | 417.0 | 193.1 | 2.16× faster |
| 2D vector subtraction | pre-existing rows | 268.6 | 124.2 | 2.16× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 997.9 | 460.4 | 2.17× faster |
| logical xor | 3 elements | 262.3 | 120.9 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,709.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,166.5 | 1,459.0 | 2.17× faster |
| rint | 3 elements | 231.7 | 106.7 | 2.17× faster |
| log1p | 3 elements | 241.9 | 111.3 | 2.17× faster |
| Arguments: index range | 512 × 3, float64 | 17,187.5 | 7,906.2 | 2.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 231.0 | 106.2 | 2.18× faster |
| sign | 1,024 elements | 977.1 | 448.7 | 2.18× faster |
| 3D vector component-wise multiplication | pre-existing rows | 273.3 | 125.3 | 2.18× faster |
| 3D vector addition | pre-existing rows | 274.2 | 125.7 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,822.9 | 833.3 | 2.19× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,854.5 | 5,416.0 | 2.19× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 766.6 | 350.0 | 2.19× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 729.5 | 333.0 | 2.19× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 729.5 | 333.0 | 2.19× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,875.0 | 5,417.0 | 2.19× faster |
| 2D vector component-wise multiplication | pre-existing rows | 271.6 | 123.7 | 2.20× faster |
| log2 | 3 elements | 239.2 | 108.8 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 417.0 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| log | 3 elements | 238.5 | 108.3 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,562.0 | 5,250.0 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,562.5 | 5,250.0 | 2.20× faster |
| Output reuse: right shift | 8 × 3, int64 | 477.1 | 216.6 | 2.20× faster |
| integer operator.negative | 1,024 elements, int64 | 421.9 | 190.9 | 2.21× faster |
| 2D vector addition | pre-existing rows | 273.4 | 123.7 | 2.21× faster |
| unique | 1,024 elements | 13,612.5 | 6,154.9 | 2.21× faster |
| Output reuse: left shift | 8 × 3, int64 | 479.1 | 216.6 | 2.21× faster |
| log10 | 3 elements | 239.2 | 107.9 | 2.22× faster |
| logical or | 3 elements | 265.4 | 119.5 | 2.22× faster |
| fmin.different | 3 elements | 242.3 | 109.0 | 2.22× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 284.2 | 127.7 | 2.23× faster |
| integer operator.invert | 1,024 elements, int64 | 415.4 | 186.6 | 2.23× faster |
| expm1 | 3 elements | 239.0 | 107.3 | 2.23× faster |
| squeeze | 1 × 16 × 64 | 201.5 | 90.4 | 2.23× faster |
| sinh | 3 elements | 240.4 | 107.7 | 2.23× faster |
| arctan | 3 elements | 242.9 | 108.7 | 2.23× faster |
| empty like | 1,024 elements | 204.6 | 91.5 | 2.24× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 334.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.5 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| shape | 1,024 elements | 134.6 | 59.6 | 2.26× faster |
| Array method: all | 1,024 elements | 1,057.1 | 467.9 | 2.26× faster |
| exp | 3 elements | 237.3 | 105.0 | 2.26× faster |
| shape | 3 elements | 135.2 | 59.6 | 2.27× faster |
| integer operator.absolute | 1,024 elements, int64 | 423.0 | 186.3 | 2.27× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,091.7 | 920.8 | 2.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 916.0 | 2.27× faster |
| Output reuse: vecdot | 8 × 3, float64 | 587.5 | 258.3 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,042.0 | 2.28× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,100.0 | 8,800.0 | 2.28× faster |
| divide | 3 elements | 251.3 | 110.0 | 2.28× faster |
| Output reuse: var | 512 × 3, float64 | 12,941.7 | 5,664.6 | 2.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,479.5 | 5,020.5 | 2.29× faster |
| true divide | 3 elements | 251.6 | 110.0 | 2.29× faster |
| in-place right shift | 1,024 elements | 666.0 | 291.0 | 2.29× faster |
| operator.matmul | 1,024 elements | 666.9 | 291.2 | 2.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,875.0 | 5,166.0 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 334.0 | 2.31× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 771.0 | 334.0 | 2.31× faster |
| operator.divmod | 3 elements | 614.2 | 265.8 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,854.5 | 5,125.0 | 2.31× faster |
| integer operator.positive | 1,024 elements, int64 | 425.3 | 183.3 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,708.0 | 1,167.0 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,709.0 | 1,167.0 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,583.0 | 4,979.5 | 2.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 1,791.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,000.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.5 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| integer true divide | 1,024 elements, int64 | 1,594.4 | 680.6 | 2.34× faster |
| signbit | 3 elements | 231.7 | 98.8 | 2.35× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,917.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 1,791.0 | 2.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,995.8 | 5,529.1 | 2.35× faster |
| integer divide | 1,024 elements, int64 | 1,598.8 | 680.2 | 2.35× faster |
| arctan2 | 3 elements | 267.3 | 113.7 | 2.35× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,312.5 | 1,834.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 1,750.0 | 2.36× faster |
| Arguments: var correction | 512 × 3, float64 | 13,058.3 | 5,535.4 | 2.36× faster |
| vstack | 1,024 elements | 1,489.4 | 630.0 | 2.36× faster |
| Output reuse: std | 512 × 3, float64 | 13,445.8 | 5,683.3 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,979.0 | 3,792.0 | 2.37× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,143.7 | 5,550.0 | 2.37× faster |
| integer divmod | 3 elements, int64 | 598.2 | 252.2 | 2.37× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,592.0 | 671.0 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 333.0 | 2.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.5 | 1,770.5 | 2.38× faster |
| isnan | 3 elements | 239.2 | 100.6 | 2.38× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| copy | 3 elements | 282.9 | 118.7 | 2.38× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 209.0 | 2.39× faster |
| Arguments: tobytes order | 8 × 3, float64 | 264.5 | 110.4 | 2.40× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,258.4 | 525.0 | 2.40× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,029.2 | 429.2 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 187.5 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,458.0 | 2,270.5 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 1,125.0 | 2.41× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,387.5 | 575.0 | 2.41× faster |
| isinf | 3 elements | 239.0 | 98.8 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 1,083.5 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 1,083.0 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,687.5 | 3,583.0 | 2.42× faster |
| unravel index | 3 elements | 465.8 | 192.1 | 2.42× faster |
| Output reuse: divide | 8 × 3, float64 | 404.2 | 166.6 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,000.0 | 3,709.0 | 2.43× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,041.6 | 429.1 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,062.5 | 3,729.5 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 333.5 | 2.44× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,487.5 | 5,529.1 | 2.44× faster |
| isfinite | 3 elements | 240.4 | 98.5 | 2.44× faster |
| Arguments: std correction | 512 × 3, float64 | 13,518.7 | 5,527.1 | 2.45× faster |
| distance | 1,024 elements | 1,325.6 | 541.6 | 2.45× faster |
| integer power | 3 elements, int64 | 254.6 | 104.0 | 2.45× faster |
| integer pow | 3 elements, int64 | 254.7 | 104.0 | 2.45× faster |
| Output reuse: add | 8 × 3, float64 | 408.4 | 166.7 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.5 | 833.0 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| Output reuse: subtract | 8 × 3, float64 | 408.4 | 166.6 | 2.45× faster |
| maximum | 3 elements | 260.4 | 106.2 | 2.45× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 100.0 | 2.46× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,629.2 | 5,543.8 | 2.46× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,562.5 | 1,042.0 | 2.46× faster |
| minimum | 3 elements | 260.4 | 105.8 | 2.46× faster |
| transpose | 1 × 3 | 238.3 | 96.5 | 2.47× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,375.0 | 959.0 | 2.48× faster |
| transpose | 16 × 64 | 239.0 | 96.5 | 2.48× faster |
| arccos | 3 elements | 233.9 | 94.4 | 2.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,208.0 | 2.48× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 600.0 | 241.6 | 2.48× faster |
| Arguments: interp period | 512 elements | 9,454.2 | 3,793.7 | 2.49× faster |
| integer floor divide | 3 elements, int64 | 255.1 | 102.3 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 334.0 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,541.0 | 1,417.0 | 2.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 416.6 | 166.7 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,541.0 | 1,416.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 625.0 | 250.0 | 2.50× faster |
| Output reuse: minimum | 8 × 3, float64 | 416.7 | 166.6 | 2.50× faster |
| integer equal | 3 elements, int64 | 254.4 | 101.7 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| column stack | 1,024 elements | 1,872.7 | 746.5 | 2.51× faster |
| count nonzero | 3 elements | 166.2 | 66.0 | 2.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,417.0 | 959.0 | 2.52× faster |
| Output reuse: multiply | 8 × 3, float64 | 410.4 | 162.5 | 2.53× faster |
| integer not equal | 3 elements, int64 | 256.0 | 101.3 | 2.53× faster |
| cos | 3 elements | 234.4 | 92.7 | 2.53× faster |
| integer less | 3 elements, int64 | 256.5 | 101.4 | 2.53× faster |
| integer greater equal | 3 elements, int64 | 256.5 | 101.4 | 2.53× faster |
| unique: return counts | 512 elements | 7,572.9 | 2,991.7 | 2.53× faster |
| sign | 3 elements | 234.8 | 92.6 | 2.54× faster |
| hypot | 3 elements | 256.2 | 101.0 | 2.54× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,166.0 | 2.54× faster |
| tan | 3 elements | 235.2 | 92.7 | 2.54× faster |
| integer negative | 3 elements, int64 | 226.8 | 89.3 | 2.54× faster |
| Output reuse: round | 8 × 3, float64 | 625.0 | 245.9 | 2.54× faster |
| integer positive | 3 elements, int64 | 229.5 | 90.2 | 2.54× faster |
| ceil | 3 elements | 230.1 | 90.4 | 2.55× faster |
| integer less equal | 3 elements, int64 | 256.8 | 100.8 | 2.55× faster |
| nonzero | 3 elements | 335.6 | 131.7 | 2.55× faster |
| floor | 3 elements | 231.0 | 90.6 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,500.0 | 5,292.0 | 2.55× faster |
| sin | 3 elements | 234.0 | 91.7 | 2.55× faster |
| Arguments: reshape copy | 512 × 3, float64 | 935.5 | 366.6 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,521.0 | 5,292.0 | 2.55× faster |
| integer remainder | 3 elements, int64 | 257.8 | 100.6 | 2.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,459.0 | 958.5 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,477.0 | 575.0 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,209.0 | 2,416.5 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| bitwise invert | 3 elements | 230.6 | 89.5 | 2.58× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 291.0 | 2.58× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.3 | 158.4 | 2.58× faster |
| 3D vector component-wise division | pre-existing rows | 264.8 | 102.7 | 2.58× faster |
| integer absolute | 3 elements, int64 | 231.3 | 89.7 | 2.58× faster |
| bitwise not | 3 elements | 228.3 | 88.5 | 2.58× faster |
| integer abs | 3 elements, int64 | 231.0 | 89.5 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 645.5 | 250.0 | 2.58× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 420.8 | 2.58× faster |
| integer mod | 3 elements, int64 | 256.7 | 99.3 | 2.59× faster |
| positive | 3 elements | 231.9 | 89.7 | 2.59× faster |
| integer greater | 3 elements, int64 | 262.0 | 101.3 | 2.59× faster |
| invert | 3 elements | 228.7 | 88.3 | 2.59× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,972.9 | 2,691.7 | 2.59× faster |
| isscalar | 1,024 elements | 471.3 | 181.9 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,145.5 | 1,209.0 | 2.60× faster |
| Output reuse: fmax | 8 × 3, float64 | 412.5 | 158.4 | 2.60× faster |
| less | 3 elements | 263.4 | 100.8 | 2.61× faster |
| logical not | 3 elements | 231.8 | 88.7 | 2.61× faster |
| equal | 3 elements | 261.3 | 99.9 | 2.62× faster |
| less equal | 3 elements | 263.4 | 100.7 | 2.62× faster |
| isscalar | 3 elements | 470.4 | 179.8 | 2.62× faster |
| greater equal | 3 elements | 262.9 | 100.4 | 2.62× faster |
| bitwise xor | 3 elements | 254.3 | 97.1 | 2.62× faster |
| integer multiply | 3 elements, int64 | 257.7 | 98.2 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,541.5 | 1,729.5 | 2.63× faster |
| result type | 3 elements | 134.2 | 51.1 | 2.63× faster |
| result type | 1,024 elements | 134.2 | 51.1 | 2.63× faster |
| left shift | 3 elements | 255.2 | 97.1 | 2.63× faster |
| greater | 3 elements | 262.9 | 99.9 | 2.63× faster |
| right shift | 3 elements | 254.5 | 96.7 | 2.63× faster |
| 2D vector component-wise division | pre-existing rows | 263.0 | 99.9 | 2.63× faster |
| bitwise or | 3 elements | 254.8 | 96.6 | 2.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 292.0 | 2.64× faster |
| not equal | 3 elements | 263.8 | 99.9 | 2.64× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.4 | 154.2 | 2.65× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,104.2 | 416.7 | 2.65× faster |
| integer maximum | 3 elements, int64 | 255.3 | 96.3 | 2.65× faster |
| integer subtract | 3 elements, int64 | 256.7 | 96.8 | 2.65× faster |
| unravel index | 1,024 elements | 1,883.8 | 709.4 | 2.66× faster |
| integer add | 3 elements, int64 | 257.6 | 97.0 | 2.66× faster |
| bitwise and | 3 elements | 255.9 | 96.3 | 2.66× faster |
| integer operator.power | 3 elements, int64 | 265.8 | 99.9 | 2.66× faster |
| integer minimum | 3 elements, int64 | 255.4 | 95.9 | 2.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,666.0 | 1,750.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,229.0 | 4,959.0 | 2.67× faster |
| Output reuse: mean | 512 × 3, float64 | 5,268.8 | 1,975.0 | 2.67× faster |
| logical and | 3 elements | 274.0 | 102.7 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,208.0 | 4,937.5 | 2.68× faster |
| Output reuse: fmin | 8 × 3, float64 | 412.5 | 154.2 | 2.68× faster |
| where | 1,024 elements | 1,053.3 | 393.7 | 2.68× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 379.2 | 141.7 | 2.68× faster |
| searchsorted | 1,024 elements | 8,132.1 | 3,033.7 | 2.68× faster |
| count nonzero | 1,024 elements | 517.1 | 192.9 | 2.68× faster |
| reshape | 1,024 elements | 406.9 | 151.5 | 2.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.5 | 2,250.0 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,937.5 | 1,084.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 791.5 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| diag | 32 elements | 889.4 | 327.9 | 2.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,104.5 | 2,250.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,270.5 | 833.0 | 2.73× faster |
| 3D vector absolute value | pre-existing rows | 233.9 | 85.8 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,167.0 | 792.0 | 2.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,937.5 | 708.0 | 2.74× faster |
| Array method: sum | 1,024 elements | 571.7 | 208.9 | 2.74× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,854.0 | 1,042.0 | 2.74× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 916.5 | 334.0 | 2.74× faster |
| sqrt | 3 elements | 225.9 | 82.2 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.5 | 833.5 | 2.75× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 389.6 | 141.7 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 917.0 | 333.5 | 2.75× faster |
| copysign | 1,024 elements | 712.9 | 259.2 | 2.75× faster |
| abs | 3 elements | 234.5 | 85.1 | 2.76× faster |
| integer operator.equal | 3 elements, int64 | 269.0 | 97.6 | 2.76× faster |
| negative | 3 elements | 234.0 | 84.9 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,895.5 | 687.5 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| absolute | 3 elements | 234.4 | 84.9 | 2.76× faster |
| operator.floordiv | 3 elements | 269.8 | 97.6 | 2.76× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 166.0 | 2.77× faster |
| column stack | 3 elements | 1,075.8 | 388.5 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 270.5 | 2.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,712.5 | 616.7 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| integer operator.not equal | 3 elements, int64 | 271.5 | 97.7 | 2.78× faster |
| round.decimals | 3 elements | 1,435.8 | 516.3 | 2.78× faster |
| integer operator.less equal | 3 elements, int64 | 271.7 | 97.7 | 2.78× faster |
| integer operator.less | 3 elements, int64 | 272.3 | 97.9 | 2.78× faster |
| 2D vector absolute value | pre-existing rows | 235.9 | 84.8 | 2.78× faster |
| integer operator.greater equal | 3 elements, int64 | 272.4 | 97.9 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 292.0 | 2.78× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 287.5 | 2.78× faster |
| integer operator.greater | 3 elements, int64 | 272.2 | 97.8 | 2.78× faster |
| bool | scalar 1,024 | 165.6 | 59.4 | 2.79× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,725.0 | 618.7 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 209.0 | 2.79× faster |
| integer power | 1,024 elements, int64 | 1,813.9 | 650.2 | 2.79× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 1,000.0 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 291.0 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 291.0 | 2.79× faster |
| integer pow | 1,024 elements, int64 | 1,813.0 | 648.9 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 208.5 | 2.80× faster |
| bool | scalar 3 | 165.0 | 59.0 | 2.80× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,868.7 | 666.7 | 2.80× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 958.3 | 341.7 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 208.0 | 2.81× faster |
| integer operator.remainder | 3 elements, int64 | 265.4 | 94.2 | 2.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 708.0 | 2.82× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,042.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| integer operator.power | 1,024 elements, int64 | 1,825.0 | 639.9 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.1 | 95.0 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.5 | 292.0 | 2.85× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 833.5 | 292.0 | 2.85× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 987.5 | 345.9 | 2.85× faster |
| vstack | 3 elements | 1,165.4 | 408.1 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| operator.left shift | 3 elements | 270.4 | 94.2 | 2.87× faster |
| integer operator.bitwise or | 3 elements, int64 | 269.2 | 93.7 | 2.87× faster |
| operator.xor | 3 elements | 272.1 | 94.6 | 2.88× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 958.0 | 333.0 | 2.88× faster |
| operator.right shift | 3 elements | 268.5 | 93.2 | 2.88× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 958.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,292.0 | 792.0 | 2.89× faster |
| diff | 1,024 elements | 1,358.1 | 469.2 | 2.89× faster |
| around.decimals | 3 elements | 1,482.9 | 512.3 | 2.89× faster |
| Arguments: tobytes order | 512 × 3, float64 | 881.3 | 304.2 | 2.90× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,245.8 | 775.0 | 2.90× faster |
| integer operator.subtract | 3 elements, int64 | 267.3 | 91.9 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.0 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.0 | 2.91× faster |
| 2D vector unary plus | pre-existing rows | 242.8 | 83.3 | 2.91× faster |
| 3D vector unary plus | pre-existing rows | 244.3 | 83.6 | 2.92× faster |
| Array method: astype | 1,024 elements | 653.6 | 223.5 | 2.92× faster |
| integer operator.positive | 3 elements, int64 | 244.0 | 83.3 | 2.93× faster |
| Output reuse: stack | 8 × 3, float64 | 1,514.5 | 516.7 | 2.93× faster |
| stack | 1,024 elements | 1,604.3 | 547.1 | 2.93× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 239.8 | 81.7 | 2.94× faster |
| integer operator.add | 3 elements, int64 | 268.9 | 91.6 | 2.94× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,611.7 | 6,679.3 | 2.94× faster |
| integer operator.multiply | 3 elements, int64 | 272.9 | 92.9 | 2.94× faster |
| Output reuse: copysign | 8 × 3, float64 | 404.2 | 137.5 | 2.94× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,420.8 | 483.3 | 2.94× faster |
| Output reuse: not equal | 8 × 3, float64 | 416.7 | 141.6 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,187.5 | 2.95× faster |
| array equiv | 3 elements | 912.1 | 309.4 | 2.95× faster |
| Output reuse: less equal | 8 × 3, float64 | 418.7 | 141.7 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 958.0 | 2.96× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,958.0 | 1,000.0 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,312.5 | 4,500.0 | 2.96× faster |
| fliplr | 1,024 elements | 229.4 | 77.3 | 2.97× faster |
| Output reuse: less | 8 × 3, float64 | 420.8 | 141.7 | 2.97× faster |
| Output reuse: greater | 8 × 3, float64 | 420.8 | 141.7 | 2.97× faster |
| Output reuse: greater equal | 8 × 3, float64 | 420.8 | 141.7 | 2.97× faster |
| Output reuse: equal | 8 × 3, float64 | 420.9 | 141.7 | 2.97× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,462.5 | 491.6 | 2.97× faster |
| integer operator.invert | 3 elements, int64 | 241.0 | 81.0 | 2.98× faster |
| fliplr | 3 elements | 229.8 | 77.1 | 2.98× faster |
| Arguments: searchsorted right | 512 elements | 670.8 | 225.0 | 2.98× faster |
| integer operator.negative | 3 elements, int64 | 243.0 | 81.4 | 2.99× faster |
| integer operator.absolute | 3 elements, int64 | 242.2 | 81.0 | 2.99× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 334.0 | 2.99× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 334.0 | 2.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,375.0 | 4,459.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,250.0 | 2,083.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 812.5 | 270.5 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 270.5 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,646.0 | 4,208.5 | 3.00× faster |
| reshape | 3 elements | 417.3 | 138.8 | 3.01× faster |
| broadcast arrays | 3 elements | 735.0 | 244.4 | 3.01× faster |
| Array protocol: iter | 1,024 int64 elements | 19,844.2 | 6,598.0 | 3.01× faster |
| determinant | 32 × 32 | 4,816.2 | 1,599.2 | 3.01× faster |
| array | 1,024 elements | 20,036.5 | 6,652.9 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| linalg.det | 32 × 32 | 4,820.0 | 1,599.2 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,937.5 | 4,292.0 | 3.01× faster |
| Array method: max | 3 elements | 373.7 | 123.4 | 3.03× faster |
| broadcast arrays | 1,024 elements | 739.6 | 244.2 | 3.03× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,570.9 | 845.8 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,166.0 | 3.04× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 747.9 | 245.9 | 3.04× faster |
| random.rand | 3 elements | 348.3 | 114.4 | 3.04× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,833.3 | 602.1 | 3.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,056.2 | 3,958.3 | 3.05× faster |
| take | 1,024 elements | 2,942.5 | 964.8 | 3.05× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,654.2 | 541.7 | 3.05× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,762.5 | 1,556.2 | 3.06× faster |
| diag | 3 elements | 650.8 | 212.3 | 3.07× faster |
| Array method: min | 3 elements | 374.9 | 122.1 | 3.07× faster |
| Arguments: reshape copy | 8 × 3, float64 | 691.6 | 225.0 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 770.5 | 250.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| in-place bitwise xor | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,837.5 | 591.7 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,333.0 | 750.0 | 3.11× faster |
| Arguments: full like shape | 512 × 3, float64 | 979.2 | 314.6 | 3.11× faster |
| Arguments: index range | 8 × 3, float64 | 1,310.5 | 420.9 | 3.11× faster |
| eye | 32 × 32 | 949.2 | 304.2 | 3.12× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,652.1 | 529.2 | 3.12× faster |
| greater | 1,024 elements | 668.6 | 214.0 | 3.12× faster |
| Arguments: unique equal nan | 512 elements | 7,450.0 | 2,383.4 | 3.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 959.0 | 3.13× faster |
| less | 1,024 elements | 668.7 | 213.6 | 3.13× faster |
| equal | 1,024 elements | 667.5 | 213.2 | 3.13× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 916.0 | 292.0 | 3.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,270.5 | 1,042.0 | 3.14× faster |
| variable-count repeat | 8 elements, float64, reversed | 916.5 | 292.0 | 3.14× faster |
| not equal | 1,024 elements | 668.5 | 212.9 | 3.14× faster |
| variable-count repeat | 8 elements, int64, reversed | 917.0 | 292.0 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 292.0 | 3.14× faster |
| less equal | 1,024 elements | 669.1 | 213.0 | 3.14× faster |
| greater equal | 1,024 elements | 668.7 | 212.8 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 583.0 | 3.14× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 950.0 | 302.1 | 3.14× faster |
| flatnonzero | 3 elements | 582.3 | 185.0 | 3.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.0 | 1,042.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.5 | 250.0 | 3.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 959.0 | 3.17× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 959.0 | 3.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 959.0 | 3.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.0 | 958.0 | 3.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.8 | 683.3 | 3.18× faster |
| sort | 3 elements, non-monotonic | 524.8 | 165.0 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,458.0 | 458.0 | 3.18× faster |
| 3D vector negation | pre-existing rows | 244.2 | 76.7 | 3.18× faster |
| Arguments: ones like shape | 512 × 3, float64 | 962.5 | 302.1 | 3.19× faster |
| positive | 1,024 elements | 630.7 | 197.6 | 3.19× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 833.5 | 3.20× faster |
| 2D vector negation | pre-existing rows | 244.4 | 76.4 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 833.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 792.0 | 3.21× faster |
| Array method: prod | 3 elements | 447.9 | 139.4 | 3.21× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,167.0 | 3.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 959.0 | 3.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,241.7 | 695.9 | 3.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,125.0 | 3.22× faster |
| frombuffer.offset | 1,024 elements | 322.1 | 99.6 | 3.23× faster |
| hstack | 1,024 elements | 1,160.6 | 358.8 | 3.23× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 792.0 | 3.24× faster |
| frombuffer.offset | 3 elements | 322.3 | 99.6 | 3.24× faster |
| int64 | scalar 1,024 | 189.8 | 58.5 | 3.24× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,195.8 | 675.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.5 | 3.26× faster |
| array equiv | 1,024 elements | 1,372.9 | 421.7 | 3.26× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 792.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 452.9 | 138.7 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 458.0 | 3.28× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,025.0 | 312.5 | 3.28× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 292.0 | 3.28× faster |
| int64 | scalar 3 | 190.2 | 57.9 | 3.28× faster |
| Output reuse: clip | 8 × 3, float64 | 1,218.8 | 370.9 | 3.29× faster |
| moveaxis | 16 × 64 | 1,557.3 | 473.8 | 3.29× faster |
| array equal | 3 elements | 780.6 | 236.7 | 3.30× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 833.0 | 3.30× faster |
| Output reuse: argmin | 8 × 3, float64 | 620.8 | 187.5 | 3.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,791.5 | 541.0 | 3.31× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,170.8 | 1,558.4 | 3.32× faster |
| cumprod | 1,024 elements | 4,532.6 | 1,365.5 | 3.32× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,521.0 | 458.0 | 3.32× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,937.5 | 583.0 | 3.32× faster |
| Array protocol: repr | 1,024 int64 elements | 14,169.2 | 4,260.0 | 3.33× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,677.0 | 804.2 | 3.33× faster |
| intp | scalar 3 | 192.3 | 57.7 | 3.33× faster |
| intp | scalar 1,024 | 193.1 | 57.9 | 3.34× faster |
| moveaxis | 1 × 3 | 1,576.0 | 472.5 | 3.34× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 1,042.0 | 3.34× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,209.0 | 958.0 | 3.35× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.0 | 583.5 | 3.36× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,170.8 | 2,133.3 | 3.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 792.0 | 3.37× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 458.0 | 3.37× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| Array protocol: iter | 3 int64 elements | 421.1 | 125.0 | 3.37× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 791.5 | 3.37× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,195.8 | 2,131.3 | 3.38× faster |
| Output reuse: argmax | 8 × 3, float64 | 633.3 | 187.5 | 3.38× faster |
| eye | 2 × 2 | 659.8 | 195.0 | 3.38× faster |
| rollaxis | 1 × 3 | 388.3 | 114.6 | 3.39× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 792.0 | 3.39× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 792.0 | 3.39× faster |
| all | 1,024 elements | 1,473.0 | 433.9 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,875.0 | 1,729.5 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 708.0 | 208.0 | 3.40× faster |
| rollaxis | 16 × 64 | 389.6 | 114.4 | 3.41× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,917.0 | 562.5 | 3.41× faster |
| ix  | 1,024 elements | 1,288.5 | 377.6 | 3.41× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,218.8 | 1,529.2 | 3.41× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.0 | 500.0 | 3.42× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,775.0 | 1,391.7 | 3.43× faster |
| full | 1,024 elements | 636.3 | 185.4 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,292.0 | 1,833.0 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,292.0 | 959.0 | 3.43× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,187.5 | 345.9 | 3.43× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,248.0 | 654.2 | 3.44× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 145.5 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.5 | 1,042.0 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,958.5 | 1,729.5 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,896.0 | 1,708.0 | 3.45× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,352.1 | 7,616.6 | 3.46× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,125.0 | 325.0 | 3.46× faster |
| in-place power | 3 elements | 291.0 | 84.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 541.0 | 3.47× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,291.6 | 7,583.4 | 3.47× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,377.1 | 7,879.1 | 3.47× faster |
| clip | 1,024 elements | 1,906.5 | 548.6 | 3.48× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,229.0 | 1,791.5 | 3.48× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,431.2 | 7,883.3 | 3.48× faster |
| logical or | 1,024 elements | 1,060.3 | 304.5 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,812.0 | 1,667.0 | 3.49× faster |
| Array method: any | 3 elements | 727.9 | 208.7 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,250.0 | 1,791.5 | 3.49× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,466.7 | 7,579.2 | 3.49× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,583.3 | 7,612.5 | 3.49× faster |
| trace | 32 × 32 | 694.6 | 198.5 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,875.0 | 1,104.5 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,291.5 | 1,791.0 | 3.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,875.0 | 1,666.0 | 3.53× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,708.3 | 7,854.2 | 3.53× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,209.0 | 625.0 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,834.0 | 1,645.5 | 3.55× faster |
| Output reuse: not equal | 512 × 3, float64 | 975.0 | 275.0 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,209.0 | 1,750.0 | 3.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 458.0 | 3.55× faster |
| ix  | 3 elements | 1,288.0 | 362.2 | 3.56× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,995.8 | 7,858.3 | 3.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.8 | 279.2 | 3.57× faster |
| array equal | 1,024 elements | 1,245.6 | 349.0 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,083.5 | 583.0 | 3.57× faster |
| diff | 3 elements | 1,141.0 | 319.2 | 3.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,083.0 | 1,417.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,083.5 | 1,417.0 | 3.59× faster |
| divmod | 3 elements | 606.8 | 169.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,541.5 | 1,541.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 417.0 | 3.60× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 625.0 | 3.60× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 625.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,562.5 | 433.3 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,562.5 | 1,542.0 | 3.61× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,958.0 | 542.0 | 3.61× faster |
| Arguments: index tuple | 8 × 3, float64 | 979.2 | 270.9 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,737.5 | 1,308.3 | 3.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,812.5 | 500.0 | 3.62× faster |
| full like | 1,024 elements | 738.3 | 202.7 | 3.64× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,542.0 | 1,792.0 | 3.65× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,542.0 | 1,792.0 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.0 | 1,208.0 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,958.0 | 1,625.0 | 3.67× faster |
| Output reuse: greater | 512 × 3, float64 | 979.1 | 266.7 | 3.67× faster |
| Arguments: index tuple | 512 × 3, float64 | 979.2 | 266.7 | 3.67× faster |
| Output reuse: less equal | 512 × 3, float64 | 966.7 | 262.5 | 3.68× faster |
| trace | 1 × 3 | 684.4 | 185.8 | 3.68× faster |
| identity | 32 × 32 | 1,210.8 | 328.7 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,917.0 | 1,604.5 | 3.69× faster |
| Arguments: astype dtype | 512 × 3, float64 | 891.7 | 241.6 | 3.69× faster |
| Output reuse: amax | 512 × 3, float64 | 6,654.2 | 1,800.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 417.0 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,521.0 | 1,750.0 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,542.0 | 1,750.0 | 3.74× faster |
| meshgrid | two 32-element vectors | 6,362.1 | 1,696.9 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,625.0 | 1,500.0 | 3.75× faster |
| isneginf | 1,024 elements | 1,150.6 | 306.7 | 3.75× faster |
| Output reuse: equal | 512 × 3, float64 | 970.8 | 258.4 | 3.76× faster |
| Output reuse: greater equal | 512 × 3, float64 | 970.8 | 258.4 | 3.76× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,056.3 | 1,872.9 | 3.77× faster |
| Output reuse: less | 512 × 3, float64 | 975.0 | 258.4 | 3.77× faster |
| take | 3 elements | 603.3 | 159.6 | 3.78× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,877.1 | 495.9 | 3.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,704.1 | 450.0 | 3.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,208.0 | 583.0 | 3.79× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,875.0 | 1,541.0 | 3.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 458.0 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 458.0 | 3.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,666.5 | 959.0 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,916.0 | 500.0 | 3.83× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,271.0 | 1,625.0 | 3.86× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,800.0 | 3,316.6 | 3.86× faster |
| ones | 1,024 elements | 736.9 | 190.1 | 3.88× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,493.7 | 1,416.7 | 3.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,583.0 | 666.0 | 3.88× faster |
| Output reuse: prod | 512 × 3, float64 | 3,845.9 | 991.6 | 3.88× faster |
| expand dims | 1,024 elements | 912.1 | 235.0 | 3.88× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,502.1 | 1,416.7 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,312.5 | 1,625.0 | 3.88× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,556.2 | 400.0 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,250.0 | 1,604.5 | 3.90× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,575.0 | 404.2 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 500.0 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 500.0 | 3.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,083.0 | 1,042.0 | 3.92× faster |
| ravel multi index | 3 elements | 602.1 | 153.5 | 3.92× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,116.6 | 283.4 | 3.94× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 666.0 | 3.94× faster |
| broadcast shapes | 3 elements | 738.8 | 187.1 | 3.95× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,287.5 | 829.2 | 3.96× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 518.4 | 130.7 | 3.97× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 543.1 | 136.9 | 3.97× faster |
| expand dims | 3 elements | 928.1 | 233.5 | 3.97× faster |
| stack | 3 elements | 1,252.8 | 314.7 | 3.98× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,666.0 | 417.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,666.0 | 667.0 | 4.00× faster |
| round | 1,024 elements | 780.1 | 195.1 | 4.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 667.0 | 4.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 667.0 | 4.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 667.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 666.0 | 166.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 666.0 | 166.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 666.5 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,875.0 | 1,458.0 | 4.03× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,343.7 | 829.2 | 4.03× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,520.5 | 625.0 | 4.03× faster |
| broadcast shapes | 1,024 elements | 755.4 | 186.5 | 4.05× faster |
| 2D vector addition | indexed row, tuple as left operand | 527.4 | 130.1 | 4.05× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 523.8 | 129.1 | 4.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,895.5 | 959.0 | 4.06× faster |
| cross | 1,024 × 3 | 14,980.4 | 3,685.1 | 4.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,542.0 | 625.0 | 4.07× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 520.2 | 127.7 | 4.07× faster |
| around | 1,024 elements | 813.1 | 199.6 | 4.07× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,668.7 | 408.4 | 4.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,792.0 | 1,417.0 | 4.09× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 520.4 | 127.1 | 4.09× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.8 | 128.0 | 4.11× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 525.0 | 127.8 | 4.11× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 375.0 | 4.11× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,666.7 | 404.2 | 4.12× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,583.5 | 625.0 | 4.13× faster |
| 3D vector addition | indexed row, tuple as left operand | 550.0 | 132.7 | 4.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 833.0 | 4.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 833.0 | 4.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 833.0 | 4.15× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 779.1 | 187.5 | 4.16× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,879.2 | 691.6 | 4.16× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 544.0 | 130.4 | 4.17× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 548.1 | 131.2 | 4.18× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 514.5 | 123.0 | 4.18× faster |
| cumsum | 1,024 elements | 4,469.0 | 1,068.1 | 4.18× faster |
| Arguments: searchsorted right | 8 elements | 662.5 | 158.3 | 4.19× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 175,808.3 | 41,900.0 | 4.20× faster |
| Arguments: take clip | 512 × 3, float64 | 4,479.1 | 1,062.5 | 4.22× faster |
| 3D vector addition | indexed row, tuple as right operand | 547.9 | 129.7 | 4.22× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,266.7 | 1,483.4 | 4.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,645.5 | 625.0 | 4.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,646.0 | 625.0 | 4.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,118.8 | 500.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 549.6 | 129.6 | 4.24× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,068.8 | 487.5 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 709.0 | 167.0 | 4.25× faster |
| integer true divide | 3 elements, int64 | 537.2 | 126.5 | 4.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,416.0 | 333.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.5 | 333.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.5 | 333.0 | 4.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,500.0 | 1,291.0 | 4.26× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 546.0 | 128.1 | 4.26× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| Array method: sum | 3 elements | 378.7 | 88.3 | 4.29× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 417.0 | 4.30× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 538.5 | 125.3 | 4.30× faster |
| identity | 2 × 2 | 904.4 | 210.4 | 4.30× faster |
| integer divide | 3 elements, int64 | 543.5 | 126.4 | 4.30× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,666.6 | 387.5 | 4.30× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,041.0 | 937.5 | 4.31× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,417.0 | 792.0 | 4.31× faster |
| Arguments: ones like shape | 8 × 3, float64 | 812.5 | 187.5 | 4.33× faster |
| Output reuse: take | 512 × 3, float64 | 3,939.6 | 908.3 | 4.34× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 792.0 | 4.34× faster |
| Array method: mean | 1,024 elements | 1,407.3 | 324.0 | 4.34× faster |
| interp.unordered | 3 elements | 509.0 | 117.1 | 4.35× faster |
| array split | 1,024 elements | 3,524.2 | 810.4 | 4.35× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,270.5 | 292.0 | 4.35× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 137.5 | 4.36× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,189.5 | 270.8 | 4.39× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 806.2 | 183.4 | 4.40× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,158.3 | 945.8 | 4.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,667.0 | 834.0 | 4.40× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,179.1 | 266.6 | 4.42× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,083.3 | 470.9 | 4.42× faster |
| Arguments: full like shape | 8 × 3, float64 | 831.2 | 187.5 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,667.0 | 375.0 | 4.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 833.0 | 4.45× faster |
| interp | 3 elements | 513.3 | 115.2 | 4.46× faster |
| split | 1,024 elements | 3,866.5 | 866.7 | 4.46× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,395.8 | 312.5 | 4.47× faster |
| broadcast to | 1,024 elements | 1,364.2 | 305.2 | 4.47× faster |
| broadcast to | 3 elements | 1,368.3 | 305.6 | 4.48× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,500.0 | 333.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 166.5 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,312.5 | 291.0 | 4.51× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.0 | 312.5 | 4.53× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 312.5 | 4.53× faster |
| integer operator.true divide | 3 elements, int64 | 539.6 | 118.7 | 4.55× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,962.5 | 1,091.6 | 4.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 750.0 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,333.0 | 292.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,521.0 | 1,209.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.5 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 291.5 | 4.57× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,354.1 | 295.9 | 4.58× faster |
| array split | 3 elements | 3,026.7 | 661.3 | 4.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,292.0 | 937.5 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| full | 3 elements | 469.6 | 102.3 | 4.59× faster |
| indices | 32 × 32 | 2,049.4 | 445.0 | 4.61× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 750.0 | 4.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 750.0 | 4.61× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,137.5 | 462.5 | 4.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 312.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 375.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,459.0 | 312.5 | 4.67× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,156.2 | 675.0 | 4.68× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,292.0 | 917.0 | 4.68× faster |
| meshgrid | two 3-element vectors | 5,808.5 | 1,240.4 | 4.68× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,770.9 | 1,445.9 | 4.68× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 292.0 | 4.71× faster |
| split | 3 elements | 3,374.6 | 715.4 | 4.72× faster |
| ones like | 1,024 elements | 864.8 | 183.1 | 4.72× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,375.0 | 291.0 | 4.73× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 440.1 | 93.1 | 4.73× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.0 | 167.0 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| where | 3 elements | 524.0 | 109.9 | 4.77× faster |
| 2D vector subtraction | existing row, tuple as left operand | 451.1 | 94.5 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,583.5 | 541.0 | 4.78× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| full like | 3 elements | 575.6 | 120.4 | 4.78× faster |
| zeros like: dtype=int | 512 elements | 816.7 | 170.8 | 4.78× faster |
| in-place bitwise xor | 3 elements | 500.0 | 104.5 | 4.78× faster |
| in-place right shift | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D vector addition | existing row, tuple as left operand | 456.5 | 95.4 | 4.79× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,141.7 | 445.8 | 4.80× faster |
| zeros like | 1,024 elements | 804.3 | 167.4 | 4.80× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 442.4 | 92.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,604.0 | 541.0 | 4.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 455.1 | 94.5 | 4.82× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,604.0 | 333.0 | 4.82× faster |
| 2D vector subtraction | existing row, tuple as right operand | 449.1 | 93.1 | 4.82× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,416.5 | 500.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 500.0 | 4.83× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,777.1 | 6,779.2 | 4.83× faster |
| matmul | 3 elements | 523.4 | 108.2 | 4.84× faster |
| isposinf | 1,024 elements | 1,484.4 | 306.7 | 4.84× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,881.3 | 1,008.3 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 833.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| zeros like: dtype=float | 512 elements | 812.5 | 166.7 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 451.9 | 92.5 | 4.89× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,666.5 | 750.0 | 4.89× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,667.0 | 750.0 | 4.89× faster |
| flatnonzero | 1,024 elements | 2,638.8 | 539.4 | 4.89× faster |
| vecdot | 3 elements | 470.2 | 96.0 | 4.90× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,162.5 | 6,768.7 | 4.90× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,250.0 | 459.0 | 4.90× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 466.0 | 95.0 | 4.91× faster |
| 3D vector addition | existing row, tuple as left operand | 479.7 | 97.7 | 4.91× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,458.0 | 500.0 | 4.92× faster |
| nonzero | 1,024 elements | 2,391.7 | 486.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,666.5 | 542.0 | 4.92× faster |
| 2D vector addition | existing row, tuple as right operand | 453.7 | 92.2 | 4.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 270.5 | 4.93× faster |
| std | 1,024 elements | 5,679.4 | 1,151.9 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 583.0 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| 3D vector subtraction | existing row, tuple as left operand | 476.4 | 96.2 | 4.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 479.5 | 4.95× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 479.3 | 96.2 | 4.98× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 467.8 | 93.8 | 4.99× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,245.9 | 450.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 584.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,187.5 | 437.5 | 5.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 474.3 | 94.8 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 291.5 | 5.01× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 541.0 | 5.01× faster |
| sum | 1,024 elements | 1,055.9 | 209.6 | 5.04× faster |
| 3D vector addition | existing row, tuple as right operand | 477.5 | 94.5 | 5.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,687.5 | 729.5 | 5.05× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 477.1 | 94.3 | 5.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 584.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,020.5 | 792.0 | 5.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,883.3 | 4,697.9 | 5.08× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,656.3 | 5,833.3 | 5.08× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,883.3 | 566.7 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,333.5 | 458.0 | 5.09× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,210.4 | 237.5 | 5.10× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,979.5 | 584.0 | 5.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.0 | 792.0 | 5.10× faster |
| repeat | 3 elements | 575.2 | 112.7 | 5.10× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,708.0 | 333.0 | 5.13× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,945.9 | 4,664.5 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,500.0 | 292.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,500.0 | 291.0 | 5.15× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,277.0 | 441.7 | 5.16× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 792.0 | 5.16× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,895.5 | 1,916.0 | 5.16× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,937.5 | 375.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 250.0 | 5.17× faster |
| integer operator.matmul | 3 elements, int64 | 494.8 | 95.5 | 5.18× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.0 | 417.0 | 5.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,167.0 | 417.0 | 5.20× faster |
| 2D vector cross product | pre-existing rows | 297.4 | 57.2 | 5.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 583.5 | 5.21× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,762.5 | 337.5 | 5.22× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,362.5 | 5,812.5 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 375.0 | 5.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 291.0 | 5.23× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 291.0 | 5.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,792.0 | 917.0 | 5.23× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 270.5 | 5.23× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,041.5 | 1,916.5 | 5.24× faster |
| rad2deg | 1,024 elements | 1,266.0 | 241.4 | 5.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,250.0 | 1,000.0 | 5.25× faster |
| Output reuse: logical xor | 8 × 3, float64 | 941.6 | 179.2 | 5.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 333.0 | 5.26× faster |
| Output reuse: logical and | 8 × 3, float64 | 941.7 | 179.1 | 5.26× faster |
| degrees | 1,024 elements | 1,270.9 | 241.5 | 5.26× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,504.2 | 4,647.9 | 5.27× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| Array method: all | 3 elements | 643.8 | 121.9 | 5.28× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 520.5 | 5.28× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,597.9 | 4,645.9 | 5.29× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 291.0 | 5.30× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,847.9 | 535.5 | 5.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,437.5 | 458.0 | 5.32× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 500.0 | 5.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,150.0 | 4,702.1 | 5.35× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 958.0 | 5.35× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,562.5 | 292.0 | 5.35× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| linspace: dtype=float64 | 512 samples | 3,014.6 | 558.3 | 5.40× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,352.1 | 4,683.3 | 5.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 500.0 | 5.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,354.5 | 250.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,625.0 | 1,037.5 | 5.42× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,431.3 | 4,675.0 | 5.44× faster |
| Array method: any | 1,024 elements | 1,144.4 | 209.4 | 5.47× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,535.4 | 279.2 | 5.50× faster |
| zeros like: dtype=float | 8 elements | 712.5 | 129.2 | 5.51× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,375.0 | 792.0 | 5.52× faster |
| zeros like: dtype=bool | 8 elements | 714.5 | 129.2 | 5.53× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,647.9 | 4,633.3 | 5.54× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,545.8 | 279.2 | 5.54× faster |
| zeros like: dtype=int | 8 elements | 716.7 | 129.2 | 5.55× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,429.2 | 437.5 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,616.5 | 650.6 | 5.56× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 584.0 | 5.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 583.0 | 5.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,020.5 | 541.5 | 5.58× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 314.5 | 5.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,042.0 | 541.0 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 458.0 | 5.64× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 520.5 | 5.64× faster |
| zeros like: dtype=bool | 512 elements | 754.1 | 133.4 | 5.65× faster |
| interp.unordered | 1,024 elements | 53,241.0 | 9,411.0 | 5.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| Output reuse: amin | 512 × 3, float64 | 6,639.6 | 1,168.8 | 5.68× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,604.5 | 458.0 | 5.69× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,402.1 | 770.8 | 5.71× faster |
| argmax | 3 elements | 616.2 | 107.5 | 5.73× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 500.0 | 5.75× faster |
| radians | 1,024 elements | 1,269.7 | 219.8 | 5.78× faster |
| Output reuse: sum | 8 × 3, float64 | 1,162.5 | 200.0 | 5.81× faster |
| Output reuse: logical or | 8 × 3, float64 | 945.8 | 162.5 | 5.82× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| argmin | 3 elements | 616.7 | 105.6 | 5.84× faster |
| deg2rad | 1,024 elements | 1,269.9 | 217.4 | 5.84× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 875.0 | 5.86× faster |
| argwhere | 1,024 elements | 3,769.0 | 640.1 | 5.89× faster |
| Array method: mean | 3 elements | 1,188.1 | 201.7 | 5.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 792.0 | 5.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,437.5 | 583.0 | 5.90× faster |
| tile | 1,024 elements | 1,906.5 | 323.3 | 5.90× faster |
| fabs | 1,024 elements | 1,295.0 | 219.6 | 5.90× faster |
| Output reuse: isneginf | 8 × 3, float64 | 812.5 | 137.5 | 5.91× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,208.0 | 542.0 | 5.92× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place left shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,168.8 | 529.2 | 5.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 583.0 | 6.00× faster |
| inner | 3 elements | 473.5 | 78.5 | 6.03× faster |
| unique: return index | 512 elements | 13,716.6 | 2,272.9 | 6.03× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,391.7 | 395.9 | 6.04× faster |
| operator.matmul | 3 elements | 514.2 | 84.8 | 6.06× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,491.7 | 410.5 | 6.07× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,520.5 | 250.0 | 6.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.0 | 375.0 | 6.11× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,547.9 | 416.7 | 6.11× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,854.0 | 792.0 | 6.13× faster |
| searchsorted | 3 elements | 585.2 | 95.2 | 6.15× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,597.9 | 420.9 | 6.17× faster |
| Output reuse: prod | 8 × 3, float64 | 1,137.5 | 183.3 | 6.21× faster |
| argsort | 3 elements, non-monotonic | 733.1 | 117.9 | 6.22× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,645.9 | 264.5 | 6.22× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,116.7 | 179.2 | 6.23× faster |
| hstack | 3 elements | 831.6 | 133.4 | 6.23× faster |
| around | 3 elements | 617.7 | 98.7 | 6.26× faster |
| allclose | 1,024 elements | 10,639.8 | 1,668.3 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.0 | 416.0 | 6.41× faster |
| linspace: dtype=int64 | 512 samples | 3,775.0 | 587.5 | 6.43× faster |
| Output reuse: amax | 8 × 3, float64 | 1,233.3 | 191.6 | 6.44× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,533.3 | 237.5 | 6.46× faster |
| mean | 1,024 elements | 1,582.7 | 243.8 | 6.49× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 417.0 | 6.49× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.6 | 270.9 | 6.52× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 209.0 | 6.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.5 | 6.59× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,020.5 | 458.0 | 6.59× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,375.0 | 208.0 | 6.61× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 945.8 | 141.7 | 6.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,062.5 | 458.0 | 6.69× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 416.0 | 6.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,959.0 | 291.0 | 6.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,083.5 | 458.0 | 6.73× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,333.0 | 792.0 | 6.73× faster |
| unique: return index | 8 elements | 2,666.6 | 395.9 | 6.74× faster |
| diagflat | 32 elements | 2,489.8 | 369.2 | 6.74× faster |
| ones | 3 elements | 547.1 | 81.1 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 3D vector dot product | pre-existing rows | 380.6 | 56.0 | 6.80× faster |
| dot | 3 elements | 380.8 | 56.0 | 6.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: all | 8 × 3, float64 | 1,172.9 | 170.9 | 6.86× faster |
| 2D vector dot product | pre-existing rows | 380.5 | 55.2 | 6.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 417.0 | 6.89× faster |
| ones like | 3 elements | 686.9 | 99.6 | 6.90× faster |
| Output reuse: any | 8 × 3, float64 | 1,179.2 | 170.8 | 6.90× faster |
| Output reuse: amin | 8 × 3, float64 | 1,239.5 | 179.2 | 6.92× faster |
| Arguments: unique options | 512 elements | 20,439.6 | 2,954.1 | 6.92× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,312.5 | 334.0 | 6.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.5 | 209.0 | 6.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,042.0 | 292.0 | 6.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| isclose | 1,024 elements | 9,672.9 | 1,362.5 | 7.10× faster |
| round | 3 elements | 604.0 | 85.0 | 7.11× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,083.0 | 292.0 | 7.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,270.5 | 458.0 | 7.14× faster |
| linspace: dtype=int64 | 8 samples | 3,004.2 | 418.7 | 7.18× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,312.5 | 459.0 | 7.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,709.0 | 375.0 | 7.22× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,792.0 | 1,625.0 | 7.26× faster |
| nansum | 1,024 elements, finite/NaN | 4,175.6 | 575.0 | 7.26× faster |
| linspace: dtype=bool | 512 samples | 3,420.9 | 470.8 | 7.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,041.5 | 416.5 | 7.30× faster |
| outer | 3 elements | 1,065.8 | 144.8 | 7.36× faster |
| Output reuse: all | 512 × 3, float64 | 4,831.3 | 654.2 | 7.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 13,039.6 | 1,762.5 | 7.40× faster |
| squared length | 3 elements | 399.0 | 53.6 | 7.44× faster |
| cumsum | 3 elements | 841.9 | 112.7 | 7.47× faster |
| 3D vector squared length | pre-existing rows | 401.0 | 53.6 | 7.48× faster |
| linspace: dtype=float64 | 8 samples | 2,589.6 | 345.8 | 7.49× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,125.0 | 417.0 | 7.49× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,745.8 | 1,700.0 | 7.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,735.4 | 1,693.8 | 7.52× faster |
| 2D vector squared length | pre-existing rows | 400.3 | 53.0 | 7.55× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,045.9 | 137.5 | 7.61× faster |
| random.uniform | 3 elements | 1,062.1 | 138.8 | 7.65× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,147.9 | 150.0 | 7.65× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 375.0 | 7.67× faster |
| Arguments: interp period | 8 elements | 5,454.2 | 708.3 | 7.70× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,525.0 | 197.9 | 7.71× faster |
| outer | 1,024 elements | 8,298.3 | 1,071.9 | 7.74× faster |
| Array protocol: contains | 1,024 int64 elements | 1,161.9 | 149.1 | 7.79× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,293.8 | 2,725.0 | 7.81× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,270.5 | 417.0 | 7.84× faster |
| prod | 3 elements | 836.3 | 103.7 | 8.06× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,687.5 | 208.0 | 8.11× faster |
| isneginf | 3 elements | 795.4 | 97.9 | 8.12× faster |
| vector norm: ord=1, axis=0 | 8 elements | 983.4 | 120.9 | 8.13× faster |
| Arguments: index memoryview | 8 × 3, float64 | 983.3 | 120.8 | 8.14× faster |
| unique: axis=0, return counts | 512 × 2 | 129,627.0 | 15,895.9 | 8.15× faster |
| zeros like | 3 elements | 639.8 | 77.7 | 8.23× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,650.0 | 200.0 | 8.25× faster |
| linspace: endpoint=False | 512 samples | 2,666.7 | 322.9 | 8.26× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,656.3 | 200.0 | 8.28× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,750.0 | 1,417.0 | 8.29× faster |
| diagflat | 3 elements | 2,193.7 | 264.2 | 8.30× faster |
| 3D vector squared distance | pre-existing rows | 642.6 | 77.3 | 8.31× faster |
| Output reuse: any | 512 × 3, float64 | 4,172.9 | 500.0 | 8.35× faster |
| indices | 2 × 2 | 1,485.0 | 177.9 | 8.35× faster |
| squared distance | 3 elements | 643.0 | 76.7 | 8.38× faster |
| any | 3 elements | 1,099.0 | 131.0 | 8.39× faster |
| ptp | 3 elements | 1,310.8 | 156.0 | 8.40× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,454.1 | 647.9 | 8.42× faster |
| linspace: retstep=True | 512 samples | 2,879.2 | 341.7 | 8.43× faster |
| linspace: dtype=bool | 8 samples | 2,760.4 | 325.0 | 8.49× faster |
| 2D vector squared distance | pre-existing rows | 643.2 | 74.5 | 8.63× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,118.8 | 129.1 | 8.67× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,220.9 | 137.5 | 8.88× faster |
| linspace: retstep=True | 8 samples | 2,445.8 | 275.0 | 8.89× faster |
| unique: axis=0, return index | 512 × 2 | 137,102.1 | 15,341.7 | 8.94× faster |
| linspace: endpoint=False | 8 samples | 2,243.7 | 250.0 | 8.97× faster |
| cumprod | 3 elements | 854.2 | 94.2 | 9.07× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 144,854.1 | 15,972.9 | 9.07× faster |
| interp.periodic | 3 elements | 5,305.4 | 574.6 | 9.23× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,195.9 | 129.2 | 9.26× faster |
| 3D vector distance | pre-existing rows | 967.5 | 103.1 | 9.38× faster |
| distance | 3 elements | 969.6 | 103.1 | 9.40× faster |
| linspace | 1,024 elements | 3,011.8 | 313.3 | 9.61× faster |
| amax | 3 elements | 835.9 | 86.4 | 9.67× faster |
| 2D vector distance | pre-existing rows | 967.4 | 99.8 | 9.69× faster |
| sum | 3 elements | 865.3 | 88.9 | 9.73× faster |
| amin | 3 elements | 837.3 | 85.2 | 9.83× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,191.7 | 222.9 | 9.83× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,212.5 | 225.0 | 9.83× faster |
| roll | 1,024 elements | 3,476.0 | 346.5 | 10.03× faster |
| clip | 3 elements | 1,167.9 | 114.8 | 10.17× faster |
| isposinf | 3 elements | 1,012.1 | 97.5 | 10.38× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,146.0 | 583.0 | 10.54× faster |
| Output reuse: mean | 8 × 3, float64 | 2,120.9 | 200.0 | 10.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,209.0 | 583.0 | 10.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,271.0 | 583.0 | 10.76× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,664.5 | 154.2 | 10.79× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,464.5 | 683.3 | 10.92× faster |
| random.randint | 3 elements | 2,211.0 | 201.9 | 10.95× faster |
| mean | 3 elements | 1,366.5 | 123.5 | 11.06× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 209.0 | 11.16× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,521.0 | 583.0 | 11.19× faster |
| 3D vector length (norm) | pre-existing rows | 690.4 | 61.7 | 11.19× faster |
| linalg.norm | 3 elements | 690.5 | 61.7 | 11.19× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,542.0 | 583.0 | 11.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,563.0 | 583.0 | 11.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,604.0 | 583.0 | 11.33× faster |
| nansum | 3 elements, finite/NaN | 2,086.9 | 183.8 | 11.35× faster |
| 2D vector length (norm) | pre-existing rows | 689.8 | 60.7 | 11.36× faster |
| any | 1,024 elements | 1,500.0 | 131.5 | 11.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,250.0 | 542.0 | 11.53× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,417.0 | 208.0 | 11.62× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,906.2 | 1,225.0 | 12.17× faster |
| all | 3 elements | 1,062.9 | 85.8 | 12.39× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,512.5 | 120.8 | 12.52× faster |
| linalg.det | 3 × 3 | 1,407.0 | 109.9 | 12.80× faster |
| determinant | 3 × 3 | 1,420.0 | 109.9 | 12.92× faster |
| unique: return counts | 8 elements | 4,493.8 | 345.9 | 12.99× faster |
| Output reuse: var | 8 × 3, float64 | 5,091.7 | 391.6 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,958.5 | 458.0 | 13.01× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,000.0 | 458.0 | 13.10× faster |
| roll | 3 elements | 3,278.1 | 249.2 | 13.15× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,333.4 | 175.0 | 13.33× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,579.1 | 191.7 | 13.45× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,747.9 | 570.8 | 13.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,250.0 | 458.0 | 13.65× faster |
| argwhere | 3 elements | 1,276.6 | 93.3 | 13.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,292.0 | 458.0 | 13.74× faster |
| Output reuse: std | 8 × 3, float64 | 5,393.7 | 387.5 | 13.92× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,833.5 | 417.0 | 13.99× faster |
| tile | 3 elements | 1,632.7 | 116.2 | 14.05× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,879.1 | 133.3 | 14.10× faster |
| linspace | 3 elements | 2,315.3 | 162.2 | 14.27× faster |
| Arguments: unique equal nan | 8 elements | 4,422.9 | 308.4 | 14.34× faster |
| normalize | 3 elements | 1,109.1 | 76.9 | 14.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,021.0 | 417.0 | 14.44× faster |
| 3D vector normalization | pre-existing rows | 1,124.1 | 77.0 | 14.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,167.0 | 417.0 | 14.79× faster |
| 2D vector normalization | pre-existing rows | 1,121.8 | 75.4 | 14.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,250.0 | 417.0 | 14.99× faster |
| Arguments: unique options | 8 elements | 7,612.5 | 506.3 | 15.04× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,042.0 | 333.0 | 15.14× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,062.5 | 333.0 | 15.20× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,908.4 | 450.0 | 15.35× faster |
| nanmax | 3 elements, finite/NaN | 1,524.0 | 94.0 | 16.21× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,808.3 | 1,694.4 | 16.41× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,347.9 | 325.0 | 16.46× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,521.0 | 333.0 | 16.58× faster |
| Arguments: var correction | 8 × 3, float64 | 5,204.2 | 312.5 | 16.65× faster |
| nanmin | 3 elements, finite/NaN | 1,529.6 | 91.3 | 16.75× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,645.5 | 333.0 | 16.95× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,708.5 | 333.0 | 17.14× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,170.8 | 300.0 | 17.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,792.0 | 333.0 | 17.39× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,595.8 | 320.8 | 17.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,813.0 | 333.0 | 17.46× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,833.5 | 333.5 | 17.49× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,508.3 | 295.9 | 18.62× faster |
| Arguments: std correction | 8 × 3, float64 | 5,520.8 | 295.8 | 18.66× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,468.7 | 700.0 | 19.24× faster |
| Array protocol: contains | 3 int64 elements | 970.7 | 50.4 | 19.26× faster |
| unique | 3 elements | 3,625.5 | 182.5 | 19.87× faster |
| std | 3 elements | 4,738.1 | 189.6 | 24.99× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,062.5 | 600.0 | 26.77× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,928.3 | 1,318.3 | 28.77× faster |
| unique: axis=0, return index | 8 × 2 | 13,252.1 | 437.5 | 30.29× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,270.9 | 595.9 | 30.66× faster |
| unique: axis=0, return counts | 8 × 2 | 14,800.0 | 437.5 | 33.83× faster |
| isclose | 3 elements | 7,386.7 | 216.5 | 34.12× faster |
| allclose | 3 elements | 8,329.0 | 122.7 | 67.88× faster |
| 3D vector cross product | pre-existing rows | 9,543.1 | 81.5 | 117.09× faster |
| cross | 3 elements | 9,624.0 | 81.7 | 117.80× faster |
| Array protocol: repr | 3 int64 elements | 9,997.5 | 80.8 | 123.73× faster |
| coplanar | 4 points | 11,805.4 | 49.0 | 240.93× faster |
| coplanar | 1,024 points | 694,291.9 | 1,082.5 | 641.38× faster |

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

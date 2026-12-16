# nvarray common-path full benchmark (arm64, darwin)

**2026-12-15 20:32 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1962/1997**
Median nvarray vs NumPy: **2.75× faster** · Average nvarray vs NumPy: **4.29× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| random.randint **NumPy wins** | 1,024 elements | 8,440.0 | 14,646.7 | 1.74× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,794.6 | 5,871.5 | 1.55× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,667.0 | 11,375.0 | 1.31× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,709.0 | 11,334.0 | 1.30× slower |
| Array method: max **NumPy wins** | 1,024 elements | 474.5 | 581.0 | 1.22× slower |
| Array method: min **NumPy wins** | 1,024 elements | 475.4 | 580.1 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 11,084.0 | 1.21× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 808.3 | 970.9 | 1.20× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,167.0 | 10,875.0 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 11,208.0 | 1.18× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,102.7 | 5,907.9 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,084.0 | 11,208.0 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,916.5 | 10,958.0 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,959.0 | 9,625.0 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 9,666.0 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,917.0 | 9,500.0 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,958.0 | 9,500.0 | 1.06× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 2,291.0 | 1.06× slower |
| fmin.different **NumPy wins** | 1,024 elements | 482.7 | 509.2 | 1.05× slower |
| fmin **NumPy wins** | 1,024 elements | 508.3 | 531.5 | 1.05× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,108.4 | 8,470.9 | 1.04× slower |
| fmax **NumPy wins** | 1,024 elements | 509.2 | 531.7 | 1.04× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 2,270.5 | 1.03× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,584.0 | 10,791.0 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,229.5 | 2,270.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 59.4 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.2 | 59.8 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,689.3 | 7,758.1 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,689.1 | 7,757.6 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 58.7 | 59.2 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 59.0 | 59.2 | 1.00× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,208.5 | 13,250.0 | 1.00× slower |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 2,250.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,708.0 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,029.2 | 9,966.7 | 1.01× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,760.5 | 6,691.7 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,833.5 | 11,709.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,354.5 | 13,208.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,084.0 | 21,834.0 | 1.01× faster |
| Array protocol: reversed | 3 int64 elements | 201.2 | 198.9 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,675.0 | 10,531.2 | 1.01× faster |
| maximum | 1,024 elements | 503.9 | 496.7 | 1.01× faster |
| minimum | 1,024 elements | 504.5 | 496.2 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 9,958.0 | 1.02× faster |
| arctan2 | 1,024 elements | 6,836.0 | 6,720.9 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 12,084.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,292.0 | 21,854.5 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,664.6 | 6,533.3 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,112.5 | 11,870.8 | 1.02× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,229.1 | 6,095.8 | 1.02× faster |
| arcsinh | 1,024 elements | 7,266.2 | 7,082.5 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,479.0 | 13,125.0 | 1.03× faster |
| true divide | 1,024 elements | 491.4 | 478.1 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 13,208.0 | 1.03× faster |
| divide | 1,024 elements | 491.9 | 478.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.0 | 12,333.0 | 1.03× faster |
| arcsin | 1,024 elements | 4,511.0 | 4,375.0 | 1.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,495.8 | 5,325.0 | 1.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,770.5 | 9,458.0 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 11,729.0 | 1.03× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 9,458.5 | 1.04× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,306.3 | 3,187.5 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 10,000.0 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,334.0 | 9,958.0 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 9,459.0 | 1.04× faster |
| log1p | 1,024 elements | 4,583.5 | 4,401.3 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 220.0 | 211.2 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,166.0 | 8,792.0 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,604.5 | 9,208.5 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 9,208.0 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 8,958.5 | 1.05× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,470.8 | 3,316.6 | 1.05× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,845.8 | 5,558.3 | 1.05× faster |
| arccos | 1,024 elements | 4,181.5 | 3,969.8 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 7,792.0 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 7,229.5 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,458.0 | 8,000.0 | 1.06× faster |
| logical not | 1,024 elements | 649.8 | 614.5 | 1.06× faster |
| tan | 1,024 elements | 3,578.9 | 3,369.0 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.5 | 8,833.0 | 1.07× faster |
| sinh | 1,024 elements | 3,498.8 | 3,270.2 | 1.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,204.1 | 4,845.8 | 1.07× faster |
| arctan | 1,024 elements | 3,985.2 | 3,702.7 | 1.08× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,416.5 | 9,666.0 | 1.08× faster |
| Array method: tolist | 3 elements | 110.4 | 102.3 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 3,975.0 | 3,681.3 | 1.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 2,041.0 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 4,714.5 | 4,356.3 | 1.08× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,758.3 | 4,395.9 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.5 | 6,833.0 | 1.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,708.4 | 4,329.2 | 1.09× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| divmod | 1,024 elements | 5,217.0 | 4,782.4 | 1.09× faster |
| Output reuse: tan | 512 × 3, float64 | 4,545.9 | 4,164.6 | 1.09× faster |
| log10 | 1,024 elements | 3,575.0 | 3,256.3 | 1.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,666.0 | 8,792.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 833.0 | 1.10× faster |
| log2 | 1,024 elements | 3,303.7 | 2,986.2 | 1.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,542.0 | 1.11× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 8,458.5 | 1.11× faster |
| log | 1,024 elements | 3,249.4 | 2,930.8 | 1.11× faster |
| Array method: tolist | 1,024 elements | 12,002.9 | 10,812.9 | 1.11× faster |
| Output reuse: cos | 512 × 3, float64 | 3,775.0 | 3,400.0 | 1.11× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 8,025.0 | 7,225.0 | 1.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,270.5 | 2,042.0 | 1.11× faster |
| exp | 1,024 elements | 2,752.3 | 2,463.3 | 1.12× faster |
| expm1 | 1,024 elements | 3,233.7 | 2,893.5 | 1.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,395.5 | 9,292.0 | 1.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,584.0 | 9,458.5 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,579.8 | 46,778.1 | 1.12× faster |
| sin out | 512 elements | 1,779.2 | 1,562.5 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,929.4 | 51,533.1 | 1.14× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,204.1 | 1,052.0 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 67,381.2 | 58,860.4 | 1.14× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.0 | 6,542.0 | 1.15× faster |
| sin | 1,024 elements | 2,778.0 | 2,409.2 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,260.5 | 1,085.0 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,744.8 | 38,432.3 | 1.16× faster |
| cos | 1,024 elements | 2,854.9 | 2,449.7 | 1.17× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 500.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 153.1 | 131.0 | 1.17× faster |
| hypot | 1,024 elements | 2,281.3 | 1,949.9 | 1.17× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,525.0 | 1,300.0 | 1.17× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 833.4 | 708.4 | 1.18× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 833.3 | 708.3 | 1.18× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,208.0 | 1,875.0 | 1.18× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 2,084.0 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,458.0 | 2,084.0 | 1.18× faster |
| Output reuse: sqrt | 512 × 3, float64 | 766.7 | 650.0 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,459.0 | 2,083.5 | 1.18× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,459.0 | 2,083.0 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,695.9 | 7,329.2 | 1.19× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,387.5 | 2,850.0 | 1.19× faster |
| logical xor | 1,024 elements | 986.5 | 829.7 | 1.19× faster |
| floor divide | 1,024 elements | 5,168.1 | 4,345.0 | 1.19× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,320.8 | 5,312.5 | 1.19× faster |
| Output reuse: sin | 512 × 3, float64 | 3,775.0 | 3,166.7 | 1.19× faster |
| argmax | 1,024 elements | 1,296.0 | 1,084.8 | 1.19× faster |
| argmin | 1,024 elements | 1,299.6 | 1,085.8 | 1.20× faster |
| Arguments: array copy | 8 × 3, float64 | 110.4 | 91.6 | 1.21× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 89.6 | 1.21× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 89.6 | 1.21× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,791.0 | 6,437.5 | 1.21× faster |
| random.seed | seed value | 1,510.4 | 1,246.9 | 1.21× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,766.7 | 7,208.3 | 1.22× faster |
| Array method: transpose | 3 elements | 160.0 | 131.5 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.0 | 1,916.0 | 1.22× faster |
| Output reuse: stack | 512 × 3, float64 | 6,141.7 | 5,041.7 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,292.0 | 1,875.0 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,795.8 | 5,545.9 | 1.23× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 666.0 | 542.0 | 1.23× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 542.0 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: ravel | 3 elements | 97.2 | 78.4 | 1.24× faster |
| Array method: ravel | 1,024 elements | 97.2 | 78.4 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.0 | 136.5 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,768.3 | 1,419.8 | 1.25× faster |
| fromiter | 1,024 elements | 11,808.3 | 9,312.7 | 1.27× faster |
| right shift | 1,024 elements | 497.6 | 389.6 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 2,250.0 | 1.28× faster |
| Arguments: fromiter count | 512 Python integers | 6,112.5 | 4,779.2 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,292.0 | 1,791.5 | 1.28× faster |
| vecdot | 1,024 elements | 636.3 | 494.8 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,625.0 | 3,583.5 | 1.29× faster |
| mod | 1,024 elements | 5,239.3 | 4,055.3 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,583.5 | 3,542.0 | 1.29× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,387.5 | 1,070.8 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,979.0 | 2,291.5 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 416.0 | 1.30× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 416.0 | 1.30× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 416.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.4 | 103.3 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 542.0 | 416.0 | 1.30× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 1,854.5 | 1.30× faster |
| remainder | 1,024 elements | 5,259.5 | 4,031.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 2,291.0 | 1.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,958.0 | 2,250.0 | 1.31× faster |
| operator.right shift | 1,024 elements | 507.6 | 386.0 | 1.32× faster |
| logical and | 1,024 elements | 1,072.0 | 814.9 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,312.5 | 1,750.0 | 1.32× faster |
| Output reuse: arcsin | 8 × 3, float64 | 358.4 | 270.8 | 1.32× faster |
| Array method: reshape | 1,024 elements | 144.4 | 108.8 | 1.33× faster |
| concatenate | 3 elements | 402.3 | 302.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| Output reuse: square | 512 × 3, float64 | 445.8 | 333.3 | 1.34× faster |
| zeros | 1,024 elements | 239.2 | 178.6 | 1.34× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 441.7 | 329.2 | 1.34× faster |
| squeeze | 1 × 3 | 193.3 | 144.0 | 1.34× faster |
| Output reuse: square | 8 × 3, float64 | 258.3 | 191.7 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.5 | 1,792.0 | 1.35× faster |
| Output reuse: log1p | 8 × 3, float64 | 354.1 | 262.5 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,417.0 | 1,791.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,521.0 | 3,334.0 | 1.36× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 804.2 | 591.7 | 1.36× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 459.0 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,490.4 | 1,090.5 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,625.0 | 3,375.0 | 1.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,458.0 | 1,792.0 | 1.37× faster |
| Output reuse: arctan | 8 × 3, float64 | 337.5 | 245.8 | 1.37× faster |
| sqrt out | 512 elements | 429.2 | 312.5 | 1.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,860.5 | 11,545.9 | 1.37× faster |
| Output reuse: degrees | 8 × 3, float64 | 275.0 | 200.0 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,875.0 | 11,541.7 | 1.38× faster |
| ptp | 1,024 elements | 1,504.6 | 1,091.9 | 1.38× faster |
| Output reuse: sinh | 8 × 3, float64 | 333.3 | 241.7 | 1.38× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 816.6 | 591.6 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,417.0 | 1,750.0 | 1.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,750.0 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,152.1 | 11,627.0 | 1.39× faster |
| float64 | scalar 3 | 86.5 | 61.9 | 1.40× faster |
| float64 | scalar 1,024 | 86.7 | 61.9 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,167.0 | 833.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,125.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,125.0 | 1.41× faster |
| concatenate | 1,024 elements | 707.1 | 500.0 | 1.41× faster |
| Output reuse: arccos | 8 × 3, float64 | 347.9 | 245.9 | 1.41× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 2,145.5 | 1.42× faster |
| Output reuse: log | 8 × 3, float64 | 325.0 | 229.2 | 1.42× faster |
| Output reuse: right shift | 512 × 3, int64 | 662.5 | 466.6 | 1.42× faster |
| integer maximum | 1,024 elements, int64 | 512.7 | 359.8 | 1.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,750.0 | 3,333.0 | 1.43× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 1,666.0 | 1.43× faster |
| Output reuse: log2 | 8 × 3, float64 | 320.9 | 225.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.0 | 2,042.0 | 1.43× faster |
| integer minimum | 1,024 elements, int64 | 512.5 | 358.6 | 1.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 2,125.0 | 1.43× faster |
| Output reuse: log10 | 8 × 3, float64 | 329.2 | 229.2 | 1.44× faster |
| Output reuse: round | 512 × 3, float64 | 804.1 | 558.3 | 1.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 3,292.0 | 1.44× faster |
| Output reuse: logical not | 8 × 3, float64 | 270.9 | 187.5 | 1.44× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,084.0 | 750.0 | 1.45× faster |
| bincount | 1,024 elements | 1,549.6 | 1,068.3 | 1.45× faster |
| Output reuse: exp | 8 × 3, float64 | 312.5 | 214.5 | 1.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,625.0 | 3,167.0 | 1.46× faster |
| Output reuse: cos | 8 × 3, float64 | 316.7 | 216.6 | 1.46× faster |
| Output reuse: expm1 | 8 × 3, float64 | 329.1 | 225.0 | 1.46× faster |
| nvarray | 1,024 elements | 236.2 | 161.4 | 1.46× faster |
| Output reuse: trunc | 512 × 3, float64 | 445.8 | 304.1 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,042.0 | 1.47× faster |
| frombuffer.writable | 1,024 elements | 141.5 | 96.3 | 1.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 3,229.5 | 1.47× faster |
| atleast 1d | 3 elements | 162.1 | 110.2 | 1.47× faster |
| atleast 1d | 1,024 elements | 162.3 | 110.0 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 833.3 | 562.5 | 1.48× faster |
| frombuffer.writable | 3 elements | 142.9 | 96.3 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,605.3 | 1,078.9 | 1.49× faster |
| Output reuse: tan | 8 × 3, float64 | 329.2 | 220.8 | 1.49× faster |
| sqrt | 1,024 elements | 602.3 | 402.4 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,722.9 | 2,477.0 | 1.50× faster |
| flip | 1,024 elements | 269.8 | 179.4 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,056.8 | 1,366.7 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 166.0 | 1.51× faster |
| Output reuse: sign | 512 × 3, float64 | 1,041.7 | 691.6 | 1.51× faster |
| Output reuse: sin | 8 × 3, float64 | 320.9 | 212.5 | 1.51× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 1,792.0 | 1.51× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,709.0 | 1,792.0 | 1.51× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,209.0 | 1,458.0 | 1.52× faster |
| operator.floordiv | 1,024 elements | 1,627.5 | 1,074.0 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 379.2 | 250.0 | 1.52× faster |
| flip | 3 elements | 270.4 | 177.9 | 1.52× faster |
| Array method: reshape | 3 elements | 144.5 | 95.0 | 1.52× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 295.8 | 1.52× faster |
| Output reuse: rint | 512 × 3, float64 | 437.5 | 285.5 | 1.53× faster |
| repeat | 1,024 elements | 1,259.2 | 821.0 | 1.53× faster |
| Output reuse: floor | 512 × 3, float64 | 445.8 | 289.6 | 1.54× faster |
| in-place mod | 1,024 elements | 2,020.5 | 1,312.5 | 1.54× faster |
| integer divmod | 1,024 elements, int64 | 2,230.8 | 1,447.6 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,145.5 | 2,041.0 | 1.54× faster |
| operator.divmod | 1,024 elements | 2,248.0 | 1,458.4 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,084.0 | 2,000.0 | 1.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 1,459.0 | 1.54× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 291.7 | 1.54× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 291.7 | 1.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,458.0 | 1.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,458.0 | 1.54× faster |
| Arguments: fromiter count | 8 Python integers | 437.5 | 283.3 | 1.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,770.5 | 1,791.0 | 1.55× faster |
| sin out | 8 elements | 270.9 | 175.0 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.1 | 212.5 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| prod | 1,024 elements | 2,149.4 | 1,384.6 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| iterable | 1,024 elements | 93.3 | 59.8 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,459.0 | 7,312.5 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,812.5 | 1,792.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.5 | 292.0 | 1.57× faster |
| iterable | 3 elements | 93.3 | 59.4 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,708.5 | 5,542.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,854.0 | 7,542.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,541.0 | 2,250.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,229.5 | 1,416.5 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,541.5 | 2,250.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,542.0 | 2,250.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,291.5 | 2,083.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,292.0 | 2,083.0 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,708.0 | 5,500.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| Output reuse: fmin | 512 × 3, float64 | 833.3 | 525.0 | 1.59× faster |
| Output reuse: fmax | 512 × 3, float64 | 833.4 | 525.0 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,062.5 | 5,708.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,666.5 | 7,333.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 1,833.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,958.0 | 7,500.0 | 1.59× faster |
| empty | 1,024 elements | 142.8 | 89.5 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,062.5 | 5,667.0 | 1.60× faster |
| Output reuse: radians | 8 × 3, float64 | 277.1 | 173.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 2,000.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,084.0 | 1,292.0 | 1.61× faster |
| zeros | 3 elements | 121.8 | 75.5 | 1.61× faster |
| var | 1,024 elements | 5,151.5 | 3,192.9 | 1.61× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 1,625.0 | 1.62× faster |
| Output reuse: invert | 512 × 3, int64 | 437.5 | 270.8 | 1.62× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 541.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,458.0 | 7,083.5 | 1.62× faster |
| nvarray | 3 elements | 122.1 | 75.3 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,833.5 | 7,291.5 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,541.0 | 7,104.5 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 500.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,917.0 | 7,333.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,833.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,833.0 | 1.64× faster |
| Array method: flatten | 1,024 elements | 337.4 | 206.1 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 1,853.9 | 1,128.5 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,208.0 | 6,208.5 | 1.64× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 417.0 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,208.0 | 6,187.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,166.0 | 1,312.5 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,542.0 | 2,750.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 1,791.0 | 1.65× faster |
| Output reuse: trunc | 8 × 3, float64 | 262.5 | 158.3 | 1.66× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 920.8 | 554.2 | 1.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,541.0 | 6,334.0 | 1.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,645.5 | 6,395.5 | 1.66× faster |
| array | 3 elements | 222.1 | 133.2 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 834.0 | 500.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 834.0 | 500.0 | 1.67× faster |
| isfinite | 1,024 elements | 391.0 | 234.4 | 1.67× faster |
| var | 3 elements | 4,407.5 | 2,639.6 | 1.67× faster |
| square | 3 elements | 236.7 | 141.7 | 1.67× faster |
| empty | 3 elements | 117.5 | 70.3 | 1.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,209.0 | 1,917.0 | 1.67× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,137.5 | 1,275.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,291.0 | 1,959.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,625.0 | 2,750.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.0 | 1,833.0 | 1.68× faster |
| Output reuse: power | 8 × 3, float64 | 595.8 | 354.2 | 1.68× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,667.0 | 1,583.0 | 1.68× faster |
| Output reuse: isfinite | 512 × 3, float64 | 408.3 | 241.6 | 1.69× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 916.0 | 542.0 | 1.69× faster |
| frombuffer | 1,024 elements | 160.0 | 94.6 | 1.69× faster |
| Output reuse: divide | 512 × 3, float64 | 691.6 | 408.3 | 1.69× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,175.0 | 1,283.3 | 1.69× faster |
| frombuffer | 3 elements | 160.2 | 94.4 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 416.0 | 1.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,979.5 | 1,750.0 | 1.70× faster |
| square | 1,024 elements | 407.7 | 239.2 | 1.70× faster |
| amax | 1,024 elements | 930.6 | 545.3 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 854.5 | 500.0 | 1.71× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 854.5 | 500.0 | 1.71× faster |
| Array method: copy | 1,024 elements | 341.7 | 199.7 | 1.71× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 658.4 | 383.4 | 1.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 1,770.5 | 1.72× faster |
| ndim | 1,024 elements | 122.1 | 71.0 | 1.72× faster |
| amin | 1,024 elements | 939.0 | 545.3 | 1.72× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 660.4 | 383.4 | 1.72× faster |
| ndim | 3 elements | 122.1 | 70.8 | 1.72× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 459.0 | 1.73× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 459.0 | 1.73× faster |
| isnan | 1,024 elements | 398.1 | 230.6 | 1.73× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 662.5 | 383.3 | 1.73× faster |
| pow | 3 elements | 281.5 | 161.8 | 1.74× faster |
| power | 3 elements | 281.5 | 161.8 | 1.74× faster |
| Output reuse: sign | 8 × 3, float64 | 268.8 | 154.2 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 291.5 | 167.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,209.0 | 1,833.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.5 | 166.5 | 1.75× faster |
| add | 1,024 elements | 464.6 | 265.3 | 1.75× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 737.5 | 420.8 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 292.0 | 166.5 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 292.0 | 166.5 | 1.75× faster |
| subtract | 1,024 elements | 462.7 | 263.6 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 1,708.0 | 1.76× faster |
| Output reuse: isinf | 512 × 3, float64 | 420.9 | 239.5 | 1.76× faster |
| multiply | 1,024 elements | 463.6 | 263.7 | 1.76× faster |
| Output reuse: isnan | 512 × 3, float64 | 425.0 | 241.7 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 166.0 | 1.76× faster |
| integer remainder | 1,024 elements, int64 | 1,840.1 | 1,045.1 | 1.76× faster |
| where(condition): 2d | 8 × 2 | 433.4 | 245.8 | 1.76× faster |
| integer mod | 1,024 elements, int64 | 1,839.4 | 1,042.4 | 1.76× faster |
| sqrt out | 8 elements | 250.0 | 141.6 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,002.5 | 1,700.0 | 1.77× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 958.0 | 542.0 | 1.77× faster |
| fromiter | 3 elements | 350.2 | 198.1 | 1.77× faster |
| Output reuse: sqrt | 8 × 3, float64 | 258.4 | 145.9 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,583.0 | 1,458.0 | 1.77× faster |
| Arguments: take clip | 8 × 3, float64 | 716.7 | 404.2 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,981.2 | 5,627.1 | 1.77× faster |
| trunc | 3 elements | 238.5 | 134.4 | 1.77× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,866.7 | 1,612.5 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,868.8 | 1,612.5 | 1.78× faster |
| trunc | 1,024 elements | 407.9 | 229.2 | 1.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,500.0 | 5,333.0 | 1.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,812.5 | 5,500.0 | 1.78× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,855.5 | 1,037.5 | 1.79× faster |
| interp | 1,024 elements | 4,962.1 | 2,772.1 | 1.79× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 395.5 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 1,792.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,625.0 | 2,583.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,584.0 | 2,000.0 | 1.79× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 329.2 | 183.4 | 1.79× faster |
| around.decimals | 1,024 elements | 1,987.9 | 1,106.9 | 1.80× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,806.3 | 17,152.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,521.0 | 5,292.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.5 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,833.0 | 5,458.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 416.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 416.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,667.0 | 2,584.0 | 1.81× faster |
| isinf | 1,024 elements | 403.1 | 222.9 | 1.81× faster |
| linalg.norm | 1,024 elements | 816.4 | 451.4 | 1.81× faster |
| Arguments: empty like shape | 8 × 3, float64 | 279.2 | 154.2 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 1,792.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,645.5 | 1,458.0 | 1.81× faster |
| round.decimals | 1,024 elements | 2,008.3 | 1,105.2 | 1.82× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,264.6 | 695.9 | 1.82× faster |
| Output reuse: maximum | 512 × 3, float64 | 979.2 | 537.5 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 479.5 | 1.82× faster |
| Output reuse: ceil | 8 × 3, float64 | 258.4 | 141.6 | 1.82× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,302.1 | 17,116.6 | 1.83× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 312.5 | 170.8 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.0 | 1,479.5 | 1.83× faster |
| Array method: flatten | 3 elements | 174.2 | 95.1 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 916.0 | 500.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 458.0 | 250.0 | 1.83× faster |
| Output reuse: minimum | 512 × 3, float64 | 985.4 | 537.5 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 375.0 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 375.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 458.5 | 250.0 | 1.83× faster |
| Array method: copy | 3 elements | 169.3 | 92.0 | 1.84× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 552.1 | 300.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,145.5 | 1,708.0 | 1.84× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 308.3 | 166.7 | 1.85× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 770.5 | 416.0 | 1.85× faster |
| Output reuse: abs | 8 × 3, float64 | 262.5 | 141.7 | 1.85× faster |
| Output reuse: negative | 8 × 3, float64 | 262.5 | 141.7 | 1.85× faster |
| where(condition): 1d | 8 elements | 262.5 | 141.6 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,167.0 | 1,708.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 1,750.0 | 1.86× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,529.2 | 822.9 | 1.86× faster |
| arange | 1,024 elements | 427.6 | 229.0 | 1.87× faster |
| dot | 1,024 elements | 507.2 | 271.1 | 1.87× faster |
| nanmax | 1,024 elements, finite/NaN | 1,609.4 | 857.5 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 354.5 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 354.5 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 266.7 | 141.7 | 1.88× faster |
| Arguments: bincount weights | 8 elements | 345.8 | 183.4 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,145.5 | 1,666.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| nanmin | 1,024 elements, finite/NaN | 1,617.5 | 855.6 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| diagonal | 1 × 3 | 402.9 | 212.9 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 395.5 | 1.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 395.5 | 1.90× faster |
| Output reuse: clip | 512 × 3, float64 | 2,229.2 | 1,175.0 | 1.90× faster |
| Output reuse: floor divide | 8 × 3, float64 | 545.8 | 287.5 | 1.90× faster |
| Output reuse: left shift | 512 × 3, int64 | 664.6 | 350.0 | 1.90× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 792.0 | 417.0 | 1.90× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 792.0 | 417.0 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.0 | 417.0 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,166.0 | 1,666.0 | 1.90× faster |
| Output reuse: rint | 8 × 3, float64 | 254.2 | 133.4 | 1.91× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,479.5 | 2,875.0 | 1.91× faster |
| Output reuse: floor | 8 × 3, float64 | 262.5 | 137.5 | 1.91× faster |
| Output reuse: isnan | 8 × 3, float64 | 262.5 | 137.5 | 1.91× faster |
| Output reuse: isinf | 8 × 3, float64 | 262.5 | 137.5 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,584.0 | 1,875.0 | 1.91× faster |
| Output reuse: subtract | 512 × 3, float64 | 614.6 | 320.9 | 1.92× faster |
| Output reuse: signbit | 8 × 3, float64 | 256.2 | 133.4 | 1.92× faster |
| diagonal | 32 × 32 | 409.4 | 213.1 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,125.0 | 1,625.0 | 1.92× faster |
| Output reuse: remainder | 8 × 3, float64 | 537.5 | 279.1 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,291.0 | 1,708.0 | 1.93× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,541.0 | 2,875.0 | 1.93× faster |
| Output reuse: multiply | 512 × 3, float64 | 610.4 | 316.7 | 1.93× faster |
| arcsinh | 3 elements | 252.5 | 131.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,583.5 | 2,375.0 | 1.93× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,229.0 | 6,833.0 | 1.94× faster |
| Output reuse: invert | 8 × 3, int64 | 258.4 | 133.3 | 1.94× faster |
| rint | 1,024 elements | 403.1 | 207.9 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,312.5 | 1,708.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 1,458.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.5 | 1,458.0 | 1.94× faster |
| squared distance | 1,024 elements | 985.1 | 506.2 | 1.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,625.0 | 2,375.0 | 1.95× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,312.5 | 6,833.0 | 1.95× faster |
| atleast 2d | 3 elements | 309.8 | 159.0 | 1.95× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 479.2 | 245.8 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,791.0 | 1.95× faster |
| size | 1,024 elements | 144.8 | 74.0 | 1.96× faster |
| atleast 2d | 1,024 elements | 310.6 | 158.7 | 1.96× faster |
| left shift | 1,024 elements | 465.3 | 237.7 | 1.96× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 481.2 | 245.8 | 1.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,625.0 | 6,959.0 | 1.96× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 481.3 | 245.8 | 1.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,708.0 | 7,000.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 1,041.0 | 1.96× faster |
| size | 3 elements | 145.4 | 74.0 | 1.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,716.6 | 17,147.9 | 1.97× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.0 | 1,437.5 | 1.97× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.5 | 1,437.5 | 1.97× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.1 | 154.2 | 1.97× faster |
| normalize | 1,024 elements | 1,468.4 | 744.4 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,583.0 | 1.97× faster |
| integer operator.matmul | 1,024 elements, int64 | 852.0 | 431.2 | 1.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,792.0 | 1.98× faster |
| bincount | 3 elements | 236.9 | 119.8 | 1.98× faster |
| Arguments: take wrap | 8 × 3, float64 | 750.0 | 379.2 | 1.98× faster |
| squared length | 1,024 elements | 521.6 | 263.6 | 1.98× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,959.0 | 2,000.0 | 1.98× faster |
| integer add | 1,024 elements, int64 | 456.1 | 230.4 | 1.98× faster |
| remainder | 3 elements | 280.3 | 141.5 | 1.98× faster |
| Output reuse: take | 8 × 3, float64 | 1,041.7 | 525.0 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,145.5 | 1,584.0 | 1.99× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,145.5 | 1,583.0 | 1.99× faster |
| mod | 3 elements | 281.1 | 141.4 | 1.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,479.5 | 1,750.0 | 1.99× faster |
| integer subtract | 1,024 elements, int64 | 453.8 | 228.1 | 1.99× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,145.5 | 2,083.0 | 1.99× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,058.3 | 17,112.5 | 1.99× faster |
| bitwise and | 1,024 elements | 455.4 | 228.7 | 1.99× faster |
| bitwise or | 1,024 elements | 455.5 | 228.7 | 1.99× faster |
| bitwise xor | 1,024 elements | 455.4 | 228.5 | 1.99× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 334.0 | 1.99× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 334.0 | 1.99× faster |
| fabs | 3 elements | 236.9 | 118.8 | 1.99× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 334.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 334.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,166.0 | 2,084.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,166.0 | 2,084.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,042.0 | 2.00× faster |
| Output reuse: add | 512 × 3, float64 | 616.6 | 308.4 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,584.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.5 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| empty like | 3 elements | 180.4 | 90.2 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| interp.periodic | 1,024 elements | 22,096.5 | 11,029.4 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| Arguments: bincount weights | 512 elements | 1,637.5 | 816.7 | 2.01× faster |
| fmax | 3 elements | 267.3 | 133.1 | 2.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,958.0 | 2,959.0 | 2.01× faster |
| ceil | 1,024 elements | 406.5 | 201.6 | 2.02× faster |
| copysign | 3 elements | 259.4 | 128.1 | 2.02× faster |
| fmin | 3 elements | 267.5 | 131.9 | 2.03× faster |
| Output reuse: isfinite | 8 × 3, float64 | 270.8 | 133.4 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,562.5 | 1,750.0 | 2.04× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,292.0 | 6,520.5 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 1,000.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,375.0 | 6,542.0 | 2.04× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,041.5 | 6,375.0 | 2.05× faster |
| invert | 1,024 elements | 409.5 | 200.1 | 2.05× faster |
| integer absolute | 1,024 elements, int64 | 410.4 | 200.2 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 833.0 | 2.05× faster |
| operator.left shift | 1,024 elements | 480.9 | 234.4 | 2.05× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,979.5 | 1,937.5 | 2.05× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 375.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,459.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,458.0 | 2.06× faster |
| integer less | 1,024 elements, int64 | 438.5 | 213.0 | 2.06× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,042.0 | 6,334.0 | 2.06× faster |
| integer less equal | 1,024 elements, int64 | 439.2 | 213.3 | 2.06× faster |
| floor | 1,024 elements | 412.3 | 200.1 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,062.5 | 1,000.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 979.5 | 2.06× faster |
| integer multiply | 1,024 elements, int64 | 730.2 | 353.9 | 2.06× faster |
| integer equal | 1,024 elements, int64 | 437.5 | 211.9 | 2.06× faster |
| bitwise not | 1,024 elements | 411.4 | 199.2 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| integer abs | 1,024 elements, int64 | 409.6 | 197.7 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,145.5 | 2.07× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 579.2 | 279.2 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,084.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,262.5 | 1,087.5 | 2.08× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 471.5 | 226.5 | 2.08× faster |
| integer operator.subtract | 1,024 elements, int64 | 466.8 | 224.2 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,520.5 | 2.08× faster |
| copy | 1,024 elements | 452.7 | 217.3 | 2.08× faster |
| integer greater equal | 1,024 elements, int64 | 442.1 | 212.1 | 2.08× faster |
| integer greater | 1,024 elements, int64 | 443.0 | 212.5 | 2.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 1,459.0 | 2.08× faster |
| absolute | 1,024 elements | 416.5 | 199.7 | 2.09× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 469.6 | 225.0 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 2,778.7 | 1,329.9 | 2.09× faster |
| Output reuse: concatenate | 8 × 3, float64 | 583.4 | 279.1 | 2.09× faster |
| integer negative | 1,024 elements, int64 | 405.2 | 193.7 | 2.09× faster |
| matmul | 1,024 elements | 666.6 | 318.2 | 2.09× faster |
| arcsin | 3 elements | 241.0 | 115.0 | 2.10× faster |
| integer operator.add | 1,024 elements, int64 | 470.0 | 224.2 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 834.0 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| operator.xor | 1,024 elements | 472.8 | 225.3 | 2.10× faster |
| integer positive | 1,024 elements, int64 | 407.7 | 193.9 | 2.10× faster |
| Array method: astype | 3 elements | 210.9 | 100.3 | 2.10× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 587.5 | 279.2 | 2.10× faster |
| bitwise invert | 1,024 elements | 409.6 | 194.6 | 2.10× faster |
| arange | 3 elements | 261.0 | 124.0 | 2.10× faster |
| integer not equal | 1,024 elements, int64 | 449.7 | 213.2 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| Output reuse: fabs | 8 × 3, float64 | 281.3 | 133.3 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.5 | 375.0 | 2.11× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 352.0 | 166.7 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 354.5 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 354.5 | 2.12× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 334.0 | 2.12× faster |
| signbit | 1,024 elements | 374.0 | 176.3 | 2.12× faster |
| log1p | 3 elements | 242.3 | 114.2 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,708.0 | 2,208.0 | 2.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 312.5 | 2.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 312.5 | 2.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 312.5 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,216.7 | 1,975.0 | 2.14× faster |
| integer operator.multiply | 1,024 elements, int64 | 745.5 | 348.8 | 2.14× faster |
| inner | 1,024 elements | 616.0 | 287.9 | 2.14× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 750.0 | 350.0 | 2.14× faster |
| rad2deg | 3 elements | 236.2 | 110.1 | 2.15× faster |
| abs | 1,024 elements | 420.1 | 195.8 | 2.15× faster |
| negative | 1,024 elements | 420.4 | 195.9 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 2,208.0 | 2.15× faster |
| integer operator.equal | 1,024 elements, int64 | 451.9 | 209.9 | 2.15× faster |
| degrees | 3 elements | 236.7 | 109.9 | 2.15× faster |
| log | 3 elements | 241.2 | 111.7 | 2.16× faster |
| radians | 3 elements | 235.9 | 109.2 | 2.16× faster |
| deg2rad | 3 elements | 235.5 | 109.0 | 2.16× faster |
| integer operator.less equal | 1,024 elements, int64 | 454.7 | 210.1 | 2.16× faster |
| rint | 3 elements | 232.3 | 107.3 | 2.16× faster |
| log2 | 3 elements | 240.2 | 110.8 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| Arguments: index range | 512 × 3, float64 | 17,212.5 | 7,935.4 | 2.17× faster |
| arctan | 3 elements | 242.1 | 111.5 | 2.17× faster |
| integer operator.less | 1,024 elements, int64 | 456.4 | 209.5 | 2.18× faster |
| add | 3 elements | 265.8 | 122.0 | 2.18× faster |
| subtract | 3 elements | 264.3 | 121.3 | 2.18× faster |
| integer operator.greater equal | 1,024 elements, int64 | 456.5 | 209.4 | 2.18× faster |
| floor divide | 3 elements | 278.6 | 127.7 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| integer operator.greater | 1,024 elements, int64 | 458.2 | 209.8 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,729.5 | 791.0 | 2.19× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,708.5 | 2.19× faster |
| squeeze | 1 × 16 × 64 | 199.8 | 91.0 | 2.20× faster |
| log10 | 3 elements | 239.8 | 109.2 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 459.0 | 209.0 | 2.20× faster |
| sign | 1,024 elements | 985.1 | 448.5 | 2.20× faster |
| sinh | 3 elements | 240.6 | 109.2 | 2.20× faster |
| multiply | 3 elements | 266.0 | 120.7 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.5 | 208.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,875.0 | 5,375.0 | 2.21× faster |
| unique | 1,024 elements | 13,618.7 | 6,159.5 | 2.21× faster |
| where(condition): 2d | 512 × 2 | 4,437.5 | 2,006.3 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,895.5 | 5,375.0 | 2.21× faster |
| integer operator.not equal | 1,024 elements, int64 | 465.9 | 210.5 | 2.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,845.9 | 831.3 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 750.0 | 2.22× faster |
| fmin.different | 3 elements | 244.6 | 110.0 | 2.22× faster |
| expm1 | 3 elements | 240.8 | 108.1 | 2.23× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,012.5 | 454.2 | 2.23× faster |
| Output reuse: left shift | 8 × 3, int64 | 483.3 | 216.7 | 2.23× faster |
| Output reuse: right shift | 8 × 3, int64 | 483.3 | 216.7 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,541.0 | 5,167.0 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,542.0 | 5,167.0 | 2.23× faster |
| logical xor | 3 elements | 265.8 | 118.9 | 2.24× faster |
| empty like | 1,024 elements | 204.6 | 91.5 | 2.24× faster |
| exp | 3 elements | 237.5 | 106.0 | 2.24× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 286.2 | 127.5 | 2.24× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.5 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.5 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.5 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 562.5 | 250.0 | 2.25× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,333.0 | 2.25× faster |
| integer operator.positive | 1,024 elements, int64 | 423.4 | 188.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| shape | 1,024 elements | 135.2 | 60.0 | 2.25× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 237.5 | 105.3 | 2.26× faster |
| integer operator.negative | 1,024 elements, int64 | 420.1 | 186.1 | 2.26× faster |
| shape | 3 elements | 135.4 | 59.8 | 2.26× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 312.5 | 2.27× faster |
| logical or | 3 elements | 268.5 | 118.3 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.5 | 458.5 | 2.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,084.0 | 916.5 | 2.27× faster |
| Array method: all | 1,024 elements | 1,067.5 | 469.2 | 2.28× faster |
| integer operator.invert | 1,024 elements, int64 | 424.0 | 185.9 | 2.28× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,089.6 | 8,795.9 | 2.28× faster |
| Output reuse: vecdot | 8 × 3, float64 | 595.8 | 260.4 | 2.29× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,100.0 | 916.7 | 2.29× faster |
| integer operator.absolute | 1,024 elements, int64 | 428.1 | 186.7 | 2.29× faster |
| Output reuse: var | 512 × 3, float64 | 13,023.0 | 5,666.7 | 2.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 416.0 | 2.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,875.0 | 5,145.5 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,833.5 | 5,125.0 | 2.31× faster |
| operator.matmul | 1,024 elements | 676.7 | 292.5 | 2.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 1,042.0 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,708.0 | 1,167.0 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,709.0 | 1,167.0 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,541.0 | 4,958.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,541.5 | 4,958.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.5 | 1,000.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,209.0 | 1,791.5 | 2.35× faster |
| true divide | 3 elements | 258.1 | 109.8 | 2.35× faster |
| signbit | 3 elements | 231.7 | 98.5 | 2.35× faster |
| divide | 3 elements | 258.7 | 109.9 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 979.5 | 416.0 | 2.35× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,750.0 | 1,167.0 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 541.0 | 229.5 | 2.36× faster |
| operator.divmod | 3 elements | 620.0 | 263.0 | 2.36× faster |
| vstack | 1,024 elements | 1,493.5 | 633.3 | 2.36× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,520.5 | 1,916.0 | 2.36× faster |
| 3D vector subtraction | pre-existing rows | 275.6 | 116.7 | 2.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,050.0 | 5,525.0 | 2.36× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,834.0 | 2.36× faster |
| integer divide | 1,024 elements, int64 | 1,608.4 | 680.3 | 2.36× faster |
| integer true divide | 1,024 elements, int64 | 1,609.5 | 679.9 | 2.37× faster |
| isfinite | 3 elements | 239.6 | 101.2 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 791.0 | 334.0 | 2.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 334.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 334.0 | 2.37× faster |
| Arguments: var correction | 512 × 3, float64 | 13,125.0 | 5,531.2 | 2.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,166.0 | 1,333.0 | 2.38× faster |
| copy | 3 elements | 282.3 | 118.8 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 333.0 | 2.38× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,258.4 | 529.2 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.5 | 1,750.0 | 2.38× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,239.6 | 5,558.3 | 2.38× faster |
| Output reuse: std | 512 × 3, float64 | 13,495.8 | 5,664.6 | 2.38× faster |
| 2D vector subtraction | pre-existing rows | 276.5 | 115.6 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 209.0 | 2.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,188.0 | 1,750.0 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 208.5 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 312.5 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,458.0 | 2,270.5 | 2.40× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,041.7 | 433.3 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 1,750.0 | 2.40× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,614.2 | 669.0 | 2.41× faster |
| isnan | 3 elements | 239.4 | 99.0 | 2.42× faster |
| 3D vector component-wise multiplication | pre-existing rows | 279.5 | 115.4 | 2.42× faster |
| 2D vector component-wise multiplication | pre-existing rows | 277.7 | 114.6 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 1,083.0 | 2.42× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| Arguments: tobytes order | 8 × 3, float64 | 268.8 | 110.4 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 333.0 | 2.44× faster |
| isinf | 3 elements | 240.4 | 98.5 | 2.44× faster |
| integer divmod | 3 elements, int64 | 605.1 | 247.7 | 2.44× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,527.1 | 5,531.3 | 2.45× faster |
| 3D vector addition | pre-existing rows | 282.5 | 115.5 | 2.45× faster |
| arctan2 | 3 elements | 274.7 | 112.2 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,047.9 | 427.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,354.5 | 959.0 | 2.46× faster |
| distance | 1,024 elements | 1,306.9 | 531.3 | 2.46× faster |
| Arguments: std correction | 512 × 3, float64 | 13,600.0 | 5,520.8 | 2.46× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.8 | 241.6 | 2.47× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,662.5 | 5,539.6 | 2.47× faster |
| 2D vector addition | pre-existing rows | 282.9 | 114.7 | 2.47× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,429.1 | 579.2 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| Output reuse: add | 8 × 3, float64 | 412.5 | 166.7 | 2.47× faster |
| transpose | 1 × 3 | 238.1 | 96.2 | 2.48× faster |
| Output reuse: hypot | 8 × 3, float64 | 454.2 | 183.4 | 2.48× faster |
| transpose | 16 × 64 | 239.0 | 96.5 | 2.48× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,042.0 | 2.48× faster |
| unravel index | 3 elements | 467.5 | 187.9 | 2.49× faster |
| Arguments: interp period | 512 elements | 9,423.0 | 3,779.2 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 334.0 | 2.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.5 | 417.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,062.5 | 3,625.0 | 2.50× faster |
| Output reuse: subtract | 8 × 3, float64 | 416.6 | 166.6 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,542.0 | 1,416.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 333.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,042.0 | 3,604.5 | 2.51× faster |
| Output reuse: divide | 8 × 3, float64 | 408.3 | 162.5 | 2.51× faster |
| Arguments: astype dtype | 8 × 3, float64 | 241.7 | 95.9 | 2.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,520.5 | 1,000.0 | 2.52× faster |
| unique: return counts | 512 elements | 7,545.8 | 2,983.3 | 2.53× faster |
| column stack | 1,024 elements | 1,884.4 | 744.6 | 2.53× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 429.2 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 312.5 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 312.5 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,167.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,667.0 | 3,417.0 | 2.54× faster |
| Output reuse: multiply | 8 × 3, float64 | 412.5 | 162.5 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,646.0 | 1,042.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,687.5 | 3,417.0 | 2.54× faster |
| Arguments: reshape copy | 512 × 3, float64 | 933.3 | 366.7 | 2.55× faster |
| nonzero | 3 elements | 338.3 | 132.7 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,167.0 | 2,417.0 | 2.55× faster |
| minimum | 3 elements | 268.3 | 105.0 | 2.56× faster |
| Output reuse: round | 8 × 3, float64 | 629.1 | 245.8 | 2.56× faster |
| count nonzero | 3 elements | 169.0 | 66.0 | 2.56× faster |
| result type | 1,024 elements | 134.7 | 52.6 | 2.56× faster |
| maximum | 3 elements | 268.3 | 104.7 | 2.56× faster |
| arccos | 3 elements | 242.2 | 94.5 | 2.56× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,479.1 | 575.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.5 | 2.57× faster |
| Output reuse: maximum | 8 × 3, float64 | 418.8 | 162.5 | 2.58× faster |
| sin | 3 elements | 241.5 | 93.7 | 2.58× faster |
| cos | 3 elements | 241.8 | 93.8 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 792.0 | 2.58× faster |
| integer pow | 3 elements, int64 | 264.2 | 102.4 | 2.58× faster |
| tan | 3 elements | 242.7 | 94.0 | 2.58× faster |
| integer power | 3 elements, int64 | 264.2 | 102.3 | 2.58× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,479.5 | 959.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 541.0 | 209.0 | 2.59× faster |
| Output reuse: minimum | 8 × 3, float64 | 420.9 | 162.5 | 2.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,125.0 | 2.59× faster |
| hypot | 3 elements | 263.5 | 101.6 | 2.59× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,908.3 | 2,662.5 | 2.59× faster |
| result type | 3 elements | 134.7 | 51.9 | 2.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 542.0 | 208.5 | 2.60× faster |
| in-place floor divide | 3 elements | 541.0 | 208.0 | 2.60× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 368.7 | 141.7 | 2.60× faster |
| ceil | 3 elements | 238.6 | 91.6 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.0 | 208.0 | 2.61× faster |
| sign | 3 elements | 243.2 | 93.3 | 2.61× faster |
| floor | 3 elements | 239.2 | 91.7 | 2.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,291.0 | 875.0 | 2.62× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 416.7 | 158.3 | 2.63× faster |
| logical and | 3 elements | 268.4 | 101.9 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,666.5 | 1,770.5 | 2.64× faster |
| Output reuse: fmax | 8 × 3, float64 | 418.8 | 158.4 | 2.64× faster |
| diag | 32 elements | 886.0 | 334.4 | 2.65× faster |
| integer not equal | 3 elements, int64 | 263.8 | 99.5 | 2.65× faster |
| integer less | 3 elements, int64 | 265.2 | 99.8 | 2.66× faster |
| integer floor divide | 3 elements, int64 | 264.2 | 99.4 | 2.66× faster |
| integer abs | 3 elements, int64 | 239.1 | 89.8 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 666.0 | 250.0 | 2.66× faster |
| integer absolute | 3 elements, int64 | 239.6 | 89.9 | 2.67× faster |
| integer equal | 3 elements, int64 | 264.0 | 99.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| in-place right shift | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| count nonzero | 1,024 elements | 513.3 | 192.3 | 2.67× faster |
| 3D vector component-wise division | pre-existing rows | 270.8 | 101.4 | 2.67× faster |
| unravel index | 1,024 elements | 1,893.1 | 708.8 | 2.67× faster |
| Output reuse: mean | 512 × 3, float64 | 5,277.1 | 1,975.0 | 2.67× faster |
| reshape | 1,024 elements | 405.4 | 151.7 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,125.0 | 2,291.0 | 2.67× faster |
| searchsorted | 1,024 elements | 8,114.8 | 3,034.8 | 2.67× faster |
| integer positive | 3 elements, int64 | 239.4 | 89.5 | 2.67× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 412.5 | 154.2 | 2.68× faster |
| integer negative | 3 elements, int64 | 237.2 | 88.6 | 2.68× faster |
| invert | 3 elements | 237.8 | 88.8 | 2.68× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,084.0 | 2,270.5 | 2.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,583.0 | 1,709.0 | 2.68× faster |
| integer greater equal | 3 elements, int64 | 266.6 | 99.4 | 2.68× faster |
| where | 1,024 elements | 1,046.4 | 389.8 | 2.68× faster |
| isscalar | 3 elements | 469.8 | 175.0 | 2.68× faster |
| positive | 3 elements | 241.1 | 89.8 | 2.68× faster |
| integer greater | 3 elements, int64 | 266.6 | 99.2 | 2.69× faster |
| Output reuse: fmin | 8 × 3, float64 | 414.6 | 154.2 | 2.69× faster |
| integer less equal | 3 elements, int64 | 266.3 | 99.0 | 2.69× faster |
| isscalar | 1,024 elements | 470.2 | 174.8 | 2.69× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 383.4 | 141.6 | 2.71× faster |
| bitwise invert | 3 elements | 239.2 | 88.3 | 2.71× faster |
| bitwise xor | 3 elements | 260.9 | 96.3 | 2.71× faster |
| bitwise or | 3 elements | 261.9 | 96.6 | 2.71× faster |
| copysign | 1,024 elements | 705.0 | 260.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| bitwise and | 3 elements | 262.9 | 96.9 | 2.71× faster |
| integer multiply | 3 elements, int64 | 262.0 | 96.4 | 2.72× faster |
| right shift | 3 elements | 262.1 | 96.4 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 291.0 | 2.72× faster |
| integer remainder | 3 elements, int64 | 264.9 | 97.3 | 2.72× faster |
| bitwise not | 3 elements | 240.3 | 88.2 | 2.72× faster |
| integer add | 3 elements, int64 | 263.3 | 96.6 | 2.73× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,147.9 | 420.9 | 2.73× faster |
| integer maximum | 3 elements, int64 | 262.6 | 96.2 | 2.73× faster |
| not equal | 3 elements | 271.4 | 99.3 | 2.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,854.5 | 1,042.0 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,167.0 | 791.0 | 2.74× faster |
| left shift | 3 elements | 263.4 | 96.1 | 2.74× faster |
| 2D vector component-wise division | pre-existing rows | 271.2 | 98.9 | 2.74× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 916.0 | 334.0 | 2.74× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 917.0 | 334.0 | 2.75× faster |
| less | 3 elements | 272.2 | 99.1 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.5 | 833.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.5 | 833.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 333.0 | 2.75× faster |
| integer minimum | 3 elements, int64 | 262.8 | 95.4 | 2.75× faster |
| integer mod | 3 elements, int64 | 267.9 | 97.2 | 2.76× faster |
| logical not | 3 elements | 245.9 | 89.2 | 2.76× faster |
| less equal | 3 elements | 272.1 | 98.6 | 2.76× faster |
| integer subtract | 3 elements, int64 | 262.1 | 94.9 | 2.76× faster |
| Array method: sum | 1,024 elements | 578.9 | 209.5 | 2.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,959.0 | 708.0 | 2.77× faster |
| greater equal | 3 elements | 272.6 | 98.5 | 2.77× faster |
| equal | 3 elements | 272.4 | 98.3 | 2.77× faster |
| greater | 3 elements | 273.3 | 98.6 | 2.77× faster |
| sqrt | 3 elements | 233.4 | 84.0 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,895.5 | 1,042.0 | 2.78× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,896.0 | 1,042.0 | 2.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 341.7 | 2.78× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 287.5 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,916.0 | 687.5 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,604.0 | 4,875.0 | 2.79× faster |
| integer operator.power | 3 elements, int64 | 274.9 | 98.5 | 2.79× faster |
| in-place power | 3 elements | 292.0 | 104.5 | 2.79× faster |
| absolute | 3 elements | 240.9 | 86.2 | 2.79× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,041.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,562.5 | 4,833.0 | 2.81× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,872.9 | 666.7 | 2.81× faster |
| 3D vector absolute value | pre-existing rows | 241.6 | 86.0 | 2.81× faster |
| abs | 3 elements | 242.9 | 86.3 | 2.81× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 709.0 | 2.82× faster |
| integer pow | 1,024 elements, int64 | 1,822.6 | 642.5 | 2.84× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,743.8 | 614.6 | 2.84× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,750.0 | 616.7 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,042.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,375.0 | 4,709.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| negative | 3 elements | 240.5 | 84.6 | 2.84× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 995.8 | 350.0 | 2.85× faster |
| column stack | 3 elements | 1,102.1 | 387.1 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,312.5 | 4,667.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.5 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.5 | 292.0 | 2.85× faster |
| Arguments: tobytes order | 512 × 3, float64 | 868.7 | 304.2 | 2.86× faster |
| 2D vector absolute value | pre-existing rows | 242.8 | 84.9 | 2.86× faster |
| integer operator.equal | 3 elements, int64 | 276.8 | 96.7 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.0 | 2.86× faster |
| bool | scalar 1,024 | 162.9 | 56.9 | 2.86× faster |
| vstack | 3 elements | 1,175.0 | 410.4 | 2.86× faster |
| bool | scalar 3 | 162.5 | 56.7 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| integer power | 1,024 elements, int64 | 1,823.5 | 635.3 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.0 | 2.87× faster |
| integer operator.power | 1,024 elements, int64 | 1,835.2 | 638.8 | 2.87× faster |
| integer operator.not equal | 3 elements, int64 | 278.7 | 97.0 | 2.87× faster |
| integer operator.less | 3 elements, int64 | 279.7 | 97.0 | 2.88× faster |
| integer operator.greater equal | 3 elements, int64 | 280.0 | 97.0 | 2.89× faster |
| integer operator.less equal | 3 elements, int64 | 279.3 | 96.7 | 2.89× faster |
| integer operator.remainder | 3 elements, int64 | 273.2 | 94.5 | 2.89× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,243.7 | 775.0 | 2.90× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 237.7 | 82.1 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.5 | 2.90× faster |
| operator.right shift | 3 elements | 275.1 | 94.9 | 2.90× faster |
| operator.floordiv | 3 elements | 279.5 | 96.3 | 2.90× faster |
| Array method: astype | 1,024 elements | 650.8 | 223.9 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 959.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 959.0 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 959.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.0 | 2.91× faster |
| integer operator.greater | 3 elements, int64 | 280.9 | 96.4 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.0 | 2.91× faster |
| around.decimals | 3 elements | 1,443.1 | 494.6 | 2.92× faster |
| stack | 1,024 elements | 1,590.4 | 544.3 | 2.92× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,416.6 | 483.3 | 2.93× faster |
| round.decimals | 3 elements | 1,445.8 | 492.7 | 2.93× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,628.3 | 6,683.5 | 2.94× faster |
| operator.left shift | 3 elements | 278.7 | 94.5 | 2.95× faster |
| operator.xor | 3 elements | 279.9 | 94.7 | 2.96× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 958.5 | 2.96× faster |
| diff | 1,024 elements | 1,354.4 | 456.5 | 2.97× faster |
| integer operator.bitwise and | 3 elements, int64 | 279.1 | 94.0 | 2.97× faster |
| fliplr | 3 elements | 229.0 | 77.1 | 2.97× faster |
| Output reuse: stack | 8 × 3, float64 | 1,535.4 | 516.7 | 2.97× faster |
| fliplr | 1,024 elements | 229.4 | 77.1 | 2.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,208.5 | 2,083.0 | 2.98× faster |
| Output reuse: less equal | 8 × 3, float64 | 422.9 | 141.7 | 2.98× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| 2D vector unary plus | pre-existing rows | 249.5 | 83.3 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| integer operator.bitwise or | 3 elements, int64 | 278.1 | 92.8 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 792.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| Output reuse: equal | 8 × 3, float64 | 425.0 | 141.7 | 3.00× faster |
| Output reuse: less | 8 × 3, float64 | 425.0 | 141.7 | 3.00× faster |
| Output reuse: greater | 8 × 3, float64 | 425.0 | 141.7 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 250.0 | 3.00× faster |
| Output reuse: copysign | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| take | 1,024 elements | 2,903.5 | 967.7 | 3.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 425.0 | 141.6 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.5 | 3.00× faster |
| 3D vector unary plus | pre-existing rows | 251.0 | 83.6 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 625.0 | 208.0 | 3.00× faster |
| integer operator.multiply | 3 elements, int64 | 277.6 | 92.2 | 3.01× faster |
| Array protocol: iter | 1,024 int64 elements | 19,866.3 | 6,597.6 | 3.01× faster |
| determinant | 32 × 32 | 4,826.0 | 1,602.4 | 3.01× faster |
| array | 1,024 elements | 20,037.1 | 6,653.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,473.0 | 487.5 | 3.02× faster |
| reshape | 3 elements | 420.2 | 139.0 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,354.5 | 4,417.0 | 3.02× faster |
| integer operator.subtract | 3 elements, int64 | 275.2 | 90.9 | 3.03× faster |
| linalg.det | 32 × 32 | 4,851.8 | 1,602.1 | 3.03× faster |
| Output reuse: not equal | 8 × 3, float64 | 429.2 | 141.7 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,333.0 | 4,396.0 | 3.03× faster |
| array equiv | 3 elements | 915.6 | 301.7 | 3.03× faster |
| integer operator.positive | 3 elements, int64 | 253.1 | 83.3 | 3.04× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,166.5 | 3.04× faster |
| integer operator.add | 3 elements, int64 | 276.4 | 90.8 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,645.5 | 3,167.0 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,041.7 | 3,945.8 | 3.05× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,568.7 | 841.7 | 3.05× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 941.7 | 308.3 | 3.05× faster |
| Arguments: index range | 8 × 3, float64 | 1,285.4 | 420.8 | 3.05× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,760.4 | 1,558.3 | 3.05× faster |
| Arguments: searchsorted right | 512 elements | 675.0 | 220.8 | 3.06× faster |
| integer operator.negative | 3 elements, int64 | 249.6 | 81.5 | 3.06× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.5 | 3,250.0 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,959.0 | 3,250.0 | 3.06× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,020.5 | 333.0 | 3.06× faster |
| broadcast arrays | 1,024 elements | 745.0 | 242.9 | 3.07× faster |
| integer operator.invert | 3 elements, int64 | 249.1 | 81.2 | 3.07× faster |
| integer operator.absolute | 3 elements, int64 | 250.2 | 81.5 | 3.07× faster |
| diag | 3 elements | 651.9 | 212.1 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,229.5 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,000.0 | 4,229.0 | 3.07× faster |
| broadcast arrays | 3 elements | 748.1 | 242.7 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,416.0 | 458.0 | 3.09× faster |
| Arguments: ones like shape | 512 × 3, float64 | 954.2 | 308.3 | 3.10× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,827.1 | 589.6 | 3.10× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,654.2 | 533.3 | 3.10× faster |
| Array method: max | 3 elements | 381.7 | 122.6 | 3.11× faster |
| Arguments: unique equal nan | 512 elements | 7,475.0 | 2,391.7 | 3.13× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 812.5 | 3.13× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,656.2 | 529.2 | 3.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,437.5 | 458.0 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 916.5 | 292.0 | 3.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,354.5 | 750.0 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 917.0 | 292.0 | 3.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,020.5 | 959.0 | 3.15× faster |
| eye | 32 × 32 | 977.1 | 309.6 | 3.16× faster |
| flatnonzero | 3 elements | 587.5 | 186.0 | 3.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| Arguments: full like shape | 512 × 3, float64 | 975.0 | 308.3 | 3.16× faster |
| frombuffer.offset | 1,024 elements | 317.7 | 100.4 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 791.5 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| sort | 3 elements, non-monotonic | 525.6 | 165.8 | 3.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 959.0 | 3.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 959.0 | 3.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.0 | 958.0 | 3.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.5 | 958.0 | 3.17× faster |
| Array method: prod | 3 elements | 450.2 | 141.7 | 3.18× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,062.5 | 334.0 | 3.18× faster |
| Array method: min | 3 elements | 382.4 | 120.1 | 3.18× faster |
| Arguments: reshape copy | 8 × 3, float64 | 704.2 | 220.9 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 834.0 | 3.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.0 | 1,145.5 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 833.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| not equal | 1,024 elements | 681.6 | 212.3 | 3.21× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,167.0 | 3.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 958.5 | 3.22× faster |
| positive | 1,024 elements | 638.4 | 197.9 | 3.23× faster |
| less equal | 1,024 elements | 683.9 | 211.9 | 3.23× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 995.8 | 308.3 | 3.23× faster |
| frombuffer.offset | 3 elements | 324.4 | 100.4 | 3.23× faster |
| greater | 1,024 elements | 683.8 | 211.6 | 3.23× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 792.0 | 3.24× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 792.0 | 3.24× faster |
| less | 1,024 elements | 684.0 | 211.4 | 3.24× faster |
| greater equal | 1,024 elements | 683.8 | 211.1 | 3.24× faster |
| equal | 1,024 elements | 684.0 | 211.0 | 3.24× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 167.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 167.0 | 3.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 250.0 | 3.25× faster |
| 3D vector negation | pre-existing rows | 250.2 | 76.9 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.5 | 3.26× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,208.3 | 675.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,770.5 | 541.0 | 3.27× faster |
| 2D vector negation | pre-existing rows | 250.2 | 76.4 | 3.27× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 292.0 | 3.28× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,866.7 | 568.7 | 3.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,916.5 | 583.0 | 3.29× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,662.5 | 808.3 | 3.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 833.0 | 3.30× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.0 | 958.0 | 3.31× faster |
| moveaxis | 1 × 3 | 1,566.0 | 473.7 | 3.31× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,287.5 | 691.7 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 14,104.2 | 4,262.0 | 3.31× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,170.8 | 1,562.5 | 3.31× faster |
| Output reuse: argmin | 8 × 3, float64 | 620.8 | 187.5 | 3.31× faster |
| Output reuse: argmax | 8 × 3, float64 | 620.8 | 187.5 | 3.31× faster |
| Output reuse: clip | 8 × 3, float64 | 1,229.2 | 370.8 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,937.5 | 584.0 | 3.32× faster |
| cumprod | 1,024 elements | 4,535.4 | 1,365.5 | 3.32× faster |
| random.rand | 3 elements | 379.4 | 114.2 | 3.32× faster |
| moveaxis | 16 × 64 | 1,574.6 | 473.1 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,208.0 | 958.5 | 3.35× faster |
| array equiv | 1,024 elements | 1,380.6 | 412.5 | 3.35× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,235.4 | 666.7 | 3.35× faster |
| hstack | 1,024 elements | 1,177.0 | 350.6 | 3.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,042.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 459.0 | 3.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 792.0 | 3.37× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 792.0 | 3.37× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 458.0 | 3.37× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| array equal | 3 elements | 790.2 | 234.4 | 3.37× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 465.0 | 137.9 | 3.37× faster |
| intp | scalar 1,024 | 189.0 | 56.0 | 3.38× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,216.6 | 2,137.5 | 3.38× faster |
| rollaxis | 1 × 3 | 387.7 | 114.8 | 3.38× faster |
| int64 | scalar 1,024 | 188.3 | 55.6 | 3.39× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,233.3 | 2,135.4 | 3.39× faster |
| Array protocol: iter | 3 int64 elements | 424.4 | 125.2 | 3.39× faster |
| eye | 2 × 2 | 676.0 | 198.8 | 3.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,687.5 | 1,084.0 | 3.40× faster |
| rollaxis | 16 × 64 | 389.6 | 114.4 | 3.41× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,231.2 | 1,533.3 | 3.41× faster |
| int64 | scalar 3 | 189.4 | 55.4 | 3.42× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,775.0 | 1,395.8 | 3.42× faster |
| intp | scalar 3 | 189.0 | 55.2 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,097.9 | 7,608.4 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,292.0 | 959.0 | 3.43× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,187.5 | 345.9 | 3.43× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 145.5 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,584.0 | 1,042.0 | 3.44× faster |
| all | 1,024 elements | 1,494.4 | 434.1 | 3.44× faster |
| clip | 1,024 elements | 1,889.5 | 548.5 | 3.44× faster |
| ix  | 1,024 elements | 1,297.1 | 376.4 | 3.45× faster |
| full | 1,024 elements | 653.5 | 189.2 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.5 | 458.0 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 542.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,875.0 | 541.0 | 3.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 541.0 | 3.47× faster |
| trace | 32 × 32 | 697.9 | 200.8 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,250.0 | 1,791.5 | 3.49× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,458.4 | 7,583.3 | 3.49× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 583.0 | 167.0 | 3.49× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,604.5 | 458.0 | 3.50× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,670.9 | 7,612.5 | 3.50× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,622.9 | 7,883.3 | 3.50× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,591.7 | 7,858.3 | 3.51× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 583.0 | 166.0 | 3.51× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,275.0 | 645.8 | 3.52× faster |
| Output reuse: not equal | 512 × 3, float64 | 983.3 | 279.1 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,875.0 | 1,667.0 | 3.52× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,714.6 | 7,579.2 | 3.52× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,773.0 | 7,879.2 | 3.52× faster |
| logical or | 1,024 elements | 1,072.3 | 304.2 | 3.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.0 | 1,250.0 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,895.5 | 1,666.0 | 3.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.0 | 541.0 | 3.54× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,916.5 | 541.0 | 3.54× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,839.6 | 7,854.2 | 3.54× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,139.5 | 320.9 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,291.5 | 1,770.5 | 3.55× faster |
| Arguments: index tuple | 8 × 3, float64 | 962.5 | 270.8 | 3.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 562.5 | 3.56× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,229.5 | 625.0 | 3.57× faster |
| Array method: any | 3 elements | 732.5 | 204.6 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,083.0 | 1,417.0 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 209.0 | 3.59× faster |
| array equal | 1,024 elements | 1,250.2 | 348.3 | 3.59× faster |
| Arguments: index tuple | 512 × 3, float64 | 958.3 | 266.6 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,291.5 | 1,750.0 | 3.60× faster |
| divmod | 3 elements | 617.3 | 171.6 | 3.60× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 625.0 | 3.60× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 625.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,104.5 | 1,416.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,250.0 | 1,729.5 | 3.61× faster |
| ix  | 3 elements | 1,308.7 | 361.4 | 3.62× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,020.8 | 281.3 | 3.63× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,750.0 | 1,306.2 | 3.64× faster |
| full like | 1,024 elements | 752.5 | 206.9 | 3.64× faster |
| diff | 3 elements | 1,152.1 | 316.2 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,874.5 | 1,604.5 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,834.0 | 500.0 | 3.67× faster |
| identity | 32 × 32 | 1,216.3 | 330.6 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,643.8 | 1,804.2 | 3.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,595.8 | 433.3 | 3.68× faster |
| Output reuse: less equal | 512 × 3, float64 | 970.8 | 262.5 | 3.70× faster |
| trace | 1 × 3 | 697.9 | 188.1 | 3.71× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,167.0 | 584.0 | 3.71× faster |
| Arguments: astype dtype | 512 × 3, float64 | 881.3 | 237.5 | 3.71× faster |
| Output reuse: equal | 512 × 3, float64 | 975.0 | 262.5 | 3.71× faster |
| Output reuse: greater | 512 × 3, float64 | 975.0 | 262.5 | 3.71× faster |
| Output reuse: greater equal | 512 × 3, float64 | 975.0 | 262.5 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,041.0 | 1,625.0 | 3.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,583.0 | 1,770.5 | 3.72× faster |
| Output reuse: less | 512 × 3, float64 | 979.2 | 262.5 | 3.73× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,562.5 | 417.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,868.7 | 497.9 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,583.5 | 1,750.0 | 3.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,958.0 | 1,583.5 | 3.76× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,959.0 | 520.5 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,958.5 | 1,583.0 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,458.0 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,979.0 | 1,584.0 | 3.77× faster |
| meshgrid | two 32-element vectors | 6,390.8 | 1,691.9 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,666.0 | 1,500.0 | 3.78× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,208.0 | 584.0 | 3.78× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,097.9 | 1,875.0 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,625.0 | 1,750.0 | 3.79× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| isneginf | 1,024 elements | 1,171.0 | 309.0 | 3.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,895.5 | 500.0 | 3.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,937.5 | 1,562.5 | 3.80× faster |
| take | 3 elements | 589.0 | 155.0 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,542.0 | 1,458.0 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,916.0 | 500.0 | 3.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,042.0 | 3.84× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,604.5 | 416.5 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,583.0 | 1,708.0 | 3.85× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,483.4 | 1,416.6 | 3.87× faster |
| Output reuse: prod | 512 × 3, float64 | 3,845.9 | 991.7 | 3.88× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,729.2 | 445.8 | 3.88× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,841.7 | 3,308.4 | 3.88× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,504.1 | 1,412.5 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,792.0 | 458.5 | 3.91× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,542.0 | 1,417.0 | 3.91× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,231.2 | 825.0 | 3.92× faster |
| around | 1,024 elements | 787.5 | 200.6 | 3.93× faster |
| expand dims | 3 elements | 918.3 | 233.8 | 3.93× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 666.0 | 3.94× faster |
| ones | 1,024 elements | 715.0 | 181.3 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,250.0 | 1,583.0 | 3.95× faster |
| expand dims | 1,024 elements | 922.3 | 233.5 | 3.95× faster |
| ravel multi index | 3 elements | 595.8 | 150.2 | 3.97× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,291.6 | 829.2 | 3.97× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,979.0 | 1,000.0 | 3.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,312.5 | 1,584.0 | 3.99× faster |
| stack | 3 elements | 1,262.0 | 316.4 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,667.0 | 417.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,333.0 | 1,584.0 | 4.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 667.0 | 4.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 667.0 | 4.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 667.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,600.0 | 400.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,333.0 | 1,583.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 458.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,334.0 | 333.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 666.5 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,593.8 | 395.9 | 4.03× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 524.4 | 129.9 | 4.04× faster |
| broadcast shapes | 3 elements | 754.2 | 186.7 | 4.04× faster |
| broadcast shapes | 1,024 elements | 754.8 | 186.5 | 4.05× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 529.9 | 130.8 | 4.05× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 548.6 | 135.1 | 4.06× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 779.2 | 191.7 | 4.06× faster |
| cross | 1,024 × 3 | 15,062.1 | 3,697.3 | 4.07× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 526.7 | 129.0 | 4.08× faster |
| 2D vector addition | indexed row, tuple as right operand | 534.4 | 130.1 | 4.11× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 530.6 | 129.1 | 4.11× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,834.0 | 1,416.5 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,137.5 | 275.0 | 4.14× faster |
| round | 1,024 elements | 800.6 | 193.5 | 4.14× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,862.5 | 691.7 | 4.14× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 526.0 | 127.0 | 4.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 834.0 | 4.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 833.5 | 4.15× faster |
| 2D vector addition | indexed row, tuple as left operand | 535.7 | 128.9 | 4.16× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,687.5 | 645.5 | 4.16× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,604.5 | 625.0 | 4.17× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 175,381.2 | 41,912.5 | 4.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,937.5 | 1,417.0 | 4.19× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 536.5 | 127.9 | 4.19× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 554.0 | 131.6 | 4.21× faster |
| cumsum | 1,024 elements | 4,489.0 | 1,065.6 | 4.21× faster |
| Arguments: ones like shape | 8 × 3, float64 | 812.5 | 191.7 | 4.24× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,695.8 | 400.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| integer divide | 3 elements, int64 | 536.4 | 126.5 | 4.24× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,310.5 | 1,487.5 | 4.24× faster |
| 3D vector addition | indexed row, tuple as left operand | 558.0 | 131.5 | 4.24× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,683.4 | 395.9 | 4.25× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 519.4 | 122.0 | 4.26× faster |
| Arguments: take clip | 512 × 3, float64 | 4,454.1 | 1,045.8 | 4.26× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 708.0 | 166.0 | 4.27× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 312.5 | 4.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,666.5 | 625.0 | 4.27× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 312.5 | 4.27× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 551.2 | 129.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.0 | 604.5 | 4.27× faster |
| identity | 2 × 2 | 905.2 | 211.7 | 4.28× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,020.5 | 937.5 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,687.5 | 625.0 | 4.30× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 554.4 | 128.9 | 4.30× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,668.8 | 387.5 | 4.31× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,417.0 | 792.0 | 4.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 792.0 | 4.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 792.0 | 4.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 792.0 | 4.31× faster |
| Output reuse: take | 512 × 3, float64 | 3,920.8 | 908.4 | 4.32× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 604.2 | 139.6 | 4.33× faster |
| 3D vector addition | indexed row, tuple as right operand | 558.2 | 128.8 | 4.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 792.0 | 4.34× faster |
| integer true divide | 3 elements, int64 | 551.5 | 126.9 | 4.35× faster |
| interp.unordered | 3 elements | 509.0 | 116.9 | 4.35× faster |
| Arguments: full like shape | 8 × 3, float64 | 816.7 | 187.5 | 4.36× faster |
| Arguments: searchsorted right | 8 elements | 654.2 | 150.0 | 4.36× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 792.0 | 4.37× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,183.3 | 270.9 | 4.37× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| Array method: sum | 3 elements | 386.9 | 88.3 | 4.38× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,170.8 | 266.7 | 4.39× faster |
| in-place floor divide | 1,024 elements | 1,833.0 | 417.0 | 4.40× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,162.5 | 491.6 | 4.40× faster |
| Array method: mean | 1,024 elements | 1,410.0 | 319.2 | 4.42× faster |
| array split | 1,024 elements | 3,548.5 | 802.7 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,583.0 | 584.0 | 4.42× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 812.5 | 183.4 | 4.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,541.5 | 1,250.0 | 4.43× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,175.0 | 941.7 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,667.0 | 375.0 | 4.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 834.0 | 4.45× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,604.0 | 583.5 | 4.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,583.5 | 1,250.0 | 4.47× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 475.0 | 4.47× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.0 | 834.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,500.0 | 333.0 | 4.50× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 559.6 | 124.2 | 4.51× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,958.3 | 1,100.0 | 4.51× faster |
| interp | 3 elements | 511.9 | 113.5 | 4.51× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,334.0 | 958.0 | 4.52× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,358.3 | 300.0 | 4.53× faster |
| split | 1,024 elements | 3,894.8 | 859.4 | 4.53× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,334.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,334.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 666.5 | 145.5 | 4.58× faster |
| integer operator.true divide | 3 elements, int64 | 551.1 | 120.0 | 4.59× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,437.5 | 312.5 | 4.60× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 750.0 | 4.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 750.0 | 4.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 750.0 | 4.61× faster |
| broadcast to | 1,024 elements | 1,394.0 | 301.5 | 4.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 333.5 | 4.62× faster |
| broadcast to | 3 elements | 1,391.2 | 300.8 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,541.5 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| full | 3 elements | 473.3 | 102.1 | 4.64× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,354.5 | 291.0 | 4.65× faster |
| array split | 3 elements | 3,067.9 | 658.1 | 4.66× faster |
| ones like | 1,024 elements | 860.8 | 184.6 | 4.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| zeros like | 1,024 elements | 796.6 | 170.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,804.2 | 1,450.0 | 4.69× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,162.5 | 460.5 | 4.70× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,152.0 | 670.9 | 4.70× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 292.0 | 4.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,158.4 | 458.3 | 4.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 291.5 | 4.72× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 446.7 | 94.4 | 4.73× faster |
| meshgrid | two 3-element vectors | 5,861.9 | 1,237.3 | 4.74× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| split | 3 elements | 3,391.7 | 713.1 | 4.76× faster |
| where | 3 elements | 519.8 | 109.1 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,584.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,583.5 | 541.5 | 4.77× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,395.5 | 292.0 | 4.78× faster |
| indices | 32 × 32 | 2,120.8 | 443.5 | 4.78× faster |
| in-place bitwise or | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| std | 1,024 elements | 5,395.6 | 1,123.5 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,604.0 | 541.0 | 4.81× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,604.0 | 333.0 | 4.82× faster |
| full like | 3 elements | 586.9 | 121.7 | 4.82× faster |
| 2D vector subtraction | existing row, tuple as left operand | 456.8 | 94.5 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 500.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 500.0 | 4.83× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,675.0 | 6,754.2 | 4.84× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,333.5 | 895.5 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| matmul | 3 elements | 526.5 | 108.6 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| zeros like: dtype=float | 512 elements | 808.4 | 166.7 | 4.85× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,870.8 | 1,004.2 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| isposinf | 1,024 elements | 1,496.9 | 306.5 | 4.88× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,666.5 | 750.0 | 4.89× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,667.0 | 750.0 | 4.89× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,667.0 | 750.0 | 4.89× faster |
| 2D vector subtraction | existing row, tuple as right operand | 455.1 | 93.0 | 4.89× faster |
| flatnonzero | 1,024 elements | 2,641.7 | 539.0 | 4.90× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,020.9 | 6,708.3 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| zeros like: dtype=int | 512 elements | 820.8 | 166.7 | 4.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 270.5 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 583.0 | 4.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 459.8 | 93.2 | 4.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 458.1 | 92.8 | 4.94× faster |
| nonzero | 1,024 elements | 2,402.1 | 486.3 | 4.94× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,645.5 | 333.0 | 4.94× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,167.0 | 437.5 | 4.95× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,687.5 | 542.0 | 4.96× faster |
| vecdot | 3 elements | 488.1 | 98.3 | 4.97× faster |
| 2D vector addition | existing row, tuple as right operand | 462.2 | 92.8 | 4.98× faster |
| 2D vector addition | existing row, tuple as left operand | 465.2 | 93.3 | 4.99× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,162.5 | 433.3 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,500.0 | 500.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.5 | 291.5 | 5.00× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 470.8 | 94.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 447.4 | 89.1 | 5.02× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.9 | 352.1 | 5.03× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,042.0 | 604.5 | 5.03× faster |
| repeat | 3 elements | 567.7 | 112.5 | 5.05× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 792.0 | 5.05× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 792.0 | 5.05× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,917.0 | 1,958.0 | 5.06× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,583.0 | 312.5 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 3D vector subtraction | existing row, tuple as left operand | 481.9 | 95.1 | 5.07× faster |
| 3D vector subtraction | existing row, tuple as right operand | 477.9 | 94.2 | 5.07× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 542.0 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 291.5 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,375.0 | 270.5 | 5.08× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,250.0 | 441.7 | 5.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,972.9 | 4,702.0 | 5.10× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.0 | 792.0 | 5.10× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.0 | 792.0 | 5.10× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 792.0 | 5.10× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 485.7 | 95.1 | 5.11× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,885.4 | 564.6 | 5.11× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,216.7 | 433.4 | 5.11× faster |
| sum | 1,024 elements | 1,077.4 | 210.4 | 5.12× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,750.0 | 5,802.1 | 5.13× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,708.0 | 333.0 | 5.13× faster |
| 3D vector addition | existing row, tuple as left operand | 489.0 | 95.3 | 5.13× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 584.0 | 5.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 583.0 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,002.1 | 4,652.1 | 5.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 481.7 | 93.2 | 5.17× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,283.3 | 441.7 | 5.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,750.0 | 917.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 458.0 | 5.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 458.0 | 5.19× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 417.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,521.0 | 292.0 | 5.21× faster |
| rad2deg | 1,024 elements | 1,279.1 | 245.2 | 5.22× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 471.4 | 90.3 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 375.0 | 5.22× faster |
| 3D vector addition | existing row, tuple as right operand | 486.4 | 93.1 | 5.22× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,520.5 | 291.0 | 5.23× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,241.7 | 237.5 | 5.23× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 270.5 | 5.23× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 334.0 | 5.24× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,247.9 | 5,772.9 | 5.24× faster |
| degrees | 1,024 elements | 1,277.9 | 243.5 | 5.25× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,462.5 | 4,654.2 | 5.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,270.5 | 1,000.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,417.0 | 458.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,514.6 | 4,637.5 | 5.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,541.0 | 291.5 | 5.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.0 | 583.0 | 5.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,542.0 | 291.5 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 291.0 | 5.30× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,166.0 | 1,917.0 | 5.30× faster |
| 2D vector cross product | pre-existing rows | 303.5 | 57.2 | 5.31× faster |
| integer operator.matmul | 3 elements, int64 | 503.2 | 94.8 | 5.31× faster |
| Output reuse: logical and | 8 × 3, float64 | 954.2 | 179.1 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 666.0 | 125.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 250.0 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 500.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,562.5 | 292.0 | 5.35× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| Array method: all | 3 elements | 650.8 | 121.0 | 5.38× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,195.8 | 4,683.4 | 5.38× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,883.3 | 533.3 | 5.41× faster |
| Output reuse: logical xor | 8 × 3, float64 | 947.9 | 175.0 | 5.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.5 | 500.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.0 | 292.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.5 | 292.0 | 5.42× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,329.2 | 4,668.7 | 5.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,584.0 | 291.0 | 5.44× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,042.0 | 375.0 | 5.45× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.8 | 325.0 | 5.45× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,443.8 | 4,660.4 | 5.46× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,187.5 | 583.5 | 5.46× faster |
| linspace: dtype=float64 | 512 samples | 3,033.4 | 554.2 | 5.47× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,595.8 | 1,020.9 | 5.48× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,602.1 | 4,662.5 | 5.49× faster |
| zeros like: dtype=float | 8 elements | 710.5 | 129.2 | 5.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.0 | 583.0 | 5.50× faster |
| zeros like: dtype=bool | 8 elements | 712.5 | 129.2 | 5.51× faster |
| ravel multi index | 1,024 elements | 3,607.7 | 652.5 | 5.53× faster |
| interp.unordered | 1,024 elements | 52,024.8 | 9,397.9 | 5.54× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,625.0 | 292.0 | 5.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,625.0 | 292.0 | 5.57× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,537.5 | 275.0 | 5.59× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 916.5 | 5.59× faster |
| Array method: any | 1,024 elements | 1,140.0 | 203.8 | 5.59× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 916.0 | 5.59× faster |
| zeros like: dtype=int | 8 elements | 722.9 | 129.1 | 5.60× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,666.0 | 833.0 | 5.60× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,433.3 | 433.3 | 5.62× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,812.5 | 500.0 | 5.62× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,570.9 | 279.2 | 5.63× faster |
| zeros like: dtype=bool | 512 elements | 754.2 | 133.4 | 5.65× faster |
| Output reuse: amin | 512 × 3, float64 | 6,641.7 | 1,172.9 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,604.5 | 459.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| fabs | 1,024 elements | 1,287.9 | 224.8 | 5.73× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,410.5 | 766.7 | 5.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,645.5 | 458.0 | 5.78× faster |
| deg2rad | 1,024 elements | 1,277.4 | 220.7 | 5.79× faster |
| radians | 1,024 elements | 1,277.7 | 219.9 | 5.81× faster |
| tile | 1,024 elements | 1,905.2 | 326.9 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.5 | 500.0 | 5.83× faster |
| argwhere | 1,024 elements | 3,753.7 | 642.2 | 5.85× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,137.5 | 533.4 | 5.88× faster |
| Output reuse: logical or | 8 × 3, float64 | 960.5 | 162.5 | 5.91× faster |
| argmax | 3 elements | 607.7 | 102.7 | 5.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,458.5 | 583.0 | 5.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,979.5 | 500.0 | 5.96× faster |
| inner | 3 elements | 471.5 | 79.0 | 5.97× faster |
| Output reuse: sum | 8 × 3, float64 | 1,193.8 | 200.0 | 5.97× faster |
| argmin | 3 elements | 614.0 | 102.7 | 5.98× faster |
| in-place right shift | 3 elements | 500.0 | 83.5 | 5.99× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,470.8 | 412.5 | 5.99× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 584.0 | 5.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 542.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,554.2 | 425.0 | 6.01× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,770.5 | 792.0 | 6.02× faster |
| unique: return index | 512 elements | 13,668.7 | 2,258.3 | 6.05× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,395.8 | 395.8 | 6.05× faster |
| searchsorted | 3 elements | 586.7 | 96.5 | 6.08× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,535.4 | 416.7 | 6.08× faster |
| Array method: mean | 3 elements | 1,204.6 | 197.9 | 6.09× faster |
| Output reuse: isneginf | 8 × 3, float64 | 837.5 | 137.5 | 6.09× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.5 | 375.0 | 6.11× faster |
| around | 3 elements | 622.9 | 101.9 | 6.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,083.0 | 500.0 | 6.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| argsort | 3 elements, non-monotonic | 718.3 | 116.2 | 6.18× faster |
| hstack | 3 elements | 834.6 | 133.4 | 6.26× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,100.0 | 175.0 | 6.29× faster |
| operator.matmul | 3 elements | 532.3 | 84.6 | 6.29× faster |
| linspace: dtype=int64 | 512 samples | 3,791.7 | 600.0 | 6.32× faster |
| Output reuse: prod | 8 × 3, float64 | 1,160.4 | 183.3 | 6.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,583.0 | 250.0 | 6.33× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,550.0 | 241.6 | 6.42× faster |
| 3D vector dot product | pre-existing rows | 362.5 | 56.3 | 6.44× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,775.0 | 275.0 | 6.45× faster |
| dot | 3 elements | 363.4 | 56.3 | 6.45× faster |
| Output reuse: amax | 8 × 3, float64 | 1,237.5 | 191.7 | 6.46× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,641.7 | 254.2 | 6.46× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,958.0 | 458.0 | 6.46× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,958.5 | 458.0 | 6.46× faster |
| mean | 1,024 elements | 1,579.4 | 242.7 | 6.51× faster |
| diagflat | 32 elements | 2,506.9 | 384.4 | 6.52× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,375.0 | 209.0 | 6.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D vector dot product | pre-existing rows | 362.1 | 54.7 | 6.62× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 962.5 | 143.8 | 6.69× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,541.5 | 229.5 | 6.72× faster |
| unique: return index | 8 elements | 2,660.4 | 395.8 | 6.72× faster |
| ones | 3 elements | 541.1 | 80.5 | 6.72× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,333.0 | 792.0 | 6.73× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,709.0 | 395.5 | 6.85× faster |
| Arguments: unique options | 512 elements | 20,164.6 | 2,935.4 | 6.87× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,291.0 | 333.5 | 6.87× faster |
| Output reuse: any | 8 × 3, float64 | 1,175.0 | 170.9 | 6.88× faster |
| squared length | 3 elements | 379.2 | 55.1 | 6.88× faster |
| Output reuse: amin | 8 × 3, float64 | 1,235.4 | 179.2 | 6.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,166.5 | 459.0 | 6.90× faster |
| 3D vector squared length | pre-existing rows | 380.5 | 55.1 | 6.91× faster |
| ones like | 3 elements | 693.7 | 100.4 | 6.91× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| round | 3 elements | 604.3 | 86.9 | 6.95× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| Output reuse: all | 8 × 3, float64 | 1,208.4 | 172.9 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,042.0 | 292.0 | 6.99× faster |
| 2D vector squared length | pre-existing rows | 379.4 | 53.6 | 7.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 417.0 | 7.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 458.0 | 7.10× faster |
| isclose | 1,024 elements | 9,683.5 | 1,363.3 | 7.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 375.0 | 7.11× faster |
| linspace: dtype=int64 | 8 samples | 3,025.0 | 425.0 | 7.12× faster |
| linspace: dtype=bool | 512 samples | 3,408.4 | 475.0 | 7.18× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,333.5 | 458.5 | 7.27× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,125.0 | 292.0 | 7.28× faster |
| Output reuse: all | 512 × 3, float64 | 4,831.3 | 662.5 | 7.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.5 | 417.0 | 7.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,042.0 | 417.0 | 7.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 375.0 | 7.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.5 | 395.5 | 7.37× faster |
| nansum | 1,024 elements, finite/NaN | 4,237.1 | 573.5 | 7.39× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 208.5 | 7.39× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,896.0 | 1,604.0 | 7.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.0 | 375.0 | 7.44× faster |
| allclose | 1,024 elements | 10,646.2 | 1,423.5 | 7.48× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 13,104.2 | 1,752.1 | 7.48× faster |
| linspace: dtype=float64 | 8 samples | 2,622.9 | 350.0 | 7.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,125.0 | 417.0 | 7.49× faster |
| cumsum | 3 elements | 845.0 | 111.5 | 7.58× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,806.3 | 1,687.5 | 7.59× faster |
| outer | 1,024 elements | 8,149.4 | 1,072.3 | 7.60× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,822.9 | 1,683.4 | 7.62× faster |
| outer | 3 elements | 1,096.7 | 143.8 | 7.63× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,531.3 | 200.0 | 7.66× faster |
| Arguments: interp period | 8 elements | 5,452.1 | 704.1 | 7.74× faster |
| random.uniform | 3 elements | 1,057.9 | 136.0 | 7.78× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,993.7 | 2,695.8 | 7.79× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,077.1 | 137.5 | 7.83× faster |
| Array protocol: contains | 1,024 int64 elements | 1,194.8 | 149.1 | 8.01× faster |
| Arguments: index memoryview | 8 × 3, float64 | 972.9 | 120.9 | 8.05× faster |
| isneginf | 3 elements | 801.3 | 99.4 | 8.06× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,020.5 | 250.0 | 8.08× faster |
| zeros like | 3 elements | 639.7 | 79.0 | 8.10× faster |
| 3D vector squared distance | pre-existing rows | 626.5 | 76.8 | 8.16× faster |
| prod | 3 elements | 842.9 | 103.3 | 8.16× faster |
| squared distance | 3 elements | 627.4 | 76.8 | 8.17× faster |
| unique: axis=0, return counts | 512 × 2 | 129,493.8 | 15,810.4 | 8.19× faster |
| vector norm: ord=1, axis=0 | 8 elements | 993.7 | 120.9 | 8.22× faster |
| linspace: endpoint=False | 512 samples | 2,675.0 | 325.0 | 8.23× faster |
| linspace: retstep=True | 512 samples | 2,897.9 | 350.0 | 8.28× faster |
| Output reuse: any | 512 × 3, float64 | 4,177.1 | 504.2 | 8.28× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,812.5 | 1,416.0 | 8.34× faster |
| 2D vector squared distance | pre-existing rows | 624.2 | 74.1 | 8.42× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,687.5 | 200.0 | 8.44× faster |
| diagflat | 3 elements | 2,225.4 | 263.1 | 8.46× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,691.7 | 200.0 | 8.46× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,470.8 | 645.8 | 8.47× faster |
| ptp | 3 elements | 1,323.5 | 155.2 | 8.53× faster |
| linspace: dtype=bool | 8 samples | 2,783.3 | 325.0 | 8.56× faster |
| indices | 2 × 2 | 1,509.4 | 176.2 | 8.57× faster |
| any | 3 elements | 1,111.7 | 127.7 | 8.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.5 | 167.0 | 8.73× faster |
| linspace: endpoint=False | 8 samples | 2,258.3 | 258.3 | 8.74× faster |
| linspace: retstep=True | 8 samples | 2,445.8 | 279.2 | 8.76× faster |
| interp.periodic | 3 elements | 5,235.2 | 596.9 | 8.77× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,173.0 | 133.4 | 8.79× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,141.6 | 129.2 | 8.84× faster |
| unique: axis=0, return index | 512 × 2 | 137,137.5 | 15,264.6 | 8.98× faster |
| cumprod | 3 elements | 859.3 | 94.5 | 9.09× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,254.2 | 137.5 | 9.12× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 144,862.5 | 15,841.7 | 9.14× faster |
| distance | 3 elements | 960.5 | 103.9 | 9.24× faster |
| 3D vector distance | pre-existing rows | 955.0 | 102.7 | 9.30× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,208.4 | 129.2 | 9.35× faster |
| 2D vector distance | pre-existing rows | 953.8 | 99.7 | 9.57× faster |
| amax | 3 elements | 835.8 | 86.4 | 9.67× faster |
| linspace | 1,024 elements | 3,021.7 | 312.3 | 9.68× faster |
| sum | 3 elements | 868.9 | 89.0 | 9.76× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,218.8 | 225.0 | 9.86× faster |
| roll | 1,024 elements | 3,501.7 | 352.3 | 9.94× faster |
| amin | 3 elements | 847.8 | 85.2 | 9.95× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,214.6 | 220.9 | 10.03× faster |
| clip | 3 elements | 1,167.9 | 114.2 | 10.23× faster |
| isposinf | 3 elements | 1,011.9 | 97.1 | 10.42× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,750.0 | 167.0 | 10.48× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,668.7 | 158.4 | 10.53× faster |
| Output reuse: mean | 8 × 3, float64 | 2,108.4 | 200.0 | 10.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,229.5 | 583.0 | 10.69× faster |
| random.randint | 3 elements | 2,170.0 | 202.9 | 10.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,250.0 | 583.0 | 10.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,291.5 | 583.0 | 10.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,312.5 | 584.0 | 10.81× faster |
| 3D vector length (norm) | pre-existing rows | 672.0 | 61.7 | 10.89× faster |
| linalg.norm | 3 elements | 675.4 | 61.7 | 10.95× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,431.2 | 670.9 | 11.08× faster |
| 2D vector length (norm) | pre-existing rows | 673.8 | 60.7 | 11.10× faster |
| mean | 3 elements | 1,368.5 | 122.5 | 11.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,604.0 | 583.0 | 11.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,604.5 | 583.0 | 11.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,625.0 | 583.0 | 11.36× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,645.5 | 583.0 | 11.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,395.5 | 208.0 | 11.52× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,417.0 | 208.0 | 11.62× faster |
| any | 1,024 elements | 1,501.2 | 126.9 | 11.83× faster |
| nansum | 3 elements, finite/NaN | 2,158.3 | 182.1 | 11.85× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,900.0 | 1,225.0 | 12.16× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,518.7 | 120.8 | 12.57× faster |
| all | 3 elements | 1,076.0 | 84.9 | 12.67× faster |
| linalg.det | 3 × 3 | 1,431.0 | 111.1 | 12.88× faster |
| determinant | 3 × 3 | 1,431.5 | 111.1 | 12.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,916.5 | 458.0 | 12.92× faster |
| unique: return counts | 8 elements | 4,472.9 | 345.9 | 12.93× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,958.0 | 458.0 | 13.01× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,958.5 | 458.0 | 13.01× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,000.0 | 458.0 | 13.10× faster |
| roll | 3 elements | 3,300.0 | 251.5 | 13.12× faster |
| Output reuse: var | 8 × 3, float64 | 5,154.2 | 391.6 | 13.16× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,350.0 | 175.0 | 13.43× faster |
| argwhere | 3 elements | 1,261.7 | 93.2 | 13.54× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,614.6 | 191.7 | 13.64× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,762.5 | 568.7 | 13.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,333.0 | 458.0 | 13.83× faster |
| tile | 3 elements | 1,623.3 | 117.3 | 13.84× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,396.0 | 458.0 | 13.97× faster |
| normalize | 3 elements | 1,080.1 | 76.8 | 14.06× faster |
| Output reuse: std | 8 × 3, float64 | 5,481.3 | 387.5 | 14.15× faster |
| Arguments: unique equal nan | 8 elements | 4,422.9 | 312.5 | 14.15× faster |
| linspace | 3 elements | 2,306.2 | 161.3 | 14.30× faster |
| 3D vector normalization | pre-existing rows | 1,107.1 | 77.2 | 14.34× faster |
| 2D vector normalization | pre-existing rows | 1,107.2 | 75.4 | 14.68× faster |
| Arguments: unique options | 8 elements | 7,545.8 | 512.5 | 14.72× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,910.5 | 129.2 | 14.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,167.0 | 417.0 | 14.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,312.5 | 417.0 | 15.14× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,042.0 | 333.0 | 15.14× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,063.0 | 333.0 | 15.20× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,854.1 | 437.5 | 15.67× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,337.5 | 329.1 | 16.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 334.0 | 16.47× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,296.7 | 1,634.2 | 16.70× faster |
| Arguments: var correction | 8 × 3, float64 | 5,220.8 | 312.5 | 16.71× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,583.0 | 333.0 | 16.77× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,583.0 | 333.0 | 16.77× faster |
| nanmax | 3 elements, finite/NaN | 1,510.0 | 89.8 | 16.82× faster |
| nanmin | 3 elements, finite/NaN | 1,512.9 | 89.2 | 16.96× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,729.5 | 333.0 | 17.21× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,166.7 | 300.0 | 17.22× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,833.0 | 334.0 | 17.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,917.0 | 334.0 | 17.72× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,635.4 | 312.5 | 18.03× faster |
| Arguments: std correction | 8 × 3, float64 | 5,539.5 | 300.0 | 18.46× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,491.6 | 295.9 | 18.56× faster |
| Array protocol: contains | 3 int64 elements | 972.8 | 50.4 | 19.30× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,468.8 | 687.5 | 19.59× faster |
| unique | 3 elements | 3,666.5 | 184.9 | 19.83× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,081.3 | 595.8 | 26.99× faster |
| std | 3 elements | 4,659.2 | 170.6 | 27.31× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,924.0 | 1,294.6 | 29.29× faster |
| unique: axis=0, return index | 8 × 2 | 13,110.4 | 429.2 | 30.55× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,297.8 | 589.6 | 31.03× faster |
| isclose | 3 elements | 7,378.5 | 217.1 | 33.99× faster |
| unique: axis=0, return counts | 8 × 2 | 14,752.1 | 429.2 | 34.37× faster |
| allclose | 3 elements | 8,301.2 | 122.5 | 67.76× faster |
| 3D vector cross product | pre-existing rows | 9,627.6 | 81.5 | 118.13× faster |
| cross | 3 elements | 9,711.4 | 81.1 | 119.75× faster |
| Array protocol: repr | 3 int64 elements | 9,991.5 | 81.2 | 123.05× faster |
| coplanar | 4 points | 11,815.8 | 48.5 | 243.62× faster |
| coplanar | 1,024 points | 695,313.5 | 1,081.7 | 642.80× faster |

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

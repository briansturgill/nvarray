# nvarray common-path full benchmark (arm64, darwin)

**2026-12-15 19:40 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1965/1997**
Median nvarray vs NumPy: **2.71× faster** · Average nvarray vs NumPy: **4.26× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| random.randint **NumPy wins** | 1,024 elements | 8,456.5 | 14,733.1 | 1.74× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,763.1 | 5,899.4 | 1.57× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,687.5 | 11,375.0 | 1.31× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 11,334.0 | 1.30× slower |
| Array method: max **NumPy wins** | 1,024 elements | 468.3 | 580.6 | 1.24× slower |
| Array method: min **NumPy wins** | 1,024 elements | 468.3 | 580.3 | 1.24× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 795.9 | 979.1 | 1.23× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 11,042.0 | 1.21× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 11,209.0 | 1.18× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,187.5 | 10,833.0 | 1.18× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,088.3 | 5,935.4 | 1.17× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,916.0 | 10,979.5 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 9,625.0 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 9,666.0 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,917.0 | 9,500.0 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,959.0 | 9,500.0 | 1.06× slower |
| fmax **NumPy wins** | 1,024 elements | 505.8 | 532.9 | 1.05× slower |
| fmin **NumPy wins** | 1,024 elements | 506.9 | 534.0 | 1.05× slower |
| fmin.different **NumPy wins** | 1,024 elements | 486.9 | 510.6 | 1.05× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 2,270.5 | 1.05× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,108.4 | 8,470.8 | 1.04× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,875.0 | 11,250.0 | 1.03× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,187.5 | 2,250.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 60.2 | 61.0 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,679.1 | 7,757.1 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,679.1 | 7,756.3 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 60.0 | 60.6 | 1.01× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,208.0 | 13,250.0 | 1.00× slower |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 2,250.0 | same speed |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 2,250.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 10,018.8 | 10,004.1 | 1.00× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,543.7 | 6,529.1 | 1.00× faster |
| asarray | 1,024 elements | 60.4 | 60.2 | 1.00× faster |
| asarray | 3 elements | 60.2 | 60.0 | 1.00× faster |
| maximum | 1,024 elements | 499.0 | 496.4 | 1.01× faster |
| minimum | 1,024 elements | 499.5 | 496.2 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.0 | 21,917.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 13,208.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 12,167.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,104.5 | 10,000.0 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,834.0 | 11,708.0 | 1.01× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,756.3 | 6,683.3 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,292.0 | 22,000.0 | 1.01× faster |
| divide | 1,024 elements | 485.7 | 479.3 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,672.9 | 10,525.0 | 1.01× faster |
| true divide | 1,024 elements | 486.3 | 479.2 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,104.1 | 11,862.5 | 1.02× faster |
| Array protocol: reversed | 3 int64 elements | 202.1 | 197.9 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,000.0 | 10,750.0 | 1.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,791.5 | 1,750.0 | 1.02× faster |
| arcsinh | 1,024 elements | 7,265.0 | 7,093.3 | 1.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,708.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 13,104.5 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.5 | 13,208.0 | 1.03× faster |
| arctan2 | 1,024 elements | 6,887.3 | 6,689.0 | 1.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 9,458.0 | 1.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.2 | 5,314.6 | 1.03× faster |
| logical not | 1,024 elements | 633.7 | 614.6 | 1.03× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,770.5 | 9,459.0 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 10,041.0 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.5 | 10,000.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,750.0 | 12,333.5 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,104.5 | 11,709.0 | 1.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.0 | 9,250.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,583.5 | 9,250.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 9,041.5 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 9,479.5 | 1.04× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,300.0 | 3,181.2 | 1.04× faster |
| arcsin | 1,024 elements | 4,527.9 | 4,360.4 | 1.04× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,454.2 | 3,325.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 214.6 | 206.2 | 1.04× faster |
| log1p | 1,024 elements | 4,585.4 | 4,400.0 | 1.04× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,356.3 | 6,091.7 | 1.04× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 7,833.0 | 1.05× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,835.4 | 5,562.5 | 1.05× faster |
| arccos | 1,024 elements | 4,174.8 | 3,969.6 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 8,000.0 | 1.05× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,114.6 | 4,841.7 | 1.06× faster |
| tan | 1,024 elements | 3,562.5 | 3,368.9 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,645.5 | 7,229.5 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 8,625.0 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,395.5 | 8,875.0 | 1.06× faster |
| Output reuse: log | 512 × 3, float64 | 4,620.8 | 4,350.0 | 1.06× faster |
| sinh | 1,024 elements | 3,494.8 | 3,273.5 | 1.07× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,395.5 | 6,875.0 | 1.08× faster |
| arctan | 1,024 elements | 3,984.4 | 3,702.3 | 1.08× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,737.5 | 4,395.9 | 1.08× faster |
| Array method: tolist | 3 elements | 110.7 | 102.7 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 3,966.7 | 3,675.0 | 1.08× faster |
| Array method: tobytes | 3 elements | 82.3 | 76.0 | 1.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,700.0 | 4,329.1 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 8,833.0 | 1.09× faster |
| divmod | 1,024 elements | 5,208.1 | 4,759.5 | 1.09× faster |
| log10 | 1,024 elements | 3,576.3 | 3,256.5 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 833.0 | 1.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 2,042.0 | 1.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 2,042.0 | 1.10× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 8,500.0 | 1.10× faster |
| log2 | 1,024 elements | 3,303.1 | 2,984.2 | 1.11× faster |
| Output reuse: cos | 512 × 3, float64 | 3,766.7 | 3,398.0 | 1.11× faster |
| Array method: tolist | 1,024 elements | 11,973.8 | 10,801.7 | 1.11× faster |
| log | 1,024 elements | 3,250.6 | 2,927.9 | 1.11× faster |
| expm1 | 1,024 elements | 3,234.2 | 2,892.3 | 1.12× faster |
| exp | 1,024 elements | 2,752.7 | 2,461.0 | 1.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 9,459.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,650.0 | 59,543.3 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,616.0 | 46,949.6 | 1.12× faster |
| Output reuse: tan | 512 × 3, float64 | 4,643.8 | 4,141.7 | 1.12× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,791.0 | 3,354.0 | 1.13× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,983.3 | 7,058.3 | 1.13× faster |
| sin out | 512 elements | 1,770.8 | 1,558.4 | 1.14× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,791.5 | 3,333.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,895.2 | 51,587.9 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,666.5 | 9,333.0 | 1.14× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,542.0 | 6,584.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,246.8 | 1,083.6 | 1.15× faster |
| sin | 1,024 elements | 2,773.2 | 2,408.1 | 1.15× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 541.5 | 1.15× faster |
| hypot | 1,024 elements | 2,274.1 | 1,968.5 | 1.16× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,167.0 | 1,875.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.5 | 2,125.0 | 1.16× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,216.6 | 1,050.0 | 1.16× faster |
| cos | 1,024 elements | 2,849.6 | 2,449.2 | 1.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,812.5 | 9,292.0 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,846.5 | 38,488.1 | 1.17× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,512.5 | 1,295.8 | 1.17× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 500.0 | 1.17× faster |
| logical xor | 1,024 elements | 971.1 | 830.8 | 1.17× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 829.1 | 708.4 | 1.17× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 829.2 | 708.3 | 1.17× faster |
| Array method: transpose | 3 elements | 153.3 | 130.8 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 760.4 | 645.9 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,458.0 | 2,083.0 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Array method: transpose | 1,024 elements | 155.4 | 131.5 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,691.6 | 7,329.2 | 1.19× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,387.5 | 2,850.0 | 1.19× faster |
| argmax | 1,024 elements | 1,291.0 | 1,085.8 | 1.19× faster |
| argmin | 1,024 elements | 1,292.1 | 1,086.7 | 1.19× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,325.0 | 5,316.6 | 1.19× faster |
| Output reuse: sin | 512 × 3, float64 | 3,775.0 | 3,166.6 | 1.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,292.0 | 1,916.5 | 1.20× faster |
| floor divide | 1,024 elements | 5,156.5 | 4,310.7 | 1.20× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,770.5 | 6,479.5 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 2,084.0 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 416.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 416.0 | 1.20× faster |
| random.seed | seed value | 1,513.7 | 1,247.1 | 1.21× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 7,208.3 | 1.21× faster |
| Array method: ravel | 3 elements | 97.2 | 79.7 | 1.22× faster |
| Array method: ravel | 1,024 elements | 97.2 | 79.7 | 1.22× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,542.0 | 2,084.0 | 1.22× faster |
| Output reuse: stack | 512 × 3, float64 | 6,154.2 | 5,041.7 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,787.5 | 5,545.9 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,354.5 | 1,917.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,746.0 | 1,417.7 | 1.23× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| vecdot | 1,024 elements | 626.5 | 502.9 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 520.5 | 417.0 | 1.25× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 416.6 | 331.2 | 1.26× faster |
| right shift | 1,024 elements | 493.9 | 390.3 | 1.27× faster |
| fromiter | 1,024 elements | 11,788.5 | 9,313.5 | 1.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 459.0 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 2,291.0 | 1.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 2,291.0 | 1.27× faster |
| Array method: tolist.rows | 3 × 3 float64 | 178.3 | 140.0 | 1.27× faster |
| Arguments: fromiter count | 512 Python integers | 6,100.0 | 4,787.5 | 1.27× faster |
| remainder | 1,024 elements | 5,191.2 | 4,037.2 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,667.0 | 3,625.0 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.6 | 104.2 | 1.29× faster |
| mod | 1,024 elements | 5,242.9 | 4,055.4 | 1.29× faster |
| logical and | 1,024 elements | 1,056.8 | 816.1 | 1.29× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 1,834.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,645.5 | 3,583.5 | 1.30× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 266.7 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,333.5 | 1,792.0 | 1.30× faster |
| Array method: reshape | 1,024 elements | 144.4 | 110.4 | 1.31× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,404.1 | 1,072.9 | 1.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 2,291.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 2,291.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 3,625.0 | 1.31× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 333.3 | 1.31× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,364.6 | 11,625.0 | 1.32× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 245.8 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 1,792.0 | 1.33× faster |
| concatenate | 3 elements | 391.7 | 295.2 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,383.4 | 11,566.7 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| squeeze | 1 × 3 | 193.1 | 144.8 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| zeros | 1,024 elements | 238.2 | 178.2 | 1.34× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 258.3 | 1.34× faster |
| operator.right shift | 1,024 elements | 518.2 | 386.2 | 1.34× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,641.7 | 11,631.3 | 1.34× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 250.0 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 200.0 | 1.35× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,479.1 | 1,091.1 | 1.36× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 187.5 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,583.0 | 3,375.0 | 1.36× faster |
| sqrt out | 512 elements | 425.0 | 312.5 | 1.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,437.5 | 1,792.0 | 1.36× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 816.7 | 600.0 | 1.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,833.0 | 1.36× faster |
| Output reuse: arctan | 8 × 3, float64 | 335.5 | 245.8 | 1.36× faster |
| concatenate | 1,024 elements | 693.1 | 505.4 | 1.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,458.0 | 1,792.0 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,666.5 | 3,395.5 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.0 | 1.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 1,750.0 | 1.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 829.2 | 600.0 | 1.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,479.5 | 1,792.0 | 1.38× faster |
| Output reuse: log10 | 8 × 3, float64 | 323.0 | 233.3 | 1.38× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.4 | 187.5 | 1.39× faster |
| Output reuse: log | 8 × 3, float64 | 312.5 | 225.0 | 1.39× faster |
| ptp | 1,024 elements | 1,521.9 | 1,094.2 | 1.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,708.0 | 3,375.0 | 1.39× faster |
| float64 | scalar 1,024 | 86.5 | 61.9 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,167.0 | 833.0 | 1.40× faster |
| Output reuse: exp | 8 × 3, float64 | 304.2 | 216.6 | 1.40× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,083.0 | 770.5 | 1.41× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.7 | 225.0 | 1.41× faster |
| Output reuse: expm1 | 8 × 3, float64 | 316.7 | 225.0 | 1.41× faster |
| float64 | scalar 3 | 87.3 | 61.9 | 1.41× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,125.0 | 1.41× faster |
| integer maximum | 1,024 elements, int64 | 511.5 | 359.7 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 511.0 | 358.1 | 1.43× faster |
| Output reuse: round | 512 × 3, float64 | 810.4 | 566.7 | 1.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 2,125.0 | 1.43× faster |
| Output reuse: right shift | 512 × 3, int64 | 662.5 | 462.5 | 1.43× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 1,667.0 | 1.45× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.5 | 2,125.0 | 1.45× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,084.0 | 2,125.0 | 1.45× faster |
| frombuffer.writable | 3 elements | 141.0 | 96.9 | 1.46× faster |
| frombuffer.writable | 1,024 elements | 141.3 | 96.9 | 1.46× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 300.0 | 1.46× faster |
| nvarray | 1,024 elements | 235.7 | 161.6 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 2,042.0 | 1.46× faster |
| bincount | 1,024 elements | 1,550.0 | 1,061.9 | 1.46× faster |
| Output reuse: cos | 8 × 3, float64 | 316.7 | 216.6 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,040.1 | 1,392.3 | 1.47× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 220.8 | 1.47× faster |
| Output reuse: divmod | 8 × 3, float64 | 822.9 | 558.4 | 1.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,594.9 | 1,079.2 | 1.48× faster |
| sqrt | 1,024 elements | 596.4 | 402.0 | 1.48× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,458.0 | 1.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 2,042.0 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,729.2 | 2,491.6 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 167.0 | 1.50× faster |
| Output reuse: sign | 512 × 3, float64 | 1,033.3 | 689.5 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 1,500.0 | 1.50× faster |
| flip | 3 elements | 270.6 | 180.0 | 1.50× faster |
| Array method: reshape | 3 elements | 145.0 | 96.4 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,614.6 | 1,073.2 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 166.0 | 1.51× faster |
| Output reuse: signbit | 512 × 3, float64 | 370.9 | 245.9 | 1.51× faster |
| flip | 1,024 elements | 272.1 | 179.8 | 1.51× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 1,458.0 | 1.51× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 216.7 | 1.52× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 216.7 | 1.52× faster |
| atleast 1d | 1,024 elements | 165.4 | 108.7 | 1.52× faster |
| atleast 1d | 3 elements | 166.0 | 109.0 | 1.52× faster |
| sin out | 8 elements | 266.7 | 175.0 | 1.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,812.5 | 5,770.5 | 1.53× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 204.2 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,812.5 | 5,750.0 | 1.53× faster |
| integer divmod | 1,024 elements, int64 | 2,224.8 | 1,445.2 | 1.54× faster |
| repeat | 1,024 elements | 1,266.3 | 821.7 | 1.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,458.0 | 1.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,458.0 | 1.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,834.0 | 1,833.0 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 175.0 | 1.55× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,291.5 | 1.55× faster |
| operator.divmod | 1,024 elements | 2,259.4 | 1,457.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| prod | 1,024 elements | 2,153.1 | 1,382.9 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,791.0 | 1,792.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,792.0 | 1,792.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,542.0 | 2,270.5 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,583.0 | 7,416.0 | 1.56× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 525.0 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 162.5 | 1.56× faster |
| Arguments: fromiter count | 8 Python integers | 450.0 | 287.5 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,271.0 | 5,916.5 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,208.0 | 5,875.0 | 1.57× faster |
| Output reuse: fmax | 512 × 3, float64 | 822.9 | 525.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 292.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,270.5 | 2,083.0 | 1.57× faster |
| empty | 1,024 elements | 143.5 | 91.3 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,000.0 | 7,625.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,541.5 | 2,250.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,542.0 | 2,250.0 | 1.57× faster |
| Output reuse: ceil | 512 × 3, float64 | 439.5 | 279.1 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,687.5 | 7,417.0 | 1.58× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 277.1 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,833.0 | 1,792.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,042.0 | 7,583.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,458.0 | 7,208.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,083.5 | 1,937.5 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 1,958.0 | 1.60× faster |
| isfinite | 1,024 elements | 376.2 | 235.4 | 1.60× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 270.9 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,250.0 | 6,375.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,250.0 | 6,375.0 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,541.5 | 7,167.0 | 1.61× faster |
| zeros | 3 elements | 121.5 | 75.4 | 1.61× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 558.4 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,895.5 | 7,375.0 | 1.61× faster |
| nvarray | 3 elements | 122.5 | 75.9 | 1.61× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| var | 1,024 elements | 5,154.2 | 3,189.8 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 1,893.0 | 1,168.8 | 1.62× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 270.5 | 166.5 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 500.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,333.0 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 7,375.0 | 1.63× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 270.5 | 166.0 | 1.63× faster |
| Output reuse: negative | 512 × 3, float64 | 458.4 | 281.3 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,729.5 | 6,583.0 | 1.63× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,100.0 | 1,287.5 | 1.63× faster |
| var | 3 elements | 4,390.4 | 2,681.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,416.0 | 2,083.0 | 1.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,666.0 | 1,625.0 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,666.5 | 6,500.0 | 1.64× faster |
| empty | 3 elements | 117.4 | 71.3 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,020.5 | 1,833.5 | 1.65× faster |
| Output reuse: invert | 512 × 3, int64 | 439.5 | 266.7 | 1.65× faster |
| amax | 1,024 elements | 912.3 | 553.3 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.0 | 1,833.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 1,958.0 | 1.66× faster |
| array | 3 elements | 222.3 | 133.9 | 1.66× faster |
| Output reuse: abs | 512 × 3, float64 | 470.8 | 283.3 | 1.66× faster |
| Output reuse: power | 8 × 3, float64 | 589.5 | 354.2 | 1.66× faster |
| Array method: copy | 1,024 elements | 339.8 | 204.1 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 500.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 500.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,584.0 | 2,750.0 | 1.67× faster |
| amin | 1,024 elements | 910.6 | 545.6 | 1.67× faster |
| Array method: flatten | 1,024 elements | 342.8 | 204.8 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,791.0 | 1.68× faster |
| Output reuse: isfinite | 512 × 3, float64 | 397.9 | 237.5 | 1.68× faster |
| power | 3 elements | 272.5 | 162.5 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,292.0 | 1.68× faster |
| pow | 3 elements | 272.5 | 162.4 | 1.68× faster |
| isnan | 1,024 elements | 389.8 | 232.1 | 1.68× faster |
| frombuffer | 3 elements | 160.0 | 95.2 | 1.68× faster |
| frombuffer | 1,024 elements | 160.0 | 95.2 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 683.3 | 406.3 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,083.0 | 1,833.0 | 1.68× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,666.0 | 1,584.0 | 1.68× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,158.3 | 1,281.3 | 1.68× faster |
| square | 3 elements | 237.3 | 140.2 | 1.69× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 541.5 | 1.69× faster |
| square | 1,024 elements | 405.2 | 238.7 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 1,791.0 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 417.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,708.0 | 2,770.5 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,334.0 | 1,959.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 416.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,125.0 | 1,833.5 | 1.70× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 660.5 | 387.5 | 1.70× faster |
| sqrt out | 8 elements | 241.7 | 141.7 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,750.0 | 1.71× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 145.8 | 1.71× faster |
| Output reuse: sign | 8 × 3, float64 | 264.5 | 154.1 | 1.72× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.6 | 241.7 | 1.72× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 459.0 | 1.73× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 459.0 | 1.73× faster |
| subtract | 1,024 elements | 456.3 | 264.4 | 1.73× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 662.5 | 383.4 | 1.73× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 741.6 | 429.1 | 1.73× faster |
| add | 1,024 elements | 457.9 | 264.5 | 1.73× faster |
| multiply | 1,024 elements | 457.9 | 263.7 | 1.74× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 158.3 | 1.74× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 668.7 | 383.3 | 1.74× faster |
| iterable | 3 elements | 104.0 | 59.6 | 1.74× faster |
| integer mod | 1,024 elements, int64 | 1,823.5 | 1,043.7 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,541.5 | 5,459.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| isinf | 1,024 elements | 389.2 | 222.3 | 1.75× faster |
| fromiter | 3 elements | 348.3 | 198.8 | 1.75× faster |
| integer remainder | 1,024 elements, int64 | 1,829.0 | 1,043.4 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 166.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 166.0 | 1.75× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.6 | 237.5 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,875.0 | 5,625.0 | 1.76× faster |
| Arguments: take clip | 8 × 3, float64 | 720.9 | 410.5 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 1,708.0 | 1.76× faster |
| around.decimals | 1,024 elements | 1,962.3 | 1,116.7 | 1.76× faster |
| ndim | 1,024 elements | 123.1 | 70.0 | 1.76× faster |
| Array method: flatten | 3 elements | 175.0 | 99.4 | 1.76× faster |
| ndim | 3 elements | 123.3 | 70.0 | 1.76× faster |
| Array method: copy | 3 elements | 169.5 | 96.2 | 1.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,584.0 | 5,437.5 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,916.0 | 5,625.0 | 1.76× faster |
| round.decimals | 1,024 elements | 1,973.7 | 1,117.3 | 1.77× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 145.8 | 1.77× faster |
| iterable | 1,024 elements | 104.6 | 59.0 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,989.6 | 5,629.2 | 1.77× faster |
| trunc | 1,024 elements | 404.8 | 228.1 | 1.77× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| where(condition): 2d | 8 × 2 | 445.8 | 250.0 | 1.78× faster |
| trunc | 3 elements | 237.5 | 133.1 | 1.78× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,875.0 | 1,610.4 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,687.5 | 2,625.0 | 1.79× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,875.0 | 1,608.3 | 1.79× faster |
| interp | 1,024 elements | 4,958.3 | 2,771.9 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,625.0 | 2,584.0 | 1.79× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 395.5 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 395.5 | 1.79× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,863.2 | 1,040.0 | 1.79× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 395.5 | 1.79× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,026.0 | 1,681.6 | 1.80× faster |
| where(condition): 1d | 8 elements | 262.5 | 145.8 | 1.80× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,850.0 | 17,133.4 | 1.80× faster |
| Output reuse: maximum | 512 × 3, float64 | 975.0 | 537.5 | 1.81× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,272.9 | 700.0 | 1.82× faster |
| Output reuse: minimum | 512 × 3, float64 | 975.0 | 535.4 | 1.82× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 141.7 | 1.82× faster |
| Output reuse: positive | 8 × 3, float64 | 258.4 | 141.7 | 1.82× faster |
| linalg.norm | 1,024 elements | 824.7 | 451.4 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 916.0 | 500.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 375.0 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,250.0 | 1.83× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 917.0 | 500.0 | 1.83× faster |
| Arguments: bincount weights | 8 elements | 347.9 | 189.6 | 1.83× faster |
| diagonal | 1 × 3 | 394.6 | 215.0 | 1.84× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 337.5 | 183.4 | 1.84× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,560.5 | 17,093.8 | 1.85× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 137.5 | 1.85× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 137.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,166.0 | 1,708.0 | 1.85× faster |
| arange | 1,024 elements | 430.5 | 232.2 | 1.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,542.0 | 7,291.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,709.0 | 1,458.5 | 1.86× faster |
| Output reuse: clip | 512 × 3, float64 | 2,225.0 | 1,195.8 | 1.86× faster |
| Output reuse: floor divide | 8 × 3, float64 | 535.4 | 287.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,187.5 | 1,708.0 | 1.87× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 304.2 | 162.5 | 1.87× faster |
| diagonal | 32 × 32 | 402.1 | 214.6 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 133.4 | 1.87× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 133.3 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 137.5 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 354.5 | 1.88× faster |
| Output reuse: left shift | 512 × 3, int64 | 658.3 | 350.0 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 354.5 | 1.88× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 354.5 | 1.88× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 2,917.0 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,854.5 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| Arguments: take wrap | 8 × 3, float64 | 741.7 | 391.7 | 1.89× faster |
| remainder | 3 elements | 269.9 | 142.2 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 417.0 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.0 | 417.0 | 1.90× faster |
| nanmax | 1,024 elements, finite/NaN | 1,625.8 | 855.8 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 459.0 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 459.0 | 1.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,791.5 | 7,229.5 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,458.0 | 1,812.5 | 1.91× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,042.0 | 3,166.0 | 1.91× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,566.7 | 820.8 | 1.91× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 306.2 | 160.4 | 1.91× faster |
| mod | 3 elements | 271.3 | 142.1 | 1.91× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,459.0 | 7,042.0 | 1.91× faster |
| nanmin | 1,024 elements, finite/NaN | 1,635.0 | 855.4 | 1.91× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,708.5 | 1,417.0 | 1.91× faster |
| dot | 1,024 elements | 505.0 | 263.8 | 1.91× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,458.0 | 1.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,833.0 | 7,208.0 | 1.92× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,520.5 | 2,875.0 | 1.92× faster |
| squared distance | 1,024 elements | 971.0 | 505.1 | 1.92× faster |
| Output reuse: subtract | 512 × 3, float64 | 602.1 | 312.5 | 1.93× faster |
| Output reuse: take | 8 × 3, float64 | 1,060.4 | 550.0 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,542.0 | 1,834.0 | 1.93× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 475.0 | 245.9 | 1.93× faster |
| left shift | 1,024 elements | 460.9 | 238.5 | 1.93× faster |
| Arguments: empty like shape | 512 × 3, float64 | 306.2 | 158.3 | 1.93× faster |
| atleast 2d | 3 elements | 310.0 | 160.2 | 1.94× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.4 | 133.4 | 1.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.4 | 133.4 | 1.94× faster |
| atleast 2d | 1,024 elements | 311.0 | 160.4 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.5 | 1,458.5 | 1.94× faster |
| rint | 1,024 elements | 401.9 | 206.7 | 1.94× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 375.0 | 1.95× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 479.2 | 245.9 | 1.95× faster |
| Output reuse: add | 512 × 3, float64 | 604.1 | 308.3 | 1.96× faster |
| Output reuse: multiply | 512 × 3, float64 | 604.2 | 308.3 | 1.96× faster |
| bincount | 3 elements | 235.2 | 120.0 | 1.96× faster |
| bitwise and | 1,024 elements | 450.6 | 229.8 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,041.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,625.0 | 2,354.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,666.5 | 2,375.0 | 1.96× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 483.4 | 245.8 | 1.97× faster |
| Output reuse: invert | 8 × 3, int64 | 254.2 | 129.2 | 1.97× faster |
| bitwise or | 1,024 elements | 450.8 | 228.8 | 1.97× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 1,459.0 | 1.97× faster |
| bitwise xor | 1,024 elements | 451.5 | 229.1 | 1.97× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 566.7 | 287.5 | 1.97× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 1,458.0 | 1.97× faster |
| integer subtract | 1,024 elements, int64 | 450.8 | 228.6 | 1.97× faster |
| integer add | 1,024 elements, int64 | 452.2 | 229.2 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.5 | 1,792.0 | 1.98× faster |
| Output reuse: remainder | 8 × 3, float64 | 543.7 | 275.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,084.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,950.0 | 17,137.5 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,708.0 | 2,375.0 | 1.98× faster |
| Arguments: bincount weights | 512 elements | 1,633.4 | 822.9 | 1.98× faster |
| empty like | 3 elements | 178.3 | 89.8 | 1.99× faster |
| size | 3 elements | 146.0 | 73.5 | 1.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,395.5 | 1,708.0 | 1.99× faster |
| integer operator.matmul | 1,024 elements, int64 | 860.9 | 432.8 | 1.99× faster |
| normalize | 1,024 elements | 1,472.2 | 739.7 | 1.99× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 416.0 | 209.0 | 1.99× faster |
| size | 1,024 elements | 146.3 | 73.5 | 1.99× faster |
| squared length | 1,024 elements | 523.4 | 262.8 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 209.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 354.5 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 354.5 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,042.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,334.0 | 1,667.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 1,750.0 | 2.00× faster |
| interp.periodic | 1,024 elements | 22,059.2 | 11,025.4 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.5 | 1,791.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,020.5 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 416.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,264.6 | 17,095.8 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| copy | 1,024 elements | 441.0 | 219.6 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,854.5 | 1,916.5 | 2.01× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 579.1 | 287.5 | 2.01× faster |
| fmin | 3 elements | 268.3 | 132.7 | 2.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,959.0 | 1,958.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,542.0 | 1,750.0 | 2.02× faster |
| where(condition): 2d | 512 × 2 | 4,445.8 | 2,195.9 | 2.02× faster |
| integer less equal | 1,024 elements, int64 | 432.1 | 213.2 | 2.03× faster |
| arange | 3 elements | 262.0 | 129.2 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,042.0 | 1,500.0 | 2.03× faster |
| arcsinh | 3 elements | 252.3 | 124.4 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,958.0 | 1,458.0 | 2.03× faster |
| copysign | 3 elements | 260.8 | 128.5 | 2.03× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,062.5 | 2,000.0 | 2.03× faster |
| signbit | 1,024 elements | 356.3 | 175.0 | 2.04× faster |
| fabs | 3 elements | 236.2 | 115.8 | 2.04× faster |
| abs | 1,024 elements | 407.5 | 199.7 | 2.04× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,520.5 | 6,625.0 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 1,000.0 | 2.04× faster |
| ceil | 1,024 elements | 410.6 | 201.1 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,979.5 | 1,458.5 | 2.04× faster |
| integer positive | 1,024 elements, int64 | 399.1 | 195.1 | 2.05× faster |
| fmax | 3 elements | 269.0 | 131.5 | 2.05× faster |
| integer equal | 1,024 elements, int64 | 433.9 | 212.1 | 2.05× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,233.3 | 1,091.6 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,584.0 | 1,750.0 | 2.05× faster |
| integer less | 1,024 elements, int64 | 435.8 | 212.7 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,708.0 | 2.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,250.0 | 6,458.0 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,875.0 | 2,375.0 | 2.05× faster |
| integer greater | 1,024 elements, int64 | 436.9 | 212.8 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,041.5 | 1,479.5 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,084.0 | 1,500.0 | 2.06× faster |
| integer multiply | 1,024 elements, int64 | 726.7 | 353.2 | 2.06× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 334.0 | 2.06× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 334.0 | 2.06× faster |
| integer greater equal | 1,024 elements, int64 | 436.8 | 212.1 | 2.06× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 687.5 | 333.5 | 2.06× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 133.3 | 2.06× faster |
| rad2deg | 3 elements | 228.2 | 110.6 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,542.0 | 6,562.5 | 2.06× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,291.5 | 6,437.5 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 1,875.0 | 2.07× faster |
| bitwise invert | 1,024 elements | 402.6 | 194.7 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 2,781.0 | 1,343.5 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 1,167.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,625.0 | 1,750.0 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,770.5 | 854.5 | 2.07× faster |
| matmul | 1,024 elements | 658.7 | 317.6 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,459.0 | 1,667.0 | 2.07× faster |
| negative | 1,024 elements | 408.0 | 196.6 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,459.0 | 1,666.5 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| Array method: astype | 3 elements | 211.3 | 101.7 | 2.08× faster |
| integer absolute | 1,024 elements, int64 | 404.1 | 194.1 | 2.08× faster |
| arcsin | 3 elements | 241.2 | 115.8 | 2.08× faster |
| integer not equal | 1,024 elements, int64 | 443.4 | 212.7 | 2.08× faster |
| absolute | 1,024 elements | 409.6 | 196.3 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 958.0 | 459.0 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 958.0 | 459.0 | 2.09× faster |
| floor | 1,024 elements | 419.9 | 200.9 | 2.09× faster |
| operator.left shift | 1,024 elements | 490.7 | 234.7 | 2.09× faster |
| integer abs | 1,024 elements, int64 | 407.9 | 194.6 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 834.0 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| bitwise not | 1,024 elements | 410.3 | 195.2 | 2.10× faster |
| inner | 1,024 elements | 609.6 | 289.8 | 2.10× faster |
| Output reuse: concatenate | 8 × 3, float64 | 587.5 | 279.2 | 2.10× faster |
| subtract | 3 elements | 259.0 | 122.9 | 2.11× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| invert | 1,024 elements | 410.0 | 194.3 | 2.11× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| degrees | 3 elements | 234.2 | 110.8 | 2.11× faster |
| deg2rad | 3 elements | 230.5 | 108.9 | 2.12× faster |
| multiply | 3 elements | 260.0 | 122.8 | 2.12× faster |
| radians | 3 elements | 230.5 | 108.8 | 2.12× faster |
| floor divide | 3 elements | 269.1 | 127.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,709.0 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 334.0 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 708.5 | 334.0 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.5 | 334.0 | 2.12× faster |
| integer operator.less equal | 1,024 elements, int64 | 447.1 | 210.3 | 2.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 333.0 | 2.13× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 333.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,458.5 | 1,625.0 | 2.13× faster |
| integer operator.equal | 1,024 elements, int64 | 447.3 | 210.1 | 2.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 709.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 482.8 | 226.5 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 227.9 | 106.9 | 2.13× faster |
| integer operator.subtract | 1,024 elements, int64 | 477.1 | 223.7 | 2.13× faster |
| integer operator.less | 1,024 elements, int64 | 448.8 | 210.3 | 2.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 312.5 | 2.13× faster |
| add | 3 elements | 260.5 | 122.0 | 2.14× faster |
| operator.xor | 1,024 elements | 482.3 | 225.7 | 2.14× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,750.0 | 2.14× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 483.5 | 225.6 | 2.14× faster |
| integer negative | 1,024 elements, int64 | 411.9 | 192.0 | 2.15× faster |
| Output reuse: sum | 512 × 3, float64 | 4,241.7 | 1,975.0 | 2.15× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 752.1 | 350.0 | 2.15× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 358.3 | 166.7 | 2.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 958.0 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,625.0 | 2.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,417.0 | 1,583.0 | 2.16× faster |
| integer operator.add | 1,024 elements, int64 | 483.0 | 223.7 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,042.0 | 2.16× faster |
| integer operator.greater equal | 1,024 elements, int64 | 454.5 | 210.3 | 2.16× faster |
| integer operator.multiply | 1,024 elements, int64 | 754.8 | 348.9 | 2.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,820.8 | 841.6 | 2.16× faster |
| log1p | 3 elements | 242.7 | 112.1 | 2.17× faster |
| logical xor | 3 elements | 260.4 | 120.2 | 2.17× faster |
| integer operator.greater | 1,024 elements, int64 | 456.2 | 210.5 | 2.17× faster |
| integer operator.not equal | 1,024 elements, int64 | 457.5 | 210.9 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,437.5 | 1,584.0 | 2.17× faster |
| Arguments: index range | 512 × 3, float64 | 17,187.5 | 7,912.5 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,729.5 | 792.0 | 2.18× faster |
| integer operator.positive | 1,024 elements, int64 | 414.9 | 189.7 | 2.19× faster |
| sign | 1,024 elements | 980.5 | 448.3 | 2.19× faster |
| logical or | 3 elements | 261.9 | 119.5 | 2.19× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 417.0 | 2.20× faster |
| unique | 1,024 elements | 13,518.3 | 6,145.3 | 2.20× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 284.8 | 129.4 | 2.20× faster |
| log10 | 3 elements | 240.4 | 109.2 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| rint | 3 elements | 233.1 | 105.8 | 2.20× faster |
| squeeze | 1 × 16 × 64 | 202.3 | 91.5 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,583.0 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,979.5 | 5,416.0 | 2.21× faster |
| arctan | 3 elements | 241.2 | 109.0 | 2.21× faster |
| sinh | 3 elements | 240.0 | 108.1 | 2.22× faster |
| Output reuse: right shift | 8 × 3, int64 | 481.3 | 216.7 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 750.0 | 2.22× faster |
| log2 | 3 elements | 239.6 | 107.7 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,687.5 | 1,208.0 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,917.0 | 5,354.0 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,645.5 | 5,229.5 | 2.23× faster |
| fmin.different | 3 elements | 244.6 | 109.8 | 2.23× faster |
| Output reuse: left shift | 8 × 3, int64 | 479.2 | 214.5 | 2.23× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 354.5 | 2.23× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 354.5 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,667.0 | 5,208.0 | 2.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,008.4 | 450.0 | 2.24× faster |
| log | 3 elements | 240.0 | 106.9 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| expm1 | 3 elements | 239.2 | 106.2 | 2.25× faster |
| integer operator.absolute | 1,024 elements, int64 | 421.7 | 187.0 | 2.26× faster |
| exp | 3 elements | 237.9 | 105.2 | 2.26× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 708.0 | 312.5 | 2.27× faster |
| shape | 1,024 elements | 134.6 | 59.4 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 459.0 | 2.27× faster |
| integer operator.negative | 1,024 elements, int64 | 422.5 | 186.0 | 2.27× faster |
| Array method: all | 1,024 elements | 1,060.3 | 466.6 | 2.27× faster |
| Output reuse: vecdot | 8 × 3, float64 | 587.5 | 258.4 | 2.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 916.0 | 2.27× faster |
| operator.matmul | 1,024 elements | 667.3 | 292.9 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,042.0 | 2.28× faster |
| divide | 3 elements | 253.5 | 111.2 | 2.28× faster |
| empty like | 1,024 elements | 207.1 | 90.8 | 2.28× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,252.1 | 8,877.1 | 2.28× faster |
| true divide | 3 elements | 254.1 | 111.3 | 2.28× faster |
| shape | 3 elements | 135.2 | 59.2 | 2.28× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 292.0 | 2.28× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,292.0 | 1,875.0 | 2.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,875.0 | 5,167.0 | 2.30× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,120.9 | 920.8 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 770.5 | 334.0 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 333.5 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,958.0 | 5,166.0 | 2.31× faster |
| integer operator.invert | 1,024 elements, int64 | 420.8 | 181.5 | 2.32× faster |
| Output reuse: var | 512 × 3, float64 | 13,164.6 | 5,662.5 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,667.0 | 5,000.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.5 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.5 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.5 | 250.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,583.5 | 4,959.0 | 2.34× faster |
| integer divide | 1,024 elements, int64 | 1,592.4 | 680.2 | 2.34× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,917.0 | 2.35× faster |
| integer true divide | 1,024 elements, int64 | 1,596.2 | 679.6 | 2.35× faster |
| integer divmod | 3 elements, int64 | 598.4 | 254.5 | 2.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,354.5 | 1,000.0 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 229.5 | 2.36× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.5 | 1,145.5 | 2.36× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,370.9 | 579.2 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 395.5 | 167.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 334.0 | 2.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 334.0 | 2.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 334.0 | 2.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 334.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 334.0 | 2.37× faster |
| vstack | 1,024 elements | 1,504.8 | 634.2 | 2.37× faster |
| signbit | 3 elements | 232.5 | 97.9 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| operator.divmod | 3 elements | 626.4 | 263.1 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,458.0 | 2,291.0 | 2.38× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,033.4 | 433.4 | 2.38× faster |
| isfinite | 3 elements | 240.0 | 100.6 | 2.39× faster |
| copy | 3 elements | 280.8 | 117.7 | 2.39× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,272.9 | 533.3 | 2.39× faster |
| isnan | 3 elements | 240.8 | 100.6 | 2.39× faster |
| arctan2 | 3 elements | 267.7 | 111.8 | 2.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| Output reuse: divide | 8 × 3, float64 | 400.0 | 166.7 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 312.5 | 2.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,604.5 | 1,084.0 | 2.40× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,287.5 | 5,529.1 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,209.0 | 1,750.0 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 1,125.0 | 2.41× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.8 | 112.5 | 2.41× faster |
| Output reuse: round | 8 × 3, float64 | 612.5 | 254.2 | 2.41× faster |
| Arguments: var correction | 512 × 3, float64 | 13,347.9 | 5,535.5 | 2.41× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,425.0 | 5,558.3 | 2.42× faster |
| Output reuse: std | 512 × 3, float64 | 13,691.6 | 5,666.7 | 2.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,333.0 | 1,792.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 604.5 | 250.0 | 2.42× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,621.7 | 670.2 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 1,083.0 | 2.42× faster |
| isinf | 3 elements | 240.0 | 99.0 | 2.42× faster |
| Output reuse: add | 8 × 3, float64 | 404.2 | 166.7 | 2.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,250.0 | 1,750.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,166.0 | 3,771.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,167.0 | 3,771.0 | 2.43× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 597.9 | 245.8 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,542.0 | 1,042.0 | 2.44× faster |
| distance | 1,024 elements | 1,302.1 | 532.8 | 2.44× faster |
| 2D vector addition | pre-existing rows | 286.2 | 117.1 | 2.44× faster |
| 2D vector subtraction | pre-existing rows | 284.1 | 116.0 | 2.45× faster |
| Output reuse: subtract | 8 × 3, float64 | 408.3 | 166.6 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,292.0 | 1,750.0 | 2.45× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 183.4 | 2.45× faster |
| 3D vector subtraction | pre-existing rows | 285.9 | 116.4 | 2.46× faster |
| transpose | 16 × 64 | 238.5 | 97.1 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,812.5 | 3,583.0 | 2.46× faster |
| transpose | 1 × 3 | 238.5 | 96.9 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,854.0 | 3,583.0 | 2.47× faster |
| column stack | 1,024 elements | 1,879.8 | 759.4 | 2.48× faster |
| 3D vector addition | pre-existing rows | 287.4 | 116.0 | 2.48× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,375.0 | 958.5 | 2.48× faster |
| integer pow | 3 elements, int64 | 257.3 | 103.6 | 2.48× faster |
| 2D vector component-wise multiplication | pre-existing rows | 288.1 | 116.0 | 2.48× faster |
| unravel index | 3 elements | 467.1 | 187.9 | 2.49× faster |
| Arguments: interp period | 512 elements | 9,416.7 | 3,785.4 | 2.49× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,058.4 | 425.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| minimum | 3 elements | 262.7 | 105.4 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 334.0 | 2.49× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,785.4 | 5,525.0 | 2.50× faster |
| maximum | 3 elements | 262.5 | 105.2 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 417.0 | 2.50× faster |
| 3D vector component-wise multiplication | pre-existing rows | 290.2 | 116.2 | 2.50× faster |
| integer power | 3 elements, int64 | 257.0 | 102.9 | 2.50× faster |
| hypot | 3 elements | 257.9 | 103.2 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,542.0 | 1,417.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,020.5 | 1,208.0 | 2.50× faster |
| Arguments: std correction | 512 × 3, float64 | 13,837.5 | 5,533.3 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| unique: return counts | 512 elements | 7,460.5 | 2,979.2 | 2.50× faster |
| Output reuse: multiply | 8 × 3, float64 | 408.4 | 162.5 | 2.51× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,943.7 | 5,541.7 | 2.52× faster |
| arccos | 3 elements | 234.9 | 93.3 | 2.52× faster |
| Arguments: astype dtype | 8 × 3, float64 | 241.7 | 95.9 | 2.52× faster |
| sign | 3 elements | 236.8 | 93.9 | 2.52× faster |
| nonzero | 3 elements | 340.2 | 134.8 | 2.52× faster |
| cos | 3 elements | 234.0 | 92.7 | 2.52× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,166.0 | 2.54× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,947.9 | 2,737.5 | 2.54× faster |
| Output reuse: maximum | 8 × 3, float64 | 412.5 | 162.5 | 2.54× faster |
| count nonzero | 3 elements | 168.1 | 66.2 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 583.0 | 229.5 | 2.54× faster |
| tan | 3 elements | 235.8 | 92.6 | 2.55× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,466.7 | 575.0 | 2.55× faster |
| logical and | 3 elements | 262.3 | 102.6 | 2.56× faster |
| ceil | 3 elements | 231.7 | 90.6 | 2.56× faster |
| sin | 3 elements | 235.1 | 91.9 | 2.56× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 425.0 | 2.56× faster |
| integer floor divide | 3 elements, int64 | 256.8 | 100.3 | 2.56× faster |
| Output reuse: minimum | 8 × 3, float64 | 416.6 | 162.5 | 2.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| diag | 32 elements | 899.6 | 349.6 | 2.57× faster |
| Output reuse: fmax | 8 × 3, float64 | 408.4 | 158.4 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 792.0 | 2.58× faster |
| floor | 3 elements | 234.4 | 90.8 | 2.58× faster |
| in-place right shift | 1,024 elements | 645.5 | 250.0 | 2.58× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 1,000.0 | 2.58× faster |
| Arguments: reshape copy | 512 × 3, float64 | 958.3 | 370.9 | 2.58× faster |
| integer positive | 3 elements, int64 | 232.5 | 89.9 | 2.59× faster |
| integer not equal | 3 elements, int64 | 258.2 | 99.8 | 2.59× faster |
| integer negative | 3 elements, int64 | 230.6 | 89.1 | 2.59× faster |
| integer greater equal | 3 elements, int64 | 259.1 | 100.0 | 2.59× faster |
| bitwise invert | 3 elements | 229.7 | 88.6 | 2.59× faster |
| integer equal | 3 elements, int64 | 258.6 | 99.6 | 2.60× faster |
| integer less equal | 3 elements, int64 | 259.0 | 99.7 | 2.60× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 379.1 | 145.8 | 2.60× faster |
| integer less | 3 elements, int64 | 260.1 | 99.9 | 2.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,291.5 | 2,416.0 | 2.60× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 412.5 | 158.4 | 2.60× faster |
| integer greater | 3 elements, int64 | 259.0 | 99.4 | 2.61× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 959.0 | 2.61× faster |
| invert | 3 elements | 229.2 | 87.9 | 2.61× faster |
| result type | 1,024 elements | 134.6 | 51.4 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,584.0 | 1,750.0 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 875.0 | 334.0 | 2.62× faster |
| result type | 3 elements | 134.7 | 51.4 | 2.62× faster |
| bitwise xor | 3 elements | 255.1 | 97.3 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 333.0 | 2.63× faster |
| right shift | 3 elements | 255.5 | 97.2 | 2.63× faster |
| less | 3 elements | 265.0 | 100.7 | 2.63× faster |
| bitwise or | 3 elements | 255.3 | 97.0 | 2.63× faster |
| logical not | 3 elements | 234.9 | 89.2 | 2.63× faster |
| integer absolute | 3 elements, int64 | 231.8 | 88.0 | 2.63× faster |
| positive | 3 elements | 234.8 | 89.1 | 2.64× faster |
| bitwise not | 3 elements | 232.0 | 88.0 | 2.64× faster |
| integer abs | 3 elements, int64 | 232.3 | 88.1 | 2.64× faster |
| isscalar | 1,024 elements | 475.6 | 180.2 | 2.64× faster |
| unravel index | 1,024 elements | 1,880.8 | 712.5 | 2.64× faster |
| integer remainder | 3 elements, int64 | 258.7 | 98.0 | 2.64× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,122.9 | 425.0 | 2.64× faster |
| integer mod | 3 elements, int64 | 258.7 | 97.9 | 2.64× faster |
| isscalar | 3 elements | 473.7 | 179.2 | 2.64× faster |
| left shift | 3 elements | 256.7 | 97.0 | 2.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 291.0 | 2.65× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.3 | 154.2 | 2.65× faster |
| not equal | 3 elements | 265.1 | 100.1 | 2.65× faster |
| greater | 3 elements | 264.7 | 99.9 | 2.65× faster |
| bitwise and | 3 elements | 257.4 | 97.1 | 2.65× faster |
| equal | 3 elements | 265.1 | 100.0 | 2.65× faster |
| less equal | 3 elements | 264.9 | 99.9 | 2.65× faster |
| copysign | 1,024 elements | 703.8 | 265.0 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,458.0 | 5,062.5 | 2.66× faster |
| greater equal | 3 elements | 265.4 | 99.8 | 2.66× faster |
| integer add | 3 elements, int64 | 257.7 | 96.9 | 2.66× faster |
| in-place power | 1,024 elements | 666.0 | 250.0 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 666.5 | 250.0 | 2.67× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 375.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 250.0 | 2.67× faster |
| integer multiply | 3 elements, int64 | 259.3 | 97.0 | 2.67× faster |
| searchsorted | 1,024 elements | 8,114.0 | 3,034.0 | 2.67× faster |
| Output reuse: fmin | 8 × 3, float64 | 412.5 | 154.2 | 2.68× faster |
| count nonzero | 1,024 elements | 514.0 | 192.1 | 2.68× faster |
| integer maximum | 3 elements, int64 | 258.9 | 96.7 | 2.68× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,104.5 | 2,270.5 | 2.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,708.0 | 1,750.0 | 2.69× faster |
| where | 1,024 elements | 1,048.5 | 389.6 | 2.69× faster |
| integer minimum | 3 elements, int64 | 258.6 | 96.0 | 2.69× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.8 | 137.5 | 2.70× faster |
| reshape | 1,024 elements | 410.2 | 152.1 | 2.70× faster |
| Output reuse: mean | 512 × 3, float64 | 5,329.1 | 1,975.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,791.5 | 5,104.5 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,937.5 | 1,084.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,104.5 | 2,250.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 291.5 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| integer subtract | 3 elements, int64 | 260.2 | 95.5 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,521.0 | 4,958.0 | 2.73× faster |
| abs | 3 elements | 234.3 | 85.9 | 2.73× faster |
| round.decimals | 3 elements | 1,396.3 | 511.9 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,895.5 | 5,083.5 | 2.73× faster |
| absolute | 3 elements | 234.9 | 85.9 | 2.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,727.0 | 631.2 | 2.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,937.5 | 708.0 | 2.74× faster |
| Array method: sum | 1,024 elements | 572.6 | 209.2 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,167.0 | 791.5 | 2.74× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,854.5 | 1,042.0 | 2.74× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,725.0 | 629.1 | 2.74× faster |
| negative | 3 elements | 234.5 | 85.4 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 916.0 | 333.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 916.0 | 333.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 833.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 917.0 | 333.0 | 2.75× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,856.3 | 673.0 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| sqrt | 3 elements | 226.9 | 82.1 | 2.76× faster |
| column stack | 3 elements | 1,076.7 | 389.4 | 2.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 708.0 | 2.77× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 962.5 | 347.9 | 2.77× faster |
| Output reuse: positive | 512 × 3, float64 | 808.3 | 291.6 | 2.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.5 | 375.0 | 2.78× faster |
| 3D vector absolute value | pre-existing rows | 234.6 | 84.4 | 2.78× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 812.5 | 292.0 | 2.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 209.0 | 2.79× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 209.0 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,333.0 | 834.0 | 2.80× faster |
| integer operator.not equal | 3 elements, int64 | 274.5 | 98.1 | 2.80× faster |
| 3D vector component-wise division | pre-existing rows | 283.8 | 101.4 | 2.80× faster |
| integer operator.equal | 3 elements, int64 | 274.5 | 97.7 | 2.81× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 667.0 | 2.81× faster |
| integer operator.greater equal | 3 elements, int64 | 275.8 | 98.1 | 2.81× faster |
| integer operator.less | 3 elements, int64 | 276.3 | 98.0 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 235.2 | 83.4 | 2.82× faster |
| diff | 1,024 elements | 1,313.7 | 465.6 | 2.82× faster |
| Array method: astype | 1,024 elements | 649.7 | 229.7 | 2.83× faster |
| around.decimals | 3 elements | 1,436.5 | 507.7 | 2.83× faster |
| integer operator.less equal | 3 elements, int64 | 276.5 | 97.7 | 2.83× faster |
| integer operator.greater | 3 elements, int64 | 275.8 | 97.4 | 2.83× faster |
| integer pow | 1,024 elements, int64 | 1,815.9 | 641.1 | 2.83× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,042.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| integer power | 1,024 elements, int64 | 1,816.2 | 639.3 | 2.84× faster |
| integer operator.power | 3 elements, int64 | 281.0 | 98.8 | 2.84× faster |
| vstack | 3 elements | 1,161.9 | 407.9 | 2.85× faster |
| 2D vector component-wise division | pre-existing rows | 282.3 | 99.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 833.5 | 292.0 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 834.0 | 292.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.5 | 291.0 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,004.1 | 350.0 | 2.87× faster |
| stack | 1,024 elements | 1,589.8 | 553.4 | 2.87× faster |
| Arguments: tobytes order | 512 × 3, float64 | 887.5 | 308.3 | 2.88× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,245.9 | 779.1 | 2.88× faster |
| integer operator.power | 1,024 elements, int64 | 1,845.1 | 639.0 | 2.89× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 958.0 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,208.0 | 2.90× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 244.0 | 84.2 | 2.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,416.0 | 833.0 | 2.90× faster |
| bool | scalar 3 | 164.6 | 56.7 | 2.90× faster |
| bool | scalar 1,024 | 165.4 | 56.9 | 2.91× faster |
| 3D vector unary plus | pre-existing rows | 243.6 | 83.8 | 2.91× faster |
| 2D vector unary plus | pre-existing rows | 243.0 | 83.5 | 2.91× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 141.7 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 959.0 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 959.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.5 | 2.91× faster |
| integer operator.positive | 3 elements, int64 | 244.1 | 83.8 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 958.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 958.0 | 2.91× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,437.5 | 491.7 | 2.92× faster |
| Output reuse: copysign | 8 × 3, float64 | 408.3 | 139.6 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 854.5 | 292.0 | 2.93× faster |
| Output reuse: stack | 8 × 3, float64 | 1,531.3 | 520.8 | 2.94× faster |
| Output reuse: less equal | 8 × 3, float64 | 416.7 | 141.7 | 2.94× faster |
| Output reuse: not equal | 8 × 3, float64 | 416.7 | 141.6 | 2.94× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,706.7 | 6,691.4 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 792.0 | 2.95× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,485.4 | 504.1 | 2.95× faster |
| integer operator.negative | 3 elements, int64 | 239.9 | 81.4 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 959.0 | 2.95× faster |
| fliplr | 3 elements | 229.6 | 77.5 | 2.96× faster |
| Arguments: searchsorted right | 512 elements | 666.7 | 225.0 | 2.96× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 741.6 | 250.0 | 2.97× faster |
| fliplr | 1,024 elements | 230.6 | 77.7 | 2.97× faster |
| integer operator.invert | 3 elements, int64 | 241.3 | 81.1 | 2.98× faster |
| in-place power | 3 elements | 250.0 | 84.0 | 2.98× faster |
| operator.floordiv | 3 elements | 286.4 | 96.2 | 2.98× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,979.5 | 1,000.0 | 2.98× faster |
| random.rand | 3 elements | 344.8 | 115.4 | 2.99× faster |
| diag | 3 elements | 641.9 | 214.8 | 2.99× faster |
| integer operator.absolute | 3 elements, int64 | 240.9 | 80.6 | 2.99× faster |
| Arguments: index range | 8 × 3, float64 | 1,295.8 | 433.3 | 2.99× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,167.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 750.0 | 250.0 | 3.00× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,550.0 | 850.0 | 3.00× faster |
| Output reuse: greater | 8 × 3, float64 | 418.8 | 139.6 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 791.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| take | 1,024 elements | 2,907.1 | 967.5 | 3.00× faster |
| in-place left shift | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| reshape | 3 elements | 421.9 | 140.4 | 3.00× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,727.0 | 1,570.8 | 3.01× faster |
| array | 1,024 elements | 20,035.2 | 6,653.4 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,292.0 | 2,083.0 | 3.02× faster |
| Output reuse: less | 8 × 3, float64 | 416.7 | 137.5 | 3.03× faster |
| Array protocol: iter | 1,024 int64 elements | 20,065.8 | 6,617.6 | 3.03× faster |
| linalg.det | 32 × 32 | 4,856.8 | 1,601.0 | 3.03× faster |
| integer operator.bitwise and | 3 elements, int64 | 288.2 | 94.9 | 3.04× faster |
| operator.right shift | 3 elements | 284.7 | 93.7 | 3.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,062.5 | 3,968.8 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,166.5 | 3.04× faster |
| integer operator.remainder | 3 elements, int64 | 282.9 | 92.9 | 3.05× faster |
| flatnonzero | 3 elements | 584.4 | 191.9 | 3.05× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,583.5 | 4,458.5 | 3.05× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,583.0 | 4,458.0 | 3.05× faster |
| sort | 3 elements, non-monotonic | 514.0 | 168.5 | 3.05× faster |
| Array method: max | 3 elements | 375.1 | 122.9 | 3.05× faster |
| array equiv | 3 elements | 922.3 | 301.7 | 3.06× faster |
| operator.left shift | 3 elements | 285.7 | 93.4 | 3.06× faster |
| Output reuse: greater equal | 8 × 3, float64 | 420.9 | 137.5 | 3.06× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 312.5 | 3.07× faster |
| Arguments: reshape copy | 8 × 3, float64 | 704.2 | 229.1 | 3.07× faster |
| broadcast arrays | 1,024 elements | 751.9 | 244.4 | 3.08× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,666.7 | 541.6 | 3.08× faster |
| operator.xor | 3 elements | 288.1 | 93.6 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 270.5 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,020.5 | 3,250.0 | 3.08× faster |
| broadcast arrays | 3 elements | 756.0 | 245.0 | 3.09× faster |
| eye | 32 × 32 | 978.1 | 316.5 | 3.09× faster |
| integer operator.multiply | 3 elements, int64 | 288.8 | 93.4 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,270.5 | 4,291.5 | 3.09× faster |
| Array method: prod | 3 elements | 434.2 | 140.4 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,229.5 | 4,271.0 | 3.10× faster |
| integer operator.bitwise or | 3 elements, int64 | 289.9 | 93.5 | 3.10× faster |
| Array method: min | 3 elements | 375.8 | 121.2 | 3.10× faster |
| determinant | 32 × 32 | 4,966.5 | 1,601.5 | 3.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,166.0 | 3.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 334.0 | 3.12× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,679.2 | 537.5 | 3.12× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,877.1 | 600.0 | 3.13× faster |
| not equal | 1,024 elements | 670.0 | 213.9 | 3.13× faster |
| integer operator.subtract | 3 elements, int64 | 285.7 | 91.2 | 3.13× faster |
| variable-count repeat | 8 elements, int64, reversed | 916.0 | 292.0 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 292.0 | 3.14× faster |
| less | 1,024 elements | 669.3 | 212.6 | 3.15× faster |
| greater equal | 1,024 elements | 669.7 | 212.6 | 3.15× faster |
| frombuffer.offset | 1,024 elements | 317.7 | 100.8 | 3.15× faster |
| less equal | 1,024 elements | 669.7 | 212.4 | 3.15× faster |
| greater | 1,024 elements | 669.3 | 212.2 | 3.15× faster |
| equal | 1,024 elements | 670.6 | 212.5 | 3.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| Arguments: full like shape | 512 × 3, float64 | 987.5 | 312.5 | 3.16× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,187.5 | 691.7 | 3.16× faster |
| integer operator.add | 3 elements, int64 | 288.2 | 91.1 | 3.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 959.0 | 3.17× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,818.8 | 572.9 | 3.17× faster |
| Output reuse: clip | 8 × 3, float64 | 1,204.2 | 379.2 | 3.18× faster |
| hstack | 1,024 elements | 1,153.4 | 362.8 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,458.0 | 458.5 | 3.18× faster |
| Arguments: unique equal nan | 512 elements | 7,606.3 | 2,391.6 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.0 | 458.0 | 3.18× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 209.0 | 3.19× faster |
| Arguments: ones like shape | 512 × 3, float64 | 983.3 | 308.3 | 3.19× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 970.8 | 304.2 | 3.19× faster |
| 3D vector negation | pre-existing rows | 245.2 | 76.8 | 3.19× faster |
| frombuffer.offset | 3 elements | 322.7 | 101.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.5 | 208.5 | 3.20× faster |
| positive | 1,024 elements | 634.6 | 198.4 | 3.20× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 454.7 | 142.1 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,193.7 | 683.3 | 3.21× faster |
| moveaxis | 16 × 64 | 1,557.1 | 485.0 | 3.21× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,166.0 | 3.22× faster |
| moveaxis | 1 × 3 | 1,556.9 | 484.0 | 3.22× faster |
| 2D vector negation | pre-existing rows | 245.5 | 76.3 | 3.22× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,254.2 | 700.0 | 3.22× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 833.0 | 3.23× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 792.0 | 3.24× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 167.0 | 3.25× faster |
| variable-count repeat | 8 elements, int64, contiguous | 812.5 | 250.0 | 3.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 833.0 | 3.25× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,727.1 | 837.5 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 541.0 | 166.0 | 3.26× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 792.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,270.5 | 1,000.0 | 3.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,271.0 | 1,000.0 | 3.27× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,010.4 | 308.3 | 3.28× faster |
| Array protocol: repr | 1,024 int64 elements | 14,067.9 | 4,260.2 | 3.30× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 812.5 | 3.31× faster |
| Output reuse: argmax | 8 × 3, float64 | 620.8 | 187.5 | 3.31× faster |
| cumprod | 1,024 elements | 4,529.0 | 1,367.8 | 3.31× faster |
| nonzero | 1,024 elements | 2,380.4 | 717.7 | 3.32× faster |
| array equiv | 1,024 elements | 1,383.1 | 416.9 | 3.32× faster |
| Output reuse: argmin | 8 × 3, float64 | 622.9 | 187.5 | 3.32× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,183.3 | 1,558.4 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,083.0 | 625.0 | 3.33× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,187.5 | 356.2 | 3.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 833.0 | 3.35× faster |
| eye | 2 × 2 | 667.3 | 199.0 | 3.35× faster |
| rollaxis | 1 × 3 | 386.9 | 115.2 | 3.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,042.0 | 3.36× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.5 | 583.0 | 3.36× faster |
| array equal | 3 elements | 790.2 | 235.0 | 3.36× faster |
| intp | scalar 3 | 189.2 | 56.2 | 3.37× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,729.1 | 1,404.2 | 3.37× faster |
| Array protocol: iter | 3 int64 elements | 425.7 | 126.4 | 3.37× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,191.7 | 2,133.3 | 3.37× faster |
| rollaxis | 16 × 64 | 388.3 | 115.0 | 3.38× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,206.3 | 2,133.3 | 3.38× faster |
| all | 1,024 elements | 1,468.3 | 434.2 | 3.38× faster |
| intp | scalar 1,024 | 189.4 | 56.0 | 3.38× faster |
| ix  | 1,024 elements | 1,294.8 | 382.8 | 3.38× faster |
| full | 1,024 elements | 638.8 | 188.5 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 959.0 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.5 | 541.0 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,792.0 | 1,708.0 | 3.39× faster |
| int64 | scalar 1,024 | 187.7 | 55.2 | 3.40× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,239.6 | 658.3 | 3.40× faster |
| flatnonzero | 1,024 elements | 2,632.3 | 773.3 | 3.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,239.5 | 1,537.5 | 3.41× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,271.0 | 958.5 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,834.0 | 1,708.0 | 3.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 792.0 | 3.42× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 792.0 | 3.42× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 792.0 | 3.42× faster |
| trace | 32 × 32 | 688.7 | 201.3 | 3.42× faster |
| clip | 1,024 elements | 1,879.2 | 548.4 | 3.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,854.5 | 541.0 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,292.0 | 1,833.0 | 3.43× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,584.0 | 1,042.0 | 3.44× faster |
| int64 | scalar 3 | 188.1 | 54.6 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.5 | 459.0 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,583.0 | 458.5 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 458.5 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,166.0 | 625.0 | 3.47× faster |
| logical or | 1,024 elements | 1,057.2 | 304.6 | 3.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,333.0 | 959.0 | 3.48× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,333.5 | 959.0 | 3.48× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,000.0 | 287.5 | 3.48× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,545.9 | 7,612.5 | 3.49× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,508.3 | 7,887.5 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,250.0 | 1,792.0 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,250.0 | 1,791.0 | 3.49× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,606.3 | 7,612.5 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,291.0 | 1,791.0 | 3.51× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,145.8 | 325.0 | 3.53× faster |
| diff | 3 elements | 1,115.8 | 316.3 | 3.53× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,806.2 | 7,583.3 | 3.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,917.0 | 542.0 | 3.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,834.0 | 1,084.0 | 3.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 458.5 | 3.54× faster |
| Output reuse: not equal | 512 × 3, float64 | 975.0 | 275.0 | 3.55× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.5 | 645.5 | 3.55× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,972.9 | 7,862.5 | 3.56× faster |
| array equal | 1,024 elements | 1,254.2 | 352.3 | 3.56× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,937.0 | 1,666.0 | 3.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,937.5 | 1,666.0 | 3.56× faster |
| ix  | 3 elements | 1,301.0 | 365.0 | 3.56× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,110.4 | 7,885.4 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,542.0 | 1,833.0 | 3.57× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,093.7 | 7,587.5 | 3.57× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,083.0 | 583.0 | 3.57× faster |
| full like | 1,024 elements | 746.2 | 208.8 | 3.57× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,937.5 | 542.0 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,812.5 | 1,625.0 | 3.58× faster |
| Arguments: index tuple | 8 × 3, float64 | 970.8 | 270.9 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,083.0 | 1,417.0 | 3.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,833.0 | 1,625.0 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,833.0 | 1,625.0 | 3.59× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,237.5 | 7,862.5 | 3.59× faster |
| meshgrid | two 32-element vectors | 6,406.5 | 1,783.8 | 3.59× faster |
| divmod | 3 elements | 608.2 | 169.2 | 3.59× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,727.2 | 1,314.5 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.5 | 3.60× faster |
| Array method: any | 3 elements | 730.6 | 203.1 | 3.60× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 625.0 | 3.60× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 625.0 | 3.60× faster |
| Arguments: index tuple | 512 × 3, float64 | 975.0 | 270.8 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,958.0 | 542.0 | 3.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,958.0 | 541.5 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 1,417.0 | 3.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,812.5 | 500.0 | 3.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,646.0 | 1,833.0 | 3.63× faster |
| trace | 1 × 3 | 688.3 | 189.2 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 583.0 | 3.64× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,542.0 | 1,791.0 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,479.5 | 1,500.0 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,208.0 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,562.5 | 1,791.0 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,958.0 | 1,625.0 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,833.0 | 1,042.0 | 3.68× faster |
| Arguments: astype dtype | 512 × 3, float64 | 889.6 | 241.7 | 3.68× faster |
| Output reuse: less equal | 512 × 3, float64 | 966.7 | 262.5 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,654.1 | 1,800.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 417.0 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,562.5 | 1,500.0 | 3.71× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,856.2 | 500.0 | 3.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,562.0 | 958.5 | 3.72× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,562.5 | 958.5 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 541.5 | 145.5 | 3.72× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,535.4 | 412.5 | 3.72× faster |
| identity | 32 × 32 | 1,219.4 | 327.3 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,437.5 | 1,459.0 | 3.73× faster |
| Output reuse: less | 512 × 3, float64 | 970.9 | 260.4 | 3.73× faster |
| isneginf | 1,024 elements | 1,146.2 | 307.3 | 3.73× faster |
| Output reuse: equal | 512 × 3, float64 | 964.5 | 258.4 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,542.0 | 1,479.5 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,687.5 | 450.0 | 3.75× faster |
| take | 3 elements | 589.8 | 157.1 | 3.75× faster |
| Output reuse: greater | 512 × 3, float64 | 970.9 | 258.4 | 3.76× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,158.3 | 1,904.2 | 3.76× faster |
| Output reuse: greater equal | 512 × 3, float64 | 975.0 | 258.4 | 3.77× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.5 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 458.0 | 3.82× faster |
| ones | 1,024 elements | 698.5 | 182.7 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,916.0 | 500.0 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 520.5 | 3.84× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,250.0 | 1,625.0 | 3.85× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,497.9 | 1,429.1 | 3.85× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,506.3 | 1,429.1 | 3.85× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,277.0 | 850.0 | 3.86× faster |
| stack | 3 elements | 1,246.5 | 322.6 | 3.86× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,112.5 | 287.5 | 3.87× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,791.7 | 3,300.0 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,312.5 | 1,625.0 | 3.88× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,554.2 | 400.0 | 3.89× faster |
| expand dims | 1,024 elements | 911.0 | 234.4 | 3.89× faster |
| Output reuse: prod | 512 × 3, float64 | 3,848.0 | 989.6 | 3.89× faster |
| expand dims | 3 elements | 916.3 | 235.2 | 3.90× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,333.0 | 1,625.0 | 3.90× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,285.4 | 841.7 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 500.0 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,375.0 | 1,625.0 | 3.92× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,604.2 | 408.4 | 3.93× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 666.0 | 3.94× faster |
| ravel multi index | 3 elements | 597.5 | 151.5 | 3.94× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,645.5 | 417.0 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,791.0 | 958.0 | 3.96× faster |
| around | 1,024 elements | 791.3 | 199.4 | 3.97× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,646.0 | 666.0 | 3.97× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 508.0 | 127.7 | 3.98× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,812.5 | 1,458.0 | 3.99× faster |
| broadcast shapes | 3 elements | 745.6 | 186.7 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 667.0 | 4.00× faster |
| cross | 1,024 × 3 | 14,839.4 | 3,709.3 | 4.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,834.0 | 1,458.0 | 4.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 666.5 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,666.5 | 666.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 333.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.5 | 333.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.5 | 4.01× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,670.8 | 416.7 | 4.01× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 520.3 | 129.7 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 523.4 | 130.0 | 4.03× faster |
| broadcast shapes | 1,024 elements | 752.5 | 186.9 | 4.03× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 667.0 | 4.03× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,837.5 | 704.2 | 4.03× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.0 | 128.6 | 4.04× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,666.6 | 410.5 | 4.06× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,542.0 | 625.0 | 4.07× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,542.0 | 625.0 | 4.07× faster |
| Arguments: searchsorted right | 8 elements | 645.9 | 158.3 | 4.08× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 521.9 | 127.9 | 4.08× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,041.7 | 42,025.0 | 4.09× faster |
| round | 1,024 elements | 786.7 | 192.1 | 4.10× faster |
| 2D vector addition | indexed row, tuple as right operand | 523.2 | 127.6 | 4.10× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.0 | 625.0 | 4.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 834.0 | 4.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 833.0 | 4.15× faster |
| 2D vector addition | indexed row, tuple as left operand | 540.1 | 130.1 | 4.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 833.0 | 4.15× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 795.8 | 191.6 | 4.15× faster |
| Arguments: take clip | 512 × 3, float64 | 4,450.0 | 1,070.8 | 4.16× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.9 | 127.0 | 4.18× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 514.6 | 123.0 | 4.18× faster |
| cumsum | 1,024 elements | 4,478.7 | 1,069.4 | 4.19× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,152.1 | 275.0 | 4.19× faster |
| 3D vector addition | indexed row, tuple as left operand | 545.2 | 130.1 | 4.19× faster |
| integer true divide | 3 elements, int64 | 531.8 | 126.7 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 625.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| 3D vector addition | indexed row, tuple as right operand | 545.4 | 129.5 | 4.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,141.7 | 508.3 | 4.21× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,668.7 | 395.8 | 4.22× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,072.9 | 491.6 | 4.22× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 545.0 | 128.9 | 4.23× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 544.3 | 128.6 | 4.23× faster |
| integer divide | 3 elements, int64 | 538.6 | 127.1 | 4.24× faster |
| Arguments: ones like shape | 8 × 3, float64 | 812.5 | 191.7 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| Output reuse: take | 512 × 3, float64 | 3,925.0 | 925.0 | 4.24× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,320.8 | 1,489.5 | 4.24× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 543.4 | 128.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,170.8 | 275.0 | 4.26× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 604.2 | 141.6 | 4.27× faster |
| identity | 2 × 2 | 907.5 | 212.5 | 4.27× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 544.9 | 127.5 | 4.27× faster |
| Array method: sum | 3 elements | 379.5 | 88.6 | 4.28× faster |
| in-place floor divide | 1,024 elements | 1,791.5 | 417.0 | 4.30× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 789.5 | 183.3 | 4.31× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 792.0 | 4.34× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,062.5 | 475.0 | 4.34× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 538.6 | 124.0 | 4.34× faster |
| interp.unordered | 3 elements | 512.7 | 117.9 | 4.35× faster |
| array split | 1,024 elements | 3,531.0 | 810.2 | 4.36× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 792.0 | 4.37× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 792.0 | 4.37× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 792.0 | 4.37× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 334.0 | 4.37× faster |
| Arguments: full like shape | 8 × 3, float64 | 820.8 | 187.5 | 4.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.0 | 333.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| Array method: mean | 1,024 elements | 1,400.0 | 319.0 | 4.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,500.0 | 1,250.0 | 4.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,500.0 | 1,250.0 | 4.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 917.0 | 4.41× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,395.8 | 316.6 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 292.0 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,247.9 | 954.2 | 4.45× faster |
| interp | 3 elements | 510.6 | 114.0 | 4.48× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,312.5 | 291.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| split | 1,024 elements | 3,904.2 | 866.2 | 4.51× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,995.8 | 1,100.0 | 4.54× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,133.4 | 468.8 | 4.55× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,520.5 | 334.0 | 4.55× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,708.0 | 375.0 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 291.5 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 291.5 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,667.0 | 583.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.5 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 145.5 | 4.58× faster |
| array split | 3 elements | 3,059.6 | 667.3 | 4.59× faster |
| full | 3 elements | 475.6 | 103.7 | 4.59× faster |
| broadcast to | 1,024 elements | 1,385.2 | 301.7 | 4.59× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 750.0 | 4.61× faster |
| broadcast to | 3 elements | 1,389.8 | 301.3 | 4.61× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.5 | 334.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,542.0 | 334.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,127.1 | 675.0 | 4.63× faster |
| indices | 32 × 32 | 2,070.2 | 446.7 | 4.63× faster |
| integer operator.true divide | 3 elements, int64 | 558.0 | 120.2 | 4.64× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,395.8 | 300.0 | 4.65× faster |
| split | 3 elements | 3,388.3 | 726.7 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 750.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.5 | 312.5 | 4.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,797.9 | 1,456.2 | 4.67× faster |
| ones like | 1,024 elements | 857.5 | 183.1 | 4.68× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,834.0 | 604.5 | 4.69× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| meshgrid | two 3-element vectors | 5,855.4 | 1,244.8 | 4.70× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 292.0 | 4.71× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.8 | 450.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,375.0 | 291.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,479.5 | 312.5 | 4.73× faster |
| full like | 3 elements | 588.5 | 124.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| zeros like: dtype=int | 512 elements | 833.4 | 175.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,583.5 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,584.0 | 542.0 | 4.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 917.0 | 4.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 917.0 | 4.77× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.5 | 270.5 | 4.77× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| in-place bitwise xor | 3 elements | 500.0 | 104.5 | 4.78× faster |
| matmul | 3 elements | 518.2 | 108.1 | 4.79× faster |
| std | 1,024 elements | 5,422.3 | 1,130.6 | 4.80× faster |
| isposinf | 1,024 elements | 1,467.7 | 305.8 | 4.80× faster |
| zeros like | 1,024 elements | 801.8 | 166.7 | 4.81× faster |
| zeros like: dtype=float | 512 elements | 822.9 | 170.9 | 4.82× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 448.8 | 93.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 500.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 312.5 | 4.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 709.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,554.2 | 1,137.5 | 4.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,062.5 | 625.0 | 4.90× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 33,152.1 | 6,764.6 | 4.90× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,195.8 | 447.9 | 4.90× faster |
| where | 3 elements | 531.9 | 108.2 | 4.92× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,458.5 | 500.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,666.5 | 542.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,645.5 | 334.0 | 4.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,104.5 | 833.0 | 4.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.0 | 312.5 | 4.93× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,645.5 | 333.0 | 4.94× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,206.2 | 445.9 | 4.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 479.5 | 4.95× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,687.5 | 542.0 | 4.96× faster |
| sum | 1,024 elements | 1,042.0 | 209.9 | 4.96× faster |
| 2D vector addition | existing row, tuple as left operand | 460.9 | 92.8 | 4.97× faster |
| 2D vector subtraction | existing row, tuple as right operand | 456.4 | 91.7 | 4.98× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,435.4 | 6,710.4 | 4.98× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,264.6 | 454.1 | 4.99× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 455.8 | 91.3 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 584.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,459.0 | 292.0 | 5.00× faster |
| 2D vector subtraction | existing row, tuple as left operand | 464.6 | 92.9 | 5.00× faster |
| repeat | 3 elements | 562.7 | 112.5 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.5 | 291.5 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,292.0 | 458.0 | 5.00× faster |
| vecdot | 3 elements | 476.5 | 95.2 | 5.01× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 464.8 | 92.8 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,187.5 | 833.0 | 5.03× faster |
| 2D vector addition | existing row, tuple as right operand | 459.7 | 91.2 | 5.04× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,479.5 | 292.0 | 5.07× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,875.0 | 566.7 | 5.07× faster |
| 3D vector subtraction | existing row, tuple as right operand | 481.8 | 94.9 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,479.5 | 291.0 | 5.08× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 483.8 | 95.1 | 5.09× faster |
| 3D vector subtraction | existing row, tuple as left operand | 483.0 | 94.9 | 5.09× faster |
| 3D vector addition | existing row, tuple as left operand | 485.6 | 95.3 | 5.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,083.5 | 604.5 | 5.10× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.0 | 792.0 | 5.10× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 451.5 | 88.4 | 5.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,458.0 | 479.5 | 5.13× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 483.3 | 94.2 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 584.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,172.9 | 4,695.8 | 5.15× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,979.0 | 1,937.5 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,225.0 | 237.5 | 5.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 482.0 | 93.4 | 5.16× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,895.5 | 1,917.0 | 5.16× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,042.0 | 395.5 | 5.16× faster |
| 3D vector addition | existing row, tuple as right operand | 483.3 | 93.6 | 5.16× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 30,020.8 | 5,812.5 | 5.16× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.5 | 250.0 | 5.17× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,293.7 | 4,681.2 | 5.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,166.5 | 417.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 417.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| Arguments: index memoryview | 512 × 3, float64 | 5,231.2 | 1,004.2 | 5.21× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,762.5 | 337.5 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.5 | 375.0 | 5.22× faster |
| linspace: dtype=float64 | 512 samples | 3,004.2 | 575.0 | 5.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,417.0 | 270.5 | 5.24× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 475.8 | 90.7 | 5.25× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,841.7 | 541.7 | 5.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,416.5 | 458.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,187.5 | 792.0 | 5.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.5 | 583.0 | 5.29× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,591.6 | 1,056.3 | 5.29× faster |
| rad2deg | 1,024 elements | 1,273.1 | 240.2 | 5.30× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,773.0 | 4,672.9 | 5.30× faster |
| degrees | 1,024 elements | 1,273.3 | 239.7 | 5.31× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,673.0 | 5,773.0 | 5.31× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,770.5 | 333.0 | 5.32× faster |
| 2D vector cross product | pre-existing rows | 304.4 | 57.1 | 5.33× faster |
| Output reuse: logical and | 8 × 3, float64 | 933.3 | 175.0 | 5.33× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,516.6 | 283.3 | 5.35× faster |
| Output reuse: logical xor | 8 × 3, float64 | 939.5 | 175.0 | 5.37× faster |
| integer operator.matmul | 3 elements, int64 | 512.8 | 95.5 | 5.37× faster |
| Array method: all | 3 elements | 642.8 | 119.7 | 5.37× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,479.0 | 834.0 | 5.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,375.0 | 1,000.0 | 5.38× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,525.0 | 283.4 | 5.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 270.5 | 5.39× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,447.9 | 4,714.6 | 5.40× faster |
| zeros like: dtype=int | 8 elements | 720.9 | 133.3 | 5.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 500.0 | 5.42× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,564.6 | 4,716.7 | 5.42× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| zeros like: dtype=bool | 512 elements | 768.7 | 141.7 | 5.42× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,406.2 | 441.6 | 5.45× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,789.5 | 4,547.9 | 5.45× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,670.9 | 4,706.3 | 5.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,729.5 | 500.0 | 5.46× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,852.1 | 4,704.1 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| zeros like: dtype=bool | 8 elements | 716.6 | 129.2 | 5.55× faster |
| Array method: any | 1,024 elements | 1,129.6 | 203.5 | 5.55× faster |
| interp.unordered | 1,024 elements | 51,998.5 | 9,361.5 | 5.55× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,625.0 | 292.0 | 5.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,625.0 | 292.0 | 5.57× faster |
| ravel multi index | 1,024 elements | 3,631.5 | 651.5 | 5.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 583.0 | 5.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,416.0 | 792.0 | 5.58× faster |
| zeros like: dtype=float | 8 elements | 720.9 | 129.2 | 5.58× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 500.0 | 5.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,021.0 | 541.0 | 5.58× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,437.5 | 792.0 | 5.60× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,229.0 | 750.0 | 5.64× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 312.5 | 5.64× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,708.0 | 833.0 | 5.65× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| tile | 1,024 elements | 1,865.0 | 329.0 | 5.67× faster |
| Output reuse: amin | 512 × 3, float64 | 6,654.2 | 1,170.8 | 5.68× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,408.3 | 772.9 | 5.70× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,250.0 | 917.0 | 5.73× faster |
| radians | 1,024 elements | 1,272.9 | 222.3 | 5.73× faster |
| Output reuse: logical or | 8 × 3, float64 | 939.5 | 162.5 | 5.78× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,583.5 | 792.0 | 5.79× faster |
| inner | 3 elements | 468.3 | 80.6 | 5.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,667.0 | 459.0 | 5.81× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,125.0 | 537.5 | 5.81× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,350.0 | 404.2 | 5.81× faster |
| deg2rad | 1,024 elements | 1,273.6 | 218.9 | 5.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 500.0 | 5.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 500.0 | 5.83× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,466.6 | 420.9 | 5.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,167.0 | 709.0 | 5.88× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,474.9 | 420.8 | 5.88× faster |
| fabs | 1,024 elements | 1,288.3 | 218.5 | 5.90× faster |
| argwhere | 1,024 elements | 3,761.1 | 637.6 | 5.90× faster |
| argmin | 3 elements | 611.5 | 103.5 | 5.91× faster |
| Output reuse: isneginf | 8 × 3, float64 | 812.5 | 137.5 | 5.91× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,208.5 | 542.0 | 5.92× faster |
| argmax | 3 elements | 609.8 | 102.7 | 5.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,458.5 | 750.0 | 5.94× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,708.5 | 791.5 | 5.95× faster |
| Array method: mean | 3 elements | 1,186.7 | 199.4 | 5.95× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place left shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| Output reuse: sum | 8 × 3, float64 | 1,191.6 | 200.0 | 5.96× faster |
| unique: return index | 512 elements | 13,612.5 | 2,283.4 | 5.96× faster |
| in-place bitwise or | 3 elements | 500.0 | 83.5 | 5.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,250.0 | 375.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 583.0 | 6.00× faster |
| searchsorted | 3 elements | 587.3 | 97.5 | 6.02× faster |
| operator.matmul | 3 elements | 518.1 | 85.8 | 6.04× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,108.3 | 183.3 | 6.05× faster |
| hstack | 3 elements | 830.9 | 137.4 | 6.05× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,545.8 | 420.9 | 6.05× faster |
| allclose | 1,024 elements | 10,617.3 | 1,751.3 | 6.06× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,541.0 | 584.0 | 6.06× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,041.5 | 500.0 | 6.08× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,291.0 | 375.0 | 6.11× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,645.8 | 268.7 | 6.13× faster |
| around | 3 elements | 617.3 | 100.6 | 6.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 250.0 | 6.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| argsort | 3 elements, non-monotonic | 728.8 | 117.1 | 6.22× faster |
| linspace: dtype=int64 | 512 samples | 3,816.6 | 610.4 | 6.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,833.5 | 917.0 | 6.36× faster |
| Output reuse: prod | 8 × 3, float64 | 1,141.7 | 179.2 | 6.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 209.0 | 6.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 312.5 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 416.0 | 6.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,937.5 | 458.0 | 6.41× faster |
| unique: return index | 8 elements | 2,625.0 | 408.3 | 6.43× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,527.0 | 237.5 | 6.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,958.5 | 459.0 | 6.45× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 458.0 | 6.46× faster |
| diagflat | 32 elements | 2,514.6 | 386.2 | 6.51× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 950.0 | 145.8 | 6.52× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.6 | 270.8 | 6.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,979.0 | 916.5 | 6.52× faster |
| mean | 1,024 elements | 1,589.0 | 243.1 | 6.54× faster |
| ones | 3 elements | 541.3 | 82.1 | 6.59× faster |
| 3D vector dot product | pre-existing rows | 363.3 | 55.1 | 6.59× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,020.5 | 458.0 | 6.59× faster |
| dot | 3 elements | 363.4 | 55.1 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 416.0 | 6.61× faster |
| Output reuse: amax | 8 × 3, float64 | 1,256.3 | 189.6 | 6.63× faster |
| 2D vector dot product | pre-existing rows | 362.7 | 54.4 | 6.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 416.0 | 6.71× faster |
| Output reuse: any | 8 × 3, float64 | 1,154.2 | 170.9 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.5 | 6.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 208.0 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| linspace: dtype=int64 | 8 samples | 2,991.7 | 437.5 | 6.84× faster |
| Output reuse: all | 512 × 3, float64 | 4,508.4 | 658.3 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 291.0 | 6.87× faster |
| Arguments: unique options | 512 elements | 20,279.2 | 2,939.5 | 6.90× faster |
| Output reuse: all | 8 × 3, float64 | 1,179.2 | 170.8 | 6.90× faster |
| ones like | 3 elements | 688.1 | 99.4 | 6.92× faster |
| round | 3 elements | 588.6 | 84.8 | 6.94× faster |
| linspace: dtype=bool | 512 samples | 3,400.0 | 485.4 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.0 | 416.0 | 7.01× faster |
| Output reuse: amin | 8 × 3, float64 | 1,256.3 | 179.2 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 416.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,062.5 | 292.0 | 7.06× faster |
| isclose | 1,024 elements | 9,651.9 | 1,364.2 | 7.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 458.0 | 7.10× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 208.0 | 7.11× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 208.0 | 7.11× faster |
| squared length | 3 elements | 382.7 | 53.6 | 7.14× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,675.0 | 1,770.8 | 7.16× faster |
| 3D vector squared length | pre-existing rows | 383.9 | 53.6 | 7.16× faster |
| nansum | 1,024 elements, finite/NaN | 4,120.6 | 574.4 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 417.0 | 7.19× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,708.5 | 1,625.0 | 7.21× faster |
| linspace: dtype=float64 | 8 samples | 2,583.3 | 358.3 | 7.21× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D vector squared length | pre-existing rows | 382.4 | 53.0 | 7.22× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,339.6 | 1,704.1 | 7.24× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,370.8 | 1,700.0 | 7.28× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,333.0 | 458.0 | 7.28× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,333.0 | 458.0 | 7.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 375.0 | 7.33× faster |
| outer | 3 elements | 1,069.0 | 145.4 | 7.35× faster |
| cumsum | 3 elements | 855.2 | 115.2 | 7.42× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,250.0 | 437.5 | 7.43× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,491.7 | 200.0 | 7.46× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,000.0 | 792.0 | 7.58× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 187.5 | 7.67× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,041.7 | 135.4 | 7.69× faster |
| random.uniform | 3 elements | 1,063.3 | 137.9 | 7.71× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,868.7 | 2,695.8 | 7.74× faster |
| Arguments: interp period | 8 elements | 5,460.4 | 704.2 | 7.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,174.6 | 149.1 | 7.88× faster |
| linspace: retstep=True | 512 samples | 2,845.8 | 358.3 | 7.94× faster |
| linspace: endpoint=False | 512 samples | 2,635.4 | 329.2 | 8.01× faster |
| Arguments: index memoryview | 8 × 3, float64 | 968.8 | 120.9 | 8.01× faster |
| vector norm: ord=1, axis=0 | 8 elements | 975.0 | 120.9 | 8.06× faster |
| unique: axis=0, return counts | 512 × 2 | 126,575.0 | 15,643.8 | 8.09× faster |
| outer | 1,024 elements | 8,722.1 | 1,075.4 | 8.11× faster |
| linspace: dtype=bool | 8 samples | 2,760.5 | 339.6 | 8.13× faster |
| zeros like | 3 elements | 638.9 | 78.3 | 8.16× faster |
| squared distance | 3 elements | 625.5 | 76.6 | 8.17× faster |
| diagflat | 3 elements | 2,183.1 | 267.1 | 8.17× faster |
| prod | 3 elements | 837.9 | 102.3 | 8.19× faster |
| isneginf | 3 elements | 803.7 | 98.1 | 8.19× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,625.0 | 1,416.5 | 8.21× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.5 | 208.0 | 8.21× faster |
| cumprod | 3 elements | 808.1 | 97.2 | 8.31× faster |
| indices | 2 × 2 | 1,504.4 | 180.4 | 8.34× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,668.7 | 200.0 | 8.34× faster |
| Output reuse: any | 512 × 3, float64 | 4,183.3 | 500.0 | 8.37× faster |
| 3D vector squared distance | pre-existing rows | 630.0 | 75.2 | 8.38× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,677.1 | 200.0 | 8.39× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,195.8 | 141.6 | 8.44× faster |
| linspace: retstep=True | 8 samples | 2,429.1 | 287.5 | 8.45× faster |
| 2D vector squared distance | pre-existing rows | 626.9 | 74.0 | 8.47× faster |
| linspace: endpoint=False | 8 samples | 2,225.0 | 262.5 | 8.48× faster |
| ptp | 3 elements | 1,323.5 | 156.0 | 8.48× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,116.7 | 129.1 | 8.65× faster |
| any | 3 elements | 1,092.3 | 125.8 | 8.68× faster |
| unique: axis=0, return index | 512 × 2 | 134,239.6 | 15,172.9 | 8.85× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,614.6 | 15,768.8 | 8.98× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,235.4 | 137.5 | 8.98× faster |
| interp.periodic | 3 elements | 5,305.0 | 580.8 | 9.13× faster |
| 3D vector distance | pre-existing rows | 952.2 | 103.5 | 9.20× faster |
| distance | 3 elements | 956.8 | 103.6 | 9.24× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,200.0 | 129.2 | 9.29× faster |
| 2D vector distance | pre-existing rows | 952.1 | 101.7 | 9.36× faster |
| linspace | 1,024 elements | 2,978.2 | 316.5 | 9.41× faster |
| amax | 3 elements | 816.8 | 86.7 | 9.42× faster |
| sum | 3 elements | 845.9 | 89.3 | 9.47× faster |
| amin | 3 elements | 812.0 | 85.5 | 9.50× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,191.6 | 225.0 | 9.74× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,195.8 | 225.0 | 9.76× faster |
| roll | 1,024 elements | 3,498.3 | 351.9 | 9.94× faster |
| clip | 3 elements | 1,153.2 | 114.5 | 10.07× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,702.1 | 166.7 | 10.21× faster |
| Output reuse: mean | 8 × 3, float64 | 2,085.5 | 202.0 | 10.32× faster |
| isposinf | 3 elements | 1,021.3 | 97.3 | 10.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,375.0 | 604.5 | 10.55× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,343.7 | 695.8 | 10.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,209.0 | 583.0 | 10.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,250.0 | 583.0 | 10.72× faster |
| random.randint | 3 elements | 2,151.9 | 200.0 | 10.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,354.0 | 584.0 | 10.88× faster |
| linalg.norm | 3 elements | 681.0 | 61.7 | 11.04× faster |
| 3D vector length (norm) | pre-existing rows | 677.4 | 61.2 | 11.07× faster |
| 2D vector length (norm) | pre-existing rows | 675.9 | 60.7 | 11.14× faster |
| mean | 3 elements | 1,371.9 | 122.3 | 11.22× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,625.0 | 583.0 | 11.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,625.0 | 583.0 | 11.36× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,645.5 | 583.0 | 11.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,667.0 | 584.0 | 11.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.0 | 11.42× faster |
| nansum | 3 elements, finite/NaN | 2,105.0 | 182.1 | 11.56× faster |
| any | 1,024 elements | 1,473.5 | 126.2 | 11.68× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,458.0 | 209.0 | 11.76× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,093.7 | 1,245.8 | 12.12× faster |
| unique: return counts | 8 elements | 4,393.7 | 354.2 | 12.40× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,504.2 | 120.8 | 12.45× faster |
| all | 3 elements | 1,081.4 | 85.5 | 12.65× faster |
| linalg.det | 3 × 3 | 1,427.0 | 111.0 | 12.86× faster |
| roll | 3 elements | 3,250.2 | 251.5 | 12.92× faster |
| determinant | 3 × 3 | 1,445.5 | 111.1 | 13.01× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,959.0 | 458.0 | 13.01× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,979.5 | 458.0 | 13.06× faster |
| argwhere | 3 elements | 1,261.5 | 96.5 | 13.07× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,583.3 | 195.8 | 13.19× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,329.2 | 175.0 | 13.31× faster |
| Output reuse: var | 8 × 3, float64 | 5,214.6 | 391.7 | 13.31× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,689.6 | 575.0 | 13.37× faster |
| Arguments: unique equal nan | 8 elements | 4,362.5 | 325.0 | 13.42× faster |
| tile | 3 elements | 1,609.2 | 118.1 | 13.63× faster |
| linspace | 3 elements | 2,279.1 | 166.2 | 13.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,333.0 | 459.0 | 13.80× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,852.1 | 133.3 | 13.89× faster |
| normalize | 3 elements | 1,078.0 | 77.0 | 14.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,875.0 | 417.0 | 14.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,916.0 | 417.0 | 14.19× faster |
| 3D vector normalization | pre-existing rows | 1,106.5 | 77.0 | 14.37× faster |
| Output reuse: std | 8 × 3, float64 | 5,633.3 | 391.7 | 14.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,292.0 | 437.5 | 14.38× faster |
| Arguments: unique options | 8 elements | 7,623.0 | 520.8 | 14.64× faster |
| 2D vector normalization | pre-existing rows | 1,107.4 | 75.4 | 14.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,291.0 | 417.0 | 15.09× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,827.0 | 452.0 | 15.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,313.0 | 417.0 | 15.14× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,042.0 | 333.0 | 15.14× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,083.0 | 333.0 | 15.26× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,331.2 | 329.1 | 16.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,458.5 | 333.0 | 16.39× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,500.0 | 333.0 | 16.52× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 333.0 | 16.52× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,757.9 | 1,674.0 | 16.58× faster |
| Arguments: var correction | 8 × 3, float64 | 5,204.1 | 312.5 | 16.65× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,625.0 | 333.0 | 16.89× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,091.7 | 300.0 | 16.97× faster |
| nanmin | 3 elements, finite/NaN | 1,518.3 | 88.8 | 17.10× faster |
| nanmax | 3 elements, finite/NaN | 1,526.2 | 89.2 | 17.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,791.5 | 333.0 | 17.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,833.5 | 333.0 | 17.52× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,627.0 | 320.8 | 17.54× faster |
| unique | 3 elements | 3,417.0 | 192.4 | 17.76× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,481.3 | 300.0 | 18.27× faster |
| Arguments: std correction | 8 × 3, float64 | 5,506.3 | 300.0 | 18.35× faster |
| Array protocol: contains | 3 int64 elements | 960.0 | 50.4 | 19.05× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,514.6 | 704.2 | 19.19× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,922.9 | 612.5 | 26.00× faster |
| std | 3 elements | 4,674.8 | 176.0 | 26.56× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,906.7 | 1,324.8 | 28.61× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,102.1 | 620.9 | 29.15× faster |
| unique: axis=0, return index | 8 × 2 | 13,062.5 | 441.7 | 29.57× faster |
| unique: axis=0, return counts | 8 × 2 | 14,752.1 | 454.1 | 32.49× faster |
| isclose | 3 elements | 7,369.0 | 216.3 | 34.07× faster |
| allclose | 3 elements | 8,318.1 | 122.9 | 67.68× faster |
| 3D vector cross product | pre-existing rows | 9,529.8 | 81.5 | 116.93× faster |
| cross | 3 elements | 9,558.7 | 81.5 | 117.28× faster |
| Array protocol: repr | 3 int64 elements | 10,039.8 | 81.5 | 123.19× faster |
| coplanar | 4 points | 11,892.5 | 49.0 | 242.70× faster |
| coplanar | 1,024 points | 695,271.3 | 1,080.8 | 643.29× faster |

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

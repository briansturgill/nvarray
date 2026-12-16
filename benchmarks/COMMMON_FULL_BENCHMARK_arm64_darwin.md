# nvarray common-path full benchmark (arm64, darwin)

**2026-12-15 19:22 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1954/1997**
Median nvarray vs NumPy: **2.71× faster** · Average nvarray vs NumPy: **4.25× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| random.randint **NumPy wins** | 1,024 elements | 8,399.6 | 14,719.8 | 1.75× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,766.9 | 5,884.6 | 1.56× slower |
| divide **NumPy wins** | 1,024 elements | 483.3 | 645.1 | 1.33× slower |
| true divide **NumPy wins** | 1,024 elements | 483.4 | 645.1 | 1.33× slower |
| arccos **NumPy wins** | 1,024 elements | 4,168.5 | 5,335.9 | 1.28× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,625.0 | 15,625.0 | 1.24× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,708.0 | 10,708.0 | 1.23× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,667.0 | 10,604.0 | 1.22× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 800.0 | 975.0 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 11,083.0 | 1.21× slower |
| Array method: min **NumPy wins** | 1,024 elements | 482.3 | 580.3 | 1.20× slower |
| Array method: max **NumPy wins** | 1,024 elements | 483.1 | 580.1 | 1.20× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,167.0 | 10,833.5 | 1.18× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,093.7 | 5,932.3 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,458.0 | 10,479.5 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 10,917.0 | 1.10× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,917.0 | 9,625.0 | 1.08× slower |
| 2D arccos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 584.0 | 625.0 | 1.07× slower |
| fmin.different **NumPy wins** | 1,024 elements | 483.3 | 515.2 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,083.5 | 9,666.0 | 1.06× slower |
| fmin **NumPy wins** | 1,024 elements | 508.5 | 539.0 | 1.06× slower |
| fmax **NumPy wins** | 1,024 elements | 508.3 | 537.7 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,145.5 | 9,667.0 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,000.0 | 9,500.0 | 1.06× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,125.0 | 8,470.9 | 1.04× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.0 | 2,250.0 | 1.04× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.5 | 2,250.0 | 1.04× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,208.5 | 13,625.0 | 1.03× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 10,041.5 | 1.03× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,270.5 | 10,542.0 | 1.03× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 2,250.0 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.5 | 2,250.0 | 1.02× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,625.0 | 10,791.5 | 1.02× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,709.0 | 13,917.0 | 1.02× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,166.5 | 12,291.5 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 58.5 | 59.0 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 58.7 | 59.2 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,696.0 | 7,758.6 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,695.0 | 7,757.1 | 1.01× slower |
| maximum **NumPy wins** | 1,024 elements | 494.9 | 496.7 | 1.00× slower |
| minimum **NumPy wins** | 1,024 elements | 495.6 | 496.2 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| ascontiguousarray | 1,024 elements | 60.0 | 59.8 | 1.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,292.0 | 12,250.5 | 1.00× faster |
| ascontiguousarray | 3 elements | 60.0 | 59.6 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,041.7 | 9,964.6 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 13,208.0 | 1.01× faster |
| Array protocol: reversed | 3 int64 elements | 202.1 | 200.0 | 1.01× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,758.3 | 6,687.5 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,084.0 | 21,833.0 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,675.0 | 10,525.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 9,958.0 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,104.2 | 11,875.0 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 6,529.2 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,292.0 | 21,833.5 | 1.02× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,227.1 | 6,095.8 | 1.02× faster |
| arctan2 | 1,024 elements | 6,853.3 | 6,691.9 | 1.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,709.0 | 9,479.5 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,542.0 | 13,187.5 | 1.03× faster |
| arcsinh | 1,024 elements | 7,270.2 | 7,076.2 | 1.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,481.3 | 5,320.9 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.0 | 12,333.0 | 1.03× faster |
| arcsin | 1,024 elements | 4,510.6 | 4,376.9 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.0 | 10,000.0 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,334.0 | 9,958.0 | 1.04× faster |
| logical not | 1,024 elements | 637.8 | 614.3 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.5 | 9,208.0 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 9,437.5 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 9,229.5 | 1.04× faster |
| log1p | 1,024 elements | 4,589.2 | 4,400.6 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 217.6 | 208.3 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 8,958.0 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,167.0 | 7,791.0 | 1.05× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,837.5 | 5,560.4 | 1.05× faster |
| tan | 1,024 elements | 3,558.7 | 3,367.2 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 7,959.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 8,583.0 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 8,833.0 | 1.07× faster |
| sinh | 1,024 elements | 3,497.5 | 3,271.0 | 1.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,208.0 | 2,062.5 | 1.07× faster |
| arctan | 1,024 elements | 3,984.4 | 3,705.0 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 3,966.7 | 3,677.0 | 1.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 2,042.0 | 1.08× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,295.8 | 3,045.8 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 4,712.5 | 4,354.2 | 1.08× faster |
| Array method: tobytes | 3 elements | 82.3 | 76.0 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,541.5 | 6,958.0 | 1.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,847.9 | 7,233.3 | 1.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.2 | 4,329.2 | 1.09× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,454.1 | 3,177.1 | 1.09× faster |
| Output reuse: tan | 512 × 3, float64 | 4,533.3 | 4,164.6 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 8,833.0 | 1.09× faster |
| Array method: tolist | 1,024 elements | 12,011.7 | 10,977.5 | 1.09× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,304.2 | 4,843.7 | 1.10× faster |
| Array method: tolist | 3 elements | 110.3 | 100.7 | 1.10× faster |
| log10 | 1,024 elements | 3,575.4 | 3,256.7 | 1.10× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,833.3 | 4,400.0 | 1.10× faster |
| divmod | 1,024 elements | 5,275.6 | 4,781.8 | 1.10× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 8,479.5 | 1.11× faster |
| log2 | 1,024 elements | 3,302.9 | 2,985.8 | 1.11× faster |
| log | 1,024 elements | 3,248.1 | 2,930.4 | 1.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 1,916.5 | 1.11× faster |
| Output reuse: cos | 512 × 3, float64 | 3,770.8 | 3,398.0 | 1.11× faster |
| exp | 1,024 elements | 2,753.3 | 2,464.0 | 1.12× faster |
| expm1 | 1,024 elements | 3,235.0 | 2,894.8 | 1.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 9,458.5 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,246.7 | 46,600.8 | 1.12× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 812.5 | 1.13× faster |
| sin out | 512 elements | 1,768.8 | 1,562.5 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,699.8 | 58,725.6 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 2,125.0 | 1.14× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,271.0 | 7,270.5 | 1.14× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,792.0 | 3,333.0 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,625.0 | 9,333.0 | 1.14× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,195.8 | 1,050.0 | 1.14× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,520.5 | 6,583.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,452.3 | 51,115.2 | 1.14× faster |
| sin | 1,024 elements | 2,769.4 | 2,409.1 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,246.8 | 1,084.5 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,395.5 | 2,083.0 | 1.15× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,792.0 | 3,292.0 | 1.15× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 541.5 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 541.0 | 1.16× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 825.0 | 712.5 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 2,084.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 2,084.0 | 1.16× faster |
| cos | 1,024 elements | 2,844.9 | 2,448.9 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,677.3 | 38,454.6 | 1.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,917.0 | 9,396.0 | 1.16× faster |
| hypot | 1,024 elements | 2,273.7 | 1,954.1 | 1.16× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 829.2 | 712.5 | 1.16× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,516.7 | 1,295.8 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 650.0 | 1.17× faster |
| logical xor | 1,024 elements | 976.5 | 831.1 | 1.17× faster |
| Array method: transpose | 1,024 elements | 152.1 | 129.2 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Array method: transpose | 3 elements | 152.1 | 128.7 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,287.5 | 5,316.6 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,689.6 | 7,322.9 | 1.19× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,383.4 | 2,850.0 | 1.19× faster |
| floor divide | 1,024 elements | 5,147.3 | 4,334.4 | 1.19× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,729.5 | 6,500.0 | 1.19× faster |
| Output reuse: sin | 512 × 3, float64 | 3,773.0 | 3,164.6 | 1.19× faster |
| argmax | 1,024 elements | 1,300.0 | 1,087.1 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.0 | 1,916.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 500.0 | 417.0 | 1.20× faster |
| argmin | 1,024 elements | 1,302.5 | 1,085.4 | 1.20× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 416.0 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 416.0 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,291.5 | 1,895.5 | 1.21× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 89.5 | 1.21× faster |
| random.seed | seed value | 1,511.0 | 1,247.1 | 1.21× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,754.2 | 7,208.4 | 1.21× faster |
| Output reuse: stack | 512 × 3, float64 | 6,133.3 | 5,033.3 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,758.3 | 5,545.8 | 1.22× faster |
| Array method: ravel | 3 elements | 97.2 | 79.7 | 1.22× faster |
| Array method: ravel | 1,024 elements | 97.2 | 79.7 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,500.0 | 3,666.5 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,458.0 | 3,625.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,752.1 | 1,419.0 | 1.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,375.0 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.6 | 137.3 | 1.24× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 625.0 | 500.0 | 1.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 3,584.0 | 1.26× faster |
| Output reuse: arcsin | 8 × 3, float64 | 341.7 | 270.8 | 1.26× faster |
| right shift | 1,024 elements | 493.7 | 389.9 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,542.0 | 3,583.5 | 1.27× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,362.5 | 1,070.8 | 1.27× faster |
| vecdot | 1,024 elements | 625.0 | 491.0 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.5 | 2,291.0 | 1.27× faster |
| remainder | 1,024 elements | 5,198.0 | 4,068.3 | 1.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 2,250.0 | 1.28× faster |
| Arguments: fromiter count | 512 Python integers | 6,108.3 | 4,779.2 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,292.0 | 1,792.0 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 1,792.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.5 | 2,270.5 | 1.28× faster |
| fromiter | 1,024 elements | 12,073.5 | 9,312.7 | 1.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,729.5 | 1,333.0 | 1.30× faster |
| operator.right shift | 1,024 elements | 501.4 | 385.9 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 416.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.6 | 103.3 | 1.30× faster |
| logical and | 1,024 elements | 1,063.0 | 815.5 | 1.30× faster |
| mod | 1,024 elements | 5,270.1 | 4,034.9 | 1.31× faster |
| Output reuse: arctan | 8 × 3, float64 | 333.4 | 254.2 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.5 | 2,250.0 | 1.31× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 1,834.0 | 1.32× faster |
| Array method: reshape | 1,024 elements | 144.4 | 109.0 | 1.32× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,791.0 | 1.33× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 437.5 | 329.2 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| concatenate | 3 elements | 394.8 | 296.0 | 1.33× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 258.4 | 1.34× faster |
| Output reuse: sinh | 8 × 3, float64 | 329.2 | 245.8 | 1.34× faster |
| Output reuse: square | 512 × 3, float64 | 441.6 | 329.2 | 1.34× faster |
| squeeze | 1 × 3 | 193.8 | 144.2 | 1.34× faster |
| zeros | 1,024 elements | 237.4 | 176.6 | 1.34× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.0 | 1,792.0 | 1.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 1,791.0 | 1.35× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 770.5 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 200.0 | 1.35× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,478.0 | 1,090.2 | 1.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,750.0 | 1.36× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,750.0 | 1.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.4 | 191.7 | 1.36× faster |
| sqrt out | 512 elements | 425.0 | 312.5 | 1.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,741.6 | 11,554.2 | 1.36× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 2,166.0 | 1.37× faster |
| Output reuse: square | 8 × 3, float64 | 256.2 | 187.5 | 1.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,754.1 | 11,527.0 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.0 | 1.38× faster |
| ptp | 1,024 elements | 1,497.5 | 1,088.7 | 1.38× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.7 | 247.9 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 459.0 | 333.0 | 1.38× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 816.6 | 591.6 | 1.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 818.8 | 591.7 | 1.38× faster |
| concatenate | 1,024 elements | 695.6 | 502.1 | 1.39× faster |
| integer minimum | 1,024 elements, int64 | 505.4 | 364.8 | 1.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,070.8 | 11,583.3 | 1.39× faster |
| Output reuse: log2 | 8 × 3, float64 | 312.5 | 225.0 | 1.39× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 225.0 | 1.39× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 2,125.0 | 1.39× faster |
| float64 | scalar 1,024 | 86.7 | 62.1 | 1.40× faster |
| float64 | scalar 3 | 87.3 | 62.5 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 833.0 | 1.40× faster |
| Output reuse: exp | 8 × 3, float64 | 304.1 | 216.7 | 1.40× faster |
| Output reuse: log | 8 × 3, float64 | 316.7 | 225.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,125.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,125.0 | 1.41× faster |
| integer maximum | 1,024 elements, int64 | 520.1 | 367.5 | 1.42× faster |
| Output reuse: log10 | 8 × 3, float64 | 331.3 | 233.3 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,959.0 | 2,083.0 | 1.42× faster |
| Output reuse: right shift | 512 × 3, int64 | 658.3 | 462.5 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.0 | 2,042.0 | 1.43× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,066.2 | 1,446.3 | 1.43× faster |
| bincount | 1,024 elements | 1,550.2 | 1,072.1 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 1,666.0 | 1.45× faster |
| Output reuse: cos | 8 × 3, float64 | 314.6 | 216.6 | 1.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,687.5 | 3,208.0 | 1.46× faster |
| frombuffer.writable | 1,024 elements | 141.5 | 96.7 | 1.46× faster |
| nvarray | 1,024 elements | 238.0 | 161.8 | 1.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,667.0 | 3,166.5 | 1.47× faster |
| sqrt | 1,024 elements | 593.7 | 402.8 | 1.47× faster |
| frombuffer.writable | 3 elements | 141.7 | 96.0 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 825.0 | 558.4 | 1.48× faster |
| Output reuse: sin | 8 × 3, float64 | 308.3 | 208.3 | 1.48× faster |
| Output reuse: signbit | 512 × 3, float64 | 370.9 | 250.0 | 1.48× faster |
| Output reuse: round | 512 × 3, float64 | 816.6 | 550.0 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,610.3 | 1,079.0 | 1.49× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.7 | 295.8 | 1.49× faster |
| atleast 1d | 3 elements | 163.1 | 108.8 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,609.2 | 1,073.3 | 1.50× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 216.7 | 1.50× faster |
| atleast 1d | 1,024 elements | 162.5 | 108.3 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 166.5 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,733.3 | 2,479.1 | 1.51× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 687.5 | 1.51× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,709.0 | 1,792.0 | 1.51× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 1,791.0 | 1.51× faster |
| flip | 1,024 elements | 269.2 | 177.9 | 1.51× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,209.0 | 1,458.0 | 1.52× faster |
| Array method: reshape | 3 elements | 144.4 | 95.2 | 1.52× faster |
| flip | 3 elements | 269.6 | 177.3 | 1.52× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 520.5 | 1.52× faster |
| sin out | 8 elements | 266.7 | 175.0 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,417.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,792.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,791.5 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,459.0 | 2,250.0 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,375.0 | 7,395.5 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,417.0 | 7,417.0 | 1.54× faster |
| integer divmod | 1,024 elements, int64 | 2,226.5 | 1,445.2 | 1.54× faster |
| operator.divmod | 1,024 elements | 2,242.8 | 1,455.4 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,542.0 | 5,542.0 | 1.54× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 834.0 | 541.0 | 1.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 1,459.0 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,333.5 | 7,334.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,479.5 | 2,250.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,062.5 | 1,333.0 | 1.55× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,292.0 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.1 | 212.5 | 1.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,875.0 | 5,729.0 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| repeat | 1,024 elements | 1,272.3 | 821.0 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,729.5 | 7,562.5 | 1.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,604.5 | 5,541.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,395.5 | 7,333.0 | 1.55× faster |
| iterable | 3 elements | 93.3 | 60.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 1,417.0 | 1.56× faster |
| Output reuse: fmin | 512 × 3, float64 | 825.0 | 529.2 | 1.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 2,083.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,833.0 | 7,583.5 | 1.56× faster |
| iterable | 1,024 elements | 92.7 | 59.4 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,709.0 | 7,500.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.0 | 1,333.0 | 1.56× faster |
| prod | 1,024 elements | 2,163.3 | 1,382.9 | 1.56× faster |
| Output reuse: fmax | 512 × 3, float64 | 825.0 | 527.1 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,437.5 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,833.0 | 7,542.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,542.0 | 2,250.0 | 1.57× faster |
| Arguments: fromiter count | 8 Python integers | 441.7 | 279.2 | 1.58× faster |
| Output reuse: floor | 512 × 3, float64 | 441.7 | 279.2 | 1.58× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 279.1 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 170.9 | 1.58× faster |
| Output reuse: invert | 512 × 3, int64 | 429.2 | 270.8 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,000.0 | 5,667.0 | 1.59× faster |
| Output reuse: negative | 512 × 3, float64 | 443.8 | 279.1 | 1.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 2,042.0 | 1.59× faster |
| empty | 1,024 elements | 143.2 | 89.8 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 1,959.0 | 1.60× faster |
| nvarray | 3 elements | 122.2 | 76.6 | 1.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,291.5 | 2,062.5 | 1.60× faster |
| Output reuse: abs | 512 × 3, float64 | 445.8 | 279.1 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 417.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 416.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 416.0 | 1.60× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 158.3 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 1,834.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 1,937.5 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.0 | 1,833.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 1,833.0 | 1.61× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| Output reuse: rint | 512 × 3, float64 | 437.5 | 270.9 | 1.61× faster |
| Array protocol: unpickle | 3 int64 elements | 1,902.0 | 1,175.3 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,042.0 | 6,187.5 | 1.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,187.5 | 1,958.0 | 1.63× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 270.5 | 166.0 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,125.0 | 6,209.0 | 1.63× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 912.5 | 558.4 | 1.63× faster |
| var | 1,024 elements | 5,193.5 | 3,177.9 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,458.0 | 6,395.5 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,833.0 | 1.64× faster |
| isfinite | 1,024 elements | 380.6 | 232.5 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,375.0 | 6,334.0 | 1.64× faster |
| zeros | 3 elements | 122.5 | 74.5 | 1.64× faster |
| Output reuse: power | 8 × 3, float64 | 583.3 | 354.2 | 1.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,229.5 | 1,958.5 | 1.65× faster |
| array | 3 elements | 222.0 | 134.0 | 1.66× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 1,583.0 | 1.66× faster |
| Output reuse: isfinite | 512 × 3, float64 | 397.9 | 239.6 | 1.66× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,583.5 | 2,750.0 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 681.2 | 408.3 | 1.67× faster |
| pow | 3 elements | 272.2 | 163.1 | 1.67× faster |
| empty | 3 elements | 118.4 | 70.9 | 1.67× faster |
| Array method: flatten | 1,024 elements | 337.2 | 201.9 | 1.67× faster |
| power | 3 elements | 272.3 | 163.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,791.5 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,791.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,541.0 | 2,709.0 | 1.68× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 520.5 | 1.68× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 520.5 | 1.68× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,125.0 | 1,262.5 | 1.68× faster |
| var | 3 elements | 4,437.1 | 2,627.9 | 1.69× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,168.8 | 1,283.3 | 1.69× faster |
| square | 3 elements | 237.3 | 140.4 | 1.69× faster |
| frombuffer | 3 elements | 160.0 | 94.6 | 1.69× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 542.0 | 1.69× faster |
| isnan | 1,024 elements | 394.2 | 232.7 | 1.69× faster |
| frombuffer | 1,024 elements | 160.6 | 94.8 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,521.0 | 2,667.0 | 1.70× faster |
| Array method: copy | 1,024 elements | 331.9 | 195.6 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 416.5 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 416.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 154.2 | 1.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,979.5 | 1,750.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,542.0 | 2,666.0 | 1.70× faster |
| sqrt out | 8 elements | 241.7 | 141.7 | 1.71× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 654.2 | 383.4 | 1.71× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 145.9 | 1.71× faster |
| ndim | 3 elements | 120.4 | 70.2 | 1.72× faster |
| ndim | 1,024 elements | 120.4 | 70.2 | 1.72× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 658.4 | 383.3 | 1.72× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 375.0 | 1.72× faster |
| square | 1,024 elements | 407.9 | 236.9 | 1.72× faster |
| amin | 1,024 elements | 940.1 | 545.2 | 1.72× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 654.2 | 379.2 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,666.0 | 1,542.0 | 1.73× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,024.0 | 1,745.8 | 1.73× faster |
| amax | 1,024 elements | 944.8 | 545.1 | 1.73× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 479.5 | 1.74× faster |
| add | 1,024 elements | 461.6 | 264.9 | 1.74× faster |
| isinf | 1,024 elements | 393.7 | 225.6 | 1.75× faster |
| subtract | 1,024 elements | 460.2 | 263.5 | 1.75× faster |
| multiply | 1,024 elements | 460.7 | 263.6 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 291.0 | 166.5 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 875.0 | 500.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,333.0 | 5,333.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,459.0 | 2,542.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.5 | 166.0 | 1.76× faster |
| trunc | 3 elements | 239.2 | 136.0 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 166.0 | 1.76× faster |
| integer mod | 1,024 elements, int64 | 1,839.7 | 1,045.1 | 1.76× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,006.3 | 5,683.4 | 1.76× faster |
| integer remainder | 1,024 elements, int64 | 1,841.9 | 1,045.7 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,229.5 | 1,833.0 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,708.5 | 5,500.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,562.5 | 2,583.0 | 1.77× faster |
| trunc | 1,024 elements | 412.5 | 233.5 | 1.77× faster |
| around.decimals | 1,024 elements | 1,960.6 | 1,107.3 | 1.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,375.0 | 5,292.0 | 1.77× faster |
| Output reuse: positive | 8 × 3, float64 | 258.3 | 145.8 | 1.77× faster |
| Output reuse: isnan | 512 × 3, float64 | 420.8 | 237.5 | 1.77× faster |
| round.decimals | 1,024 elements | 1,970.6 | 1,110.6 | 1.77× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 375.0 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 375.0 | 1.78× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 733.3 | 412.5 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,852.2 | 1,041.3 | 1.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,187.5 | 1,792.0 | 1.78× faster |
| fromiter | 3 elements | 358.3 | 201.2 | 1.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,729.5 | 5,459.0 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,883.3 | 1,616.7 | 1.78× faster |
| Array method: flatten | 3 elements | 174.3 | 97.6 | 1.79× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,639.6 | 17,150.0 | 1.79× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,883.4 | 1,612.5 | 1.79× faster |
| Output reuse: isinf | 512 × 3, float64 | 425.0 | 237.5 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 1,792.0 | 1.79× faster |
| interp | 1,024 elements | 4,962.3 | 2,771.9 | 1.79× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 395.5 | 1.79× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 241.7 | 1.79× faster |
| Arguments: take clip | 8 × 3, float64 | 739.6 | 412.5 | 1.79× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 141.6 | 1.80× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 141.6 | 1.80× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 143.8 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 1,667.0 | 1.80× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,291.0 | 1.80× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,254.2 | 695.9 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.0 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 416.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 416.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 416.0 | 1.80× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 331.2 | 183.4 | 1.81× faster |
| linalg.norm | 1,024 elements | 818.0 | 451.8 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 1,792.0 | 1.81× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 459.0 | 1.81× faster |
| Output reuse: minimum | 512 × 3, float64 | 979.2 | 537.5 | 1.82× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 141.7 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 1,437.5 | 1.83× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,308.3 | 17,106.3 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 1,750.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 687.5 | 375.0 | 1.83× faster |
| Output reuse: maximum | 512 × 3, float64 | 979.1 | 533.4 | 1.84× faster |
| Array method: copy | 3 elements | 169.5 | 92.3 | 1.84× faster |
| Output reuse: floor divide | 8 × 3, float64 | 529.2 | 287.5 | 1.84× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 416.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,166.5 | 1,708.0 | 1.85× faster |
| arange | 1,024 elements | 426.6 | 230.1 | 1.85× faster |
| Output reuse: left shift | 512 × 3, int64 | 658.4 | 354.1 | 1.86× faster |
| diagonal | 1 × 3 | 401.9 | 216.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,145.5 | 1,687.5 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 1,917.0 | 1.87× faster |
| nanmin | 1,024 elements, finite/NaN | 1,599.2 | 855.0 | 1.87× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 334.0 | 1.87× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 334.0 | 1.87× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 133.4 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 133.4 | 1.87× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 558.4 | 297.9 | 1.87× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 333.0 | 1.88× faster |
| diagonal | 32 × 32 | 402.3 | 214.2 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 137.5 | 1.88× faster |
| nanmax | 1,024 elements, finite/NaN | 1,615.2 | 858.7 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 354.5 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 354.5 | 1.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 1,417.0 | 1.88× faster |
| Arguments: bincount weights | 8 elements | 345.8 | 183.4 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,458.0 | 1.89× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 2,916.0 | 1.89× faster |
| remainder | 3 elements | 268.9 | 142.5 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 709.0 | 375.0 | 1.89× faster |
| where(condition): 1d | 8 elements | 260.4 | 137.5 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 395.5 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 417.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,666.5 | 1.90× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,568.8 | 825.0 | 1.90× faster |
| Output reuse: clip | 512 × 3, float64 | 2,231.2 | 1,173.0 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 416.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 459.0 | 1.91× faster |
| mod | 3 elements | 270.1 | 141.6 | 1.91× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,708.0 | 1,417.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.5 | 1,875.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,145.5 | 1,645.5 | 1.91× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 2,875.0 | 1.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.5 | 1,458.0 | 1.91× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,083.5 | 6,833.0 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 958.0 | 500.0 | 1.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,417.0 | 7,000.0 | 1.92× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 304.2 | 158.3 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,125.0 | 1,625.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,625.0 | 1.92× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,167.0 | 6,833.5 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,812.5 | 1,458.0 | 1.93× faster |
| Output reuse: remainder | 8 × 3, float64 | 531.2 | 275.0 | 1.93× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 475.0 | 245.8 | 1.93× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 475.0 | 245.8 | 1.93× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 129.2 | 1.93× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,270.5 | 1,687.5 | 1.94× faster |
| atleast 2d | 1,024 elements | 308.7 | 159.0 | 1.94× faster |
| atleast 2d | 3 elements | 309.2 | 159.2 | 1.94× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,520.5 | 6,958.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 1,458.0 | 1.94× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.1 | 156.2 | 1.95× faster |
| left shift | 1,024 elements | 462.6 | 237.6 | 1.95× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 479.1 | 245.8 | 1.95× faster |
| Arguments: take wrap | 8 × 3, float64 | 756.2 | 387.5 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,417.0 | 1,750.0 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 842.3 | 431.1 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,791.0 | 1.95× faster |
| dot | 1,024 elements | 516.5 | 264.2 | 1.95× faster |
| rint | 1,024 elements | 402.9 | 205.8 | 1.96× faster |
| squared distance | 1,024 elements | 993.3 | 507.3 | 1.96× faster |
| size | 1,024 elements | 145.0 | 74.0 | 1.96× faster |
| Output reuse: add | 512 × 3, float64 | 604.2 | 308.3 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,041.5 | 1,041.5 | 1.96× faster |
| Output reuse: take | 8 × 3, float64 | 1,033.3 | 527.0 | 1.96× faster |
| bitwise and | 1,024 elements | 449.6 | 229.0 | 1.96× faster |
| size | 3 elements | 145.4 | 74.0 | 1.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,708.3 | 17,150.0 | 1.97× faster |
| bitwise xor | 1,024 elements | 451.7 | 229.1 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,584.0 | 1.97× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 312.5 | 158.3 | 1.97× faster |
| bitwise or | 1,024 elements | 452.0 | 228.8 | 1.98× faster |
| squared length | 1,024 elements | 524.0 | 265.2 | 1.98× faster |
| empty like | 3 elements | 180.4 | 91.3 | 1.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.0 | 1,750.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| bincount | 3 elements | 235.8 | 119.0 | 1.98× faster |
| normalize | 1,024 elements | 1,466.2 | 739.7 | 1.98× faster |
| integer add | 1,024 elements, int64 | 459.1 | 231.3 | 1.98× faster |
| integer less equal | 1,024 elements, int64 | 431.0 | 217.1 | 1.99× faster |
| integer equal | 1,024 elements, int64 | 430.5 | 216.8 | 1.99× faster |
| Output reuse: subtract | 512 × 3, float64 | 604.1 | 304.2 | 1.99× faster |
| integer subtract | 1,024 elements, int64 | 457.8 | 230.5 | 1.99× faster |
| integer less | 1,024 elements, int64 | 431.3 | 216.8 | 1.99× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,045.9 | 17,112.5 | 1.99× faster |
| Output reuse: multiply | 512 × 3, float64 | 606.2 | 304.2 | 1.99× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 334.0 | 1.99× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 334.0 | 1.99× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 334.0 | 1.99× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 334.0 | 1.99× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 334.0 | 1.99× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 334.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 354.5 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 1,792.0 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,916.5 | 2,959.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 458.5 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,166.5 | 6,583.0 | 2.00× faster |
| Arguments: bincount weights | 512 elements | 1,633.4 | 816.6 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,917.0 | 1,958.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 833.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 568.7 | 283.3 | 2.01× faster |
| where(condition): 2d | 512 × 2 | 4,437.5 | 2,208.3 | 2.01× faster |
| integer greater | 1,024 elements, int64 | 435.5 | 216.7 | 2.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,854.5 | 6,395.5 | 2.01× faster |
| integer greater equal | 1,024 elements, int64 | 436.3 | 216.8 | 2.01× faster |
| interp.periodic | 1,024 elements | 22,224.4 | 11,041.7 | 2.01× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,167.0 | 6,541.0 | 2.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,145.5 | 1,562.5 | 2.01× faster |
| bitwise not | 1,024 elements | 406.0 | 201.5 | 2.01× faster |
| abs | 1,024 elements | 409.1 | 203.0 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 1,000.0 | 2.02× faster |
| integer abs | 1,024 elements, int64 | 403.7 | 199.8 | 2.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 1,979.5 | 2.02× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,204.2 | 1,089.6 | 2.02× faster |
| fmin | 3 elements | 267.3 | 132.1 | 2.02× faster |
| invert | 1,024 elements | 405.0 | 199.8 | 2.03× faster |
| floor | 1,024 elements | 407.6 | 200.7 | 2.03× faster |
| arcsinh | 3 elements | 252.7 | 124.4 | 2.03× faster |
| copy | 1,024 elements | 443.1 | 217.9 | 2.03× faster |
| operator.left shift | 1,024 elements | 476.1 | 234.1 | 2.03× faster |
| integer multiply | 1,024 elements, int64 | 726.9 | 357.4 | 2.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,167.0 | 2.04× faster |
| integer not equal | 1,024 elements, int64 | 442.4 | 217.2 | 2.04× faster |
| ceil | 1,024 elements | 412.5 | 202.4 | 2.04× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,916.0 | 6,334.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,208.5 | 1,083.0 | 2.04× faster |
| copysign | 3 elements | 259.2 | 127.1 | 2.04× faster |
| bitwise invert | 1,024 elements | 401.7 | 196.9 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| fabs | 3 elements | 239.2 | 116.9 | 2.05× faster |
| fmax | 3 elements | 267.5 | 130.6 | 2.05× faster |
| integer positive | 1,024 elements, int64 | 401.8 | 195.7 | 2.05× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 472.7 | 230.0 | 2.06× faster |
| signbit | 1,024 elements | 363.3 | 176.7 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,229.5 | 1,083.0 | 2.06× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 583.4 | 283.3 | 2.06× faster |
| Array protocol: pickle | 3 int64 elements | 2,772.3 | 1,345.1 | 2.06× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 475.7 | 230.8 | 2.06× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 687.5 | 333.5 | 2.06× faster |
| integer absolute | 1,024 elements, int64 | 403.1 | 195.3 | 2.06× faster |
| rad2deg | 3 elements | 229.0 | 110.7 | 2.07× faster |
| radians | 3 elements | 227.6 | 110.0 | 2.07× faster |
| negative | 1,024 elements | 411.5 | 198.5 | 2.07× faster |
| arange | 3 elements | 260.5 | 125.6 | 2.07× faster |
| operator.xor | 1,024 elements | 467.3 | 225.1 | 2.08× faster |
| integer operator.subtract | 1,024 elements, int64 | 470.7 | 226.5 | 2.08× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,645.5 | 1,750.0 | 2.08× faster |
| deg2rad | 3 elements | 228.3 | 109.5 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 959.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.5 | 1,458.0 | 2.09× faster |
| matmul | 1,024 elements | 663.0 | 317.1 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 958.0 | 458.0 | 2.09× faster |
| integer operator.equal | 1,024 elements, int64 | 445.8 | 213.1 | 2.09× faster |
| subtract | 3 elements | 258.2 | 123.4 | 2.09× faster |
| Output reuse: fabs | 8 × 3, float64 | 279.2 | 133.3 | 2.09× faster |
| integer operator.less | 1,024 elements, int64 | 447.1 | 213.4 | 2.10× faster |
| integer operator.add | 1,024 elements, int64 | 473.9 | 226.1 | 2.10× faster |
| degrees | 3 elements | 231.9 | 110.6 | 2.10× faster |
| integer negative | 1,024 elements, int64 | 406.0 | 193.6 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 834.0 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| integer operator.less equal | 1,024 elements, int64 | 447.2 | 213.1 | 2.10× faster |
| absolute | 1,024 elements | 411.4 | 195.9 | 2.10× faster |
| integer operator.multiply | 1,024 elements, int64 | 742.8 | 353.7 | 2.10× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,062.5 | 1,458.0 | 2.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,979.5 | 1,417.0 | 2.10× faster |
| arcsin | 3 elements | 241.5 | 114.8 | 2.10× faster |
| Output reuse: concatenate | 8 × 3, float64 | 583.3 | 277.1 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,020.5 | 958.0 | 2.11× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| floor divide | 3 elements | 266.7 | 126.3 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,667.0 | 2,208.0 | 2.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,083.0 | 1,458.0 | 2.11× faster |
| integer operator.greater equal | 1,024 elements, int64 | 451.1 | 213.0 | 2.12× faster |
| Array method: astype | 3 elements | 211.0 | 99.6 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,708.5 | 1,750.0 | 2.12× faster |
| integer operator.greater | 1,024 elements, int64 | 452.1 | 213.3 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 334.0 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 334.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 334.0 | 2.12× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.2 | 166.7 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 709.0 | 333.5 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 333.5 | 2.13× faster |
| multiply | 3 elements | 258.1 | 121.4 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.5 | 333.0 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,200.0 | 1,972.9 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 312.5 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,667.0 | 2,187.5 | 2.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 312.5 | 2.13× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 312.5 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,667.0 | 5,458.0 | 2.14× faster |
| integer operator.not equal | 1,024 elements, int64 | 458.0 | 214.1 | 2.14× faster |
| add | 3 elements | 259.3 | 121.1 | 2.14× faster |
| logical xor | 3 elements | 257.7 | 120.3 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,708.5 | 5,458.0 | 2.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 228.0 | 105.9 | 2.15× faster |
| inner | 1,024 elements | 617.3 | 286.7 | 2.15× faster |
| arctan | 3 elements | 241.9 | 112.3 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.5 | 792.0 | 2.16× faster |
| log1p | 3 elements | 242.3 | 112.3 | 2.16× faster |
| rint | 3 elements | 232.1 | 107.5 | 2.16× faster |
| log | 3 elements | 239.8 | 111.0 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,375.0 | 5,250.0 | 2.17× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.2 | 347.9 | 2.17× faster |
| Arguments: index range | 512 × 3, float64 | 17,185.4 | 7,912.5 | 2.17× faster |
| logical or | 3 elements | 261.2 | 120.0 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,521.0 | 5,291.5 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,708.0 | 5,375.0 | 2.18× faster |
| sign | 1,024 elements | 977.0 | 448.4 | 2.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,812.5 | 831.2 | 2.18× faster |
| integer operator.invert | 1,024 elements, int64 | 417.7 | 191.4 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 729.5 | 334.0 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,771.0 | 5,375.0 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 458.0 | 209.0 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 458.0 | 209.0 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,417.0 | 5,209.0 | 2.19× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 456.2 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,417.0 | 5,208.0 | 2.19× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,645.5 | 750.0 | 2.19× faster |
| integer operator.positive | 1,024 elements, int64 | 416.0 | 189.4 | 2.20× faster |
| log10 | 3 elements | 240.0 | 109.2 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 417.0 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| log2 | 3 elements | 240.4 | 109.0 | 2.21× faster |
| unique | 1,024 elements | 13,579.6 | 6,147.5 | 2.21× faster |
| squeeze | 1 × 16 × 64 | 199.8 | 90.4 | 2.21× faster |
| Output reuse: left shift | 8 × 3, int64 | 479.1 | 216.7 | 2.21× faster |
| Output reuse: right shift | 8 × 3, int64 | 479.2 | 216.7 | 2.21× faster |
| sinh | 3 elements | 240.6 | 108.3 | 2.22× faster |
| fmin.different | 3 elements | 244.4 | 109.8 | 2.23× faster |
| exp | 3 elements | 237.9 | 106.7 | 2.23× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 354.5 | 2.23× faster |
| expm1 | 3 elements | 240.4 | 107.7 | 2.23× faster |
| integer operator.absolute | 1,024 elements, int64 | 419.2 | 187.5 | 2.24× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 284.2 | 127.1 | 2.24× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,708.0 | 1,208.0 | 2.24× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| integer operator.negative | 1,024 elements, int64 | 425.2 | 189.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 562.5 | 250.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| Array method: all | 1,024 elements | 1,055.3 | 468.0 | 2.25× faster |
| shape | 1,024 elements | 134.8 | 59.6 | 2.26× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,075.0 | 916.7 | 2.26× faster |
| empty like | 1,024 elements | 206.0 | 91.0 | 2.26× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 916.5 | 2.27× faster |
| true divide | 3 elements | 251.4 | 110.5 | 2.28× faster |
| Output reuse: var | 512 × 3, float64 | 12,912.5 | 5,664.6 | 2.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 292.0 | 2.28× faster |
| in-place right shift | 1,024 elements | 666.0 | 291.0 | 2.29× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,133.3 | 8,795.9 | 2.29× faster |
| shape | 3 elements | 136.0 | 59.4 | 2.29× faster |
| operator.matmul | 1,024 elements | 667.9 | 291.0 | 2.30× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,395.5 | 1,042.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,166.0 | 1,375.0 | 2.30× faster |
| Output reuse: vecdot | 8 × 3, float64 | 595.8 | 258.3 | 2.31× faster |
| divide | 3 elements | 255.7 | 110.8 | 2.31× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,875.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,312.5 | 1,000.0 | 2.31× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.5 | 1,166.0 | 2.32× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 125.0 | 2.33× faster |
| vstack | 1,024 elements | 1,486.3 | 638.3 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| Arguments: tobytes order | 8 × 3, float64 | 262.5 | 112.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.5 | 250.0 | 2.33× faster |
| 3D vector subtraction | pre-existing rows | 272.2 | 116.6 | 2.33× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,914.6 | 5,527.1 | 2.34× faster |
| operator.divmod | 3 elements | 611.9 | 261.4 | 2.34× faster |
| signbit | 3 elements | 232.3 | 99.2 | 2.34× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,917.0 | 2.35× faster |
| 2D vector subtraction | pre-existing rows | 271.1 | 115.4 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 1,791.0 | 2.35× faster |
| Arguments: var correction | 512 × 3, float64 | 13,016.7 | 5,533.4 | 2.35× faster |
| 2D vector component-wise multiplication | pre-existing rows | 272.5 | 115.7 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 541.5 | 229.5 | 2.36× faster |
| integer true divide | 1,024 elements, int64 | 1,601.4 | 678.7 | 2.36× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,104.2 | 5,550.0 | 2.36× faster |
| 3D vector component-wise multiplication | pre-existing rows | 273.7 | 115.6 | 2.37× faster |
| 3D vector addition | pre-existing rows | 274.2 | 115.8 | 2.37× faster |
| Output reuse: std | 512 × 3, float64 | 13,422.9 | 5,668.7 | 2.37× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,254.2 | 529.1 | 2.37× faster |
| 2D vector addition | pre-existing rows | 273.5 | 115.3 | 2.37× faster |
| copy | 3 elements | 280.2 | 118.1 | 2.37× faster |
| integer divide | 1,024 elements, int64 | 1,609.5 | 678.3 | 2.37× faster |
| isnan | 3 elements | 239.8 | 101.0 | 2.37× faster |
| Output reuse: divide | 8 × 3, float64 | 395.9 | 166.7 | 2.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,166.0 | 1,333.0 | 2.38× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,029.2 | 433.3 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.5 | 1,750.0 | 2.38× faster |
| arctan2 | 3 elements | 266.8 | 111.7 | 2.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,229.0 | 1,770.5 | 2.39× faster |
| integer divmod | 3 elements, int64 | 599.8 | 251.0 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 209.0 | 2.39× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,187.5 | 1,750.0 | 2.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 312.5 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 312.5 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 312.5 | 2.40× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,607.6 | 669.5 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 416.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 1,125.0 | 2.41× faster |
| isfinite | 3 elements | 240.0 | 99.4 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,437.5 | 2,250.0 | 2.42× faster |
| isinf | 3 elements | 240.0 | 99.2 | 2.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,020.5 | 833.0 | 2.43× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 185.5 | 2.43× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,431.3 | 5,522.9 | 2.43× faster |
| Output reuse: add | 8 × 3, float64 | 406.3 | 166.7 | 2.44× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,045.9 | 429.1 | 2.44× faster |
| Arguments: std correction | 512 × 3, float64 | 13,458.3 | 5,520.9 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,854.5 | 3,625.0 | 2.44× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,535.4 | 5,539.6 | 2.44× faster |
| Output reuse: round | 8 × 3, float64 | 612.5 | 250.0 | 2.45× faster |
| minimum | 3 elements | 260.5 | 106.2 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,354.0 | 959.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,458.5 | 1,000.0 | 2.46× faster |
| distance | 1,024 elements | 1,307.1 | 531.1 | 2.46× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,666.0 | 1,083.0 | 2.46× faster |
| Arguments: interp period | 512 elements | 9,347.9 | 3,795.8 | 2.46× faster |
| in-place power | 1,024 elements | 667.0 | 270.5 | 2.47× faster |
| unravel index | 3 elements | 467.3 | 189.2 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,416.0 | 2.47× faster |
| transpose | 16 × 64 | 239.2 | 96.7 | 2.47× faster |
| maximum | 3 elements | 260.4 | 105.2 | 2.48× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,042.0 | 2.48× faster |
| Output reuse: subtract | 8 × 3, float64 | 408.3 | 164.6 | 2.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,208.0 | 2.48× faster |
| transpose | 1 × 3 | 239.2 | 96.3 | 2.48× faster |
| Output reuse: multiply | 8 × 3, float64 | 404.2 | 162.5 | 2.49× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 602.0 | 241.7 | 2.49× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,412.5 | 566.7 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 416.5 | 167.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 417.0 | 167.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 417.0 | 167.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.5 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 729.5 | 292.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,542.0 | 3,417.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,958.0 | 3,583.0 | 2.50× faster |
| column stack | 1,024 elements | 1,869.2 | 747.5 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,541.0 | 1,416.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 412.5 | 164.5 | 2.51× faster |
| integer power | 3 elements, int64 | 256.8 | 102.3 | 2.51× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.3 | 162.5 | 2.51× faster |
| arccos | 3 elements | 234.0 | 93.1 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,604.0 | 3,416.0 | 2.52× faster |
| integer pow | 3 elements, int64 | 257.2 | 102.1 | 2.52× faster |
| Output reuse: minimum | 8 × 3, float64 | 414.6 | 164.5 | 2.52× faster |
| sign | 3 elements | 234.2 | 92.9 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,209.0 | 875.0 | 2.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 792.0 | 2.53× faster |
| ceil | 3 elements | 231.6 | 91.7 | 2.53× faster |
| cos | 3 elements | 234.1 | 92.6 | 2.53× faster |
| unique: return counts | 512 elements | 7,579.2 | 2,995.8 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.0 | 312.5 | 2.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 312.5 | 2.53× faster |
| hypot | 3 elements | 256.1 | 101.1 | 2.53× faster |
| Arguments: reshape copy | 512 × 3, float64 | 929.1 | 366.7 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,167.0 | 2.53× faster |
| Output reuse: fmax | 8 × 3, float64 | 412.5 | 162.5 | 2.54× faster |
| count nonzero | 3 elements | 168.7 | 66.3 | 2.54× faster |
| floor | 3 elements | 231.0 | 90.7 | 2.55× faster |
| tan | 3 elements | 235.0 | 91.9 | 2.56× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 425.0 | 2.56× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,667.0 | 1,042.0 | 2.56× faster |
| logical and | 3 elements | 260.4 | 101.6 | 2.56× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 95.9 | 2.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,458.5 | 959.0 | 2.56× faster |
| integer negative | 3 elements, int64 | 229.6 | 89.4 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,208.0 | 2,417.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| integer floor divide | 3 elements, int64 | 256.8 | 99.9 | 2.57× faster |
| integer less | 3 elements, int64 | 256.8 | 99.9 | 2.57× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,475.0 | 573.0 | 2.57× faster |
| sin | 3 elements | 235.6 | 91.5 | 2.57× faster |
| invert | 3 elements | 228.7 | 88.8 | 2.58× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.4 | 158.3 | 2.58× faster |
| positive | 3 elements | 232.0 | 89.9 | 2.58× faster |
| integer greater equal | 3 elements, int64 | 258.3 | 99.8 | 2.59× faster |
| integer positive | 3 elements, int64 | 231.4 | 89.4 | 2.59× faster |
| integer not equal | 3 elements, int64 | 257.9 | 99.5 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| integer equal | 3 elements, int64 | 258.1 | 99.5 | 2.59× faster |
| integer less equal | 3 elements, int64 | 257.9 | 99.3 | 2.60× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,931.3 | 2,666.6 | 2.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 541.0 | 208.0 | 2.60× faster |
| bitwise invert | 3 elements | 230.1 | 88.4 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,145.5 | 1,208.0 | 2.60× faster |
| integer greater | 3 elements, int64 | 258.7 | 99.3 | 2.61× faster |
| Output reuse: fmin | 8 × 3, float64 | 412.5 | 158.3 | 2.61× faster |
| integer abs | 3 elements, int64 | 231.2 | 88.7 | 2.61× faster |
| nonzero | 3 elements | 341.5 | 130.8 | 2.61× faster |
| right shift | 3 elements | 256.8 | 98.3 | 2.61× faster |
| bitwise and | 3 elements | 255.3 | 97.7 | 2.61× faster |
| bitwise not | 3 elements | 231.1 | 88.3 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,583.0 | 1,750.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 334.0 | 2.62× faster |
| bitwise or | 3 elements | 254.0 | 96.8 | 2.62× faster |
| result type | 1,024 elements | 134.1 | 51.1 | 2.62× faster |
| result type | 3 elements | 134.3 | 51.1 | 2.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,125.0 | 2.63× faster |
| integer maximum | 3 elements, int64 | 256.9 | 97.5 | 2.63× faster |
| 3D vector component-wise division | pre-existing rows | 267.3 | 101.4 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 770.5 | 292.0 | 2.64× faster |
| bitwise xor | 3 elements | 255.6 | 96.8 | 2.64× faster |
| logical not | 3 elements | 233.8 | 88.5 | 2.64× faster |
| integer remainder | 3 elements, int64 | 257.1 | 97.3 | 2.64× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,112.5 | 420.9 | 2.64× faster |
| integer mod | 3 elements, int64 | 257.0 | 97.2 | 2.64× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 375.0 | 141.7 | 2.65× faster |
| not equal | 3 elements | 265.2 | 100.1 | 2.65× faster |
| unravel index | 1,024 elements | 1,879.2 | 709.0 | 2.65× faster |
| integer minimum | 3 elements, int64 | 257.1 | 97.0 | 2.65× faster |
| less | 3 elements | 262.6 | 98.9 | 2.66× faster |
| integer absolute | 3 elements, int64 | 235.7 | 88.7 | 2.66× faster |
| equal | 3 elements | 264.5 | 99.5 | 2.66× faster |
| greater equal | 3 elements | 263.2 | 98.9 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 666.0 | 250.0 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 250.0 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,125.0 | 2,291.5 | 2.67× faster |
| Output reuse: mean | 512 × 3, float64 | 5,279.2 | 1,975.0 | 2.67× faster |
| greater | 3 elements | 263.1 | 98.4 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,145.5 | 4,916.0 | 2.67× faster |
| integer multiply | 3 elements, int64 | 257.6 | 96.3 | 2.67× faster |
| searchsorted | 1,024 elements | 8,116.9 | 3,033.7 | 2.68× faster |
| left shift | 3 elements | 257.9 | 96.3 | 2.68× faster |
| isscalar | 3 elements | 474.0 | 176.9 | 2.68× faster |
| count nonzero | 1,024 elements | 515.8 | 192.5 | 2.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,583.5 | 1,709.0 | 2.68× faster |
| less equal | 3 elements | 263.4 | 98.2 | 2.68× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 895.5 | 333.0 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 562.5 | 209.0 | 2.69× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.8 | 137.5 | 2.70× faster |
| diag | 32 elements | 890.0 | 330.0 | 2.70× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,125.0 | 2,270.5 | 2.70× faster |
| integer subtract | 3 elements, int64 | 256.9 | 95.2 | 2.70× faster |
| reshape | 1,024 elements | 408.3 | 151.3 | 2.70× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 833.0 | 2.70× faster |
| 2D vector component-wise division | pre-existing rows | 266.6 | 98.7 | 2.70× faster |
| integer add | 3 elements, int64 | 257.4 | 95.1 | 2.71× faster |
| isscalar | 1,024 elements | 474.6 | 175.2 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 291.5 | 2.71× faster |
| copysign | 1,024 elements | 705.6 | 259.6 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 1,042.0 | 2.72× faster |
| integer operator.power | 3 elements, int64 | 267.4 | 98.3 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,354.0 | 4,895.5 | 2.73× faster |
| sqrt | 3 elements | 224.7 | 82.3 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,167.0 | 791.0 | 2.74× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 916.0 | 334.0 | 2.74× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 943.7 | 343.7 | 2.75× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 150.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 833.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,458.0 | 4,875.0 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,875.0 | 1,041.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 709.0 | 2.76× faster |
| where | 1,024 elements | 1,045.7 | 378.1 | 2.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,712.5 | 618.7 | 2.77× faster |
| column stack | 3 elements | 1,077.7 | 389.2 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 270.5 | 2.77× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,850.0 | 666.6 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.0 | 375.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,083.0 | 4,708.5 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| Array method: sum | 1,024 elements | 578.7 | 208.1 | 2.78× faster |
| integer operator.less | 3 elements, int64 | 272.1 | 97.8 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 292.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 812.5 | 292.0 | 2.78× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 287.5 | 2.78× faster |
| abs | 3 elements | 235.7 | 84.7 | 2.78× faster |
| 3D vector absolute value | pre-existing rows | 234.3 | 84.1 | 2.79× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,725.0 | 618.8 | 2.79× faster |
| absolute | 3 elements | 234.2 | 84.0 | 2.79× faster |
| negative | 3 elements | 234.3 | 84.0 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 291.0 | 2.79× faster |
| 2D vector absolute value | pre-existing rows | 236.1 | 84.5 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 208.5 | 2.80× faster |
| integer operator.equal | 3 elements, int64 | 271.9 | 97.1 | 2.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 584.0 | 208.5 | 2.80× faster |
| integer operator.greater equal | 3 elements, int64 | 273.7 | 97.7 | 2.80× faster |
| operator.floordiv | 3 elements | 270.0 | 96.3 | 2.80× faster |
| integer operator.not equal | 3 elements, int64 | 273.1 | 97.4 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 208.0 | 2.81× faster |
| integer operator.less equal | 3 elements, int64 | 273.9 | 97.5 | 2.81× faster |
| integer pow | 1,024 elements, int64 | 1,816.2 | 646.2 | 2.81× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 667.0 | 2.81× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 937.5 | 333.0 | 2.82× faster |
| bool | scalar 3 | 162.9 | 57.7 | 2.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 708.0 | 2.82× faster |
| vstack | 3 elements | 1,169.2 | 413.8 | 2.83× faster |
| integer operator.greater | 3 elements, int64 | 274.6 | 97.1 | 2.83× faster |
| integer power | 1,024 elements, int64 | 1,817.7 | 641.2 | 2.83× faster |
| integer operator.power | 1,024 elements, int64 | 1,827.1 | 644.5 | 2.83× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 1,042.0 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 270.5 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| integer operator.remainder | 3 elements, int64 | 265.5 | 92.9 | 2.86× faster |
| round.decimals | 3 elements | 1,420.8 | 496.9 | 2.86× faster |
| Output reuse: copysign | 8 × 3, float64 | 406.2 | 141.7 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.5 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.0 | 2.87× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.0 | 2.87× faster |
| bool | scalar 1,024 | 163.7 | 56.9 | 2.88× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 236.2 | 82.1 | 2.88× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.5 | 333.0 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,479.5 | 1,208.0 | 2.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 997.9 | 345.9 | 2.88× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 479.5 | 166.0 | 2.89× faster |
| integer operator.bitwise and | 3 elements, int64 | 272.8 | 94.3 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,291.5 | 792.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,292.0 | 792.0 | 2.89× faster |
| operator.right shift | 3 elements | 270.5 | 93.3 | 2.90× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,254.2 | 777.1 | 2.90× faster |
| stack | 1,024 elements | 1,571.5 | 541.0 | 2.90× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.5 | 2.91× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 141.6 | 2.91× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 141.6 | 2.91× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 141.6 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.0 | 2.91× faster |
| 2D vector unary plus | pre-existing rows | 242.8 | 83.3 | 2.91× faster |
| integer operator.positive | 3 elements, int64 | 243.7 | 83.5 | 2.92× faster |
| 3D vector unary plus | pre-existing rows | 244.3 | 83.6 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 270.5 | 2.93× faster |
| around.decimals | 3 elements | 1,426.7 | 487.1 | 2.93× faster |
| integer operator.bitwise or | 3 elements, int64 | 272.8 | 93.1 | 2.93× faster |
| Array method: astype | 1,024 elements | 652.4 | 222.6 | 2.93× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 916.0 | 312.5 | 2.93× faster |
| Output reuse: stack | 8 × 3, float64 | 1,504.2 | 512.5 | 2.94× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,408.3 | 479.2 | 2.94× faster |
| Output reuse: greater | 8 × 3, float64 | 416.7 | 141.7 | 2.94× faster |
| operator.left shift | 3 elements | 273.3 | 92.9 | 2.94× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,707.1 | 6,697.2 | 2.94× faster |
| diff | 1,024 elements | 1,331.0 | 451.7 | 2.95× faster |
| operator.xor | 3 elements | 274.9 | 93.2 | 2.95× faster |
| integer operator.subtract | 3 elements, int64 | 268.8 | 91.1 | 2.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,334.0 | 791.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,166.5 | 4,458.0 | 2.95× faster |
| integer operator.multiply | 3 elements, int64 | 273.0 | 92.3 | 2.96× faster |
| integer operator.negative | 3 elements, int64 | 242.8 | 81.9 | 2.96× faster |
| fliplr | 3 elements | 229.4 | 77.3 | 2.97× faster |
| integer operator.invert | 3 elements, int64 | 242.5 | 81.7 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,125.0 | 4,417.0 | 2.97× faster |
| fliplr | 1,024 elements | 229.2 | 77.1 | 2.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,208.0 | 2,083.0 | 2.98× faster |
| Arguments: index range | 8 × 3, float64 | 1,279.2 | 429.1 | 2.98× faster |
| broadcast arrays | 1,024 elements | 738.1 | 246.9 | 2.99× faster |
| integer operator.absolute | 3 elements, int64 | 242.2 | 81.0 | 2.99× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,472.9 | 491.7 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 220.9 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| determinant | 32 × 32 | 4,812.3 | 1,603.1 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.0 | 3.01× faster |
| integer operator.add | 3 elements, int64 | 273.2 | 90.8 | 3.01× faster |
| linalg.det | 32 × 32 | 4,829.5 | 1,603.6 | 3.01× faster |
| Arguments: tobytes order | 512 × 3, float64 | 916.7 | 304.2 | 3.01× faster |
| array | 1,024 elements | 20,078.3 | 6,659.5 | 3.01× faster |
| broadcast arrays | 3 elements | 744.4 | 246.7 | 3.02× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 741.7 | 245.8 | 3.02× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,145.5 | 1,042.0 | 3.02× faster |
| Array protocol: iter | 1,024 int64 elements | 19,970.8 | 6,597.7 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,812.0 | 4,229.5 | 3.03× faster |
| Output reuse: greater equal | 8 × 3, float64 | 422.9 | 139.6 | 3.03× faster |
| take | 1,024 elements | 2,910.4 | 960.6 | 3.03× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,568.8 | 845.9 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,733.4 | 1,558.4 | 3.04× faster |
| array equiv | 3 elements | 917.7 | 302.1 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,854.0 | 4,229.5 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,166.5 | 3.04× faster |
| reshape | 3 elements | 422.7 | 139.0 | 3.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,037.5 | 3,950.0 | 3.05× faster |
| Array method: max | 3 elements | 373.8 | 122.6 | 3.05× faster |
| random.rand | 3 elements | 353.1 | 115.6 | 3.05× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,820.8 | 595.8 | 3.06× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,145.5 | 3.06× faster |
| diag | 3 elements | 648.5 | 211.9 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,959.0 | 3,250.0 | 3.06× faster |
| variable-count repeat | 8 elements, float64, reversed | 895.5 | 292.0 | 3.07× faster |
| Arguments: reshape copy | 8 × 3, float64 | 691.6 | 225.0 | 3.07× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| Array method: min | 3 elements | 374.9 | 121.3 | 3.09× faster |
| sort | 3 elements, non-monotonic | 518.5 | 166.9 | 3.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,166.5 | 3.11× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,662.5 | 533.3 | 3.12× faster |
| Arguments: unique equal nan | 512 elements | 7,468.8 | 2,387.5 | 3.13× faster |
| variable-count repeat | 8 elements, int64, reversed | 916.0 | 292.0 | 3.14× faster |
| not equal | 1,024 elements | 670.9 | 213.8 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.5 | 583.0 | 3.14× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,664.6 | 529.2 | 3.15× faster |
| frombuffer.offset | 3 elements | 317.1 | 100.6 | 3.15× faster |
| eye | 32 × 32 | 973.5 | 308.5 | 3.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.5 | 1,042.0 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 500.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 791.5 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 250.0 | 3.17× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 989.5 | 312.5 | 3.17× faster |
| less | 1,024 elements | 670.9 | 211.8 | 3.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.0 | 959.0 | 3.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.0 | 959.0 | 3.17× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 959.0 | 3.17× faster |
| equal | 1,024 elements | 671.8 | 211.6 | 3.17× faster |
| less equal | 1,024 elements | 671.1 | 211.3 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.0 | 459.0 | 3.18× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 966.7 | 304.2 | 3.18× faster |
| greater equal | 1,024 elements | 671.6 | 211.3 | 3.18× faster |
| hstack | 1,024 elements | 1,135.8 | 357.3 | 3.18× faster |
| greater | 1,024 elements | 671.9 | 211.3 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,458.5 | 458.5 | 3.18× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 209.0 | 3.19× faster |
| positive | 1,024 elements | 628.1 | 197.1 | 3.19× faster |
| 3D vector negation | pre-existing rows | 244.0 | 76.5 | 3.19× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,837.5 | 575.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.5 | 208.5 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 834.0 | 3.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 312.5 | 3.20× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 833.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| flatnonzero | 3 elements | 586.7 | 182.9 | 3.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,479.0 | 1,084.0 | 3.21× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 792.0 | 3.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 792.0 | 3.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 792.0 | 3.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 792.0 | 3.21× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,167.0 | 3.21× faster |
| frombuffer.offset | 1,024 elements | 322.9 | 100.4 | 3.22× faster |
| Array method: prod | 3 elements | 447.7 | 139.2 | 3.22× faster |
| 2D vector negation | pre-existing rows | 244.9 | 76.1 | 3.22× faster |
| in-place power | 3 elements | 270.5 | 84.0 | 3.22× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,241.7 | 693.7 | 3.23× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,181.3 | 675.0 | 3.23× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,156.2 | 666.6 | 3.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 541.0 | 3.23× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 792.0 | 3.24× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 792.0 | 3.24× faster |
| Arguments: ones like shape | 512 × 3, float64 | 987.5 | 304.2 | 3.25× faster |
| Arguments: full like shape | 512 × 3, float64 | 983.3 | 302.1 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.5 | 3.26× faster |
| Output reuse: argmax | 8 × 3, float64 | 625.0 | 191.6 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| Output reuse: argmin | 8 × 3, float64 | 629.2 | 191.7 | 3.28× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,660.4 | 808.4 | 3.29× faster |
| moveaxis | 1 × 3 | 1,553.5 | 471.5 | 3.29× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 455.2 | 137.9 | 3.30× faster |
| moveaxis | 16 × 64 | 1,561.9 | 472.7 | 3.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,172.9 | 1,562.5 | 3.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,042.0 | 3.32× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,937.0 | 583.0 | 3.32× faster |
| Array protocol: repr | 1,024 int64 elements | 14,187.5 | 4,260.2 | 3.33× faster |
| array equiv | 1,024 elements | 1,381.7 | 414.8 | 3.33× faster |
| cumprod | 1,024 elements | 4,464.5 | 1,340.1 | 3.33× faster |
| nonzero | 1,024 elements | 2,385.8 | 714.6 | 3.34× faster |
| Output reuse: clip | 8 × 3, float64 | 1,225.0 | 366.7 | 3.34× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,208.0 | 958.0 | 3.35× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 459.0 | 3.36× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,177.1 | 2,133.4 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 458.0 | 3.36× faster |
| ix  | 1,024 elements | 1,297.1 | 385.4 | 3.37× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,181.3 | 2,133.4 | 3.37× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 792.0 | 3.37× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 792.0 | 3.37× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 792.0 | 3.37× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 792.0 | 3.37× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| rollaxis | 16 × 64 | 389.8 | 115.6 | 3.37× faster |
| full | 1,024 elements | 640.4 | 189.6 | 3.38× faster |
| Array protocol: iter | 3 int64 elements | 425.5 | 125.8 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.5 | 541.5 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 959.0 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.5 | 541.0 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,834.0 | 541.0 | 3.39× faster |
| rollaxis | 1 × 3 | 390.0 | 115.0 | 3.39× faster |
| eye | 2 × 2 | 671.9 | 198.1 | 3.39× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,854.2 | 7,608.4 | 3.40× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,743.8 | 1,395.8 | 3.40× faster |
| array equal | 3 elements | 785.8 | 231.0 | 3.40× faster |
| int64 | scalar 1,024 | 189.4 | 55.6 | 3.41× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,104.5 | 1,792.0 | 3.41× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,225.0 | 1,533.4 | 3.41× faster |
| intp | scalar 3 | 189.0 | 55.4 | 3.41× faster |
| intp | scalar 1,024 | 189.0 | 55.4 | 3.41× faster |
| int64 | scalar 3 | 189.2 | 55.4 | 3.42× faster |
| all | 1,024 elements | 1,486.3 | 434.5 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,708.0 | 1,666.0 | 3.43× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,187.5 | 345.9 | 3.43× faster |
| flatnonzero | 1,024 elements | 2,636.7 | 767.5 | 3.44× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,056.2 | 7,583.4 | 3.44× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 812.5 | 3.44× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 145.5 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 1,042.0 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,166.0 | 1,792.0 | 3.44× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,164.6 | 7,885.4 | 3.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 459.0 | 3.45× faster |
| clip | 1,024 elements | 1,893.0 | 548.8 | 3.45× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,304.1 | 7,616.7 | 3.45× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 541.5 | 3.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,167.0 | 625.0 | 3.47× faster |
| ix  | 3 elements | 1,299.2 | 374.7 | 3.47× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,120.8 | 322.9 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,792.0 | 1,666.5 | 3.48× faster |
| trace | 32 × 32 | 701.0 | 201.3 | 3.48× faster |
| logical or | 1,024 elements | 1,063.7 | 305.4 | 3.48× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,237.5 | 641.6 | 3.49× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,552.1 | 7,883.3 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,125.0 | 1,750.0 | 3.50× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,656.2 | 7,583.3 | 3.52× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,209.0 | 625.0 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,625.0 | 3.54× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,797.9 | 7,854.2 | 3.54× faster |
| divmod | 3 elements | 606.1 | 171.2 | 3.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,770.5 | 1,625.0 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,771.0 | 1,625.0 | 3.55× faster |
| Output reuse: not equal | 512 × 3, float64 | 979.1 | 275.0 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,083.5 | 1,708.5 | 3.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,084.0 | 584.0 | 3.57× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,033.4 | 7,854.2 | 3.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,083.0 | 583.0 | 3.57× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,812.5 | 1,625.0 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,083.0 | 1,416.0 | 3.59× faster |
| Arguments: index tuple | 512 × 3, float64 | 958.3 | 266.7 | 3.59× faster |
| Arguments: index tuple | 8 × 3, float64 | 958.4 | 266.7 | 3.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 417.0 | 3.60× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 625.0 | 3.60× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 625.0 | 3.60× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,727.0 | 1,312.5 | 3.60× faster |
| full like | 1,024 elements | 748.1 | 207.7 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,104.5 | 1,416.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,458.0 | 1,791.0 | 3.61× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,000.0 | 277.1 | 3.61× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,812.5 | 500.0 | 3.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,834.0 | 1,604.5 | 3.64× faster |
| meshgrid | two 32-element vectors | 6,394.8 | 1,758.3 | 3.64× faster |
| diff | 3 elements | 1,130.6 | 310.8 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,458.0 | 1,500.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 583.0 | 3.64× faster |
| array equal | 1,024 elements | 1,247.7 | 342.1 | 3.65× faster |
| Array method: any | 3 elements | 751.3 | 205.8 | 3.65× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,541.5 | 1,791.0 | 3.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,537.5 | 420.9 | 3.65× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| Output reuse: less | 512 × 3, float64 | 970.9 | 264.6 | 3.67× faster |
| Arguments: astype dtype | 512 × 3, float64 | 887.5 | 241.7 | 3.67× faster |
| trace | 1 × 3 | 688.8 | 187.5 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,834.0 | 1,583.0 | 3.69× faster |
| Output reuse: amax | 512 × 3, float64 | 6,635.4 | 1,800.0 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,458.5 | 1,750.0 | 3.69× faster |
| identity | 32 × 32 | 1,218.8 | 330.0 | 3.69× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,833.3 | 495.9 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 417.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 416.5 | 3.70× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 145.5 | 3.73× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 145.5 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,437.5 | 1,459.0 | 3.73× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.5 | 458.0 | 3.73× faster |
| Output reuse: greater equal | 512 × 3, float64 | 975.0 | 260.4 | 3.74× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,085.4 | 1,887.5 | 3.75× faster |
| Output reuse: less equal | 512 × 3, float64 | 970.8 | 258.4 | 3.76× faster |
| Output reuse: equal | 512 × 3, float64 | 970.9 | 258.4 | 3.76× faster |
| Output reuse: greater | 512 × 3, float64 | 970.9 | 258.4 | 3.76× faster |
| isneginf | 1,024 elements | 1,158.7 | 306.7 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,458.0 | 1,709.0 | 3.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.0 | 1,167.0 | 3.78× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,689.6 | 445.8 | 3.79× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,833.0 | 479.5 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,917.0 | 500.0 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,521.0 | 1,437.5 | 3.84× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 520.5 | 3.84× faster |
| take | 3 elements | 591.3 | 153.5 | 3.85× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 562.5 | 145.5 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,125.0 | 1,583.0 | 3.87× faster |
| Output reuse: prod | 512 × 3, float64 | 3,841.6 | 991.7 | 3.87× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.0 | 666.0 | 3.88× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,820.8 | 3,304.1 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,146.0 | 1,583.0 | 3.88× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,493.7 | 1,412.5 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,166.5 | 1,584.0 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,520.5 | 1,417.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| stack | 3 elements | 1,239.5 | 317.8 | 3.90× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,512.5 | 1,412.5 | 3.90× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,187.5 | 1,583.5 | 3.91× faster |
| around | 1,024 elements | 780.2 | 199.4 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 500.0 | 3.92× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,552.1 | 395.9 | 3.92× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,254.1 | 829.2 | 3.92× faster |
| expand dims | 1,024 elements | 916.0 | 233.3 | 3.93× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 667.0 | 3.94× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 517.6 | 131.5 | 3.94× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 666.5 | 3.94× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,266.7 | 829.1 | 3.94× faster |
| expand dims | 3 elements | 914.6 | 231.9 | 3.94× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 506.9 | 128.4 | 3.95× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,595.9 | 404.2 | 3.95× faster |
| ones | 1,024 elements | 718.1 | 181.7 | 3.95× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 521.1 | 131.5 | 3.96× faster |
| broadcast shapes | 3 elements | 743.3 | 187.5 | 3.96× faster |
| broadcast shapes | 1,024 elements | 743.8 | 187.3 | 3.97× faster |
| 2D vector addition | indexed row, tuple as left operand | 522.9 | 131.2 | 3.99× faster |
| ravel multi index | 3 elements | 602.1 | 151.0 | 3.99× faster |
| round | 1,024 elements | 772.7 | 193.6 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 667.0 | 4.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 667.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 333.0 | 4.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 666.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 333.0 | 4.01× faster |
| 2D vector addition | indexed row, tuple as right operand | 521.9 | 130.1 | 4.01× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 520.9 | 129.8 | 4.01× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,120.8 | 279.2 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.0 | 129.0 | 4.02× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,852.1 | 708.4 | 4.03× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,708.0 | 1,416.5 | 4.03× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,520.5 | 625.0 | 4.03× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,875.0 | 959.0 | 4.04× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,875.0 | 958.0 | 4.04× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,896.0 | 958.0 | 4.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,542.0 | 625.0 | 4.07× faster |
| Arguments: searchsorted right | 8 elements | 645.9 | 158.4 | 4.08× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,658.3 | 406.3 | 4.08× faster |
| cross | 1,024 × 3 | 15,070.6 | 3,691.5 | 4.08× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,672.9 | 408.3 | 4.10× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,562.5 | 625.0 | 4.10× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,275.0 | 41,933.4 | 4.11× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,958.0 | 959.0 | 4.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,958.5 | 958.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.0 | 625.0 | 4.13× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 312.5 | 4.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 833.5 | 4.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 833.0 | 4.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,708.5 | 1,375.0 | 4.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,334.0 | 1,042.0 | 4.16× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.1 | 127.4 | 4.16× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,604.5 | 625.0 | 4.17× faster |
| Arguments: take clip | 512 × 3, float64 | 4,452.1 | 1,066.7 | 4.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 958.0 | 4.18× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 512.9 | 122.7 | 4.18× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 541.8 | 129.4 | 4.19× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 785.4 | 187.5 | 4.19× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,395.5 | 333.0 | 4.19× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,231.3 | 1,485.5 | 4.19× faster |
| cumsum | 1,024 elements | 4,475.4 | 1,065.0 | 4.20× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 543.9 | 129.3 | 4.21× faster |
| 3D vector addition | indexed row, tuple as left operand | 545.8 | 128.9 | 4.23× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 543.8 | 128.4 | 4.24× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 141.6 | 4.24× faster |
| integer true divide | 3 elements, int64 | 539.6 | 127.3 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.5 | 333.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.5 | 166.5 | 4.26× faster |
| identity | 2 × 2 | 909.2 | 213.5 | 4.26× faster |
| 3D vector addition | indexed row, tuple as right operand | 544.9 | 127.9 | 4.26× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 708.0 | 166.0 | 4.27× faster |
| Output reuse: take | 512 × 3, float64 | 3,910.4 | 916.7 | 4.27× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 545.3 | 127.8 | 4.27× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,160.4 | 270.8 | 4.29× faster |
| Array method: sum | 3 elements | 378.7 | 88.3 | 4.29× faster |
| integer divide | 3 elements, int64 | 544.4 | 126.9 | 4.29× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,150.0 | 266.7 | 4.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 792.0 | 4.31× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,396.0 | 1,250.0 | 4.32× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 491.7 | 4.32× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,675.0 | 387.5 | 4.32× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 537.4 | 124.2 | 4.33× faster |
| interp.unordered | 3 elements | 507.9 | 117.3 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| Arguments: ones like shape | 8 × 3, float64 | 812.5 | 187.5 | 4.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 792.0 | 4.34× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 792.0 | 4.34× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,437.5 | 1,250.0 | 4.35× faster |
| Array method: mean | 1,024 elements | 1,400.0 | 321.3 | 4.36× faster |
| array split | 1,024 elements | 3,521.7 | 806.7 | 4.37× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 334.0 | 4.37× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,075.0 | 475.0 | 4.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| in-place floor divide | 1,024 elements | 1,833.0 | 417.0 | 4.40× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,162.5 | 943.8 | 4.41× faster |
| Arguments: full like shape | 8 × 3, float64 | 829.1 | 187.5 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| interp | 3 elements | 508.3 | 114.6 | 4.44× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 291.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,479.5 | 333.0 | 4.44× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,400.0 | 314.6 | 4.45× faster |
| split | 1,024 elements | 3,863.1 | 860.4 | 4.49× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.4 | 458.4 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,312.5 | 292.0 | 4.49× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,945.8 | 1,100.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.5 | 4.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,100.0 | 466.7 | 4.50× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,350.0 | 300.0 | 4.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.0 | 833.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,312.5 | 291.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,312.5 | 291.0 | 4.51× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 808.3 | 179.2 | 4.51× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,770.5 | 834.0 | 4.52× faster |
| integer operator.true divide | 3 elements, int64 | 543.5 | 120.0 | 4.53× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 312.5 | 4.53× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,708.0 | 375.0 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.0 | 292.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,334.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 750.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 145.5 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 145.5 | 4.58× faster |
| array split | 3 elements | 3,035.4 | 661.7 | 4.59× faster |
| broadcast to | 3 elements | 1,396.5 | 303.5 | 4.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.5 | 416.0 | 4.61× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 750.0 | 4.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 750.0 | 4.61× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 334.0 | 4.61× faster |
| broadcast to | 1,024 elements | 1,401.5 | 303.5 | 4.62× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,122.9 | 675.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| full | 3 elements | 471.3 | 101.7 | 4.63× faster |
| indices | 32 × 32 | 2,064.2 | 445.2 | 4.64× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,793.8 | 1,458.3 | 4.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 312.5 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 312.5 | 4.67× faster |
| ones like | 1,024 elements | 854.6 | 183.1 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,459.0 | 312.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,459.0 | 312.5 | 4.67× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 440.5 | 94.1 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,542.0 | 541.0 | 4.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,333.0 | 917.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,562.5 | 542.0 | 4.73× faster |
| meshgrid | two 3-element vectors | 5,913.3 | 1,250.6 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.0 | 167.0 | 4.74× faster |
| split | 3 elements | 3,384.6 | 712.9 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,584.0 | 333.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,584.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,583.5 | 541.5 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,583.5 | 541.0 | 4.78× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 270.5 | 4.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| in-place bitwise and | 3 elements | 500.0 | 104.5 | 4.78× faster |
| in-place bitwise xor | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,395.5 | 500.0 | 4.79× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,433.3 | 1,133.4 | 4.79× faster |
| matmul | 3 elements | 517.9 | 107.9 | 4.80× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,604.5 | 542.0 | 4.81× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 416.0 | 4.81× faster |
| zeros like | 1,024 elements | 798.2 | 166.0 | 4.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 451.6 | 93.8 | 4.81× faster |
| full like | 3 elements | 587.1 | 121.9 | 4.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 604.5 | 4.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 448.3 | 92.9 | 4.83× faster |
| 2D vector subtraction | existing row, tuple as left operand | 450.9 | 93.4 | 4.83× faster |
| where | 3 elements | 519.5 | 107.6 | 4.83× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,725.0 | 6,775.0 | 4.83× faster |
| 2D vector subtraction | existing row, tuple as right operand | 448.3 | 92.7 | 4.84× faster |
| 2D vector addition | existing row, tuple as left operand | 452.9 | 93.5 | 4.84× faster |
| isposinf | 1,024 elements | 1,486.5 | 306.7 | 4.85× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.8 | 437.5 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 541.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,833.0 | 583.5 | 4.86× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,862.5 | 1,000.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| std | 1,024 elements | 5,477.5 | 1,125.6 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D vector addition | existing row, tuple as right operand | 449.0 | 92.2 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,156.2 | 441.7 | 4.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,458.5 | 500.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.5 | 542.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,195.9 | 445.9 | 4.92× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 465.0 | 94.4 | 4.93× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 270.5 | 4.93× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,095.9 | 6,710.4 | 4.93× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.5 | 750.0 | 4.94× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 441.6 | 89.3 | 4.95× faster |
| zeros like: dtype=float | 512 elements | 825.0 | 166.7 | 4.95× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,227.1 | 450.0 | 4.95× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,806.2 | 566.6 | 4.95× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 475.4 | 95.4 | 4.98× faster |
| 3D vector subtraction | existing row, tuple as left operand | 475.1 | 95.3 | 4.99× faster |
| zeros like: dtype=int | 512 elements | 831.2 | 166.7 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.5 | 292.0 | 4.99× faster |
| 3D vector addition | existing row, tuple as left operand | 476.6 | 95.4 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 625.0 | 5.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 472.6 | 94.5 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 541.0 | 5.01× faster |
| vecdot | 3 elements | 471.9 | 94.2 | 5.01× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 3D vector addition | existing row, tuple as right operand | 473.3 | 93.8 | 5.05× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 792.0 | 5.05× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 472.6 | 93.5 | 5.05× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| repeat | 3 elements | 575.2 | 113.5 | 5.07× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 291.5 | 5.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,020.5 | 792.0 | 5.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,831.2 | 4,687.5 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,333.5 | 458.0 | 5.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 417.0 | 5.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 792.0 | 5.10× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,850.0 | 4,664.6 | 5.11× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,656.3 | 5,795.8 | 5.12× faster |
| sum | 1,024 elements | 1,068.3 | 208.7 | 5.12× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,216.7 | 237.5 | 5.12× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 584.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,500.0 | 291.0 | 5.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 792.0 | 5.16× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 467.2 | 90.6 | 5.16× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 459.0 | 5.17× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,917.0 | 1,916.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 458.0 | 5.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 458.0 | 5.19× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.5 | 417.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,625.0 | 312.5 | 5.20× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,521.0 | 292.0 | 5.21× faster |
| integer operator.matmul | 3 elements, int64 | 495.8 | 95.0 | 5.22× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.7 | 337.5 | 5.23× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 270.5 | 5.24× faster |
| degrees | 1,024 elements | 1,267.4 | 242.0 | 5.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,250.0 | 1,000.0 | 5.25× faster |
| rad2deg | 1,024 elements | 1,267.2 | 241.3 | 5.25× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,062.5 | 1,916.0 | 5.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,062.5 | 583.0 | 5.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 333.0 | 5.26× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,341.7 | 5,758.4 | 5.27× faster |
| 2D vector cross product | pre-existing rows | 301.7 | 57.2 | 5.27× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,472.9 | 4,639.6 | 5.27× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,835.5 | 537.5 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,083.0 | 584.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,520.8 | 4,641.7 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 291.0 | 5.30× faster |
| Array method: all | 3 elements | 636.2 | 119.6 | 5.32× faster |
| Output reuse: logical and | 8 × 3, float64 | 943.7 | 177.1 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 250.0 | 5.33× faster |
| Output reuse: logical xor | 8 × 3, float64 | 935.4 | 175.0 | 5.35× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,058.3 | 4,683.3 | 5.35× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,172.9 | 4,681.2 | 5.38× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,595.9 | 1,037.5 | 5.39× faster |
| linspace: dtype=float64 | 512 samples | 3,008.3 | 556.3 | 5.41× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,520.8 | 281.2 | 5.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.5 | 500.0 | 5.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,709.0 | 500.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.5 | 292.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.5 | 292.0 | 5.42× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,345.9 | 4,672.9 | 5.42× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,568.7 | 4,658.4 | 5.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 250.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.0 | 583.0 | 5.50× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,412.5 | 437.5 | 5.51× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,539.6 | 279.2 | 5.51× faster |
| zeros like: dtype=int | 8 elements | 714.5 | 129.2 | 5.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,458.0 | 625.0 | 5.53× faster |
| interp.unordered | 1,024 elements | 52,032.1 | 9,397.7 | 5.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,000.0 | 541.0 | 5.55× faster |
| zeros like: dtype=float | 8 elements | 716.6 | 129.2 | 5.55× faster |
| zeros like: dtype=bool | 8 elements | 716.6 | 129.2 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,612.1 | 651.2 | 5.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 458.0 | 5.55× faster |
| zeros like: dtype=bool | 512 elements | 768.8 | 137.5 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,334.0 | 417.0 | 5.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,250.0 | 937.5 | 5.60× faster |
| Array method: any | 1,024 elements | 1,161.0 | 206.7 | 5.62× faster |
| Output reuse: logical or | 8 × 3, float64 | 937.5 | 166.6 | 5.63× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,167.0 | 917.0 | 5.63× faster |
| radians | 1,024 elements | 1,267.1 | 224.7 | 5.64× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| Output reuse: amin | 512 × 3, float64 | 6,650.0 | 1,170.8 | 5.68× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,408.3 | 772.9 | 5.70× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.7 | 308.3 | 5.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 458.0 | 5.73× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,666.5 | 812.5 | 5.74× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 500.0 | 5.75× faster |
| deg2rad | 1,024 elements | 1,267.1 | 220.1 | 5.76× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.5 | 500.0 | 5.83× faster |
| Output reuse: sum | 8 × 3, float64 | 1,166.7 | 200.0 | 5.83× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,089.6 | 529.1 | 5.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,167.0 | 542.0 | 5.84× faster |
| tile | 1,024 elements | 1,889.2 | 322.7 | 5.85× faster |
| argwhere | 1,024 elements | 3,757.9 | 640.4 | 5.87× faster |
| argmax | 3 elements | 615.8 | 104.6 | 5.89× faster |
| fabs | 1,024 elements | 1,290.4 | 218.5 | 5.91× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,437.5 | 412.5 | 5.91× faster |
| Output reuse: isneginf | 8 × 3, float64 | 812.5 | 137.5 | 5.91× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,459.0 | 583.0 | 5.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,708.0 | 792.0 | 5.94× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,491.6 | 418.8 | 5.95× faster |
| in-place left shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| argmin | 3 elements | 616.0 | 103.1 | 5.97× faster |
| in-place bitwise or | 3 elements | 500.0 | 83.5 | 5.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,250.0 | 375.0 | 6.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,527.0 | 420.9 | 6.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 333.0 | 6.01× faster |
| Array method: mean | 3 elements | 1,202.1 | 200.0 | 6.01× faster |
| hstack | 3 elements | 829.3 | 137.4 | 6.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,542.0 | 750.0 | 6.06× faster |
| searchsorted | 3 elements | 589.0 | 97.1 | 6.07× faster |
| around | 3 elements | 616.7 | 101.5 | 6.08× faster |
| operator.matmul | 3 elements | 515.6 | 84.8 | 6.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,041.0 | 500.0 | 6.08× faster |
| unique: return index | 512 elements | 13,727.1 | 2,254.2 | 6.09× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,393.8 | 391.7 | 6.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 375.0 | 6.11× faster |
| inner | 3 elements | 472.5 | 77.1 | 6.13× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,875.0 | 792.0 | 6.16× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,104.2 | 179.1 | 6.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.5 | 250.0 | 6.17× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 729.5 | 6.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,666.5 | 917.0 | 6.18× faster |
| argsort | 3 elements, non-monotonic | 721.5 | 116.0 | 6.22× faster |
| Output reuse: prod | 8 × 3, float64 | 1,145.8 | 183.3 | 6.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,083.0 | 333.0 | 6.26× faster |
| linspace: dtype=int64 | 512 samples | 3,712.5 | 591.7 | 6.27× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,658.3 | 262.5 | 6.32× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,937.5 | 458.5 | 6.41× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,525.0 | 237.5 | 6.42× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 5,104.5 | 792.0 | 6.45× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.5 | 458.0 | 6.46× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 945.9 | 145.8 | 6.49× faster |
| mean | 1,024 elements | 1,569.6 | 241.9 | 6.49× faster |
| diagflat | 32 elements | 2,471.0 | 380.0 | 6.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 416.0 | 6.51× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,770.8 | 270.8 | 6.54× faster |
| Output reuse: amax | 8 × 3, float64 | 1,241.6 | 189.6 | 6.55× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 458.0 | 6.55× faster |
| 3D vector dot product | pre-existing rows | 364.5 | 55.5 | 6.57× faster |
| dot | 3 elements | 364.2 | 55.4 | 6.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.5 | 6.59× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,375.0 | 208.5 | 6.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D vector dot product | pre-existing rows | 364.0 | 54.6 | 6.67× faster |
| unique: return index | 8 elements | 2,647.9 | 395.8 | 6.69× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,395.5 | 208.0 | 6.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| ones | 3 elements | 550.9 | 81.2 | 6.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.5 | 417.0 | 6.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| ones like | 3 elements | 686.7 | 100.8 | 6.81× faster |
| Output reuse: all | 512 × 3, float64 | 4,504.1 | 658.3 | 6.84× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.5 | 395.5 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 291.0 | 6.87× faster |
| Arguments: unique options | 512 elements | 20,268.8 | 2,937.4 | 6.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| Output reuse: all | 8 × 3, float64 | 1,183.3 | 170.9 | 6.92× faster |
| Output reuse: amin | 8 × 3, float64 | 1,243.8 | 179.2 | 6.94× faster |
| round | 3 elements | 594.1 | 85.5 | 6.95× faster |
| Output reuse: any | 8 × 3, float64 | 1,189.5 | 170.9 | 6.96× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.5 | 209.0 | 6.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 209.0 | 6.98× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 416.0 | 7.01× faster |
| linspace: dtype=bool | 512 samples | 3,366.7 | 479.2 | 7.03× faster |
| 3D vector squared length | pre-existing rows | 381.0 | 53.7 | 7.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 458.0 | 7.10× faster |
| squared length | 3 elements | 381.5 | 53.7 | 7.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.5 | 375.0 | 7.11× faster |
| isclose | 1,024 elements | 9,717.1 | 1,362.7 | 7.13× faster |
| linspace: dtype=int64 | 8 samples | 2,981.2 | 416.7 | 7.15× faster |
| 2D vector squared length | pre-existing rows | 380.4 | 53.1 | 7.16× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,292.0 | 458.0 | 7.19× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,312.5 | 458.0 | 7.23× faster |
| nansum | 1,024 elements, finite/NaN | 4,149.8 | 572.7 | 7.25× faster |
| linspace: dtype=float64 | 8 samples | 2,556.3 | 350.0 | 7.30× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 375.0 | 7.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,083.0 | 417.0 | 7.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 13,052.1 | 1,754.2 | 7.44× faster |
| allclose | 1,024 elements | 10,675.2 | 1,424.4 | 7.49× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,668.8 | 1,687.5 | 7.51× faster |
| outer | 3 elements | 1,083.7 | 144.0 | 7.53× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,916.5 | 1,583.0 | 7.53× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,706.2 | 1,687.5 | 7.53× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,037.5 | 137.5 | 7.55× faster |
| cumsum | 3 elements | 845.6 | 111.2 | 7.60× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,525.0 | 200.0 | 7.62× faster |
| Arguments: interp period | 8 elements | 5,389.6 | 704.2 | 7.65× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,229.0 | 812.5 | 7.67× faster |
| random.uniform | 3 elements | 1,064.2 | 137.3 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,583.0 | 459.0 | 7.81× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,056.3 | 2,689.6 | 7.83× faster |
| Array protocol: contains | 1,024 int64 elements | 1,171.0 | 149.1 | 7.85× faster |
| vector norm: ord=1, axis=0 | 8 elements | 966.7 | 123.0 | 7.86× faster |
| outer | 1,024 elements | 8,454.8 | 1,071.2 | 7.89× faster |
| squared distance | 3 elements | 624.1 | 78.7 | 7.93× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,667.0 | 208.0 | 8.01× faster |
| Arguments: index memoryview | 8 × 3, float64 | 972.9 | 120.8 | 8.05× faster |
| 3D vector squared distance | pre-existing rows | 626.0 | 77.3 | 8.10× faster |
| unique: axis=0, return counts | 512 × 2 | 127,149.9 | 15,689.5 | 8.10× faster |
| zeros like | 3 elements | 638.4 | 78.0 | 8.18× faster |
| isneginf | 3 elements | 800.2 | 97.3 | 8.22× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,645.8 | 200.0 | 8.23× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,647.9 | 200.0 | 8.24× faster |
| prod | 3 elements | 843.3 | 101.9 | 8.28× faster |
| linspace: retstep=True | 512 samples | 2,829.1 | 341.6 | 8.28× faster |
| diagflat | 3 elements | 2,179.4 | 263.1 | 8.28× faster |
| linspace: dtype=bool | 8 samples | 2,750.0 | 331.2 | 8.30× faster |
| 2D vector squared distance | pre-existing rows | 622.0 | 74.4 | 8.36× faster |
| Output reuse: any | 512 × 3, float64 | 4,183.4 | 500.0 | 8.37× faster |
| ptp | 3 elements | 1,306.7 | 155.4 | 8.41× faster |
| linspace: endpoint=False | 512 samples | 2,629.2 | 312.5 | 8.41× faster |
| indices | 2 × 2 | 1,497.9 | 177.9 | 8.42× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,791.5 | 1,375.0 | 8.58× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,147.9 | 133.3 | 8.61× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,116.6 | 129.2 | 8.64× faster |
| linspace: endpoint=False | 8 samples | 2,216.7 | 254.1 | 8.72× faster |
| unique: axis=0, return index | 512 × 2 | 134,402.1 | 15,212.5 | 8.83× faster |
| linspace: retstep=True | 8 samples | 2,395.9 | 270.8 | 8.85× faster |
| cumprod | 3 elements | 841.3 | 94.6 | 8.89× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,225.0 | 137.5 | 8.91× faster |
| any | 3 elements | 1,127.5 | 126.0 | 8.95× faster |
| interp.periodic | 3 elements | 5,291.2 | 591.3 | 8.95× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 142,006.3 | 15,808.3 | 8.98× faster |
| 3D vector distance | pre-existing rows | 952.4 | 104.0 | 9.16× faster |
| distance | 3 elements | 960.6 | 104.1 | 9.23× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,204.2 | 129.2 | 9.32× faster |
| 2D vector distance | pre-existing rows | 953.6 | 100.7 | 9.47× faster |
| linspace | 1,024 elements | 2,993.2 | 312.7 | 9.57× faster |
| amax | 3 elements | 836.1 | 86.4 | 9.68× faster |
| sum | 3 elements | 861.4 | 89.0 | 9.68× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,187.5 | 225.0 | 9.72× faster |
| amin | 3 elements | 837.1 | 85.2 | 9.83× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,179.1 | 220.9 | 9.86× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,662.5 | 166.7 | 9.97× faster |
| roll | 1,024 elements | 3,487.7 | 349.0 | 9.99× faster |
| clip | 3 elements | 1,175.0 | 115.5 | 10.17× faster |
| Output reuse: mean | 8 × 3, float64 | 2,087.5 | 200.0 | 10.44× faster |
| isposinf | 3 elements | 1,016.7 | 97.1 | 10.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,104.5 | 583.0 | 10.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,104.5 | 583.0 | 10.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,125.0 | 583.0 | 10.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,167.0 | 583.0 | 10.58× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,289.6 | 681.2 | 10.70× faster |
| linalg.norm | 3 elements | 674.1 | 62.0 | 10.87× faster |
| random.randint | 3 elements | 2,168.1 | 199.4 | 10.87× faster |
| 3D vector length (norm) | pre-existing rows | 676.7 | 62.0 | 10.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,375.0 | 583.0 | 10.93× faster |
| 2D vector length (norm) | pre-existing rows | 674.5 | 61.0 | 11.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,458.0 | 583.0 | 11.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,458.5 | 583.0 | 11.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 583.0 | 11.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 209.0 | 11.16× faster |
| mean | 3 elements | 1,363.7 | 121.5 | 11.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 208.0 | 11.42× faster |
| nansum | 3 elements, finite/NaN | 2,124.0 | 181.5 | 11.70× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,725.0 | 1,233.3 | 11.94× faster |
| any | 1,024 elements | 1,512.9 | 126.0 | 12.01× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,483.3 | 120.8 | 12.28× faster |
| all | 3 elements | 1,066.4 | 84.4 | 12.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,792.0 | 458.0 | 12.65× faster |
| linalg.det | 3 × 3 | 1,421.6 | 111.4 | 12.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,854.5 | 458.0 | 12.78× faster |
| determinant | 3 × 3 | 1,427.8 | 111.4 | 12.82× faster |
| Output reuse: var | 8 × 3, float64 | 5,075.0 | 395.8 | 12.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,875.0 | 458.0 | 12.83× faster |
| unique: return counts | 8 elements | 4,443.8 | 345.9 | 12.85× faster |
| roll | 3 elements | 3,277.1 | 250.6 | 13.08× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,595.8 | 195.8 | 13.26× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,695.9 | 566.7 | 13.58× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,250.0 | 458.0 | 13.65× faster |
| argwhere | 3 elements | 1,260.5 | 92.1 | 13.69× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,339.6 | 170.9 | 13.69× faster |
| tile | 3 elements | 1,617.5 | 117.3 | 13.79× faster |
| Arguments: unique equal nan | 8 elements | 4,379.2 | 316.7 | 13.83× faster |
| Output reuse: std | 8 × 3, float64 | 5,393.7 | 389.6 | 13.84× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,845.8 | 133.3 | 13.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,791.0 | 417.0 | 13.89× faster |
| normalize | 3 elements | 1,073.5 | 77.0 | 13.94× faster |
| linspace | 3 elements | 2,285.8 | 161.3 | 14.17× faster |
| 3D vector normalization | pre-existing rows | 1,104.6 | 77.1 | 14.33× faster |
| 2D vector normalization | pre-existing rows | 1,104.7 | 75.4 | 14.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,166.0 | 417.0 | 14.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,167.0 | 417.0 | 14.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,187.5 | 417.0 | 14.84× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,958.5 | 333.5 | 14.87× faster |
| Arguments: unique options | 8 elements | 7,639.6 | 510.5 | 14.96× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,042.0 | 333.0 | 15.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,375.0 | 354.5 | 15.16× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,231.2 | 335.5 | 15.59× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,856.2 | 435.5 | 15.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,375.0 | 333.5 | 16.12× faster |
| Arguments: var correction | 8 × 3, float64 | 5,143.8 | 314.6 | 16.35× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,826.0 | 1,692.5 | 16.44× faster |
| nanmax | 3 elements, finite/NaN | 1,510.4 | 91.0 | 16.60× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,542.0 | 333.0 | 16.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,666.5 | 333.0 | 17.02× faster |
| nanmin | 3 elements, finite/NaN | 1,514.6 | 89.0 | 17.02× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,108.3 | 300.0 | 17.03× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,708.5 | 333.0 | 17.14× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,750.0 | 333.0 | 17.27× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,554.2 | 320.9 | 17.31× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,412.5 | 300.0 | 18.04× faster |
| Arguments: std correction | 8 × 3, float64 | 5,435.5 | 300.0 | 18.12× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,181.2 | 700.0 | 18.83× faster |
| Array protocol: contains | 3 int64 elements | 967.0 | 50.4 | 19.19× faster |
| unique | 3 elements | 3,708.5 | 183.7 | 20.19× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,054.2 | 591.6 | 27.14× faster |
| std | 3 elements | 4,738.1 | 171.5 | 27.63× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,928.5 | 1,296.9 | 29.25× faster |
| unique: axis=0, return index | 8 × 2 | 13,120.8 | 429.2 | 30.57× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,258.4 | 591.7 | 30.86× faster |
| unique: axis=0, return counts | 8 × 2 | 14,806.2 | 437.5 | 33.84× faster |
| isclose | 3 elements | 7,388.8 | 215.4 | 34.30× faster |
| allclose | 3 elements | 8,318.5 | 122.1 | 68.13× faster |
| 3D vector cross product | pre-existing rows | 9,540.3 | 81.5 | 117.06× faster |
| cross | 3 elements | 9,616.0 | 81.5 | 117.99× faster |
| Array protocol: repr | 3 int64 elements | 10,045.2 | 81.5 | 123.25× faster |
| coplanar | 4 points | 11,751.5 | 49.2 | 238.85× faster |
| coplanar | 1,024 points | 697,664.6 | 1,083.8 | 643.72× faster |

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

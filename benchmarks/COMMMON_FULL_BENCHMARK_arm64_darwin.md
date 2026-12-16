# nvarray common-path full benchmark (arm64, darwin)

**2026-12-15 17:50 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1959/1997**
Median nvarray vs NumPy: **2.71× faster** · Average nvarray vs NumPy: **4.27× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| random.randint **NumPy wins** | 1,024 elements | 8,471.7 | 15,074.8 | 1.78× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,765.6 | 5,870.0 | 1.56× slower |
| Array method: max **NumPy wins** | 1,024 elements | 466.5 | 629.2 | 1.35× slower |
| Array method: min **NumPy wins** | 1,024 elements | 467.0 | 628.4 | 1.35× slower |
| true divide **NumPy wins** | 1,024 elements | 480.7 | 646.6 | 1.35× slower |
| divide **NumPy wins** | 1,024 elements | 482.0 | 646.7 | 1.34× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,667.0 | 10,708.0 | 1.24× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 10,708.0 | 1.22× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 800.0 | 975.0 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,166.0 | 11,083.0 | 1.21× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,167.0 | 10,792.0 | 1.18× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,097.1 | 5,911.0 | 1.16× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 10,958.0 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,541.5 | 10,520.5 | 1.10× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,042.0 | 9,666.0 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,042.0 | 9,584.0 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,000.0 | 9,500.0 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,000.0 | 9,500.0 | 1.06× slower |
| fmin **NumPy wins** | 1,024 elements | 514.6 | 536.7 | 1.04× slower |
| fmin.different **NumPy wins** | 1,024 elements | 493.1 | 513.5 | 1.04× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,139.6 | 8,470.8 | 1.04× slower |
| fmax **NumPy wins** | 1,024 elements | 516.9 | 537.3 | 1.04× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.0 | 2,250.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.8 | 62.1 | 1.04× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 2,250.0 | 1.04× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,208.0 | 10,542.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 60.2 | 62.1 | 1.03× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.5 | 2,250.0 | 1.02× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,625.0 | 10,770.5 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,674.1 | 7,750.8 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 60.2 | 60.8 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,675.1 | 7,750.5 | 1.01× slower |
| maximum **NumPy wins** | 1,024 elements | 494.8 | 496.5 | 1.00× slower |
| minimum **NumPy wins** | 1,024 elements | 495.2 | 496.7 | 1.00× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,229.0 | 13,250.0 | 1.00× slower |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 2,250.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 3 elements | 60.8 | 60.4 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,029.1 | 9,950.0 | 1.01× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,754.2 | 6,691.7 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 13,208.0 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,834.0 | 11,708.0 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 212.5 | 209.9 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,670.8 | 10,525.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,125.0 | 21,792.0 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.0 | 12,104.5 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 9,958.0 | 1.02× faster |
| arctan2 | 1,024 elements | 6,835.3 | 6,721.9 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,104.2 | 11,862.5 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,664.6 | 6,529.2 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,292.0 | 21,833.5 | 1.02× faster |
| logical not | 1,024 elements | 628.9 | 613.5 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 13,125.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,229.1 | 6,066.7 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 13,208.0 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,084.0 | 11,750.0 | 1.03× faster |
| arcsinh | 1,024 elements | 7,295.8 | 7,079.0 | 1.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,483.4 | 5,314.6 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,729.5 | 12,333.0 | 1.03× faster |
| Array protocol: reversed | 3 int64 elements | 204.4 | 198.0 | 1.03× faster |
| arcsin | 1,024 elements | 4,525.6 | 4,375.6 | 1.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,812.5 | 9,458.0 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,333.5 | 9,958.5 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.0 | 9,958.0 | 1.04× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,833.0 | 9,458.0 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 9,458.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,604.5 | 9,229.0 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.5 | 9,187.5 | 1.04× faster |
| log1p | 1,024 elements | 4,589.0 | 4,399.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 8,958.0 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,187.5 | 7,791.0 | 1.05× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,843.7 | 5,558.3 | 1.05× faster |
| arccos | 1,024 elements | 4,176.0 | 3,968.7 | 1.05× faster |
| tan | 1,024 elements | 3,556.0 | 3,365.0 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 7,958.5 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 7,209.0 | 1.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,166.5 | 2,042.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 8,562.5 | 1.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 8,833.0 | 1.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,208.5 | 2,062.5 | 1.07× faster |
| sinh | 1,024 elements | 3,503.3 | 3,268.1 | 1.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,204.1 | 4,843.8 | 1.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,625.0 | 1.08× faster |
| arctan | 1,024 elements | 3,984.2 | 3,699.0 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 3,968.8 | 3,677.1 | 1.08× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 4,395.8 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 4,712.5 | 4,350.0 | 1.08× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,297.9 | 3,039.6 | 1.08× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,417.0 | 6,812.5 | 1.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,708.3 | 4,323.0 | 1.09× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,464.6 | 3,179.1 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 8,792.0 | 1.09× faster |
| Array method: tolist | 3 elements | 110.3 | 100.7 | 1.10× faster |
| Output reuse: tan | 512 × 3, float64 | 4,531.3 | 4,116.7 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 833.0 | 1.10× faster |
| log10 | 1,024 elements | 3,582.1 | 3,253.8 | 1.10× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 8,500.0 | 1.10× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,787.5 | 7,054.2 | 1.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,583.5 | 1.11× faster |
| divmod | 1,024 elements | 5,262.2 | 4,761.2 | 1.11× faster |
| floor divide | 1,024 elements | 5,137.6 | 4,632.1 | 1.11× faster |
| log2 | 1,024 elements | 3,310.0 | 2,983.8 | 1.11× faster |
| Array method: tolist | 1,024 elements | 12,080.4 | 10,889.6 | 1.11× faster |
| log | 1,024 elements | 3,253.5 | 2,929.0 | 1.11× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,417.0 | 9,333.0 | 1.12× faster |
| Output reuse: cos | 512 × 3, float64 | 3,770.8 | 3,375.0 | 1.12× faster |
| expm1 | 1,024 elements | 3,240.2 | 2,894.2 | 1.12× faster |
| exp | 1,024 elements | 2,757.7 | 2,462.3 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,835.6 | 47,168.7 | 1.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,458.5 | 9,333.0 | 1.12× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,183.3 | 1,054.2 | 1.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,625.0 | 9,459.0 | 1.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 1,875.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 67,624.0 | 59,537.1 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,940.6 | 51,652.3 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,437.5 | 2,125.0 | 1.15× faster |
| sin | 1,024 elements | 2,767.3 | 2,407.6 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,246.4 | 1,083.7 | 1.15× faster |
| sin out | 512 elements | 1,772.9 | 1,539.5 | 1.15× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.0 | 6,542.0 | 1.15× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 710.5 | 1.16× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 818.7 | 708.4 | 1.16× faster |
| hypot | 1,024 elements | 2,273.3 | 1,962.1 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.0 | 2,083.5 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 2,084.0 | 1.16× faster |
| cos | 1,024 elements | 2,848.6 | 2,448.0 | 1.16× faster |
| logical xor | 1,024 elements | 966.1 | 830.1 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,916.7 | 38,478.3 | 1.17× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 500.0 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,437.5 | 2,084.0 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,250.0 | 1,916.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 151.7 | 128.5 | 1.18× faster |
| Array method: transpose | 3 elements | 152.9 | 129.4 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,287.5 | 5,316.7 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,685.4 | 7,325.0 | 1.19× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,541.6 | 1,295.8 | 1.19× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,387.5 | 2,845.9 | 1.19× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 645.5 | 541.0 | 1.19× faster |
| argmax | 1,024 elements | 1,302.1 | 1,086.5 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 1,875.0 | 1.20× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,458.0 | 1.20× faster |
| argmin | 1,024 elements | 1,303.8 | 1,085.8 | 1.20× faster |
| Output reuse: sin | 512 × 3, float64 | 3,773.0 | 3,137.5 | 1.20× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 89.6 | 1.21× faster |
| random.seed | seed value | 1,510.6 | 1,246.9 | 1.21× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,754.1 | 7,208.4 | 1.21× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,741.7 | 5,545.9 | 1.22× faster |
| vecdot | 1,024 elements | 632.5 | 517.5 | 1.22× faster |
| Output reuse: isfinite | 512 × 3, float64 | 404.1 | 329.2 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 616.7 | 1.24× faster |
| Array method: prod | 1,024 elements | 1,748.8 | 1,412.3 | 1.24× faster |
| Output reuse: stack | 512 × 3, float64 | 6,262.5 | 5,037.5 | 1.24× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 1,770.5 | 1.25× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.0 | 136.3 | 1.25× faster |
| Array method: ravel | 3 elements | 97.2 | 77.8 | 1.25× faster |
| Array method: ravel | 1,024 elements | 97.2 | 77.8 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 500.0 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 2,291.0 | 1.25× faster |
| right shift | 1,024 elements | 490.1 | 389.2 | 1.26× faster |
| fromiter | 1,024 elements | 11,781.3 | 9,311.5 | 1.27× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 416.6 | 329.2 | 1.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 2,270.5 | 1.27× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,362.5 | 1,070.9 | 1.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.5 | 2,292.0 | 1.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.5 | 458.5 | 1.27× faster |
| Arguments: fromiter count | 512 Python integers | 6,104.2 | 4,777.0 | 1.28× faster |
| concatenate | 3 elements | 393.5 | 306.0 | 1.29× faster |
| ptp | 1,024 elements | 1,564.4 | 1,215.0 | 1.29× faster |
| logical and | 1,024 elements | 1,052.8 | 816.1 | 1.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,312.5 | 1,792.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,625.0 | 3,583.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,959.0 | 2,292.0 | 1.29× faster |
| mod | 1,024 elements | 5,221.9 | 4,035.9 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,583.0 | 3,542.0 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| remainder | 1,024 elements | 5,242.0 | 4,035.3 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.6 | 103.5 | 1.30× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 1,791.0 | 1.30× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,395.5 | 1,833.0 | 1.31× faster |
| operator.right shift | 1,024 elements | 504.0 | 384.7 | 1.31× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 266.7 | 1.31× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 316.7 | 1.32× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 316.6 | 1.32× faster |
| zeros | 1,024 elements | 235.8 | 178.9 | 1.32× faster |
| squeeze | 1 × 3 | 193.3 | 146.5 | 1.32× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 204.2 | 1.33× faster |
| Array method: reshape | 1,024 elements | 144.3 | 108.4 | 1.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,435.4 | 11,579.1 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,445.9 | 11,568.7 | 1.34× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 258.3 | 1.34× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,710.4 | 11,710.4 | 1.34× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 241.7 | 1.34× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 1,792.0 | 1.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,416.5 | 1,791.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 3,333.0 | 1.35× faster |
| Output reuse: square | 512 × 3, float64 | 441.7 | 327.1 | 1.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,125.0 | 833.0 | 1.35× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,476.9 | 1,093.4 | 1.35× faster |
| Output reuse: arctan | 8 × 3, float64 | 333.3 | 245.8 | 1.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.4 | 191.6 | 1.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,437.5 | 1,792.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,584.0 | 3,354.5 | 1.37× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 185.5 | 1.37× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 812.5 | 591.6 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.0 | 1.38× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 816.6 | 589.6 | 1.39× faster |
| Output reuse: log | 8 × 3, float64 | 312.5 | 225.0 | 1.39× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 225.0 | 1.39× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 750.0 | 1.39× faster |
| concatenate | 1,024 elements | 703.1 | 505.8 | 1.39× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 2,125.0 | 1.39× faster |
| float64 | scalar 3 | 86.7 | 62.1 | 1.40× faster |
| float64 | scalar 1,024 | 86.9 | 62.1 | 1.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 2,084.0 | 1.40× faster |
| Output reuse: log10 | 8 × 3, float64 | 320.9 | 229.2 | 1.40× faster |
| Output reuse: exp | 8 × 3, float64 | 304.2 | 216.6 | 1.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,458.0 | 1,750.0 | 1.40× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.6 | 225.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,125.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,125.0 | 1.41× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,709.0 | 3,334.0 | 1.41× faster |
| integer minimum | 1,024 elements, int64 | 504.5 | 357.0 | 1.41× faster |
| integer maximum | 1,024 elements, int64 | 506.5 | 357.7 | 1.42× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,044.2 | 1,433.4 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.5 | 2,042.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 1,666.0 | 1.45× faster |
| bincount | 1,024 elements | 1,553.5 | 1,068.3 | 1.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,667.0 | 3,208.0 | 1.45× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,791.0 | 3,292.0 | 1.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 3,250.0 | 1.46× faster |
| Output reuse: divmod | 8 × 3, float64 | 823.0 | 562.5 | 1.46× faster |
| nvarray | 1,024 elements | 238.7 | 162.6 | 1.47× faster |
| sqrt | 1,024 elements | 592.1 | 403.2 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,042.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.5 | 1,458.0 | 1.49× faster |
| integer floor divide | 1,024 elements, int64 | 1,604.4 | 1,078.5 | 1.49× faster |
| operator.floordiv | 1,024 elements | 1,597.4 | 1,073.2 | 1.49× faster |
| sqrt out | 512 elements | 429.1 | 287.5 | 1.49× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.7 | 295.8 | 1.49× faster |
| Output reuse: round | 512 × 3, float64 | 823.0 | 550.0 | 1.50× faster |
| atleast 1d | 3 elements | 162.5 | 108.5 | 1.50× faster |
| atleast 1d | 1,024 elements | 162.5 | 108.5 | 1.50× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 250.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 166.5 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,729.1 | 2,483.3 | 1.50× faster |
| frombuffer.writable | 1,024 elements | 142.5 | 94.8 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 166.0 | 1.51× faster |
| frombuffer.writable | 3 elements | 143.1 | 94.8 | 1.51× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.5 | 1,792.0 | 1.51× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,709.0 | 1,791.5 | 1.51× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 1,459.0 | 1.51× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.5 | 1,458.5 | 1.51× faster |
| flip | 3 elements | 268.3 | 177.1 | 1.51× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,812.5 | 1.52× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.6 | 225.0 | 1.52× faster |
| flip | 1,024 elements | 268.8 | 176.5 | 1.52× faster |
| amax | 1,024 elements | 907.7 | 595.8 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,291.0 | 1,500.0 | 1.53× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 679.2 | 1.53× faster |
| Array method: reshape | 3 elements | 144.4 | 94.3 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,792.0 | 1.53× faster |
| amin | 1,024 elements | 912.8 | 594.6 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,458.5 | 2,250.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,458.5 | 2,250.0 | 1.54× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.3 | 216.6 | 1.54× faster |
| operator.divmod | 1,024 elements | 2,240.6 | 1,455.8 | 1.54× faster |
| integer divmod | 1,024 elements, int64 | 2,220.8 | 1,442.9 | 1.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,458.5 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,688.0 | 5,625.0 | 1.54× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 175.0 | 1.55× faster |
| repeat | 1,024 elements | 1,269.6 | 820.2 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,521.0 | 7,437.5 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,229.5 | 2,083.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,688.0 | 5,584.0 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,542.0 | 7,417.0 | 1.56× faster |
| iterable | 3 elements | 92.7 | 59.4 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,875.0 | 7,604.0 | 1.56× faster |
| subtract | 1,024 elements | 451.7 | 288.7 | 1.56× faster |
| Output reuse: right shift | 512 × 3, int64 | 725.0 | 462.5 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 292.0 | 1.57× faster |
| prod | 1,024 elements | 2,172.3 | 1,382.5 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,854.0 | 7,542.0 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,041.5 | 5,750.0 | 1.57× faster |
| Output reuse: negative | 512 × 3, float64 | 445.9 | 283.3 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,084.0 | 1,958.0 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,125.0 | 5,792.0 | 1.58× faster |
| multiply | 1,024 elements | 453.8 | 287.8 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,042.0 | 1,292.0 | 1.58× faster |
| Output reuse: fmax | 512 × 3, float64 | 831.2 | 525.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 1,834.0 | 1.59× faster |
| Arguments: fromiter count | 8 Python integers | 437.5 | 275.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,916.5 | 1,833.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,438.0 | 7,187.5 | 1.59× faster |
| Output reuse: fmin | 512 × 3, float64 | 835.5 | 525.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,770.5 | 7,375.0 | 1.60× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 195.8 | 1.60× faster |
| empty | 1,024 elements | 141.9 | 88.8 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,458.5 | 7,167.0 | 1.60× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,250.0 | 1.60× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,333.0 | 2,083.0 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,812.5 | 7,375.0 | 1.60× faster |
| iterable | 1,024 elements | 95.2 | 59.4 | 1.60× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 158.4 | 1.60× faster |
| Output reuse: abs | 512 × 3, float64 | 447.9 | 279.1 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,084.0 | 1,917.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,083.0 | 1,292.0 | 1.61× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| Output reuse: rint | 512 × 3, float64 | 437.5 | 270.8 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,208.0 | 6,292.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 2,000.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,979.5 | 1,833.0 | 1.63× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 908.3 | 558.4 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,479.5 | 6,437.5 | 1.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,208.0 | 1,958.0 | 1.64× faster |
| Output reuse: tan | 8 × 3, float64 | 320.9 | 195.8 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,250.0 | 6,250.0 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,458.5 | 6,375.0 | 1.64× faster |
| var | 1,024 elements | 5,233.1 | 3,180.8 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 1,897.1 | 1,149.2 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,542.0 | 2,750.0 | 1.65× faster |
| add | 1,024 elements | 454.1 | 274.3 | 1.66× faster |
| nvarray | 3 elements | 124.5 | 75.2 | 1.66× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,077.1 | 1,254.2 | 1.66× faster |
| Output reuse: floor | 512 × 3, float64 | 441.7 | 266.7 | 1.66× faster |
| power | 3 elements | 270.2 | 163.0 | 1.66× faster |
| Output reuse: power | 8 × 3, float64 | 587.5 | 354.2 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.5 | 1,833.5 | 1.66× faster |
| pow | 3 elements | 270.0 | 162.4 | 1.66× faster |
| empty | 3 elements | 116.7 | 70.1 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.5 | 500.0 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 834.0 | 500.0 | 1.67× faster |
| zeros | 3 elements | 123.5 | 73.9 | 1.67× faster |
| Output reuse: ceil | 512 × 3, float64 | 445.9 | 266.7 | 1.67× faster |
| isfinite | 1,024 elements | 396.5 | 236.5 | 1.68× faster |
| var | 3 elements | 4,442.5 | 2,649.6 | 1.68× faster |
| Output reuse: invert | 512 × 3, int64 | 454.2 | 270.8 | 1.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 1,750.0 | 1.68× faster |
| array | 3 elements | 221.0 | 131.6 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 404.2 | 1.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,625.0 | 2,750.0 | 1.68× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 541.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.5 | 1.70× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 183.4 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 416.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 416.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,666.5 | 1,562.5 | 1.71× faster |
| square | 3 elements | 240.8 | 141.0 | 1.71× faster |
| ndim | 1,024 elements | 120.4 | 70.4 | 1.71× faster |
| ndim | 3 elements | 120.6 | 70.4 | 1.71× faster |
| Array protocol: pickle | 1,024 int64 elements | 2,974.4 | 1,735.1 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,750.0 | 1.71× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,193.8 | 1,279.2 | 1.71× faster |
| frombuffer | 1,024 elements | 160.8 | 93.5 | 1.72× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,846.5 | 1,071.7 | 1.72× faster |
| frombuffer | 3 elements | 160.6 | 93.1 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,667.0 | 1,542.0 | 1.73× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 158.3 | 1.74× faster |
| integer remainder | 1,024 elements, int64 | 1,836.2 | 1,053.0 | 1.74× faster |
| Array method: copy | 1,024 elements | 339.9 | 194.8 | 1.74× faster |
| integer mod | 1,024 elements, int64 | 1,836.2 | 1,051.1 | 1.75× faster |
| diagonal | 32 × 32 | 400.6 | 229.2 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 166.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 166.0 | 1.75× faster |
| sin out | 8 elements | 266.7 | 152.1 | 1.75× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 727.0 | 414.5 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.5 | 166.0 | 1.76× faster |
| diagonal | 1 × 3 | 405.8 | 230.4 | 1.76× faster |
| isnan | 1,024 elements | 398.3 | 226.0 | 1.76× faster |
| square | 1,024 elements | 415.8 | 235.8 | 1.76× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,979.2 | 5,650.0 | 1.77× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 187.5 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| where(condition): 2d | 8 × 2 | 437.5 | 245.9 | 1.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,500.0 | 5,333.5 | 1.78× faster |
| Array method: flatten | 1,024 elements | 343.4 | 192.5 | 1.78× faster |
| fromiter | 3 elements | 349.8 | 196.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,541.0 | 2,542.0 | 1.79× faster |
| trunc | 3 elements | 241.7 | 135.2 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,583.5 | 5,354.5 | 1.79× faster |
| interp | 1,024 elements | 4,961.9 | 2,772.3 | 1.79× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,887.5 | 1,612.5 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,812.5 | 5,479.5 | 1.79× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,722.9 | 17,143.8 | 1.79× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 395.5 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,541.5 | 1,417.0 | 1.79× faster |
| Output reuse: negative | 8 × 3, float64 | 254.2 | 141.7 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,875.0 | 5,500.0 | 1.80× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,889.5 | 1,608.4 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Arguments: take clip | 8 × 3, float64 | 720.8 | 400.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 416.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| isinf | 1,024 elements | 399.8 | 220.8 | 1.81× faster |
| around.decimals | 1,024 elements | 2,001.2 | 1,104.8 | 1.81× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.9 | 287.5 | 1.81× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 289.6 | 1.81× faster |
| sqrt out | 8 elements | 241.7 | 133.3 | 1.81× faster |
| Output reuse: maximum | 512 × 3, float64 | 975.0 | 537.5 | 1.81× faster |
| Output reuse: minimum | 512 × 3, float64 | 975.0 | 537.5 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,645.5 | 1,458.0 | 1.81× faster |
| round.decimals | 1,024 elements | 1,997.3 | 1,100.6 | 1.81× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 459.0 | 1.81× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 459.0 | 1.81× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.5 | 459.0 | 1.82× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,260.4 | 693.8 | 1.82× faster |
| array split | 1,024 elements | 3,542.9 | 1,946.9 | 1.82× faster |
| trunc | 1,024 elements | 415.6 | 228.3 | 1.82× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 141.7 | 1.82× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,270.5 | 1,792.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 1,437.5 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,645.5 | 2,542.0 | 1.83× faster |
| squared distance | 1,024 elements | 967.2 | 528.8 | 1.83× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,297.9 | 17,110.5 | 1.83× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 679.1 | 370.9 | 1.83× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 545.8 | 298.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 916.0 | 500.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 916.5 | 500.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 375.0 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,250.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 917.0 | 500.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 917.0 | 500.0 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 917.0 | 500.0 | 1.83× faster |
| linalg.norm | 1,024 elements | 834.2 | 453.9 | 1.84× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 697.9 | 379.1 | 1.84× faster |
| Array method: flatten | 3 elements | 175.0 | 94.8 | 1.85× faster |
| where(condition): 1d | 8 elements | 262.5 | 141.7 | 1.85× faster |
| Output reuse: positive | 8 × 3, float64 | 262.5 | 141.7 | 1.85× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 141.7 | 1.85× faster |
| arange | 1,024 elements | 427.3 | 230.6 | 1.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,479.5 | 1.86× faster |
| Array method: copy | 3 elements | 170.3 | 91.6 | 1.86× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 695.8 | 373.0 | 1.87× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,459.0 | 2,917.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 1,667.0 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 133.3 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 133.3 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 354.5 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 354.5 | 1.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,062.5 | 1,625.0 | 1.88× faster |
| Arguments: bincount weights | 8 elements | 345.9 | 183.4 | 1.89× faster |
| mod | 3 elements | 265.9 | 140.9 | 1.89× faster |
| remainder | 3 elements | 266.1 | 141.0 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| Output reuse: sqrt | 8 × 3, float64 | 252.0 | 133.4 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.5 | 375.0 | 1.89× faster |
| Output reuse: rint | 8 × 3, float64 | 247.9 | 131.2 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 709.0 | 375.0 | 1.89× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,562.5 | 825.0 | 1.89× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,812.5 | 1,479.5 | 1.90× faster |
| nanmax | 1,024 elements, finite/NaN | 1,630.8 | 857.7 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 416.0 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 416.0 | 1.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 416.0 | 1.90× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| dot | 1,024 elements | 504.8 | 263.9 | 1.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.0 | 1,459.0 | 1.91× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 2,875.0 | 1.91× faster |
| size | 3 elements | 144.8 | 75.6 | 1.92× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 958.0 | 500.0 | 1.92× faster |
| nanmin | 1,024 elements, finite/NaN | 1,638.7 | 855.2 | 1.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,583.5 | 7,083.0 | 1.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 3,125.0 | 1.92× faster |
| Output reuse: isnan | 8 × 3, float64 | 256.3 | 133.4 | 1.92× faster |
| subtract | 3 elements | 254.2 | 132.3 | 1.92× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,250.0 | 6,896.0 | 1.92× faster |
| size | 1,024 elements | 144.6 | 75.2 | 1.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,542.0 | 7,042.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,208.0 | 1,666.0 | 1.93× faster |
| Output reuse: clip | 512 × 3, float64 | 2,256.2 | 1,170.8 | 1.93× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,250.0 | 6,875.0 | 1.93× faster |
| atleast 2d | 3 elements | 308.1 | 159.8 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,583.0 | 2,375.0 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,541.5 | 1,833.0 | 1.93× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| atleast 2d | 1,024 elements | 308.7 | 159.4 | 1.94× faster |
| left shift | 1,024 elements | 460.9 | 237.9 | 1.94× faster |
| Output reuse: ceil | 8 × 3, float64 | 258.3 | 133.3 | 1.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 133.3 | 1.94× faster |
| split | 1,024 elements | 3,902.5 | 2,009.8 | 1.94× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 375.0 | 1.95× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 375.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,541.5 | 2,333.0 | 1.95× faster |
| multiply | 3 elements | 255.6 | 131.2 | 1.95× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 308.4 | 158.3 | 1.95× faster |
| bitwise or | 1,024 elements | 448.3 | 229.9 | 1.95× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 895.5 | 459.0 | 1.95× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 812.5 | 416.0 | 1.95× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 1,792.0 | 1.95× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,583.0 | 1,834.0 | 1.95× faster |
| arcsinh | 3 elements | 256.0 | 131.0 | 1.95× faster |
| integer add | 1,024 elements, int64 | 449.0 | 229.3 | 1.96× faster |
| integer subtract | 1,024 elements, int64 | 446.9 | 228.2 | 1.96× faster |
| Output reuse: add | 512 × 3, float64 | 604.2 | 308.3 | 1.96× faster |
| Output reuse: take | 8 × 3, float64 | 1,037.5 | 529.1 | 1.96× faster |
| bitwise xor | 1,024 elements | 448.9 | 228.8 | 1.96× faster |
| bitwise and | 1,024 elements | 448.8 | 228.5 | 1.96× faster |
| integer operator.matmul | 1,024 elements, int64 | 847.3 | 430.8 | 1.97× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,777.0 | 17,152.0 | 1.97× faster |
| add | 3 elements | 256.6 | 130.3 | 1.97× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 1,459.0 | 1.97× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 308.3 | 156.3 | 1.97× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.2 | 154.2 | 1.97× faster |
| normalize | 1,024 elements | 1,465.2 | 742.5 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,291.0 | 1,667.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 1,667.0 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,750.0 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,542.0 | 1,792.0 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,459.0 | 1,750.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.8 | 237.5 | 1.98× faster |
| empty like | 3 elements | 184.2 | 92.9 | 1.98× faster |
| Output reuse: multiply | 512 × 3, float64 | 604.1 | 304.2 | 1.99× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,022.9 | 17,112.5 | 1.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,479.5 | 1,750.0 | 1.99× faster |
| Arguments: take wrap | 8 × 3, float64 | 737.5 | 370.9 | 1.99× faster |
| bincount | 3 elements | 237.9 | 119.6 | 1.99× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,145.5 | 2,083.0 | 1.99× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 472.9 | 237.5 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 209.0 | 2.00× faster |
| squared length | 1,024 elements | 524.6 | 262.9 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 334.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 917.0 | 459.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,917.0 | 1,959.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 458.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 916.0 | 458.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 354.5 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.5 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,041.5 | 2.00× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 475.0 | 237.5 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 2,761.6 | 1,380.6 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 416.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,937.5 | 6,458.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,958.0 | 6,458.0 | 2.01× faster |
| rint | 1,024 elements | 411.5 | 205.0 | 2.01× faster |
| Arguments: bincount weights | 512 elements | 1,639.6 | 816.7 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,854.5 | 1,916.5 | 2.01× faster |
| array split | 3 elements | 3,061.9 | 1,521.5 | 2.01× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,333.5 | 6,625.0 | 2.01× faster |
| integer less | 1,024 elements, int64 | 426.1 | 211.7 | 2.01× faster |
| Output reuse: subtract | 512 × 3, float64 | 604.1 | 300.0 | 2.01× faster |
| integer equal | 1,024 elements, int64 | 426.6 | 211.7 | 2.02× faster |
| integer absolute | 1,024 elements, int64 | 401.3 | 198.9 | 2.02× faster |
| ceil | 1,024 elements | 407.6 | 201.9 | 2.02× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,204.2 | 1,091.7 | 2.02× faster |
| interp.periodic | 1,024 elements | 22,258.8 | 11,013.3 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,541.5 | 1,750.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,750.0 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,542.0 | 1,750.0 | 2.02× faster |
| where(condition): 2d | 512 × 2 | 4,437.5 | 2,191.7 | 2.02× faster |
| integer less equal | 1,024 elements, int64 | 429.1 | 211.9 | 2.03× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,333.0 | 6,583.5 | 2.03× faster |
| rad2deg | 3 elements | 224.9 | 111.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 1,459.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.0 | 1,458.0 | 2.03× faster |
| integer positive | 1,024 elements, int64 | 406.4 | 200.2 | 2.03× faster |
| integer greater equal | 1,024 elements, int64 | 432.4 | 212.0 | 2.04× faster |
| radians | 3 elements | 224.8 | 110.2 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 1,000.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 1,959.0 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.5 | 1,459.0 | 2.04× faster |
| integer greater | 1,024 elements, int64 | 434.0 | 211.9 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.5 | 833.0 | 2.05× faster |
| degrees | 3 elements | 228.0 | 111.1 | 2.05× faster |
| operator.left shift | 1,024 elements | 478.4 | 233.0 | 2.05× faster |
| integer multiply | 1,024 elements, int64 | 723.3 | 352.1 | 2.05× faster |
| fabs | 3 elements | 240.0 | 116.7 | 2.06× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 334.0 | 2.06× faster |
| integer operator.subtract | 1,024 elements, int64 | 458.9 | 222.9 | 2.06× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 583.3 | 283.3 | 2.06× faster |
| Output reuse: left shift | 512 × 3, int64 | 720.8 | 350.0 | 2.06× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 133.4 | 2.06× faster |
| floor | 1,024 elements | 405.3 | 196.4 | 2.06× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 687.5 | 333.0 | 2.06× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 687.5 | 333.0 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 1,875.0 | 2.07× faster |
| arange | 3 elements | 260.0 | 125.8 | 2.07× faster |
| invert | 1,024 elements | 406.7 | 196.5 | 2.07× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 463.3 | 223.8 | 2.07× faster |
| copysign | 3 elements | 264.8 | 127.9 | 2.07× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 463.9 | 223.8 | 2.07× faster |
| integer not equal | 1,024 elements, int64 | 440.0 | 212.1 | 2.07× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 579.2 | 279.2 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,084.0 | 2.08× faster |
| integer operator.add | 1,024 elements, int64 | 462.9 | 223.0 | 2.08× faster |
| deg2rad | 3 elements | 227.5 | 109.5 | 2.08× faster |
| copy | 1,024 elements | 451.2 | 216.9 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 500.0 | 2.08× faster |
| abs | 1,024 elements | 410.6 | 197.2 | 2.08× faster |
| bitwise not | 1,024 elements | 407.1 | 195.5 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| fmin | 3 elements | 273.7 | 131.3 | 2.08× faster |
| bitwise invert | 1,024 elements | 406.7 | 195.1 | 2.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 1,459.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,562.5 | 1,708.5 | 2.09× faster |
| signbit | 1,024 elements | 369.0 | 176.7 | 2.09× faster |
| Output reuse: concatenate | 8 × 3, float64 | 583.4 | 279.2 | 2.09× faster |
| operator.xor | 1,024 elements | 468.1 | 224.0 | 2.09× faster |
| integer abs | 1,024 elements, int64 | 401.5 | 192.0 | 2.09× faster |
| fmax | 3 elements | 273.8 | 130.8 | 2.09× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 833.0 | 2.10× faster |
| matmul | 1,024 elements | 666.0 | 316.9 | 2.10× faster |
| floor divide | 3 elements | 265.2 | 125.9 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| logical xor | 3 elements | 255.5 | 120.8 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 354.0 | 2.12× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 334.0 | 2.12× faster |
| absolute | 1,024 elements | 416.8 | 196.6 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,667.0 | 1,729.5 | 2.12× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.2 | 166.7 | 2.12× faster |
| Arguments: index range | 512 × 3, float64 | 17,175.0 | 8,079.2 | 2.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,437.5 | 1,145.5 | 2.13× faster |
| negative | 1,024 elements | 413.1 | 194.1 | 2.13× faster |
| 3D vector subtraction | pre-existing rows | 268.6 | 126.2 | 2.13× faster |
| integer operator.multiply | 1,024 elements, int64 | 740.5 | 347.8 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| integer operator.equal | 1,024 elements, int64 | 444.6 | 208.7 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 958.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,708.0 | 2,208.0 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,208.4 | 1,970.9 | 2.14× faster |
| integer operator.less | 1,024 elements, int64 | 446.5 | 208.8 | 2.14× faster |
| split | 3 elements | 3,390.8 | 1,585.6 | 2.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 446.7 | 208.8 | 2.14× faster |
| Array method: astype | 3 elements | 211.8 | 99.0 | 2.14× faster |
| logical or | 3 elements | 258.2 | 120.5 | 2.14× faster |
| arcsin | 3 elements | 246.0 | 114.4 | 2.15× faster |
| integer operator.greater equal | 1,024 elements, int64 | 449.2 | 208.7 | 2.15× faster |
| inner | 1,024 elements | 615.8 | 285.6 | 2.16× faster |
| integer negative | 1,024 elements, int64 | 408.0 | 189.1 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,417.0 | 1,583.0 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,042.0 | 2.16× faster |
| integer operator.greater | 1,024 elements, int64 | 451.0 | 208.7 | 2.16× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,791.0 | 1,750.0 | 2.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 812.5 | 375.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| 2D vector subtraction | pre-existing rows | 267.4 | 123.3 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 959.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 958.5 | 2.17× faster |
| Output reuse: right shift | 8 × 3, int64 | 470.8 | 216.6 | 2.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 227.9 | 104.8 | 2.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,812.5 | 833.4 | 2.17× faster |
| 3D vector component-wise multiplication | pre-existing rows | 273.3 | 125.5 | 2.18× faster |
| integer operator.not equal | 1,024 elements, int64 | 455.5 | 209.1 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,437.5 | 5,250.0 | 2.18× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 762.5 | 350.0 | 2.18× faster |
| sign | 1,024 elements | 974.6 | 447.1 | 2.18× faster |
| Output reuse: left shift | 8 × 3, int64 | 472.9 | 216.7 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,584.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 3D vector addition | pre-existing rows | 274.4 | 125.4 | 2.19× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 729.5 | 333.0 | 2.19× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 729.5 | 333.0 | 2.19× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,895.5 | 5,416.5 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,479.0 | 1,583.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,479.5 | 1,583.0 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,541.5 | 5,250.0 | 2.20× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,008.4 | 458.3 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,770.5 | 2,167.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,834.0 | 5,375.0 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| unique | 1,024 elements | 13,610.4 | 6,178.1 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.5 | 208.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,583.0 | 2.21× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 281.5 | 127.3 | 2.21× faster |
| 2D vector component-wise multiplication | pre-existing rows | 271.4 | 122.7 | 2.21× faster |
| integer operator.absolute | 1,024 elements, int64 | 418.1 | 189.0 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 791.0 | 2.21× faster |
| log1p | 3 elements | 246.5 | 111.3 | 2.21× faster |
| 2D vector addition | pre-existing rows | 272.9 | 123.2 | 2.22× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| integer operator.negative | 1,024 elements, int64 | 419.5 | 188.8 | 2.22× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 833.5 | 375.0 | 2.22× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 833.5 | 375.0 | 2.22× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 834.0 | 375.0 | 2.22× faster |
| integer operator.positive | 1,024 elements, int64 | 421.4 | 189.3 | 2.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,479.5 | 1,562.5 | 2.23× faster |
| integer operator.invert | 1,024 elements, int64 | 415.0 | 186.2 | 2.23× faster |
| squeeze | 1 × 16 × 64 | 202.3 | 90.6 | 2.23× faster |
| log | 3 elements | 244.2 | 109.2 | 2.24× faster |
| true divide | 3 elements | 249.0 | 111.3 | 2.24× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,708.0 | 1,208.0 | 2.24× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| arctan | 3 elements | 245.8 | 109.4 | 2.25× faster |
| sinh | 3 elements | 244.6 | 108.8 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.5 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 333.0 | 2.25× faster |
| log2 | 3 elements | 244.0 | 108.3 | 2.25× faster |
| divide | 3 elements | 248.9 | 110.3 | 2.26× faster |
| expm1 | 3 elements | 245.0 | 108.5 | 2.26× faster |
| shape | 1,024 elements | 134.6 | 59.6 | 2.26× faster |
| Array method: all | 1,024 elements | 1,053.8 | 466.6 | 2.26× faster |
| exp | 3 elements | 241.9 | 107.1 | 2.26× faster |
| rint | 3 elements | 238.3 | 105.4 | 2.26× faster |
| log10 | 3 elements | 244.0 | 107.7 | 2.27× faster |
| fmin.different | 3 elements | 250.2 | 110.2 | 2.27× faster |
| shape | 3 elements | 135.4 | 59.6 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,417.0 | 5,020.5 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,042.0 | 458.0 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 750.0 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,875.0 | 5,208.0 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,750.0 | 5,145.5 | 2.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 292.0 | 2.28× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,183.3 | 8,812.5 | 2.29× faster |
| Output reuse: var | 512 × 3, float64 | 13,027.1 | 5,679.1 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 417.0 | 2.30× faster |
| empty like | 1,024 elements | 212.7 | 92.3 | 2.30× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,125.0 | 920.8 | 2.31× faster |
| operator.divmod | 3 elements | 612.9 | 265.0 | 2.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,625.0 | 5,000.0 | 2.33× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 895.5 | 2.33× faster |
| Output reuse: vecdot | 8 × 3, float64 | 591.6 | 254.2 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 125.0 | 2.33× faster |
| operator.matmul | 1,024 elements | 681.9 | 292.7 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,000.0 | 2.33× faster |
| integer divmod | 3 elements, int64 | 600.6 | 257.2 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,437.5 | 1,042.0 | 2.34× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,292.0 | 1,833.5 | 2.34× faster |
| integer true divide | 1,024 elements, int64 | 1,590.0 | 679.1 | 2.34× faster |
| integer divide | 1,024 elements, int64 | 1,591.0 | 679.1 | 2.34× faster |
| distance | 1,024 elements | 1,299.6 | 554.2 | 2.35× faster |
| vstack | 1,024 elements | 1,485.8 | 633.5 | 2.35× faster |
| arctan2 | 3 elements | 264.1 | 112.5 | 2.35× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,916.5 | 2.35× faster |
| Output reuse: divide | 8 × 3, float64 | 391.7 | 166.7 | 2.35× faster |
| Arguments: var correction | 512 × 3, float64 | 13,081.3 | 5,533.4 | 2.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,091.6 | 5,533.4 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 791.0 | 334.0 | 2.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 334.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.5 | 2.37× faster |
| Output reuse: add | 8 × 3, float64 | 395.9 | 166.7 | 2.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 333.0 | 2.38× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,197.9 | 5,554.1 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 791.5 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 333.0 | 2.38× faster |
| copy | 3 elements | 280.4 | 117.9 | 2.38× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 333.0 | 2.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 333.0 | 2.38× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 333.0 | 2.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 333.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| Output reuse: std | 512 × 3, float64 | 13,497.9 | 5,672.9 | 2.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 1,750.0 | 2.38× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,595.1 | 669.6 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 2,270.5 | 2.39× faster |
| signbit | 3 elements | 238.1 | 99.4 | 2.40× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,262.5 | 527.0 | 2.40× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,029.2 | 429.2 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 166.6 | 2.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,209.0 | 2,583.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 1,750.0 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 1,125.0 | 2.41× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.8 | 112.5 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,709.0 | 1,125.0 | 2.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 1,729.5 | 2.41× faster |
| integer pow | 3 elements, int64 | 251.2 | 104.2 | 2.41× faster |
| integer power | 3 elements, int64 | 251.8 | 104.4 | 2.41× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,037.5 | 429.1 | 2.42× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 292.0 | 2.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 1,750.0 | 2.43× faster |
| minimum | 3 elements | 258.0 | 106.2 | 2.43× faster |
| maximum | 3 elements | 258.3 | 106.0 | 2.44× faster |
| Output reuse: hypot | 8 × 3, float64 | 448.0 | 183.4 | 2.44× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,645.5 | 1,083.0 | 2.44× faster |
| isinf | 3 elements | 243.8 | 99.8 | 2.44× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,525.0 | 5,535.4 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 562.5 | 229.5 | 2.45× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,379.2 | 562.5 | 2.45× faster |
| Arguments: std correction | 512 × 3, float64 | 13,575.0 | 5,525.0 | 2.46× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.2 | 164.5 | 2.46× faster |
| in-place power | 1,024 elements | 666.0 | 270.5 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,042.0 | 3,667.0 | 2.47× faster |
| transpose | 16 × 64 | 238.5 | 96.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,416.0 | 2.47× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,375.0 | 959.0 | 2.48× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,702.0 | 5,529.2 | 2.48× faster |
| isfinite | 3 elements | 244.4 | 98.5 | 2.48× faster |
| unravel index | 3 elements | 467.3 | 188.3 | 2.48× faster |
| transpose | 1 × 3 | 239.6 | 96.5 | 2.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,208.0 | 2.48× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 600.0 | 241.6 | 2.48× faster |
| isnan | 3 elements | 243.3 | 97.9 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,520.5 | 1,416.0 | 2.49× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.2 | 162.5 | 2.49× faster |
| Output reuse: minimum | 8 × 3, float64 | 404.2 | 162.5 | 2.49× faster |
| logical and | 3 elements | 257.7 | 103.4 | 2.49× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 334.0 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 167.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 167.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 833.0 | 2.50× faster |
| integer remainder | 3 elements, int64 | 251.8 | 100.6 | 2.50× faster |
| integer mod | 3 elements, int64 | 251.9 | 100.6 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,083.0 | 3,625.0 | 2.51× faster |
| hypot | 3 elements | 254.7 | 101.6 | 2.51× faster |
| arccos | 3 elements | 233.7 | 93.2 | 2.51× faster |
| tan | 3 elements | 231.8 | 92.4 | 2.51× faster |
| unique: return counts | 512 elements | 7,493.7 | 2,983.4 | 2.51× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.3 | 162.5 | 2.51× faster |
| Arguments: interp period | 512 elements | 9,481.3 | 3,770.8 | 2.51× faster |
| sign | 3 elements | 232.2 | 92.3 | 2.52× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,625.0 | 1,042.0 | 2.52× faster |
| column stack | 1,024 elements | 1,883.1 | 747.5 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,666.0 | 3,437.5 | 2.52× faster |
| integer floor divide | 3 elements, int64 | 251.7 | 99.8 | 2.52× faster |
| sin | 3 elements | 235.0 | 93.1 | 2.52× faster |
| count nonzero | 3 elements | 166.7 | 65.8 | 2.53× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 429.1 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 312.5 | 2.53× faster |
| cos | 3 elements | 234.3 | 92.3 | 2.54× faster |
| Output reuse: fmax | 8 × 3, float64 | 412.5 | 162.5 | 2.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,541.5 | 1,000.0 | 2.54× faster |
| integer not equal | 3 elements, int64 | 252.8 | 99.4 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,708.0 | 3,417.0 | 2.55× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,979.5 | 1,167.0 | 2.55× faster |
| Output reuse: round | 8 × 3, float64 | 629.2 | 245.9 | 2.56× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 95.8 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| ceil | 3 elements | 231.5 | 90.1 | 2.57× faster |
| integer equal | 3 elements, int64 | 255.0 | 99.2 | 2.57× faster |
| integer less | 3 elements, int64 | 255.3 | 99.3 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| integer greater | 3 elements, int64 | 253.8 | 98.6 | 2.57× faster |
| integer greater equal | 3 elements, int64 | 256.0 | 99.4 | 2.58× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,887.5 | 2,672.9 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.0 | 2.58× faster |
| positive | 3 elements | 229.2 | 88.9 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 792.0 | 2.58× faster |
| Arguments: reshape copy | 512 × 3, float64 | 935.5 | 362.5 | 2.58× faster |
| floor | 3 elements | 232.7 | 90.1 | 2.58× faster |
| integer positive | 3 elements, int64 | 230.4 | 89.1 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 541.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 541.0 | 209.0 | 2.59× faster |
| bitwise or | 3 elements | 253.1 | 97.7 | 2.59× faster |
| integer less equal | 3 elements, int64 | 256.0 | 98.8 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| integer negative | 3 elements, int64 | 229.7 | 88.5 | 2.60× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,708.0 | 1,042.0 | 2.60× faster |
| integer add | 3 elements, int64 | 252.9 | 97.3 | 2.60× faster |
| logical not | 3 elements | 229.5 | 88.1 | 2.60× faster |
| integer multiply | 3 elements, int64 | 254.0 | 97.5 | 2.61× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,487.5 | 570.9 | 2.61× faster |
| nonzero | 3 elements | 339.8 | 130.4 | 2.61× faster |
| 3D vector component-wise division | pre-existing rows | 264.3 | 101.4 | 2.61× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 959.0 | 2.61× faster |
| Output reuse: fmin | 8 × 3, float64 | 402.0 | 154.2 | 2.61× faster |
| integer absolute | 3 elements, int64 | 228.7 | 87.6 | 2.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,937.5 | 1,125.0 | 2.61× faster |
| right shift | 3 elements | 253.8 | 97.1 | 2.61× faster |
| bitwise and | 3 elements | 251.5 | 96.2 | 2.61× faster |
| integer maximum | 3 elements, int64 | 254.0 | 97.1 | 2.62× faster |
| less | 3 elements | 259.6 | 99.2 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,583.0 | 1,750.0 | 2.62× faster |
| bitwise not | 3 elements | 231.0 | 88.2 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.0 | 1,209.0 | 2.62× faster |
| greater equal | 3 elements | 260.7 | 99.5 | 2.62× faster |
| result type | 3 elements | 134.2 | 51.2 | 2.62× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.2 | 154.2 | 2.62× faster |
| integer subtract | 3 elements, int64 | 253.0 | 96.5 | 2.62× faster |
| integer minimum | 3 elements, int64 | 252.3 | 96.2 | 2.62× faster |
| result type | 1,024 elements | 134.5 | 51.2 | 2.63× faster |
| invert | 3 elements | 230.5 | 87.6 | 2.63× faster |
| integer abs | 3 elements, int64 | 230.5 | 87.6 | 2.63× faster |
| less equal | 3 elements | 261.1 | 99.2 | 2.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 292.0 | 2.64× faster |
| left shift | 3 elements | 254.4 | 96.4 | 2.64× faster |
| not equal | 3 elements | 261.2 | 98.9 | 2.64× faster |
| bitwise invert | 3 elements | 230.9 | 87.4 | 2.64× faster |
| bitwise xor | 3 elements | 255.0 | 96.4 | 2.65× faster |
| Output reuse: mean | 512 × 3, float64 | 5,227.1 | 1,975.0 | 2.65× faster |
| greater | 3 elements | 260.4 | 98.3 | 2.65× faster |
| equal | 3 elements | 260.6 | 98.3 | 2.65× faster |
| isscalar | 1,024 elements | 469.0 | 176.9 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.5 | 2,291.0 | 2.66× faster |
| unravel index | 1,024 elements | 1,876.7 | 705.8 | 2.66× faster |
| in-place right shift | 1,024 elements | 666.0 | 250.0 | 2.66× faster |
| 2D vector component-wise division | pre-existing rows | 262.8 | 98.6 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,667.0 | 1,750.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 250.0 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 667.0 | 250.0 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,125.0 | 2,291.0 | 2.67× faster |
| isscalar | 3 elements | 470.0 | 175.4 | 2.68× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,116.7 | 416.7 | 2.68× faster |
| searchsorted | 1,024 elements | 8,129.2 | 3,032.7 | 2.68× faster |
| count nonzero | 1,024 elements | 514.6 | 191.9 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,125.0 | 792.0 | 2.68× faster |
| reshape | 1,024 elements | 406.9 | 151.2 | 2.69× faster |
| diag | 32 elements | 891.0 | 331.0 | 2.69× faster |
| sqrt | 3 elements | 222.4 | 82.6 | 2.69× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.9 | 137.5 | 2.70× faster |
| integer operator.power | 3 elements, int64 | 265.4 | 98.2 | 2.70× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 1,042.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,695.8 | 623.0 | 2.72× faster |
| Array method: sum | 1,024 elements | 571.2 | 208.9 | 2.73× faster |
| copysign | 1,024 elements | 711.0 | 260.0 | 2.73× faster |
| column stack | 3 elements | 1,088.5 | 397.5 | 2.74× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,691.6 | 616.7 | 2.74× faster |
| negative | 3 elements | 230.7 | 84.1 | 2.74× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 916.0 | 333.5 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 833.5 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 333.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 917.0 | 333.0 | 2.75× faster |
| where | 1,024 elements | 1,049.7 | 380.9 | 2.76× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,839.5 | 666.6 | 2.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 708.0 | 2.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 708.0 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,083.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,167.0 | 4,750.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,313.0 | 834.0 | 2.77× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 960.5 | 345.8 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,562.5 | 4,875.0 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 292.0 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 292.0 | 2.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,208.0 | 2,229.5 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,583.5 | 4,875.0 | 2.79× faster |
| absolute | 3 elements | 233.0 | 83.6 | 2.79× faster |
| integer operator.equal | 3 elements, int64 | 269.2 | 96.2 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,917.0 | 1,042.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,917.0 | 1,042.0 | 2.80× faster |
| integer operator.not equal | 3 elements, int64 | 272.0 | 97.1 | 2.80× faster |
| abs | 3 elements | 234.6 | 83.7 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| integer operator.less | 3 elements, int64 | 271.1 | 96.6 | 2.81× faster |
| 3D vector absolute value | pre-existing rows | 233.4 | 83.1 | 2.81× faster |
| Output reuse: positive | 512 × 3, float64 | 795.9 | 283.3 | 2.81× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 667.0 | 2.81× faster |
| integer operator.remainder | 3 elements, int64 | 264.0 | 93.9 | 2.81× faster |
| operator.floordiv | 3 elements | 270.9 | 96.3 | 2.81× faster |
| integer operator.greater equal | 3 elements, int64 | 272.4 | 96.6 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 233.9 | 82.9 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,292.0 | 4,708.0 | 2.82× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 1,104.5 | 2.83× faster |
| integer operator.less equal | 3 elements, int64 | 272.2 | 96.2 | 2.83× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 792.0 | 2.84× faster |
| broadcast arrays | 1,024 elements | 739.8 | 260.4 | 2.84× faster |
| integer operator.power | 1,024 elements, int64 | 1,828.1 | 643.0 | 2.84× faster |
| integer pow | 1,024 elements, int64 | 1,814.2 | 638.0 | 2.84× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 995.9 | 350.0 | 2.85× faster |
| integer operator.greater | 3 elements, int64 | 273.3 | 95.9 | 2.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 979.5 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| integer power | 1,024 elements, int64 | 1,818.1 | 636.0 | 2.86× faster |
| vstack | 3 elements | 1,170.4 | 409.2 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.0 | 2.86× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 393.7 | 137.5 | 2.86× faster |
| bool | scalar 3 | 163.5 | 57.1 | 2.86× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 834.0 | 291.0 | 2.87× faster |
| broadcast arrays | 3 elements | 743.5 | 259.4 | 2.87× faster |
| Array method: astype | 1,024 elements | 651.2 | 226.4 | 2.88× faster |
| diff | 1,024 elements | 1,342.5 | 466.7 | 2.88× faster |
| Output reuse: equal | 8 × 3, float64 | 408.4 | 141.6 | 2.88× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,237.5 | 775.0 | 2.89× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,277.1 | 441.7 | 2.89× faster |
| operator.right shift | 3 elements | 269.1 | 93.0 | 2.89× faster |
| bool | scalar 1,024 | 164.2 | 56.7 | 2.90× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,412.5 | 487.5 | 2.90× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 238.7 | 82.3 | 2.90× faster |
| Arguments: tobytes order | 512 × 3, float64 | 895.8 | 308.3 | 2.91× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 959.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 959.0 | 2.91× faster |
| integer operator.positive | 3 elements, int64 | 244.0 | 83.8 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.0 | 2.91× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,635.0 | 6,736.4 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,000.0 | 2.92× faster |
| stack | 1,024 elements | 1,581.5 | 541.1 | 2.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,812.5 | 958.5 | 2.93× faster |
| 2D vector unary plus | pre-existing rows | 242.8 | 82.7 | 2.94× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 854.5 | 291.0 | 2.94× faster |
| 3D vector unary plus | pre-existing rows | 243.8 | 83.0 | 2.94× faster |
| operator.left shift | 3 elements | 272.4 | 92.7 | 2.94× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 354.5 | 2.94× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.6 | 92.4 | 2.94× faster |
| operator.xor | 3 elements | 274.0 | 93.0 | 2.95× faster |
| integer operator.subtract | 3 elements, int64 | 266.7 | 90.3 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 959.0 | 2.95× faster |
| integer operator.bitwise or | 3 elements, int64 | 271.6 | 91.9 | 2.96× faster |
| fliplr | 3 elements | 228.5 | 77.3 | 2.96× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 958.0 | 2.96× faster |
| Arguments: searchsorted right | 512 elements | 666.7 | 225.0 | 2.96× faster |
| integer operator.multiply | 3 elements, int64 | 271.2 | 91.5 | 2.96× faster |
| fliplr | 1,024 elements | 229.4 | 77.3 | 2.97× faster |
| integer operator.negative | 3 elements, int64 | 241.9 | 81.5 | 2.97× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.3 | 137.5 | 2.97× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,472.9 | 495.9 | 2.97× faster |
| Output reuse: less | 8 × 3, float64 | 408.4 | 137.5 | 2.97× faster |
| Output reuse: greater | 8 × 3, float64 | 408.4 | 137.5 | 2.97× faster |
| in-place power | 3 elements | 250.0 | 84.0 | 2.98× faster |
| Output reuse: stack | 8 × 3, float64 | 1,539.6 | 516.7 | 2.98× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.4 | 137.5 | 2.98× faster |
| integer operator.add | 3 elements, int64 | 270.1 | 90.4 | 2.99× faster |
| take | 1,024 elements | 2,899.0 | 968.5 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,167.0 | 3.00× faster |
| integer operator.invert | 3 elements, int64 | 243.9 | 81.3 | 3.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 791.5 | 3.00× faster |
| diag | 3 elements | 644.0 | 214.6 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,270.5 | 4,417.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,333.0 | 4,437.5 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| round.decimals | 3 elements | 1,473.7 | 490.0 | 3.01× faster |
| Arguments: index range | 8 × 3, float64 | 1,279.2 | 425.0 | 3.01× faster |
| random.rand | 3 elements | 348.1 | 115.6 | 3.01× faster |
| array | 1,024 elements | 20,051.3 | 6,658.4 | 3.01× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,917.0 | 3,291.5 | 3.01× faster |
| integer operator.absolute | 3 elements, int64 | 243.1 | 80.6 | 3.02× faster |
| Array protocol: iter | 1,024 int64 elements | 19,879.6 | 6,586.3 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,958.0 | 4,291.0 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,979.5 | 4,292.0 | 3.02× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.0 | 3,292.0 | 3.02× faster |
| reshape | 3 elements | 419.2 | 138.3 | 3.03× faster |
| around.decimals | 3 elements | 1,477.9 | 487.5 | 3.03× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,167.0 | 3.04× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,166.0 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,727.1 | 1,554.2 | 3.04× faster |
| determinant | 32 × 32 | 4,856.9 | 1,593.5 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,033.4 | 3,945.8 | 3.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,416.0 | 792.0 | 3.05× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,587.5 | 848.0 | 3.05× faster |
| linalg.det | 32 × 32 | 4,862.8 | 1,593.6 | 3.05× faster |
| Array method: max | 3 elements | 373.8 | 122.3 | 3.06× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,209.0 | 1,042.0 | 3.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,084.0 | 1,000.0 | 3.08× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,662.5 | 537.5 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,820.9 | 587.5 | 3.10× faster |
| Arguments: unique equal nan | 512 elements | 7,425.0 | 2,391.7 | 3.10× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,825.0 | 587.5 | 3.11× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,662.5 | 533.4 | 3.12× faster |
| Array method: min | 3 elements | 374.7 | 120.1 | 3.12× faster |
| array equiv | 3 elements | 936.7 | 300.2 | 3.12× faster |
| sort | 3 elements, non-monotonic | 518.1 | 165.8 | 3.12× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 768.7 | 245.8 | 3.13× faster |
| Array method: prod | 3 elements | 440.4 | 140.6 | 3.13× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 916.0 | 292.0 | 3.14× faster |
| not equal | 1,024 elements | 665.4 | 212.0 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 916.5 | 292.0 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.0 | 1,167.0 | 3.14× faster |
| less equal | 1,024 elements | 665.9 | 211.5 | 3.15× faster |
| less | 1,024 elements | 665.9 | 211.3 | 3.15× faster |
| greater equal | 1,024 elements | 668.3 | 211.7 | 3.16× faster |
| greater | 1,024 elements | 668.1 | 211.4 | 3.16× faster |
| equal | 1,024 elements | 667.7 | 211.2 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,979.5 | 625.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.5 | 958.0 | 3.17× faster |
| positive | 1,024 elements | 628.5 | 197.9 | 3.18× faster |
| eye | 32 × 32 | 978.5 | 307.5 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.0 | 458.0 | 3.18× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 968.7 | 304.2 | 3.18× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,229.2 | 700.0 | 3.18× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 209.0 | 3.19× faster |
| frombuffer.offset | 3 elements | 317.7 | 99.6 | 3.19× faster |
| Arguments: ones like shape | 512 × 3, float64 | 970.8 | 304.2 | 3.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 959.0 | 3.19× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,729.0 | 541.0 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,333.0 | 1,042.0 | 3.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,333.0 | 1,042.0 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 833.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 584.0 | 3.21× faster |
| flatnonzero | 3 elements | 586.0 | 182.3 | 3.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 959.0 | 3.21× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 479.5 | 3.22× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,185.5 | 679.2 | 3.22× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 958.0 | 3.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 979.2 | 304.2 | 3.22× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,084.0 | 958.0 | 3.22× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,084.0 | 958.0 | 3.22× faster |
| 3D vector negation | pre-existing rows | 245.2 | 75.9 | 3.23× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,008.3 | 310.5 | 3.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,791.0 | 1,167.0 | 3.25× faster |
| 2D vector negation | pre-existing rows | 245.1 | 75.4 | 3.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 833.0 | 3.25× faster |
| frombuffer.offset | 1,024 elements | 323.3 | 99.4 | 3.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 792.0 | 3.26× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 792.0 | 3.26× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 958.0 | 3.26× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 792.0 | 3.26× faster |
| Arguments: reshape copy | 8 × 3, float64 | 720.8 | 220.9 | 3.26× faster |
| Output reuse: clip | 8 × 3, float64 | 1,210.4 | 370.9 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 454.2 | 138.9 | 3.27× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 292.0 | 3.28× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,675.0 | 814.6 | 3.28× faster |
| moveaxis | 16 × 64 | 1,562.1 | 475.2 | 3.29× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,198.0 | 666.7 | 3.30× faster |
| hstack | 1,024 elements | 1,145.3 | 346.3 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 14,117.5 | 4,266.1 | 3.31× faster |
| Output reuse: argmin | 8 × 3, float64 | 620.9 | 187.5 | 3.31× faster |
| cumprod | 1,024 elements | 4,524.5 | 1,365.9 | 3.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 459.0 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,625.0 | 792.0 | 3.31× faster |
| moveaxis | 1 × 3 | 1,573.5 | 474.4 | 3.32× faster |
| Output reuse: argmax | 8 × 3, float64 | 625.0 | 187.5 | 3.33× faster |
| ix  | 1,024 elements | 1,306.8 | 390.6 | 3.35× faster |
| nonzero | 1,024 elements | 2,395.6 | 714.8 | 3.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 833.0 | 3.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,541.0 | 459.0 | 3.36× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,179.2 | 2,137.5 | 3.36× faster |
| all | 1,024 elements | 1,458.1 | 434.1 | 3.36× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,189.6 | 2,135.4 | 3.37× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,277.1 | 1,566.7 | 3.37× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,652.1 | 7,612.5 | 3.37× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,687.5 | 500.0 | 3.38× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,722.9 | 1,395.8 | 3.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,834.0 | 542.0 | 3.38× faster |
| rollaxis | 1 × 3 | 388.8 | 114.8 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 959.0 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.5 | 541.0 | 3.39× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 792.0 | 3.39× faster |
| eye | 2 × 2 | 669.8 | 197.3 | 3.39× faster |
| Array protocol: iter | 3 int64 elements | 424.8 | 125.1 | 3.40× faster |
| int64 | scalar 3 | 188.8 | 55.6 | 3.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,542.0 | 1,042.0 | 3.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 1,535.4 | 3.40× faster |
| rollaxis | 16 × 64 | 390.4 | 114.6 | 3.41× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 709.0 | 208.0 | 3.41× faster |
| intp | scalar 3 | 189.0 | 55.4 | 3.41× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,625.0 | 1,062.5 | 3.41× faster |
| array equiv | 1,024 elements | 1,409.0 | 412.3 | 3.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 792.0 | 3.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 792.0 | 3.42× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 792.0 | 3.42× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 792.0 | 3.42× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 792.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,770.5 | 1,687.5 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,854.0 | 541.0 | 3.43× faster |
| clip | 1,024 elements | 1,877.8 | 547.7 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,145.5 | 1,792.0 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,875.0 | 1,708.0 | 3.44× faster |
| flatnonzero | 1,024 elements | 2,640.4 | 767.5 | 3.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 459.0 | 3.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,312.5 | 958.0 | 3.46× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,210.4 | 350.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| full | 1,024 elements | 645.4 | 186.5 | 3.46× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,366.7 | 7,612.5 | 3.46× faster |
| logical or | 1,024 elements | 1,054.0 | 304.2 | 3.46× faster |
| intp | scalar 1,024 | 191.5 | 55.2 | 3.47× faster |
| array equal | 3 elements | 802.3 | 231.2 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,229.5 | 1,792.0 | 3.48× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,435.4 | 7,887.5 | 3.48× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,414.6 | 7,856.3 | 3.49× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,241.7 | 641.7 | 3.49× faster |
| meshgrid | two 32-element vectors | 6,381.0 | 1,825.8 | 3.49× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,577.1 | 7,887.5 | 3.50× faster |
| trace | 32 × 32 | 694.2 | 198.5 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,042.0 | 583.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,895.5 | 541.0 | 3.50× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,537.5 | 7,858.3 | 3.50× faster |
| int64 | scalar 1,024 | 191.5 | 54.6 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,145.5 | 1,750.0 | 3.51× faster |
| Output reuse: not equal | 512 × 3, float64 | 966.6 | 275.0 | 3.51× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,741.6 | 7,587.5 | 3.52× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,917.0 | 541.0 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,208.0 | 1,750.0 | 3.55× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,958.3 | 7,583.3 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,792.0 | 1,625.0 | 3.56× faster |
| diff | 3 elements | 1,131.9 | 317.1 | 3.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,083.0 | 583.0 | 3.57× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,162.5 | 325.0 | 3.58× faster |
| ix  | 3 elements | 1,310.6 | 365.9 | 3.58× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,597.9 | 445.8 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,084.0 | 1,417.0 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 209.0 | 3.59× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,704.1 | 1,308.3 | 3.60× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 625.0 | 3.60× faster |
| divmod | 3 elements | 608.4 | 168.7 | 3.61× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,104.5 | 583.5 | 3.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,875.0 | 1,625.0 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,875.0 | 1,625.0 | 3.62× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.8 | 275.0 | 3.62× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,570.8 | 433.3 | 3.63× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,270.5 | 625.0 | 3.63× faster |
| Arguments: index tuple | 8 × 3, float64 | 954.1 | 262.5 | 3.63× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,458.5 | 1,500.0 | 3.64× faster |
| Arguments: index tuple | 512 × 3, float64 | 956.3 | 262.5 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,395.5 | 1,479.5 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,791.5 | 1,583.5 | 3.66× faster |
| full like | 1,024 elements | 750.0 | 205.0 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,479.5 | 1,770.5 | 3.66× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.5 | 625.0 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 500.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,834.0 | 500.0 | 3.67× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,841.7 | 500.0 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,833.0 | 1,583.5 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,662.5 | 1,808.3 | 3.68× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,458.0 | 1,750.0 | 3.69× faster |
| Array method: any | 3 elements | 756.5 | 204.8 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 417.0 | 3.70× faster |
| Arguments: astype dtype | 512 × 3, float64 | 885.4 | 239.5 | 3.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,083.5 | 1,375.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 417.0 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,854.5 | 1,583.0 | 3.70× faster |
| Output reuse: less | 512 × 3, float64 | 966.7 | 260.4 | 3.71× faster |
| identity | 32 × 32 | 1,218.5 | 328.1 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,750.0 | 3.71× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 145.5 | 3.73× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 145.5 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,520.5 | 1,750.0 | 3.73× faster |
| array equal | 1,024 elements | 1,276.9 | 342.1 | 3.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,683.3 | 450.0 | 3.74× faster |
| Output reuse: equal | 512 × 3, float64 | 966.6 | 258.4 | 3.74× faster |
| Output reuse: less equal | 512 × 3, float64 | 966.7 | 258.4 | 3.74× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.7 | 258.3 | 3.74× faster |
| Output reuse: greater | 512 × 3, float64 | 968.8 | 258.4 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,459.0 | 3.77× faster |
| take | 3 elements | 589.4 | 156.0 | 3.78× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,072.9 | 1,870.8 | 3.78× faster |
| trace | 1 × 3 | 701.7 | 185.6 | 3.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,167.0 | 3.78× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,584.0 | 417.0 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 458.0 | 3.82× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 514.2 | 134.3 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.5 | 500.0 | 3.83× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,541.7 | 400.0 | 3.85× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,825.0 | 3,322.9 | 3.86× faster |
| Output reuse: prod | 512 × 3, float64 | 3,829.2 | 991.7 | 3.86× faster |
| ones | 1,024 elements | 699.8 | 181.1 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,208.5 | 1,604.5 | 3.87× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,479.2 | 1,412.5 | 3.88× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 520.3 | 134.1 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,229.0 | 1,604.5 | 3.88× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,479.2 | 1,410.5 | 3.88× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,575.0 | 404.2 | 3.90× faster |
| 2D vector addition | indexed row, tuple as left operand | 522.4 | 134.0 | 3.90× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 812.5 | 208.0 | 3.91× faster |
| isneginf | 1,024 elements | 1,194.8 | 305.4 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 500.0 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,208.0 | 1,583.0 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,208.5 | 1,583.0 | 3.92× faster |
| stack | 3 elements | 1,252.3 | 319.1 | 3.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 667.0 | 3.94× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,250.0 | 820.8 | 3.96× faster |
| expand dims | 3 elements | 921.3 | 231.7 | 3.98× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,110.5 | 279.2 | 3.98× faster |
| ravel multi index | 3 elements | 602.5 | 151.3 | 3.98× faster |
| expand dims | 1,024 elements | 925.4 | 232.1 | 3.99× faster |
| broadcast shapes | 3 elements | 749.2 | 187.9 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 666.5 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,641.7 | 410.5 | 4.00× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.0 | 126.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 625.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 187.5 | 4.00× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,285.5 | 820.8 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 333.0 | 4.00× faster |
| broadcast shapes | 1,024 elements | 752.3 | 187.9 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.5 | 4.01× faster |
| round | 1,024 elements | 767.3 | 191.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 667.0 | 4.03× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 667.0 | 4.03× faster |
| around | 1,024 elements | 804.2 | 199.4 | 4.03× faster |
| cross | 1,024 × 3 | 14,940.8 | 3,689.8 | 4.05× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,639.6 | 404.2 | 4.06× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 667.0 | 4.06× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 515.8 | 126.5 | 4.08× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,792.0 | 1,416.5 | 4.09× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,264.6 | 42,114.5 | 4.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,792.0 | 1,416.0 | 4.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,562.5 | 625.0 | 4.10× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,875.0 | 700.0 | 4.11× faster |
| 2D vector addition | indexed row, tuple as right operand | 521.9 | 126.6 | 4.12× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 521.3 | 126.4 | 4.12× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,583.0 | 625.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.0 | 625.0 | 4.13× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 538.1 | 129.9 | 4.14× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 795.8 | 191.7 | 4.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 834.0 | 4.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 833.0 | 4.18× faster |
| integer true divide | 3 elements, int64 | 529.6 | 126.4 | 4.19× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 543.3 | 129.6 | 4.19× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,135.4 | 270.8 | 4.19× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 526.3 | 125.5 | 4.19× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,643.7 | 391.6 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 833.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,483.3 | 1,066.0 | 4.21× faster |
| 3D vector addition | indexed row, tuple as left operand | 545.1 | 129.5 | 4.21× faster |
| Arguments: take clip | 512 × 3, float64 | 4,462.5 | 1,058.3 | 4.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,041.5 | 958.0 | 4.22× faster |
| integer divide | 3 elements, int64 | 533.6 | 126.3 | 4.22× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,277.1 | 1,483.3 | 4.23× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.5 | 167.0 | 4.24× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 539.4 | 126.8 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,114.6 | 495.9 | 4.26× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 312.5 | 4.27× faster |
| identity | 2 × 2 | 901.2 | 211.0 | 4.27× faster |
| Arguments: ones like shape | 8 × 3, float64 | 810.4 | 189.5 | 4.28× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| 3D vector addition | indexed row, tuple as right operand | 544.5 | 126.9 | 4.29× faster |
| Array method: sum | 3 elements | 378.9 | 88.3 | 4.29× faster |
| Arguments: searchsorted right | 8 elements | 643.7 | 150.0 | 4.29× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,162.5 | 270.8 | 4.29× faster |
| in-place floor divide | 1,024 elements | 1,791.0 | 417.0 | 4.29× faster |
| broadcast to | 1,024 elements | 1,392.3 | 323.8 | 4.30× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 517.7 | 120.2 | 4.31× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 544.9 | 126.3 | 4.31× faster |
| Output reuse: take | 512 × 3, float64 | 3,972.9 | 920.8 | 4.31× faster |
| interp.unordered | 3 elements | 510.4 | 118.1 | 4.32× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 541.0 | 125.0 | 4.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,500.0 | 1,270.5 | 4.33× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,075.0 | 479.2 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 125.0 | 4.34× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,541.5 | 584.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,542.0 | 584.0 | 4.35× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 797.9 | 183.3 | 4.35× faster |
| broadcast to | 3 elements | 1,407.7 | 322.7 | 4.36× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,270.5 | 291.0 | 4.37× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,458.5 | 1,250.0 | 4.37× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 534.0 | 122.2 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.5 | 4.37× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,043.7 | 466.6 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,150.0 | 945.8 | 4.39× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 604.2 | 137.5 | 4.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,834.0 | 417.0 | 4.40× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 792.0 | 4.42× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 792.0 | 4.42× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 792.0 | 4.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 792.0 | 4.42× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 792.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,291.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,291.0 | 291.0 | 4.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| interp | 3 elements | 508.3 | 114.4 | 4.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,667.0 | 375.0 | 4.45× faster |
| Arguments: full like shape | 8 × 3, float64 | 816.7 | 183.3 | 4.46× faster |
| Array method: mean | 1,024 elements | 1,396.2 | 312.5 | 4.47× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,416.7 | 316.7 | 4.47× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,920.9 | 1,095.8 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,312.5 | 292.0 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,312.5 | 292.0 | 4.49× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.0 | 833.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D vector subtraction | existing row, tuple as left operand | 448.0 | 99.2 | 4.52× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 166.0 | 4.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,770.5 | 834.0 | 4.52× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.0 | 312.5 | 4.53× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 312.5 | 4.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,291.5 | 1,167.0 | 4.53× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 312.5 | 4.53× faster |
| meshgrid | two 3-element vectors | 5,876.7 | 1,295.4 | 4.54× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,125.0 | 466.7 | 4.55× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 451.3 | 98.9 | 4.56× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 292.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| indices | 32 × 32 | 2,024.2 | 443.1 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,334.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| where | 3 elements | 519.5 | 113.7 | 4.57× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,352.1 | 295.9 | 4.57× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 666.0 | 145.5 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 145.5 | 4.58× faster |
| 2D vector addition | existing row, tuple as left operand | 452.7 | 98.5 | 4.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 625.0 | 4.60× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,354.5 | 292.0 | 4.64× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,354.5 | 292.0 | 4.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 750.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,520.5 | 541.0 | 4.66× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 750.0 | 4.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 750.0 | 4.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 375.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,459.0 | 312.5 | 4.67× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,129.2 | 668.8 | 4.68× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,808.3 | 1,452.1 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,542.0 | 541.5 | 4.69× faster |
| integer operator.true divide | 3 elements, int64 | 557.9 | 118.7 | 4.70× faster |
| ones like | 1,024 elements | 877.9 | 186.7 | 4.70× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,375.0 | 292.0 | 4.71× faster |
| full | 3 elements | 481.3 | 102.1 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.5 | 4.72× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 291.5 | 4.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,334.0 | 917.0 | 4.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 447.2 | 94.6 | 4.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,334.0 | 916.0 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.0 | 167.0 | 4.74× faster |
| zeros like | 1,024 elements | 796.8 | 168.2 | 4.74× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 434.9 | 91.8 | 4.74× faster |
| 2D vector subtraction | existing row, tuple as right operand | 444.4 | 93.8 | 4.74× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,583.0 | 333.5 | 4.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 500.0 | 4.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,979.0 | 625.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,584.0 | 542.0 | 4.77× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 270.5 | 4.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,187.5 | 458.0 | 4.78× faster |
| in-place bitwise and | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,791.5 | 583.0 | 4.79× faster |
| matmul | 3 elements | 516.1 | 107.7 | 4.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,118.8 | 441.6 | 4.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D vector addition | existing row, tuple as right operand | 456.7 | 94.7 | 4.82× faster |
| full like | 3 elements | 588.5 | 121.7 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 541.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,789.6 | 6,750.0 | 4.86× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,506.2 | 1,133.4 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,520.5 | 312.5 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| zeros like: dtype=int | 512 elements | 837.5 | 170.9 | 4.90× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,210.5 | 450.0 | 4.91× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 437.8 | 89.1 | 4.91× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,458.0 | 500.0 | 4.92× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,058.4 | 6,704.2 | 4.93× faster |
| std | 1,024 elements | 5,544.8 | 1,123.5 | 4.94× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,709.0 | 750.0 | 4.95× faster |
| zeros like: dtype=float | 512 elements | 825.0 | 166.6 | 4.95× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 459.9 | 92.8 | 4.96× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,583.0 | 520.5 | 4.96× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,862.5 | 979.2 | 4.97× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,104.5 | 625.0 | 4.97× faster |
| 3D vector subtraction | existing row, tuple as left operand | 472.9 | 95.1 | 4.97× faster |
| isposinf | 1,024 elements | 1,524.8 | 306.2 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 479.0 | 95.9 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.0 | 750.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 291.5 | 5.00× faster |
| 3D vector addition | existing row, tuple as left operand | 476.5 | 95.1 | 5.01× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 3D vector subtraction | existing row, tuple as right operand | 469.9 | 93.7 | 5.01× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,239.6 | 445.8 | 5.02× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,208.4 | 439.5 | 5.02× faster |
| sum | 1,024 elements | 1,057.3 | 209.6 | 5.04× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 3D vector addition | existing row, tuple as right operand | 472.1 | 92.9 | 5.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,270.5 | 250.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 792.0 | 5.10× faster |
| vecdot | 3 elements | 479.0 | 93.8 | 5.11× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,872.9 | 562.5 | 5.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.5 | 375.0 | 5.11× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 462.4 | 90.4 | 5.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,995.8 | 4,689.6 | 5.12× faster |
| repeat | 3 elements | 575.0 | 112.3 | 5.12× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,735.4 | 5,804.1 | 5.12× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,902.1 | 4,658.4 | 5.13× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,833.0 | 1,916.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 583.0 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,500.0 | 291.5 | 5.15× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 479.1 | 93.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 792.0 | 5.16× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,084.0 | 792.0 | 5.16× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,084.0 | 792.0 | 5.16× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,084.0 | 792.0 | 5.16× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.6 | 341.7 | 5.17× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,104.5 | 792.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 458.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 458.0 | 5.19× faster |
| rad2deg | 1,024 elements | 1,268.3 | 244.1 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 417.0 | 5.20× faster |
| degrees | 1,024 elements | 1,270.3 | 244.4 | 5.20× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 520.5 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,521.0 | 292.0 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 291.0 | 5.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,709.0 | 709.0 | 5.23× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,522.9 | 4,683.3 | 5.24× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 270.5 | 5.24× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,812.5 | 917.0 | 5.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 333.0 | 5.26× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,083.5 | 1,917.0 | 5.26× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,417.0 | 458.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| integer operator.matmul | 3 elements, int64 | 501.6 | 94.9 | 5.29× faster |
| 2D vector cross product | pre-existing rows | 302.9 | 57.3 | 5.29× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,320.8 | 5,727.1 | 5.29× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,618.7 | 4,647.9 | 5.30× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,104.5 | 583.0 | 5.33× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,841.7 | 533.4 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.0 | 500.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 375.0 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 500.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 125.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 125.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 125.0 | 5.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,054.2 | 4,689.6 | 5.34× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 291.5 | 5.36× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,264.6 | 4,691.6 | 5.39× faster |
| Output reuse: logical and | 8 × 3, float64 | 966.6 | 179.1 | 5.40× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,612.5 | 1,033.3 | 5.43× faster |
| Output reuse: logical xor | 8 × 3, float64 | 962.5 | 177.0 | 5.44× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,460.4 | 4,681.3 | 5.44× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,729.5 | 500.0 | 5.46× faster |
| linspace: dtype=float64 | 512 samples | 3,050.0 | 558.3 | 5.46× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,531.3 | 279.2 | 5.48× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,292.0 | 417.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.0 | 583.0 | 5.50× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,537.5 | 279.2 | 5.51× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,572.9 | 4,643.8 | 5.51× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,389.5 | 433.4 | 5.51× faster |
| zeros like: dtype=float | 8 elements | 716.6 | 129.1 | 5.55× faster |
| interp.unordered | 1,024 elements | 53,099.4 | 9,545.2 | 5.56× faster |
| ravel multi index | 1,024 elements | 3,615.8 | 649.8 | 5.56× faster |
| zeros like: dtype=bool | 8 elements | 720.8 | 129.2 | 5.58× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| zeros like: dtype=int | 8 elements | 720.8 | 129.1 | 5.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,334.0 | 417.0 | 5.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 520.5 | 5.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,167.0 | 562.5 | 5.63× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,167.0 | 917.0 | 5.63× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,167.0 | 917.0 | 5.63× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.6 | 312.5 | 5.65× faster |
| Array method: all | 3 elements | 668.1 | 118.1 | 5.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.0 | 250.0 | 5.66× faster |
| Output reuse: amin | 512 × 3, float64 | 6,666.6 | 1,175.0 | 5.67× faster |
| deg2rad | 1,024 elements | 1,270.4 | 223.5 | 5.68× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,083.0 | 541.0 | 5.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,425.0 | 775.0 | 5.71× faster |
| radians | 1,024 elements | 1,268.1 | 221.2 | 5.73× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 500.0 | 5.75× faster |
| zeros like: dtype=bool | 512 elements | 770.8 | 133.4 | 5.78× faster |
| Array method: any | 1,024 elements | 1,144.4 | 197.3 | 5.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,666.0 | 458.0 | 5.82× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| Output reuse: sum | 8 × 3, float64 | 1,166.7 | 200.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 250.0 | 5.84× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,114.5 | 533.4 | 5.84× faster |
| isclose | 1,024 elements | 9,879.6 | 1,687.1 | 5.86× faster |
| tile | 1,024 elements | 1,891.0 | 321.7 | 5.88× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 792.0 | 5.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,437.5 | 583.0 | 5.90× faster |
| argwhere | 1,024 elements | 3,767.1 | 637.8 | 5.91× faster |
| argmin | 3 elements | 612.5 | 103.5 | 5.92× faster |
| searchsorted | 3 elements | 571.9 | 96.5 | 5.93× faster |
| fabs | 1,024 elements | 1,292.9 | 218.1 | 5.93× faster |
| Output reuse: logical or | 8 × 3, float64 | 964.6 | 162.5 | 5.94× faster |
| argmax | 3 elements | 615.0 | 103.5 | 5.94× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,479.1 | 416.7 | 5.95× faster |
| in-place left shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,460.4 | 412.5 | 5.96× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,479.5 | 583.0 | 5.97× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 333.0 | 6.01× faster |
| Array method: mean | 3 elements | 1,197.5 | 199.0 | 6.02× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,535.5 | 420.9 | 6.02× faster |
| in-place bitwise or | 3 elements | 500.0 | 83.0 | 6.02× faster |
| in-place bitwise xor | 3 elements | 500.0 | 83.0 | 6.02× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,397.9 | 395.9 | 6.06× faster |
| inner | 3 elements | 468.3 | 77.3 | 6.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,541.5 | 417.0 | 6.09× faster |
| operator.matmul | 3 elements | 526.9 | 86.3 | 6.11× faster |
| Output reuse: isneginf | 8 × 3, float64 | 814.6 | 133.4 | 6.11× faster |
| unique: return index | 512 elements | 13,689.5 | 2,241.6 | 6.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.0 | 375.0 | 6.11× faster |
| argsort | 3 elements, non-monotonic | 727.3 | 117.5 | 6.19× faster |
| hstack | 3 elements | 834.5 | 133.9 | 6.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 458.0 | 6.28× faster |
| around | 3 elements | 635.6 | 101.0 | 6.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 417.0 | 6.29× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,102.1 | 175.0 | 6.30× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,312.5 | 208.0 | 6.31× faster |
| linspace: dtype=int64 | 512 samples | 3,770.9 | 595.8 | 6.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,917.0 | 458.0 | 6.37× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 416.0 | 6.41× faster |
| Output reuse: prod | 8 × 3, float64 | 1,150.0 | 179.2 | 6.42× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,637.5 | 254.1 | 6.44× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,709.0 | 417.0 | 6.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.0 | 458.0 | 6.50× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 950.0 | 145.8 | 6.52× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,768.8 | 270.9 | 6.53× faster |
| Output reuse: amax | 8 × 3, float64 | 1,252.1 | 191.7 | 6.53× faster |
| diagflat | 32 elements | 2,528.8 | 384.6 | 6.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.5 | 6.59× faster |
| dot | 3 elements | 362.8 | 54.9 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 416.0 | 6.61× faster |
| 3D vector dot product | pre-existing rows | 363.7 | 54.9 | 6.62× faster |
| unique: return index | 8 elements | 2,666.7 | 400.0 | 6.67× faster |
| mean | 1,024 elements | 1,641.9 | 245.8 | 6.68× faster |
| 2D vector dot product | pre-existing rows | 363.5 | 54.3 | 6.69× faster |
| ones | 3 elements | 538.8 | 80.2 | 6.72× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,958.0 | 291.0 | 6.73× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,334.0 | 792.0 | 6.73× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 458.0 | 6.82× faster |
| Output reuse: all | 512 × 3, float64 | 4,502.1 | 658.3 | 6.84× faster |
| Output reuse: all | 8 × 3, float64 | 1,179.2 | 170.9 | 6.90× faster |
| Output reuse: any | 8 × 3, float64 | 1,179.2 | 170.9 | 6.90× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,312.5 | 334.0 | 6.92× faster |
| Arguments: unique options | 512 elements | 20,370.9 | 2,931.3 | 6.95× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| ones like | 3 elements | 705.0 | 101.0 | 6.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 209.0 | 6.98× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,916.0 | 417.0 | 6.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.5 | 208.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| Output reuse: amin | 8 × 3, float64 | 1,264.6 | 179.2 | 7.06× faster |
| round | 3 elements | 591.5 | 83.8 | 7.06× faster |
| nansum | 1,024 elements, finite/NaN | 4,208.5 | 593.8 | 7.09× faster |
| 3D vector squared length | pre-existing rows | 380.9 | 53.7 | 7.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 458.0 | 7.10× faster |
| squared length | 3 elements | 383.5 | 53.7 | 7.14× faster |
| linspace: dtype=int64 | 8 samples | 3,006.3 | 420.8 | 7.14× faster |
| linspace: dtype=bool | 512 samples | 3,435.4 | 479.2 | 7.17× faster |
| 2D vector squared length | pre-existing rows | 381.5 | 53.2 | 7.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,292.0 | 459.0 | 7.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,104.5 | 292.0 | 7.21× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,750.0 | 1,625.0 | 7.23× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,804.2 | 1,762.5 | 7.26× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,410.4 | 1,695.8 | 7.32× faster |
| linspace: dtype=float64 | 8 samples | 2,610.4 | 354.1 | 7.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,535.4 | 1,691.7 | 7.41× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,514.5 | 204.1 | 7.42× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,104.0 | 417.0 | 7.44× faster |
| outer | 3 elements | 1,086.5 | 145.0 | 7.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,834.0 | 375.0 | 7.56× faster |
| vector norm: ord=1, axis=0 | 8 elements | 945.9 | 125.0 | 7.57× faster |
| cumsum | 3 elements | 844.4 | 111.3 | 7.59× faster |
| allclose | 1,024 elements | 10,863.7 | 1,424.4 | 7.63× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 375.0 | 7.67× faster |
| Array protocol: contains | 1,024 int64 elements | 1,153.6 | 149.1 | 7.74× faster |
| random.uniform | 3 elements | 1,070.4 | 137.3 | 7.80× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,979.2 | 2,689.6 | 7.80× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,043.8 | 133.4 | 7.82× faster |
| Arguments: interp period | 8 elements | 5,427.1 | 691.6 | 7.85× faster |
| outer | 1,024 elements | 8,528.1 | 1,074.4 | 7.94× faster |
| unique: axis=0, return counts | 512 × 2 | 126,052.1 | 15,772.9 | 7.99× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,108.3 | 137.5 | 8.06× faster |
| 3D vector squared distance | pre-existing rows | 619.4 | 76.8 | 8.07× faster |
| ptp | 3 elements | 1,351.7 | 167.5 | 8.07× faster |
| squared distance | 3 elements | 619.1 | 76.7 | 8.07× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,656.2 | 204.2 | 8.11× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,666.7 | 204.1 | 8.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.5 | 208.0 | 8.21× faster |
| zeros like | 3 elements | 637.7 | 77.4 | 8.24× faster |
| 2D vector squared distance | pre-existing rows | 617.6 | 74.3 | 8.31× faster |
| Output reuse: any | 512 × 3, float64 | 4,195.8 | 504.1 | 8.32× faster |
| linspace: dtype=bool | 8 samples | 2,775.0 | 333.3 | 8.33× faster |
| prod | 3 elements | 850.2 | 102.1 | 8.33× faster |
| isneginf | 3 elements | 813.3 | 96.9 | 8.39× faster |
| linspace: retstep=True | 512 samples | 2,862.5 | 339.6 | 8.43× faster |
| diagflat | 3 elements | 2,237.1 | 265.2 | 8.44× faster |
| indices | 2 × 2 | 1,484.2 | 175.6 | 8.45× faster |
| linspace: endpoint=False | 512 samples | 2,647.9 | 312.5 | 8.47× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 167.0 | 8.48× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,667.0 | 1,375.0 | 8.49× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,100.0 | 129.2 | 8.51× faster |
| any | 3 elements | 1,107.9 | 128.7 | 8.61× faster |
| unique: axis=0, return index | 512 × 2 | 133,891.6 | 15,014.6 | 8.92× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,208.4 | 15,833.3 | 8.92× faster |
| linspace: retstep=True | 8 samples | 2,420.8 | 270.9 | 8.94× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.9 | 108.4 | 8.96× faster |
| cumprod | 3 elements | 844.0 | 93.5 | 9.03× faster |
| linspace: endpoint=False | 8 samples | 2,229.1 | 245.8 | 9.07× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,252.0 | 137.5 | 9.11× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,183.3 | 129.2 | 9.16× faster |
| 3D vector distance | pre-existing rows | 947.3 | 102.5 | 9.24× faster |
| distance | 3 elements | 952.5 | 102.5 | 9.29× faster |
| amax | 3 elements | 816.9 | 87.7 | 9.31× faster |
| sum | 3 elements | 843.7 | 89.0 | 9.48× faster |
| 2D vector distance | pre-existing rows | 945.4 | 99.5 | 9.50× faster |
| interp.periodic | 3 elements | 5,443.1 | 572.7 | 9.50× faster |
| amin | 3 elements | 817.3 | 85.2 | 9.59× faster |
| linspace | 1,024 elements | 2,988.7 | 311.2 | 9.60× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,170.9 | 225.0 | 9.65× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,145.9 | 220.9 | 9.71× faster |
| roll | 1,024 elements | 3,519.2 | 351.3 | 10.02× faster |
| clip | 3 elements | 1,151.6 | 114.5 | 10.06× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,693.8 | 164.6 | 10.29× faster |
| Output reuse: mean | 8 × 3, float64 | 2,079.2 | 200.0 | 10.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,416.5 | 229.5 | 10.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,166.5 | 584.0 | 10.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,166.5 | 583.0 | 10.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,208.0 | 583.0 | 10.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,208.0 | 583.0 | 10.65× faster |
| random.randint | 3 elements | 2,170.4 | 202.7 | 10.71× faster |
| isposinf | 3 elements | 1,044.6 | 96.9 | 10.78× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,452.1 | 685.4 | 10.87× faster |
| 3D vector length (norm) | pre-existing rows | 675.7 | 62.0 | 10.90× faster |
| 2D vector length (norm) | pre-existing rows | 676.2 | 61.1 | 11.07× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,479.5 | 583.0 | 11.11× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,479.5 | 583.0 | 11.11× faster |
| linalg.norm | 3 elements | 689.6 | 62.0 | 11.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,520.5 | 583.0 | 11.18× faster |
| mean | 3 elements | 1,389.4 | 123.8 | 11.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.0 | 11.42× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,541.0 | 542.0 | 12.07× faster |
| nansum | 3 elements, finite/NaN | 2,203.1 | 182.1 | 12.10× faster |
| any | 1,024 elements | 1,552.5 | 128.1 | 12.12× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,981.3 | 1,223.0 | 12.25× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,500.0 | 120.8 | 12.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,729.5 | 458.0 | 12.51× faster |
| all | 3 elements | 1,070.3 | 84.7 | 12.64× faster |
| unique: return counts | 8 elements | 4,422.9 | 350.0 | 12.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,875.0 | 458.0 | 12.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,958.0 | 458.0 | 13.01× faster |
| linalg.det | 3 × 3 | 1,440.4 | 110.5 | 13.04× faster |
| determinant | 3 × 3 | 1,441.3 | 110.4 | 13.06× faster |
| Output reuse: var | 8 × 3, float64 | 5,154.2 | 391.6 | 13.16× faster |
| roll | 3 elements | 3,343.3 | 251.5 | 13.29× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,779.2 | 570.8 | 13.63× faster |
| Arguments: unique equal nan | 8 elements | 4,381.2 | 320.8 | 13.66× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,312.5 | 458.0 | 13.78× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,647.9 | 191.7 | 13.81× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,843.8 | 133.4 | 13.82× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,364.5 | 170.9 | 13.84× faster |
| argwhere | 3 elements | 1,263.5 | 91.3 | 13.84× faster |
| Output reuse: std | 8 × 3, float64 | 5,429.2 | 391.6 | 13.86× faster |
| tile | 3 elements | 1,614.6 | 115.8 | 13.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,833.5 | 417.0 | 13.99× faster |
| normalize | 3 elements | 1,072.4 | 76.5 | 14.02× faster |
| 3D vector normalization | pre-existing rows | 1,101.5 | 76.5 | 14.40× faster |
| linspace | 3 elements | 2,307.1 | 159.9 | 14.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,333.0 | 437.5 | 14.48× faster |
| 2D vector normalization | pre-existing rows | 1,099.6 | 75.0 | 14.66× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,208.5 | 417.0 | 14.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,229.5 | 417.0 | 14.94× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,000.0 | 333.0 | 15.02× faster |
| Arguments: unique options | 8 elements | 7,664.6 | 508.4 | 15.08× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,866.6 | 454.1 | 15.12× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,125.0 | 333.0 | 15.39× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,304.1 | 331.2 | 16.01× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,437.5 | 333.0 | 16.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,479.0 | 334.0 | 16.40× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,784.2 | 1,661.7 | 16.72× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,604.5 | 334.0 | 16.78× faster |
| Arguments: var correction | 8 × 3, float64 | 5,266.7 | 312.5 | 16.85× faster |
| nanmax | 3 elements, finite/NaN | 1,532.9 | 90.0 | 17.03× faster |
| nanmin | 3 elements, finite/NaN | 1,524.0 | 89.2 | 17.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,708.5 | 334.0 | 17.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,729.5 | 333.0 | 17.21× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,168.8 | 300.0 | 17.23× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,750.0 | 333.0 | 17.27× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,602.0 | 316.6 | 17.69× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,495.9 | 300.0 | 18.32× faster |
| Arguments: std correction | 8 × 3, float64 | 5,541.7 | 300.0 | 18.47× faster |
| Array protocol: contains | 3 int64 elements | 958.9 | 50.4 | 19.03× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,627.1 | 702.1 | 19.41× faster |
| unique | 3 elements | 3,645.5 | 184.9 | 19.72× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,920.9 | 597.9 | 26.63× faster |
| std | 3 elements | 4,796.5 | 170.8 | 28.08× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,980.2 | 1,325.4 | 28.66× faster |
| unique: axis=0, return index | 8 × 2 | 13,045.9 | 433.4 | 30.10× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,093.8 | 591.7 | 30.58× faster |
| unique: axis=0, return counts | 8 × 2 | 14,666.7 | 441.7 | 33.21× faster |
| isclose | 3 elements | 7,636.7 | 217.7 | 35.08× faster |
| allclose | 3 elements | 8,486.7 | 122.3 | 69.39× faster |
| 3D vector cross product | pre-existing rows | 9,531.4 | 81.0 | 117.67× faster |
| cross | 3 elements | 9,556.9 | 80.9 | 118.13× faster |
| Array protocol: repr | 3 int64 elements | 9,994.2 | 81.8 | 122.18× faster |
| coplanar | 4 points | 11,956.3 | 49.2 | 243.01× faster |
| coplanar | 1,024 points | 709,655.6 | 1,082.3 | 655.69× faster |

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

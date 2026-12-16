# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 17:55 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1873/1997**
Median nvarray vs NumPy: **2.45× faster** · Average nvarray vs NumPy: **4.25× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 783.3 | 3,001.7 | 3.83× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 753.5 | 2,868.5 | 3.81× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 787.4 | 2,871.0 | 3.65× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 789.5 | 2,862.4 | 3.63× slower |
| trunc **NumPy wins** | 1,024 elements | 644.1 | 2,076.5 | 3.22× slower |
| ceil **NumPy wins** | 1,024 elements | 628.7 | 1,916.5 | 3.05× slower |
| rint **NumPy wins** | 1,024 elements | 615.9 | 1,707.0 | 2.77× slower |
| floor **NumPy wins** | 1,024 elements | 637.7 | 1,686.4 | 2.64× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,349.4 | 2,920.5 | 2.16× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,419.4 | 3,011.3 | 2.12× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,286.4 | 12,829.3 | 2.04× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,452.2 | 2,961.1 | 2.04× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,724.0 | 3,374.0 | 1.96× slower |
| divide **NumPy wins** | 1,024 elements | 946.2 | 1,738.4 | 1.84× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,611.7 | 2,935.8 | 1.82× slower |
| true divide **NumPy wins** | 1,024 elements | 966.7 | 1,737.1 | 1.80× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,738.0 | 12,951.2 | 1.67× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,732.4 | 4,536.3 | 1.66× slower |
| right shift **NumPy wins** | 1,024 elements | 743.3 | 1,232.8 | 1.66× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,442.0 | 7,138.5 | 1.61× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,047.2 | 3,261.3 | 1.59× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,569.5 | 7,228.5 | 1.58× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 633.0 | 973.4 | 1.54× slower |
| logical or **NumPy wins** | 1,024 elements | 1,619.0 | 2,434.6 | 1.50× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,580.9 | 2,351.8 | 1.49× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 825.4 | 1,227.3 | 1.49× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,838.5 | 5,623.6 | 1.47× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,014.5 | 7,194.0 | 1.43× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 692.6 | 991.5 | 1.43× slower |
| Array method: max **NumPy wins** | 1,024 elements | 780.8 | 1,111.0 | 1.42× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 826.9 | 1,173.7 | 1.42× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,183.5 | 7,241.5 | 1.40× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 838.2 | 1,167.3 | 1.39× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,450.5 | 6,183.0 | 1.39× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 668.7 | 926.0 | 1.38× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,048.0 | 2,829.0 | 1.38× slower |
| bincount **NumPy wins** | 1,024 elements | 1,271.4 | 1,750.2 | 1.38× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,525.0 | 6,224.0 | 1.38× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,148.7 | 1,540.4 | 1.34× slower |
| equal **NumPy wins** | 1,024 elements | 569.4 | 749.3 | 1.32× slower |
| round **NumPy wins** | 1,024 elements | 1,247.5 | 1,637.7 | 1.31× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,104.3 | 4,074.7 | 1.31× slower |
| less **NumPy wins** | 1,024 elements | 535.9 | 694.7 | 1.30× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,903.5 | 18,999.8 | 1.27× slower |
| isnan **NumPy wins** | 1,024 elements | 559.7 | 701.7 | 1.25× slower |
| greater **NumPy wins** | 1,024 elements | 556.0 | 688.9 | 1.24× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,068.0 | 6,226.5 | 1.23× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 1,347.5 | 1,652.0 | 1.23× slower |
| around **NumPy wins** | 1,024 elements | 1,378.1 | 1,689.3 | 1.23× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,156.5 | 6,252.0 | 1.21× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,646.0 | 16,314.1 | 1.20× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,616.6 | 4,322.7 | 1.20× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,621.0 | 4,319.0 | 1.19× slower |
| left shift **NumPy wins** | 1,024 elements | 668.4 | 796.4 | 1.19× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,624.8 | 1,916.4 | 1.18× slower |
| Array method: min **NumPy wins** | 1,024 elements | 1,270.2 | 1,497.1 | 1.18× slower |
| fmax **NumPy wins** | 1,024 elements | 777.9 | 908.7 | 1.17× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 574.1 | 665.1 | 1.16× slower |
| greater equal **NumPy wins** | 1,024 elements | 578.1 | 668.5 | 1.16× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,504.4 | 1,737.3 | 1.15× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,733.5 | 19,268.5 | 1.15× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 831.6 | 956.5 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,515.0 | 21,294.0 | 1.15× slower |
| isinf **NumPy wins** | 1,024 elements | 595.7 | 680.2 | 1.14× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,675.0 | 5,318.0 | 1.14× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,785.0 | 3,160.0 | 1.13× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, contiguous | 4,680.0 | 5,293.5 | 1.13× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 849.8 | 959.5 | 1.13× slower |
| fmin.different **NumPy wins** | 1,024 elements | 711.2 | 803.0 | 1.13× slower |
| isfinite **NumPy wins** | 1,024 elements | 613.9 | 691.5 | 1.13× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,139.5 | 19,291.5 | 1.13× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 838.7 | 934.4 | 1.11× slower |
| pow **NumPy wins** | 3 elements | 417.4 | 464.8 | 1.11× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,039.0 | 1,155.8 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,999.0 | 18,814.5 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,243.5 | 21,222.0 | 1.10× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,967.0 | 18,680.0 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,280.5 | 28,905.5 | 1.10× slower |
| vecdot **NumPy wins** | 1,024 elements | 829.2 | 911.9 | 1.10× slower |
| fmin **NumPy wins** | 1,024 elements | 774.1 | 849.9 | 1.10× slower |
| less equal **NumPy wins** | 1,024 elements | 566.0 | 621.1 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,116.5 | 28,632.5 | 1.10× slower |
| minimum **NumPy wins** | 1,024 elements | 669.7 | 733.6 | 1.10× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,879.5 | 5,342.5 | 1.09× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,316.2 | 70,201.9 | 1.09× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,925.5 | 5,366.0 | 1.09× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,952.5 | 5,373.0 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,569.0 | 21,168.5 | 1.08× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,025.0 | 29,186.5 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,880.0 | 19,298.0 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,867.0 | 19,231.0 | 1.08× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 65,244.4 | 70,203.2 | 1.08× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 621.2 | 664.7 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 82.4 | 88.1 | 1.07× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,103.8 | 12,922.6 | 1.07× slower |
| maximum **NumPy wins** | 1,024 elements | 676.6 | 721.8 | 1.07× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 10,355.0 | 11,022.3 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.9 | 88.2 | 1.06× slower |
| logical and **NumPy wins** | 1,024 elements | 1,621.0 | 1,723.8 | 1.06× slower |
| sqrt out **NumPy wins** | 512 elements | 829.2 | 881.1 | 1.06× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, reversed | 5,258.5 | 5,587.5 | 1.06× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 746.4 | 792.8 | 1.06× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,852.5 | 21,081.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.9 | 87.9 | 1.06× slower |
| sign **NumPy wins** | 1,024 elements | 1,192.7 | 1,258.5 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 81.9 | 86.4 | 1.05× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,337.8 | 1,408.9 | 1.05× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,282.0 | 5,559.0 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,445.5 | 28,807.5 | 1.05× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,359.0 | 5,608.5 | 1.05× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,312.5 | 3,464.5 | 1.05× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,243.0 | 18,893.5 | 1.04× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,272.5 | 18,856.0 | 1.03× slower |
| logical not **NumPy wins** | 1,024 elements | 1,064.4 | 1,096.5 | 1.03× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 646.7 | 664.6 | 1.03× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,771.8 | 70,183.7 | 1.02× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 650.7 | 663.9 | 1.02× slower |
| argmax **NumPy wins** | 1,024 elements | 1,147.2 | 1,167.8 | 1.02× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 653.1 | 663.5 | 1.02× slower |
| mean function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 69,135.9 | 70,143.3 | 1.01× slower |
| argmin **NumPy wins** | 1,024 elements | 1,153.7 | 1,169.9 | 1.01× slower |
| divmod **NumPy wins** | 1,024 elements | 10,260.8 | 10,392.8 | 1.01× slower |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,045.0 | 1,045.0 | same speed |
| Array protocol: len | 3 int64 elements | 46.9 | 46.9 | same speed |
| integer greater | 1,024 elements, int64 | 665.7 | 664.4 | 1.00× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,036.9 | 20,897.6 | 1.01× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,892.5 | 8,811.7 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,483.9 | 26,220.6 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,890.0 | 40,463.0 | 1.01× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,652.0 | 19,424.0 | 1.01× faster |
| arcsinh | 1,024 elements | 17,010.8 | 16,752.1 | 1.02× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,188.0 | 16,921.0 | 1.02× faster |
| sinh | 1,024 elements | 13,896.8 | 13,680.0 | 1.02× faster |
| Output reuse: log | 512 × 3, float64 | 8,814.9 | 8,669.4 | 1.02× faster |
| unique | 1,024 elements | 10,175.1 | 9,993.9 | 1.02× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,557.6 | 11,321.8 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,328.5 | 40,470.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,148.0 | 49,103.0 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,840.9 | 12,563.2 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,644.8 | 22,077.9 | 1.03× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,468.0 | 5,328.0 | 1.03× faster |
| expm1 | 1,024 elements | 7,445.2 | 7,248.6 | 1.03× faster |
| integer mod | 1,024 elements, int64 | 8,344.5 | 8,123.7 | 1.03× faster |
| integer remainder | 1,024 elements, int64 | 8,349.8 | 8,119.7 | 1.03× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,583.1 | 2,511.1 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,536.0 | 49,078.0 | 1.03× faster |
| Array protocol: len | 1,024 int64 elements | 48.2 | 46.8 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,924.5 | 19,341.5 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,857.0 | 17,325.5 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 25,124.0 | 24,320.5 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,514.0 | 20,818.5 | 1.03× faster |
| integer operator.equal | 1,024 elements, int64 | 711.9 | 688.4 | 1.03× faster |
| log | 1,024 elements | 6,062.7 | 5,861.4 | 1.03× faster |
| sin | 1,024 elements | 6,798.7 | 6,566.2 | 1.04× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,203.9 | 8,888.3 | 1.04× faster |
| integer operator.less equal | 1,024 elements, int64 | 683.6 | 659.5 | 1.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,565.0 | 5,368.5 | 1.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,417.5 | 8,116.7 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,625.5 | 20,836.5 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,736.0 | 26,694.0 | 1.04× faster |
| power | 1,024 elements | 16,946.0 | 16,307.4 | 1.04× faster |
| log1p | 1,024 elements | 8,339.7 | 8,017.2 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,990.0 | 24,023.5 | 1.04× faster |
| floor divide | 1,024 elements | 9,019.8 | 8,669.3 | 1.04× faster |
| Output reuse: tan | 512 × 3, float64 | 11,143.7 | 10,700.9 | 1.04× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,643.0 | 13,087.4 | 1.04× faster |
| linalg.norm | 1,024 elements | 1,187.0 | 1,138.4 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,675.0 | 16,931.5 | 1.04× faster |
| arctan | 1,024 elements | 6,207.0 | 5,936.4 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,277.0 | 60,482.8 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,340.0 | 24,198.0 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,010.0 | 20,971.5 | 1.05× faster |
| log10 | 1,024 elements | 9,348.2 | 8,900.1 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,144.0 | 17,270.0 | 1.05× faster |
| tan | 1,024 elements | 8,108.2 | 7,716.2 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,943.5 | 20,868.0 | 1.05× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,248.5 | 26,803.0 | 1.05× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,793.1 | 10,238.8 | 1.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,621.5 | 17,592.0 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,155.5 | 19,949.5 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,805.5 | 17,730.0 | 1.06× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,536.9 | 8,958.0 | 1.06× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,875.0 | 1,761.0 | 1.06× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,647.0 | 1,544.0 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,002.0 | 17,803.0 | 1.07× faster |
| arctan2 | 1,024 elements | 17,033.3 | 15,936.8 | 1.07× faster |
| normalize | 1,024 elements | 2,731.8 | 2,554.6 | 1.07× faster |
| arcsin | 1,024 elements | 6,275.5 | 5,867.6 | 1.07× faster |
| arccos | 1,024 elements | 6,324.6 | 5,907.1 | 1.07× faster |
| integer operator.less | 1,024 elements, int64 | 707.3 | 659.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 219.4 | 203.9 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 71,209.6 | 66,178.5 | 1.08× faster |
| log2 | 1,024 elements | 7,400.8 | 6,867.8 | 1.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,608.0 | 3,346.0 | 1.08× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,193.7 | 1,105.8 | 1.08× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,801.5 | 3,521.5 | 1.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,391.0 | 4,982.5 | 1.08× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 783.6 | 724.1 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 8,656.9 | 7,989.7 | 1.08× faster |
| Output reuse: greater equal | 512 × 3, float64 | 830.7 | 766.1 | 1.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,672.5 | 19,981.0 | 1.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,076.0 | 17,557.5 | 1.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,999.0 | 15,578.5 | 1.09× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,476.5 | 5,017.5 | 1.09× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,252.5 | 1,145.5 | 1.09× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,597.8 | 3,285.9 | 1.09× faster |
| Array method: tolist | 1,024 elements | 13,826.9 | 12,600.3 | 1.10× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,040.0 | 945.5 | 1.10× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 901.5 | 819.5 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,126.5 | 19,187.5 | 1.10× faster |
| power | 3 elements | 416.0 | 377.5 | 1.10× faster |
| integer operator.greater equal | 1,024 elements, int64 | 890.6 | 807.9 | 1.10× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,409.5 | 2,181.8 | 1.10× faster |
| Arguments: array copy | 8 × 3, float64 | 151.2 | 136.9 | 1.10× faster |
| multiply | 1,024 elements | 654.4 | 591.8 | 1.11× faster |
| Output reuse: sinh | 8 × 3, float64 | 707.2 | 639.1 | 1.11× faster |
| mod | 1,024 elements | 8,080.1 | 7,298.5 | 1.11× faster |
| in-place mod | 1,024 elements | 9,598.0 | 8,647.0 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.1 | 126.2 | 1.11× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,015.0 | 913.5 | 1.11× faster |
| ptp | 1,024 elements | 2,413.1 | 2,170.7 | 1.11× faster |
| Output reuse: cos | 512 × 3, float64 | 10,716.6 | 9,636.3 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 290.3 | 260.6 | 1.11× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,962.2 | 2,657.7 | 1.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,652.0 | 5,066.5 | 1.12× faster |
| Array method: tolist | 3 elements | 124.7 | 111.7 | 1.12× faster |
| sin out | 512 elements | 4,327.4 | 3,875.4 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,594.0 | 5,007.0 | 1.12× faster |
| exp | 1,024 elements | 6,005.9 | 5,373.2 | 1.12× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,001.1 | 16,099.4 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,159.5 | 1,036.0 | 1.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,452.5 | 15,583.5 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.3 | 121.6 | 1.12× faster |
| integer operator.not equal | 1,024 elements, int64 | 870.9 | 776.5 | 1.12× faster |
| cos | 1,024 elements | 7,620.0 | 6,793.5 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,587.5 | 19,149.5 | 1.13× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.8 | 485.6 | 1.13× faster |
| Array method: transpose | 3 elements | 238.2 | 209.4 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.5 | 119.9 | 1.14× faster |
| Output reuse: signbit | 512 × 3, float64 | 601.8 | 527.7 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 983.0 | 861.0 | 1.14× faster |
| Output reuse: log10 | 8 × 3, float64 | 596.7 | 520.4 | 1.15× faster |
| Output reuse: log1p | 8 × 3, float64 | 575.6 | 501.2 | 1.15× faster |
| remainder | 3 elements | 388.7 | 336.5 | 1.16× faster |
| mod | 3 elements | 388.8 | 336.4 | 1.16× faster |
| remainder | 1,024 elements | 8,395.8 | 7,257.7 | 1.16× faster |
| Output reuse: arctan | 8 × 3, float64 | 513.6 | 443.6 | 1.16× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 975.5 | 840.5 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 141.0 | 121.4 | 1.16× faster |
| Array method: transpose | 1,024 elements | 240.7 | 206.6 | 1.17× faster |
| integer minimum | 1,024 elements, int64 | 635.5 | 543.9 | 1.17× faster |
| integer operator.greater | 1,024 elements, int64 | 827.3 | 708.0 | 1.17× faster |
| Output reuse: arcsin | 8 × 3, float64 | 533.9 | 456.3 | 1.17× faster |
| Output reuse: log | 8 × 3, float64 | 512.8 | 437.5 | 1.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,030.5 | 6,840.0 | 1.17× faster |
| Output reuse: exp | 8 × 3, float64 | 502.9 | 426.3 | 1.18× faster |
| Output reuse: log2 | 8 × 3, float64 | 544.3 | 461.3 | 1.18× faster |
| integer maximum | 1,024 elements, int64 | 641.6 | 542.7 | 1.18× faster |
| Output reuse: degrees | 8 × 3, float64 | 410.6 | 345.2 | 1.19× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,143.5 | 5,139.5 | 1.20× faster |
| bitwise and | 1,024 elements | 644.4 | 538.9 | 1.20× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 943.5 | 788.0 | 1.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,684.5 | 3,067.5 | 1.20× faster |
| trunc | 3 elements | 372.9 | 310.1 | 1.20× faster |
| integer divmod | 1,024 elements, int64 | 10,093.7 | 8,363.5 | 1.21× faster |
| Output reuse: trunc | 8 × 3, float64 | 405.6 | 335.7 | 1.21× faster |
| operator.divmod | 1,024 elements | 10,156.6 | 8,392.3 | 1.21× faster |
| Array method: tobytes | 3 elements | 106.7 | 88.0 | 1.21× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 513.9 | 423.6 | 1.21× faster |
| Array method: tolist.rows | 3 × 3 float64 | 184.9 | 152.3 | 1.21× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,412.0 | 1,159.1 | 1.22× faster |
| in-place power | 1,024 elements | 877.5 | 719.5 | 1.22× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,169.0 | 5,056.5 | 1.22× faster |
| subtract | 1,024 elements | 696.1 | 569.6 | 1.22× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,249.2 | 1,839.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.7 | 131.2 | 1.22× faster |
| Array method: astype | 1,024 elements | 794.3 | 644.7 | 1.23× faster |
| square | 3 elements | 370.9 | 300.9 | 1.23× faster |
| floor divide | 3 elements | 390.6 | 316.8 | 1.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,806.5 | 3,082.5 | 1.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 830.0 | 670.0 | 1.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,242.5 | 6,634.5 | 1.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,130.5 | 906.0 | 1.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,830.0 | 2,257.0 | 1.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,759.0 | 2,997.5 | 1.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,850.5 | 3,058.0 | 1.26× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,234.3 | 1,773.7 | 1.26× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,644.0 | 2,891.0 | 1.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,439.5 | 5,099.5 | 1.26× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,258.0 | 1,778.5 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,268.5 | 6,492.0 | 1.27× faster |
| Output reuse: square | 512 × 3, float64 | 763.9 | 599.7 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,405.0 | 5,023.5 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,941.0 | 3,086.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,159.0 | 6,381.0 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,563.1 | 9,819.1 | 1.28× faster |
| Output reuse: square | 8 × 3, float64 | 395.7 | 308.8 | 1.28× faster |
| count nonzero | 1,024 elements | 784.6 | 612.2 | 1.28× faster |
| Array method: ravel | 1,024 elements | 154.5 | 120.5 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,990.2 | 51,359.2 | 1.28× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,697.0 | 2,868.5 | 1.29× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,335.9 | 1,033.4 | 1.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,989.5 | 1,538.5 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,759.2 | 9,866.2 | 1.29× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,246.7 | 964.0 | 1.29× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,995.3 | 46,113.2 | 1.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,593.5 | 3,523.0 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,753.1 | 9,772.2 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,725.0 | 5,127.5 | 1.31× faster |
| square | 1,024 elements | 607.7 | 461.8 | 1.32× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,802.5 | 2,880.5 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,791.5 | 5,105.5 | 1.33× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,145.7 | 860.1 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,032.5 | 774.5 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,067.0 | 1,550.0 | 1.33× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,419.4 | 1,063.6 | 1.33× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,406.8 | 1,053.5 | 1.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,935.0 | 2,943.0 | 1.34× faster |
| random.randint | 1,024 elements | 11,898.1 | 8,893.8 | 1.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,912.0 | 2,172.5 | 1.34× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,400.1 | 1,043.7 | 1.34× faster |
| clip | 1,024 elements | 2,307.5 | 1,718.0 | 1.34× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,947.5 | 2,934.5 | 1.35× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,058.5 | 785.5 | 1.35× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 995.5 | 737.0 | 1.35× faster |
| not equal | 1,024 elements | 1,328.4 | 980.6 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 158.3 | 116.8 | 1.36× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,116.0 | 823.0 | 1.36× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 725.8 | 534.7 | 1.36× faster |
| Output reuse: divide | 512 × 3, float64 | 1,456.8 | 1,071.8 | 1.36× faster |
| integer multiply | 1,024 elements, int64 | 722.3 | 531.1 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,472.5 | 6,229.5 | 1.36× faster |
| Array method: reshape | 1,024 elements | 209.9 | 154.3 | 1.36× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,405.6 | 1,033.2 | 1.36× faster |
| signbit | 1,024 elements | 534.3 | 392.4 | 1.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,791.0 | 15,251.5 | 1.36× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 378.8 | 276.6 | 1.37× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,786.5 | 6,413.5 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,787.0 | 2,752.0 | 1.38× faster |
| Arguments: astype dtype | 8 × 3, float64 | 376.4 | 271.2 | 1.39× faster |
| hypot | 1,024 elements | 9,088.1 | 6,540.2 | 1.39× faster |
| integer floor divide | 1,024 elements, int64 | 8,295.9 | 5,943.6 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,471.0 | 3,202.0 | 1.40× faster |
| operator.floordiv | 1,024 elements | 8,295.3 | 5,937.2 | 1.40× faster |
| squeeze | 1 × 3 | 286.9 | 204.9 | 1.40× faster |
| Array method: prod | 1,024 elements | 1,684.2 | 1,200.2 | 1.40× faster |
| integer abs | 1,024 elements, int64 | 626.0 | 445.9 | 1.40× faster |
| frombuffer.writable | 3 elements | 236.9 | 168.2 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,291.0 | 15,113.5 | 1.41× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,715.0 | 3,345.7 | 1.41× faster |
| random.seed | seed value | 1,382.4 | 979.6 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,459.0 | 14,493.0 | 1.41× faster |
| integer absolute | 1,024 elements, int64 | 630.5 | 446.2 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,610.0 | 1,138.5 | 1.41× faster |
| Output reuse: add | 512 × 3, float64 | 991.9 | 700.8 | 1.42× faster |
| Array method: all | 1,024 elements | 1,315.9 | 929.1 | 1.42× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,453.0 | 1,025.0 | 1.42× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,189.1 | 837.9 | 1.42× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,305.3 | 3,731.0 | 1.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,132.5 | 14,825.0 | 1.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,164.5 | 12,031.5 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,019.5 | 15,414.0 | 1.43× faster |
| frombuffer.writable | 1,024 elements | 239.5 | 167.5 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,629.0 | 15,061.5 | 1.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 2,920.0 | 1.44× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,148.0 | 2,872.0 | 1.44× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,649.5 | 2,524.5 | 1.45× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,605.5 | 1,108.0 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,184.5 | 2,195.5 | 1.45× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 536.9 | 369.8 | 1.45× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,681.0 | 1,156.0 | 1.45× faster |
| Array method: ravel | 3 elements | 141.3 | 97.0 | 1.46× faster |
| Output reuse: floor divide | 8 × 3, float64 | 855.3 | 586.1 | 1.46× faster |
| integer negative | 1,024 elements, int64 | 565.7 | 386.8 | 1.46× faster |
| float64 | scalar 1,024 | 133.6 | 91.3 | 1.46× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,415.0 | 964.5 | 1.47× faster |
| interp | 1,024 elements | 7,298.4 | 4,964.3 | 1.47× faster |
| nonzero | 1,024 elements | 2,974.4 | 2,022.7 | 1.47× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,986.5 | 14,943.5 | 1.47× faster |
| concatenate | 1,024 elements | 999.1 | 677.9 | 1.47× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,204.4 | 816.6 | 1.47× faster |
| amin | 1,024 elements | 1,524.9 | 1,033.6 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,775.5 | 3,235.5 | 1.48× faster |
| amax | 1,024 elements | 1,523.2 | 1,031.8 | 1.48× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,264.5 | 17,060.3 | 1.48× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,999.0 | 1,349.3 | 1.48× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,101.0 | 2,764.0 | 1.48× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,518.0 | 1,023.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,161.0 | 2,801.5 | 1.49× faster |
| take | 1,024 elements | 2,313.4 | 1,556.2 | 1.49× faster |
| float64 | scalar 3 | 134.5 | 90.4 | 1.49× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,396.5 | 14,375.5 | 1.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,177.5 | 2,133.5 | 1.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,885.5 | 12,005.5 | 1.49× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,567.5 | 1,050.5 | 1.49× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,506.5 | 1,008.5 | 1.49× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,707.3 | 17,190.7 | 1.50× faster |
| atleast 1d | 1,024 elements | 244.0 | 162.6 | 1.50× faster |
| integer operator.absolute | 1,024 elements, int64 | 698.0 | 464.9 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,687.0 | 1,123.5 | 1.50× faster |
| Arguments: take clip | 8 × 3, float64 | 968.0 | 644.3 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,466.5 | 975.5 | 1.50× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,558.6 | 1,034.8 | 1.51× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,179.0 | 17,378.6 | 1.51× faster |
| frombuffer | 1,024 elements | 251.0 | 166.6 | 1.51× faster |
| frombuffer | 3 elements | 250.1 | 165.9 | 1.51× faster |
| Output reuse: power | 8 × 3, float64 | 1,048.9 | 694.9 | 1.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,280.0 | 11,441.5 | 1.51× faster |
| add | 1,024 elements | 770.1 | 509.1 | 1.51× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,680.5 | 1,108.5 | 1.52× faster |
| atleast 1d | 3 elements | 246.7 | 162.7 | 1.52× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,504.0 | 991.0 | 1.52× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,427.5 | 939.0 | 1.52× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,447.5 | 952.0 | 1.52× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,462.0 | 961.0 | 1.52× faster |
| Arguments: fromiter count | 512 Python integers | 10,960.8 | 7,186.1 | 1.53× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,534.5 | 1,006.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,281.5 | 5,428.5 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,838.5 | 11,687.0 | 1.53× faster |
| integer true divide | 1,024 elements, int64 | 2,374.3 | 1,555.1 | 1.53× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,437.0 | 940.5 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,894.0 | 3,202.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,677.5 | 3,046.0 | 1.54× faster |
| concatenate | 3 elements | 579.6 | 377.3 | 1.54× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,186.0 | 772.0 | 1.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,738.0 | 3,084.0 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,496.0 | 967.5 | 1.55× faster |
| integer divide | 1,024 elements, int64 | 2,408.2 | 1,555.7 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,782.5 | 3,087.0 | 1.55× faster |
| integer add | 1,024 elements, int64 | 677.5 | 436.9 | 1.55× faster |
| integer subtract | 1,024 elements, int64 | 676.0 | 435.9 | 1.55× faster |
| zeros | 1,024 elements | 286.5 | 184.6 | 1.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,183.0 | 3,336.5 | 1.55× faster |
| Output reuse: remainder | 8 × 3, float64 | 823.1 | 529.2 | 1.56× faster |
| diagonal | 1 × 3 | 613.0 | 393.7 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,947.0 | 12,153.5 | 1.56× faster |
| integer operator.negative | 1,024 elements, int64 | 625.6 | 400.9 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,327.5 | 5,334.0 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,388.5 | 11,771.5 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,964.0 | 2,537.5 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,029.0 | 2,575.0 | 1.56× faster |
| iterable | 1,024 elements | 133.2 | 85.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,459.0 | 931.0 | 1.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,049.0 | 2,582.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,507.0 | 960.5 | 1.57× faster |
| flip | 1,024 elements | 410.8 | 261.0 | 1.57× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 872.3 | 553.5 | 1.58× faster |
| Output reuse: abs | 512 × 3, float64 | 777.5 | 492.4 | 1.58× faster |
| Output reuse: tan | 8 × 3, float64 | 547.9 | 346.5 | 1.58× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,240.5 | 784.5 | 1.58× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,219.5 | 770.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,344.0 | 3,366.0 | 1.59× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,456.0 | 1,544.4 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,156.5 | 2,613.5 | 1.59× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,190.5 | 748.5 | 1.59× faster |
| Arguments: transpose axes | 8 × 3, float64 | 481.5 | 302.5 | 1.59× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,277.0 | 802.0 | 1.59× faster |
| Output reuse: logical not | 8 × 3, float64 | 402.5 | 252.7 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,157.5 | 12,025.5 | 1.59× faster |
| Output reuse: invert | 512 × 3, int64 | 709.3 | 445.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,132.0 | 2,588.5 | 1.60× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,252.6 | 2,036.1 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,223.0 | 764.0 | 1.60× faster |
| flatnonzero | 1,024 elements | 3,393.2 | 2,118.8 | 1.60× faster |
| integer operator.multiply | 1,024 elements, int64 | 854.7 | 532.7 | 1.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,638.5 | 4,760.5 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,230.0 | 766.0 | 1.61× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,271.0 | 791.0 | 1.61× faster |
| diagonal | 32 × 32 | 599.1 | 372.8 | 1.61× faster |
| arange | 1,024 elements | 678.2 | 421.9 | 1.61× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,322.0 | 821.0 | 1.61× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,243.5 | 772.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,526.0 | 11,469.5 | 1.62× faster |
| Output reuse: sin | 8 × 3, float64 | 555.1 | 343.4 | 1.62× faster |
| where(condition): 1d | 8 elements | 374.4 | 231.5 | 1.62× faster |
| iterable | 3 elements | 135.9 | 84.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,009.0 | 3,095.5 | 1.62× faster |
| Arguments: transpose axes | 512 × 3, float64 | 492.4 | 303.6 | 1.62× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,272.0 | 784.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,194.5 | 2,585.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,628.0 | 2,852.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,295.5 | 2,645.5 | 1.62× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,238.0 | 761.5 | 1.63× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,269.0 | 779.0 | 1.63× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,388.5 | 851.5 | 1.63× faster |
| indices | 32 × 32 | 3,230.2 | 1,979.7 | 1.63× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,649.0 | 1,010.5 | 1.63× faster |
| nvarray | 3 elements | 168.9 | 103.5 | 1.63× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,636.2 | 3,447.0 | 1.64× faster |
| flip | 3 elements | 427.6 | 261.2 | 1.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,255.5 | 766.0 | 1.64× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,274.5 | 775.5 | 1.64× faster |
| Array method: reshape | 3 elements | 225.2 | 137.0 | 1.64× faster |
| pow | 1,024 elements | 27,797.1 | 16,873.2 | 1.65× faster |
| Output reuse: cos | 8 × 3, float64 | 527.1 | 319.6 | 1.65× faster |
| abs | 1,024 elements | 651.0 | 394.6 | 1.65× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,411.0 | 854.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,403.0 | 5,079.5 | 1.65× faster |
| zeros | 3 elements | 171.0 | 103.3 | 1.66× faster |
| empty | 3 elements | 166.9 | 100.8 | 1.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,895.5 | 4,763.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,136.0 | 4,893.0 | 1.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,419.5 | 2,652.5 | 1.67× faster |
| interp.periodic | 1,024 elements | 38,222.4 | 22,892.2 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,262.0 | 754.0 | 1.67× faster |
| fromiter | 3 elements | 536.4 | 320.4 | 1.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,963.0 | 14,903.5 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,276.5 | 762.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 2,803.5 | 1.68× faster |
| Output reuse: subtract | 512 × 3, float64 | 996.6 | 594.4 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,664.5 | 2,781.0 | 1.68× faster |
| ndim | 1,024 elements | 178.8 | 106.6 | 1.68× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,306.0 | 778.5 | 1.68× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,051.8 | 626.9 | 1.68× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,287.0 | 767.0 | 1.68× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,293.5 | 770.0 | 1.68× faster |
| ndim | 3 elements | 180.8 | 107.5 | 1.68× faster |
| Output reuse: arccos | 8 × 3, float64 | 536.2 | 318.6 | 1.68× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,251.0 | 14,971.0 | 1.69× faster |
| negative | 1,024 elements | 649.8 | 385.1 | 1.69× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,414.5 | 14,461.0 | 1.69× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,127.0 | 667.5 | 1.69× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,337.5 | 790.0 | 1.69× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,406.5 | 14,405.5 | 1.69× faster |
| array equal | 1,024 elements | 1,680.0 | 989.9 | 1.70× faster |
| copysign | 3 elements | 395.2 | 232.7 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,312.5 | 771.5 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,287.5 | 756.5 | 1.70× faster |
| nvarray | 1,024 elements | 292.6 | 171.9 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,898.0 | 2,877.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,560.5 | 2,091.0 | 1.70× faster |
| array equiv | 1,024 elements | 1,869.8 | 1,096.8 | 1.70× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,703.2 | 2,171.7 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,274.0 | 743.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,325.0 | 771.0 | 1.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,979.5 | 2,894.5 | 1.72× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,085.5 | 630.5 | 1.72× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,266.5 | 734.5 | 1.72× faster |
| Output reuse: negative | 512 × 3, float64 | 782.0 | 452.8 | 1.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,589.5 | 2,077.0 | 1.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,779.0 | 2,765.0 | 1.73× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,284.5 | 741.0 | 1.73× faster |
| multiply | 3 elements | 374.3 | 215.9 | 1.73× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,171.1 | 675.2 | 1.73× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,016.6 | 586.1 | 1.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,699.0 | 5,004.0 | 1.74× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,186.0 | 681.5 | 1.74× faster |
| array | 3 elements | 320.7 | 183.6 | 1.75× faster |
| Arguments: fromiter count | 8 Python integers | 754.4 | 431.7 | 1.75× faster |
| 3D vector addition | pre-existing rows | 399.0 | 228.0 | 1.75× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,108.1 | 632.0 | 1.75× faster |
| integer operator.add | 1,024 elements, int64 | 747.8 | 426.5 | 1.75× faster |
| integer operator.subtract | 1,024 elements, int64 | 747.6 | 426.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,621.5 | 2,632.0 | 1.76× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 442.3 | 251.6 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,005.0 | 2,845.0 | 1.76× faster |
| 2D vector addition | pre-existing rows | 398.9 | 226.5 | 1.76× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,270.5 | 721.0 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 423.0 | 240.0 | 1.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,573.0 | 13,361.5 | 1.76× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,086.0 | 615.5 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,866.5 | 3,322.5 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,705.0 | 2,097.0 | 1.77× faster |
| Output reuse: take | 8 × 3, float64 | 1,536.3 | 866.5 | 1.77× faster |
| add | 3 elements | 369.5 | 208.3 | 1.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,910.0 | 12,914.5 | 1.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,631.5 | 12,754.0 | 1.77× faster |
| bitwise or | 1,024 elements | 637.3 | 358.7 | 1.78× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,709.0 | 4,899.5 | 1.78× faster |
| subtract | 3 elements | 368.8 | 207.4 | 1.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,613.0 | 10,458.0 | 1.78× faster |
| var | 1,024 elements | 10,358.5 | 5,817.8 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,071.5 | 601.0 | 1.78× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,912.5 | 2,194.0 | 1.78× faster |
| empty like | 3 elements | 283.6 | 159.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,996.0 | 3,361.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,564.0 | 3,674.0 | 1.79× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 430.0 | 240.0 | 1.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,955.0 | 2,205.5 | 1.79× faster |
| fabs | 3 elements | 359.7 | 200.5 | 1.79× faster |
| Output reuse: stack | 512 × 3, float64 | 7,105.7 | 3,960.2 | 1.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,778.5 | 13,248.0 | 1.79× faster |
| in-place right shift | 1,024 elements | 1,416.5 | 789.0 | 1.80× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,197.7 | 667.0 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,959.5 | 9,997.5 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,262.5 | 1,815.5 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,093.5 | 608.5 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,092.0 | 605.5 | 1.80× faster |
| Array protocol: unpickle | 3 int64 elements | 2,836.4 | 1,569.4 | 1.81× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,331.0 | 736.0 | 1.81× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,343.3 | 1,295.7 | 1.81× faster |
| sinh | 3 elements | 396.8 | 219.4 | 1.81× faster |
| fmax | 3 elements | 427.8 | 236.4 | 1.81× faster |
| Arguments: empty like shape | 8 × 3, float64 | 430.9 | 238.1 | 1.81× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,316.5 | 727.0 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,377.0 | 2,416.5 | 1.81× faster |
| fmin | 3 elements | 427.8 | 236.0 | 1.81× faster |
| Arguments: tobytes order | 512 × 3, float64 | 936.4 | 515.9 | 1.82× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 451.3 | 248.6 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.0 | 609.5 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,967.0 | 10,440.5 | 1.82× faster |
| bincount | 3 elements | 350.2 | 192.7 | 1.82× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 416.5 | 229.0 | 1.82× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,501.5 | 825.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,373.5 | 3,500.5 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,113.5 | 611.5 | 1.82× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,418.0 | 778.5 | 1.82× faster |
| size | 1,024 elements | 221.9 | 121.7 | 1.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,263.5 | 10,007.5 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,122.5 | 1,709.5 | 1.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,222.5 | 3,406.0 | 1.83× faster |
| size | 3 elements | 222.6 | 121.6 | 1.83× faster |
| Arguments: bincount weights | 8 elements | 511.8 | 279.5 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,067.5 | 581.5 | 1.84× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 440.0 | 239.5 | 1.84× faster |
| Arguments: take clip | 512 × 3, float64 | 2,633.9 | 1,429.4 | 1.84× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 413.5 | 224.0 | 1.85× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,096.5 | 2,219.0 | 1.85× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 444.5 | 240.5 | 1.85× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,950.4 | 1,055.1 | 1.85× faster |
| Output reuse: radians | 8 × 3, float64 | 407.2 | 220.2 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,312.0 | 1,791.0 | 1.85× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,501.6 | 1,352.0 | 1.85× faster |
| empty | 1,024 elements | 219.5 | 118.6 | 1.85× faster |
| atleast 2d | 1,024 elements | 469.9 | 253.8 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,584.5 | 2,470.5 | 1.86× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 988.7 | 532.7 | 1.86× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,435.5 | 773.0 | 1.86× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,942.5 | 2,120.5 | 1.86× faster |
| arcsinh | 3 elements | 402.9 | 216.7 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,004.5 | 2,691.0 | 1.86× faster |
| Output reuse: rint | 8 × 3, float64 | 382.4 | 205.6 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,465.0 | 3,468.5 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,088.5 | 2,190.5 | 1.87× faster |
| atleast 2d | 3 elements | 473.7 | 253.6 | 1.87× faster |
| bitwise xor | 1,024 elements | 750.7 | 401.8 | 1.87× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,327.5 | 710.0 | 1.87× faster |
| Arguments: empty like shape | 512 × 3, float64 | 444.2 | 237.5 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,847.5 | 2,591.5 | 1.87× faster |
| var | 3 elements | 8,696.0 | 4,635.6 | 1.88× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,265.3 | 1,735.3 | 1.88× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,352.0 | 717.0 | 1.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,351.0 | 714.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,222.5 | 11,729.5 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,047.0 | 2,133.5 | 1.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,856.5 | 2,030.5 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,353.5 | 712.5 | 1.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,354.0 | 711.0 | 1.90× faster |
| Array method: copy | 3 elements | 241.3 | 126.6 | 1.91× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,089.5 | 571.5 | 1.91× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,031.0 | 540.0 | 1.91× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 687.9 | 360.2 | 1.91× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.5 | 576.0 | 1.91× faster |
| Output reuse: floor | 8 × 3, float64 | 404.2 | 211.5 | 1.91× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,595.0 | 2,926.0 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,077.0 | 11,512.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,845.5 | 2,524.5 | 1.92× faster |
| invert | 1,024 elements | 575.2 | 299.5 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,325.0 | 2,248.0 | 1.92× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.0 | 575.0 | 1.93× faster |
| logical xor | 3 elements | 369.7 | 191.7 | 1.93× faster |
| Array method: flatten | 3 elements | 246.3 | 127.7 | 1.93× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,297.0 | 1,189.5 | 1.93× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,137.5 | 2,659.5 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,937.0 | 2,555.5 | 1.93× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,676.5 | 2,935.5 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,652.5 | 11,188.0 | 1.94× faster |
| rint | 3 elements | 361.5 | 186.6 | 1.94× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,222.5 | 631.0 | 1.94× faster |
| in-place floor divide | 1,024 elements | 2,287.0 | 1,179.0 | 1.94× faster |
| bitwise invert | 1,024 elements | 581.1 | 299.2 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 291.4 | 149.9 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,062.0 | 2,603.5 | 1.94× faster |
| array split | 1,024 elements | 5,506.1 | 2,831.9 | 1.94× faster |
| bitwise not | 1,024 elements | 582.6 | 299.6 | 1.94× faster |
| column stack | 1,024 elements | 2,581.7 | 1,323.4 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,206.0 | 2,152.5 | 1.95× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,183.0 | 2,140.5 | 1.95× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,766.7 | 2,437.2 | 1.96× faster |
| searchsorted | 1,024 elements | 13,589.8 | 6,945.3 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,212.5 | 11,351.5 | 1.96× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,304.5 | 1,177.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,216.0 | 11,344.5 | 1.96× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,034.6 | 13,292.6 | 1.96× faster |
| Array protocol: reversed | 1,024 int64 elements | 27,173.6 | 13,864.8 | 1.96× faster |
| operator.xor | 1,024 elements | 706.8 | 360.5 | 1.96× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,293.5 | 659.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,751.0 | 11,079.5 | 1.96× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.5 | 560.0 | 1.96× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,864.5 | 1,458.5 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,478.5 | 10,928.0 | 1.97× faster |
| sin out | 8 elements | 438.5 | 223.1 | 1.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,299.5 | 661.0 | 1.97× faster |
| Output reuse: concatenate | 8 × 3, float64 | 784.5 | 398.4 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,229.0 | 2,147.5 | 1.97× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,078.5 | 547.5 | 1.97× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,105.5 | 561.0 | 1.97× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,144.0 | 580.5 | 1.97× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,288.5 | 3,695.0 | 1.97× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,419.0 | 719.0 | 1.97× faster |
| integer operator.invert | 1,024 elements, int64 | 613.3 | 310.3 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,673.5 | 2,363.0 | 1.98× faster |
| Output reuse: sqrt | 8 × 3, float64 | 378.4 | 191.2 | 1.98× faster |
| Output reuse: divide | 8 × 3, float64 | 644.0 | 325.0 | 1.98× faster |
| fmin.different | 3 elements | 389.6 | 196.6 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.2 | 201.0 | 1.99× faster |
| 3D vector subtraction | pre-existing rows | 396.2 | 199.4 | 1.99× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,058.7 | 532.8 | 1.99× faster |
| expm1 | 3 elements | 377.0 | 189.5 | 1.99× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,789.2 | 5,923.5 | 1.99× faster |
| log1p | 3 elements | 380.4 | 191.1 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,307.0 | 1,661.0 | 1.99× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.0 | 200.1 | 1.99× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,008.5 | 505.5 | 2.00× faster |
| where(condition): 2d | 8 × 2 | 668.2 | 334.7 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,993.5 | 3,001.5 | 2.00× faster |
| 2D vector subtraction | pre-existing rows | 395.5 | 198.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,010.5 | 1,506.5 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,205.5 | 1,604.0 | 2.00× faster |
| divide | 3 elements | 357.0 | 178.6 | 2.00× faster |
| log10 | 3 elements | 383.4 | 191.8 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,215.5 | 2,106.5 | 2.00× faster |
| true divide | 3 elements | 357.7 | 178.7 | 2.00× faster |
| empty like | 1,024 elements | 315.5 | 157.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,349.5 | 2,670.5 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,791.0 | 1,891.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,038.5 | 3,008.5 | 2.01× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,115.0 | 2,547.5 | 2.01× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 856.0 | 426.0 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,238.5 | 1,611.5 | 2.01× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,119.0 | 556.5 | 2.01× faster |
| degrees | 3 elements | 328.6 | 163.4 | 2.01× faster |
| rad2deg | 3 elements | 328.5 | 163.3 | 2.01× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.5 | 547.0 | 2.01× faster |
| logical or | 3 elements | 381.1 | 189.4 | 2.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,304.0 | 647.5 | 2.01× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 722.5 | 358.6 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,787.0 | 10,805.0 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,507.0 | 1,739.0 | 2.02× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 872.5 | 432.0 | 2.02× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,102.0 | 544.0 | 2.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,660.0 | 2,298.0 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,325.0 | 1,637.0 | 2.03× faster |
| Output reuse: ceil | 8 × 3, float64 | 417.9 | 205.7 | 2.03× faster |
| log2 | 3 elements | 377.2 | 185.6 | 2.03× faster |
| Output reuse: add | 8 × 3, float64 | 655.2 | 322.0 | 2.03× faster |
| arctan2 | 3 elements | 400.4 | 196.7 | 2.04× faster |
| absolute | 1,024 elements | 601.3 | 295.1 | 2.04× faster |
| arcsin | 3 elements | 374.5 | 183.6 | 2.04× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,093.5 | 536.0 | 2.04× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,237.0 | 606.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,733.5 | 1,829.0 | 2.04× faster |
| log | 3 elements | 372.0 | 182.1 | 2.04× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 753.2 | 368.4 | 2.04× faster |
| Array method: copy | 1,024 elements | 394.5 | 192.8 | 2.05× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,164.5 | 569.0 | 2.05× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,330.3 | 6,017.4 | 2.05× faster |
| exp | 3 elements | 373.9 | 182.4 | 2.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 916.5 | 447.0 | 2.05× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,118.0 | 545.0 | 2.05× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,283.5 | 625.5 | 2.05× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,229.5 | 599.0 | 2.05× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 754.9 | 367.3 | 2.06× faster |
| radians | 3 elements | 328.1 | 159.4 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,313.0 | 2,578.0 | 2.06× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.5 | 582.5 | 2.06× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,238.5 | 599.5 | 2.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,423.0 | 1,656.0 | 2.07× faster |
| arctan | 3 elements | 374.9 | 181.2 | 2.07× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,240.5 | 599.5 | 2.07× faster |
| split | 1,024 elements | 6,143.6 | 2,967.2 | 2.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,849.5 | 892.5 | 2.07× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 755.8 | 364.7 | 2.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,102.0 | 1,495.5 | 2.07× faster |
| deg2rad | 3 elements | 333.5 | 160.7 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 822.0 | 396.0 | 2.08× faster |
| cumprod | 1,024 elements | 5,277.3 | 2,540.4 | 2.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,350.5 | 5,944.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,570.5 | 2,199.5 | 2.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,898.0 | 3,319.0 | 2.08× faster |
| prod | 1,024 elements | 2,378.9 | 1,144.1 | 2.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,350.0 | 3,530.0 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 870.0 | 417.5 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,385.0 | 1,624.0 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,219.5 | 585.0 | 2.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,790.0 | 3,256.5 | 2.09× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,088.0 | 521.5 | 2.09× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,302.0 | 624.0 | 2.09× faster |
| Output reuse: signbit | 8 × 3, float64 | 381.6 | 182.8 | 2.09× faster |
| Output reuse: subtract | 8 × 3, float64 | 656.1 | 313.6 | 2.09× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 891.0 | 425.5 | 2.09× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,788.0 | 3,241.5 | 2.09× faster |
| Output reuse: multiply | 8 × 3, float64 | 657.6 | 313.9 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,654.0 | 1,744.0 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,531.5 | 2,640.0 | 2.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,408.5 | 672.0 | 2.10× faster |
| Output reuse: sign | 8 × 3, float64 | 412.5 | 196.8 | 2.10× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,214.5 | 1,533.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,253.0 | 1,550.0 | 2.10× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,098.0 | 1,475.0 | 2.10× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,039.0 | 970.0 | 2.10× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,169.5 | 556.0 | 2.10× faster |
| isneginf | 1,024 elements | 1,727.4 | 820.6 | 2.11× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,086.5 | 516.0 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,175.5 | 557.5 | 2.11× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,633.5 | 2,196.5 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,239.5 | 1,534.0 | 2.11× faster |
| integer operator.greater | 3 elements, int64 | 436.1 | 206.5 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,312.0 | 621.0 | 2.11× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,652.5 | 2,667.5 | 2.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,609.5 | 2,175.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,201.0 | 566.5 | 2.12× faster |
| operator.divmod | 3 elements | 999.9 | 470.9 | 2.12× faster |
| not equal | 3 elements | 376.9 | 177.3 | 2.13× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,297.5 | 610.0 | 2.13× faster |
| Output reuse: maximum | 8 × 3, float64 | 665.0 | 312.3 | 2.13× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,260.5 | 591.5 | 2.13× faster |
| integer operator.greater equal | 3 elements, int64 | 436.3 | 204.6 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,062.0 | 497.5 | 2.13× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,386.9 | 1,118.0 | 2.13× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,914.2 | 2,301.1 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,258.0 | 589.0 | 2.14× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,957.5 | 2,316.0 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 384.7 | 179.6 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,248.5 | 582.0 | 2.15× faster |
| Output reuse: minimum | 8 × 3, float64 | 669.0 | 311.8 | 2.15× faster |
| squared distance | 1,024 elements | 1,633.1 | 761.0 | 2.15× faster |
| integer divmod | 3 elements, int64 | 961.1 | 447.8 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,837.0 | 2,253.5 | 2.15× faster |
| isinf | 3 elements | 377.8 | 175.3 | 2.16× faster |
| integer mod | 3 elements, int64 | 385.0 | 178.4 | 2.16× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,557.5 | 2,111.5 | 2.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,306.0 | 605.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,049.0 | 2,802.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,079.0 | 2,814.5 | 2.16× faster |
| integer remainder | 3 elements, int64 | 385.2 | 178.1 | 2.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,308.5 | 603.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,856.5 | 2,237.5 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,836.0 | 1,767.0 | 2.17× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 726.0 | 334.0 | 2.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,122.0 | 1,434.5 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,313.0 | 7,953.0 | 2.18× faster |
| Array method: astype | 3 elements | 316.8 | 145.4 | 2.18× faster |
| signbit | 3 elements | 366.4 | 167.9 | 2.18× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,094.0 | 501.0 | 2.18× faster |
| where(condition): 1d | 512 elements | 1,458.8 | 667.3 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,777.5 | 11,332.5 | 2.19× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,263.5 | 577.0 | 2.19× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,249.0 | 1,482.0 | 2.19× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,326.5 | 605.0 | 2.19× faster |
| Output reuse: isfinite | 8 × 3, float64 | 404.5 | 184.2 | 2.20× faster |
| integer power | 3 elements, int64 | 365.0 | 166.2 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,874.0 | 2,218.5 | 2.20× faster |
| array split | 3 elements | 4,878.3 | 2,220.3 | 2.20× faster |
| copy | 3 elements | 428.9 | 195.2 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,376.5 | 1,532.0 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,191.5 | 539.5 | 2.21× faster |
| right shift | 3 elements | 365.8 | 165.6 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,882.0 | 2,207.5 | 2.21× faster |
| integer pow | 3 elements, int64 | 366.2 | 165.5 | 2.21× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,306.5 | 590.0 | 2.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,385.5 | 625.5 | 2.22× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,306.0 | 589.5 | 2.22× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,315.0 | 593.5 | 2.22× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,120.0 | 1,407.3 | 2.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,348.0 | 608.0 | 2.22× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.5 | 499.0 | 2.22× faster |
| arange | 3 elements | 365.6 | 164.7 | 2.22× faster |
| Output reuse: isnan | 8 × 3, float64 | 402.7 | 181.0 | 2.22× faster |
| linspace: dtype=int64 | 512 samples | 6,812.8 | 3,061.8 | 2.23× faster |
| Output reuse: isinf | 8 × 3, float64 | 398.9 | 179.2 | 2.23× faster |
| sqrt out | 8 elements | 380.4 | 170.8 | 2.23× faster |
| integer less | 3 elements, int64 | 365.9 | 164.1 | 2.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,793.0 | 1,699.0 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,230.0 | 550.5 | 2.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 3,512.5 | 1,570.5 | 2.24× faster |
| integer equal | 3 elements, int64 | 366.2 | 163.5 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,666.0 | 8,330.5 | 2.24× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,324.5 | 591.0 | 2.24× faster |
| integer less equal | 3 elements, int64 | 368.0 | 164.2 | 2.24× faster |
| bitwise xor | 3 elements | 367.1 | 163.7 | 2.24× faster |
| isnan | 3 elements | 375.9 | 167.5 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,935.5 | 1,307.5 | 2.25× faster |
| integer not equal | 3 elements, int64 | 365.4 | 162.7 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 3,173.0 | 1,412.5 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,877.5 | 1,726.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,749.0 | 1,668.5 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,323.0 | 588.5 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 716.0 | 318.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,930.0 | 2,189.5 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,346.5 | 1,486.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,805.0 | 801.5 | 2.25× faster |
| integer greater | 3 elements, int64 | 367.0 | 162.9 | 2.25× faster |
| isfinite | 3 elements | 377.4 | 167.5 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,851.5 | 1,708.5 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,851.0 | 2,149.0 | 2.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,909.0 | 845.0 | 2.26× faster |
| hypot | 3 elements | 376.2 | 166.2 | 2.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,251.0 | 1,436.0 | 2.26× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,316.0 | 581.0 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 2,380.0 | 1,050.5 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,744.0 | 8,271.0 | 2.27× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,397.5 | 616.0 | 2.27× faster |
| left shift | 3 elements | 372.2 | 164.0 | 2.27× faster |
| bitwise and | 3 elements | 366.9 | 161.6 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,164.5 | 1,392.5 | 2.27× faster |
| bitwise or | 3 elements | 367.3 | 161.6 | 2.27× faster |
| Output reuse: right shift | 8 × 3, int64 | 761.5 | 335.0 | 2.27× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,218.5 | 536.0 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,007.0 | 2,201.0 | 2.27× faster |
| Output reuse: abs | 8 × 3, float64 | 389.8 | 171.3 | 2.28× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,935.5 | 2,168.5 | 2.28× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,623.2 | 2,469.2 | 2.28× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,922.0 | 1,721.5 | 2.28× faster |
| copy | 1,024 elements | 631.2 | 276.5 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,260.0 | 551.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,048.5 | 11,388.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,328.5 | 580.5 | 2.29× faster |
| Output reuse: positive | 8 × 3, float64 | 389.6 | 170.1 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,997.0 | 1,308.0 | 2.29× faster |
| Arguments: interp period | 512 elements | 17,073.9 | 7,442.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,035.0 | 7,855.5 | 2.30× faster |
| integer greater equal | 3 elements, int64 | 376.6 | 164.0 | 2.30× faster |
| Array protocol: pickle | 3 int64 elements | 4,199.4 | 1,827.5 | 2.30× faster |
| split | 3 elements | 5,397.3 | 2,344.3 | 2.30× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,381.5 | 1,033.4 | 2.30× faster |
| Output reuse: invert | 8 × 3, int64 | 385.5 | 167.2 | 2.31× faster |
| less | 3 elements | 378.5 | 164.1 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,224.5 | 2,265.0 | 2.31× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,162.8 | 1,369.3 | 2.31× faster |
| Array method: flatten | 1,024 elements | 432.7 | 187.1 | 2.31× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 732.0 | 316.5 | 2.31× faster |
| equal | 3 elements | 379.2 | 163.9 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,971.0 | 2,143.0 | 2.32× faster |
| all | 1,024 elements | 2,038.1 | 878.2 | 2.32× faster |
| Output reuse: round | 8 × 3, float64 | 919.6 | 396.1 | 2.32× faster |
| 3D vector component-wise division | pre-existing rows | 386.0 | 166.1 | 2.32× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,013.6 | 1,726.9 | 2.32× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,198.5 | 2,226.5 | 2.33× faster |
| integer add | 3 elements, int64 | 363.6 | 155.7 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,231.0 | 10,791.0 | 2.34× faster |
| greater | 3 elements | 384.0 | 164.2 | 2.34× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,786.0 | 1,189.0 | 2.34× faster |
| integer subtract | 3 elements, int64 | 362.4 | 154.5 | 2.35× faster |
| 2D vector component-wise division | pre-existing rows | 385.7 | 164.4 | 2.35× faster |
| minimum | 3 elements | 380.8 | 162.1 | 2.35× faster |
| tan | 3 elements | 342.4 | 145.7 | 2.35× faster |
| integer multiply | 3 elements, int64 | 364.1 | 154.8 | 2.35× faster |
| cos | 3 elements | 341.8 | 145.3 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,811.0 | 2,044.0 | 2.35× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,835.6 | 2,476.9 | 2.36× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 693.5 | 294.0 | 2.36× faster |
| unique: return counts | 512 elements | 12,199.1 | 5,166.7 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,390.0 | 10,741.5 | 2.36× faster |
| copysign | 1,024 elements | 1,261.9 | 533.6 | 2.36× faster |
| integer operator.remainder | 3 elements, int64 | 406.5 | 171.7 | 2.37× faster |
| floor | 3 elements | 357.3 | 150.9 | 2.37× faster |
| sin | 3 elements | 341.5 | 144.1 | 2.37× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,081.5 | 1,720.0 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,010.5 | 3,374.0 | 2.37× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,882.5 | 1,213.0 | 2.38× faster |
| Output reuse: fabs | 8 × 3, float64 | 402.3 | 169.2 | 2.38× faster |
| Output reuse: negative | 8 × 3, float64 | 407.3 | 171.1 | 2.38× faster |
| ceil | 3 elements | 350.9 | 147.4 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,284.5 | 539.5 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,312.0 | 550.5 | 2.38× faster |
| integer operator.power | 3 elements, int64 | 385.9 | 161.6 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,936.0 | 1,226.5 | 2.39× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 840.0 | 350.5 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,229.5 | 513.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,059.0 | 2,110.5 | 2.40× faster |
| maximum | 3 elements | 386.5 | 160.9 | 2.40× faster |
| vstack | 1,024 elements | 2,282.7 | 950.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,889.0 | 3,277.5 | 2.41× faster |
| shape | 3 elements | 202.6 | 84.1 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,528.0 | 2,294.5 | 2.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,870.0 | 776.0 | 2.41× faster |
| nonzero | 3 elements | 505.4 | 209.7 | 2.41× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 758.0 | 314.5 | 2.41× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,395.7 | 578.5 | 2.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,318.5 | 546.5 | 2.41× faster |
| result type | 1,024 elements | 183.4 | 76.0 | 2.41× faster |
| result type | 3 elements | 183.5 | 76.0 | 2.41× faster |
| Output reuse: left shift | 8 × 3, int64 | 791.3 | 327.7 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,550.5 | 2,297.0 | 2.42× faster |
| logical and | 3 elements | 381.6 | 157.9 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,375.0 | 2,219.0 | 2.42× faster |
| linspace: dtype=float64 | 512 samples | 5,541.5 | 2,287.6 | 2.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,996.5 | 1,236.5 | 2.42× faster |
| less equal | 3 elements | 398.4 | 164.3 | 2.42× faster |
| arccos | 3 elements | 336.6 | 138.5 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,593.5 | 1,888.5 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 741.0 | 304.5 | 2.43× faster |
| shape | 1,024 elements | 203.3 | 83.5 | 2.43× faster |
| transpose | 1 × 3 | 363.7 | 149.3 | 2.44× faster |
| Output reuse: vecdot | 8 × 3, float64 | 926.1 | 379.4 | 2.44× faster |
| greater equal | 3 elements | 399.6 | 163.7 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,405.0 | 1,394.0 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 751.0 | 307.0 | 2.45× faster |
| transpose | 16 × 64 | 370.1 | 151.1 | 2.45× faster |
| integer pow | 1,024 elements, int64 | 2,367.5 | 966.5 | 2.45× faster |
| integer power | 1,024 elements, int64 | 2,369.4 | 966.4 | 2.45× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 925.0 | 376.8 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,453.0 | 2,219.5 | 2.46× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,302.5 | 529.0 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,145.0 | 9,799.5 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,670.0 | 2,299.5 | 2.47× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,604.5 | 1,865.5 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,368.0 | 553.5 | 2.47× faster |
| isscalar | 1,024 elements | 674.6 | 272.6 | 2.47× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,334.0 | 539.0 | 2.47× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 684.5 | 276.0 | 2.48× faster |
| isscalar | 3 elements | 675.3 | 271.8 | 2.48× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,065.4 | 1,233.7 | 2.48× faster |
| operator.floordiv | 3 elements | 432.1 | 173.7 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,248.0 | 501.5 | 2.49× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,031.0 | 1,619.0 | 2.49× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,090.5 | 1,240.0 | 2.49× faster |
| Output reuse: hypot | 8 × 3, float64 | 823.0 | 330.2 | 2.49× faster |
| operator.right shift | 3 elements | 395.3 | 158.6 | 2.49× faster |
| integer operator.not equal | 3 elements, int64 | 410.7 | 164.6 | 2.50× faster |
| integer operator.power | 1,024 elements, int64 | 2,399.5 | 960.6 | 2.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,919.0 | 3,169.0 | 2.50× faster |
| unravel index | 3 elements | 788.6 | 315.4 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,917.5 | 1,566.5 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,949.5 | 1,577.5 | 2.50× faster |
| bitwise invert | 3 elements | 329.8 | 131.7 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,399.0 | 558.0 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,050.0 | 2,411.0 | 2.51× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 724.0 | 288.5 | 2.51× faster |
| Output reuse: take | 512 × 3, float64 | 3,533.4 | 1,407.6 | 2.51× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,573.5 | 1,821.5 | 2.51× faster |
| integer operator.less | 3 elements, int64 | 393.7 | 156.6 | 2.51× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,051.5 | 1,213.5 | 2.51× faster |
| where(condition): 2d | 512 × 2 | 5,492.5 | 2,183.4 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,977.5 | 9,528.0 | 2.52× faster |
| operator.xor | 3 elements | 399.1 | 158.4 | 2.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,773.5 | 5,054.5 | 2.53× faster |
| invert | 3 elements | 333.1 | 131.7 | 2.53× faster |
| bitwise not | 3 elements | 333.2 | 131.7 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,399.5 | 9,247.5 | 2.53× faster |
| integer positive | 3 elements, int64 | 332.3 | 131.2 | 2.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,364.0 | 538.5 | 2.53× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,334.0 | 526.0 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,347.5 | 531.0 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,670.5 | 9,317.0 | 2.54× faster |
| sign | 3 elements | 341.6 | 134.4 | 2.54× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,105.9 | 827.9 | 2.54× faster |
| integer operator.less equal | 3 elements, int64 | 398.9 | 156.7 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 662.5 | 260.0 | 2.55× faster |
| interp.unordered | 3 elements | 792.1 | 310.8 | 2.55× faster |
| integer operator.bitwise or | 3 elements, int64 | 397.7 | 155.9 | 2.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,391.0 | 545.0 | 2.55× faster |
| where | 1,024 elements | 1,711.7 | 669.8 | 2.56× faster |
| integer operator.bitwise and | 3 elements, int64 | 397.9 | 155.5 | 2.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 662.5 | 258.5 | 2.56× faster |
| divmod | 3 elements | 982.9 | 383.3 | 2.56× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,005.5 | 1,561.5 | 2.57× faster |
| positive | 3 elements | 336.1 | 131.0 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 653.0 | 254.5 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,355.5 | 527.5 | 2.57× faster |
| logical not | 3 elements | 338.8 | 131.8 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,949.0 | 1,146.5 | 2.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,320.5 | 1,678.5 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,294.5 | 501.5 | 2.58× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,322.0 | 512.0 | 2.58× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,367.0 | 528.5 | 2.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,445.0 | 558.0 | 2.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,432.5 | 552.5 | 2.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,338.0 | 515.0 | 2.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,339.0 | 515.0 | 2.60× faster |
| interp | 3 elements | 793.1 | 304.9 | 2.60× faster |
| integer minimum | 3 elements, int64 | 373.2 | 143.4 | 2.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,716.5 | 1,428.0 | 2.60× faster |
| Arguments: unique equal nan | 512 elements | 10,790.6 | 4,143.7 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,334.0 | 1,280.0 | 2.60× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 937.1 | 359.6 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,227.5 | 1,237.5 | 2.61× faster |
| integer abs | 3 elements, int64 | 334.2 | 128.0 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,256.0 | 481.0 | 2.61× faster |
| diff | 1,024 elements | 2,383.4 | 912.3 | 2.61× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,697.0 | 1,413.0 | 2.62× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,293.5 | 1,258.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,721.5 | 1,421.0 | 2.62× faster |
| repeat | 1,024 elements | 2,871.0 | 1,095.4 | 2.62× faster |
| matmul | 1,024 elements | 873.2 | 333.0 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,315.5 | 501.5 | 2.62× faster |
| reshape | 1,024 elements | 673.7 | 256.8 | 2.62× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,445.0 | 550.5 | 2.62× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 594.7 | 226.5 | 2.63× faster |
| integer absolute | 3 elements, int64 | 335.6 | 127.8 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,344.0 | 510.5 | 2.63× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,960.3 | 744.4 | 2.63× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,439.0 | 546.0 | 2.64× faster |
| integer maximum | 3 elements, int64 | 372.7 | 141.4 | 2.64× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,376.5 | 522.0 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,350.5 | 512.0 | 2.64× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,341.0 | 1,645.5 | 2.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,651.5 | 2,141.5 | 2.64× faster |
| integer operator.subtract | 3 elements, int64 | 393.4 | 149.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,134.5 | 2,698.0 | 2.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,801.5 | 2,948.5 | 2.65× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 871.0 | 329.0 | 2.65× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,445.5 | 545.5 | 2.65× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,383.5 | 522.0 | 2.65× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 398.2 | 150.0 | 2.65× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 742.3 | 279.6 | 2.65× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,338.0 | 503.0 | 2.66× faster |
| frombuffer.offset | 1,024 elements | 479.7 | 180.1 | 2.66× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,486.5 | 558.0 | 2.66× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 722.5 | 271.0 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,356.5 | 1,633.0 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,359.0 | 1,632.5 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,803.0 | 2,921.0 | 2.67× faster |
| integer negative | 3 elements, int64 | 354.9 | 132.8 | 2.67× faster |
| random.rand | 3 elements | 531.8 | 198.9 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,374.5 | 514.0 | 2.67× faster |
| integer operator.add | 3 elements, int64 | 396.0 | 147.9 | 2.68× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,442.0 | 1,657.5 | 2.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,757.0 | 1,401.0 | 2.68× faster |
| integer operator.equal | 3 elements, int64 | 535.4 | 199.6 | 2.68× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,714.0 | 5,477.5 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,770.5 | 1,403.5 | 2.69× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,704.5 | 2,121.5 | 2.69× faster |
| integer operator.multiply | 3 elements, int64 | 394.5 | 146.7 | 2.69× faster |
| fromiter | 1,024 elements | 38,558.6 | 14,338.5 | 2.69× faster |
| argwhere | 1,024 elements | 5,059.0 | 1,875.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,528.5 | 1,306.5 | 2.70× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,133.0 | 2,640.0 | 2.70× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,008.9 | 4,441.8 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,409.5 | 1,261.0 | 2.70× faster |
| frombuffer.offset | 3 elements | 490.3 | 181.3 | 2.70× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 725.0 | 268.0 | 2.71× faster |
| Arguments: tobytes order | 8 × 3, float64 | 408.3 | 150.8 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,776.0 | 1,392.0 | 2.71× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,349.0 | 1,234.5 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,863.0 | 1,422.0 | 2.72× faster |
| linspace: dtype=bool | 512 samples | 6,072.1 | 2,234.9 | 2.72× faster |
| operator.left shift | 3 elements | 429.5 | 158.0 | 2.72× faster |
| count nonzero | 3 elements | 268.8 | 98.8 | 2.72× faster |
| fliplr | 1,024 elements | 350.5 | 128.8 | 2.72× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,349.5 | 495.5 | 2.72× faster |
| sqrt | 3 elements | 328.2 | 120.5 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,354.5 | 497.0 | 2.73× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,450.1 | 532.0 | 2.73× faster |
| dot | 1,024 elements | 638.7 | 234.2 | 2.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,842.0 | 1,039.5 | 2.73× faster |
| around.decimals | 3 elements | 2,317.8 | 847.1 | 2.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,225.5 | 1,178.5 | 2.74× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,302.5 | 473.5 | 2.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,416.5 | 1,241.5 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,325.5 | 480.5 | 2.76× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,443.0 | 523.0 | 2.76× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,522.5 | 5,580.5 | 2.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,221.5 | 1,158.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,466.0 | 1,603.0 | 2.79× faster |
| column stack | 3 elements | 1,601.7 | 574.2 | 2.79× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,505.8 | 539.6 | 2.79× faster |
| fliplr | 3 elements | 346.8 | 123.8 | 2.80× faster |
| round.decimals | 3 elements | 2,368.6 | 845.1 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,961.0 | 1,413.0 | 2.80× faster |
| sort | 3 elements, non-monotonic | 789.0 | 280.5 | 2.81× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,499.4 | 532.5 | 2.82× faster |
| in-place mod | 3 elements | 1,031.5 | 366.0 | 2.82× faster |
| negative | 3 elements | 344.5 | 122.0 | 2.82× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,403.5 | 494.0 | 2.84× faster |
| integer divide | 3 elements, int64 | 839.0 | 294.2 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,323.0 | 463.5 | 2.85× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,571.0 | 1,251.0 | 2.85× faster |
| vstack | 3 elements | 1,777.4 | 622.6 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,206.5 | 2,173.0 | 2.86× faster |
| 3D vector absolute value | pre-existing rows | 346.6 | 121.3 | 2.86× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,519.7 | 530.7 | 2.86× faster |
| 2D vector absolute value | pre-existing rows | 346.5 | 120.9 | 2.87× faster |
| Arguments: index range | 512 × 3, float64 | 26,877.5 | 9,368.0 | 2.87× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,367.0 | 1,522.0 | 2.87× faster |
| integer true divide | 3 elements, int64 | 844.9 | 294.2 | 2.87× faster |
| distance | 1,024 elements | 2,327.9 | 808.7 | 2.88× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,311.5 | 1,494.5 | 2.88× faster |
| ones | 1,024 elements | 1,086.5 | 376.6 | 2.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,398.5 | 2,216.5 | 2.89× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,965.0 | 5,176.5 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,314.0 | 1,492.0 | 2.89× faster |
| Array protocol: iter | 1,024 int64 elements | 29,669.5 | 10,254.3 | 2.89× faster |
| diag | 3 elements | 1,006.1 | 347.6 | 2.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,719.0 | 4,390.0 | 2.90× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,864.1 | 641.9 | 2.90× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,584.0 | 1,233.5 | 2.91× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,436.5 | 493.5 | 2.91× faster |
| flatnonzero | 3 elements | 887.5 | 303.3 | 2.93× faster |
| integer operator.invert | 3 elements, int64 | 394.2 | 134.3 | 2.94× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,445.7 | 492.2 | 2.94× faster |
| stack | 1,024 elements | 2,633.3 | 892.7 | 2.95× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,913.0 | 1,323.5 | 2.96× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,806.5 | 5,339.0 | 2.96× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,430.0 | 483.0 | 2.96× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,447.0 | 1,161.0 | 2.97× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 597.6 | 201.2 | 2.97× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 732.5 | 246.5 | 2.97× faster |
| reshape | 3 elements | 684.7 | 230.2 | 2.97× faster |
| isposinf | 1,024 elements | 2,170.9 | 727.3 | 2.98× faster |
| Output reuse: radians | 512 × 3, float64 | 2,397.6 | 803.1 | 2.99× faster |
| integer positive | 1,024 elements, int64 | 593.7 | 198.7 | 2.99× faster |
| linspace: retstep=True | 512 samples | 5,103.6 | 1,706.2 | 2.99× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,491.0 | 1,499.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,393.0 | 464.5 | 3.00× faster |
| Output reuse: clip | 8 × 3, float64 | 1,869.3 | 621.3 | 3.01× faster |
| broadcast arrays | 3 elements | 1,076.0 | 357.6 | 3.01× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,362.0 | 452.5 | 3.01× faster |
| 2D vector unary plus | pre-existing rows | 374.5 | 124.3 | 3.01× faster |
| inner | 1,024 elements | 877.8 | 291.1 | 3.02× faster |
| broadcast arrays | 1,024 elements | 1,078.7 | 357.1 | 3.02× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,369.2 | 1,777.0 | 3.02× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,635.0 | 1,532.0 | 3.03× faster |
| integer operator.positive | 3 elements, int64 | 399.1 | 131.9 | 3.03× faster |
| diag | 32 elements | 1,341.5 | 443.2 | 3.03× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,270.0 | 419.4 | 3.03× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,194.8 | 723.2 | 3.03× faster |
| array equiv | 3 elements | 1,482.7 | 488.0 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,741.0 | 1,559.0 | 3.04× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,421.5 | 466.5 | 3.05× faster |
| Output reuse: stack | 8 × 3, float64 | 2,204.4 | 723.2 | 3.05× faster |
| integer operator.absolute | 3 elements, int64 | 400.2 | 131.0 | 3.05× faster |
| bool | scalar 3 | 255.7 | 83.5 | 3.06× faster |
| integer operator.negative | 3 elements, int64 | 408.8 | 133.0 | 3.07× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,065.0 | 1,322.5 | 3.07× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,439.5 | 468.0 | 3.08× faster |
| integer operator.true divide | 3 elements, int64 | 862.0 | 279.8 | 3.08× faster |
| bool | scalar 1,024 | 255.6 | 82.9 | 3.08× faster |
| eye | 2 × 2 | 1,022.2 | 330.9 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,340.5 | 433.5 | 3.09× faster |
| nanmax | 1,024 elements, finite/NaN | 2,764.9 | 893.3 | 3.10× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,442.0 | 4,019.5 | 3.10× faster |
| diff | 3 elements | 1,682.6 | 543.2 | 3.10× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,154.0 | 1,339.5 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,534.0 | 3,717.5 | 3.10× faster |
| in-place bitwise or | 1,024 elements | 1,248.0 | 402.0 | 3.10× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,379.5 | 3,962.5 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,617.5 | 1,477.5 | 3.13× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,166.0 | 1,332.5 | 3.13× faster |
| squared length | 1,024 elements | 716.7 | 229.1 | 3.13× faster |
| operator.matmul | 1,024 elements | 929.0 | 296.6 | 3.13× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,816.0 | 1,536.0 | 3.14× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,001.0 | 1,275.5 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,555.0 | 3,683.0 | 3.14× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,173.5 | 374.0 | 3.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,012.0 | 1,278.0 | 3.14× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,066.7 | 2,248.0 | 3.14× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,375.5 | 437.0 | 3.15× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,445.0 | 3,945.0 | 3.15× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 359.5 | 113.8 | 3.16× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,219.4 | 3,232.0 | 3.16× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,087.0 | 1,292.0 | 3.16× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,224.0 | 1,017.7 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,998.0 | 1,260.0 | 3.17× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,907.2 | 600.9 | 3.17× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,219.2 | 698.9 | 3.18× faster |
| array equal | 3 elements | 1,265.1 | 397.8 | 3.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,483.0 | 3,925.0 | 3.18× faster |
| Array method: max | 3 elements | 592.6 | 186.3 | 3.18× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,553.0 | 1,431.0 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,571.5 | 3,634.5 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,170.0 | 1,621.0 | 3.19× faster |
| 3D vector unary plus | pre-existing rows | 395.9 | 124.1 | 3.19× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,383.0 | 433.5 | 3.19× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,565.5 | 1,430.5 | 3.19× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,214.5 | 380.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,606.0 | 3,628.0 | 3.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,056.5 | 1,267.5 | 3.20× faster |
| trace | 32 × 32 | 989.0 | 309.0 | 3.20× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,174.5 | 1,303.0 | 3.20× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,144.5 | 1,293.5 | 3.20× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,238.8 | 698.0 | 3.21× faster |
| Array method: prod | 3 elements | 637.4 | 198.7 | 3.21× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,140.0 | 1,290.0 | 3.21× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,117.3 | 347.6 | 3.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,969.2 | 612.3 | 3.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,430.0 | 1,376.5 | 3.22× faster |
| radians | 1,024 elements | 1,735.2 | 538.9 | 3.22× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,406.5 | 436.0 | 3.23× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 670.6 | 207.5 | 3.23× faster |
| ones like | 1,024 elements | 1,343.5 | 415.7 | 3.23× faster |
| in-place floor divide | 3 elements | 1,058.0 | 327.0 | 3.24× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,877.4 | 889.3 | 3.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,641.0 | 1,433.5 | 3.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,613.5 | 1,424.0 | 3.24× faster |
| deg2rad | 1,024 elements | 1,754.7 | 539.0 | 3.26× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,405.5 | 1,351.5 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,873.5 | 3,332.0 | 3.26× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,653.0 | 1,424.5 | 3.27× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,446.0 | 1,360.0 | 3.27× faster |
| outer | 1,024 elements | 11,370.7 | 3,477.5 | 3.27× faster |
| full | 1,024 elements | 964.9 | 294.8 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,180.5 | 1,582.0 | 3.27× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,927.5 | 1,199.0 | 3.28× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,436.5 | 438.5 | 3.28× faster |
| Output reuse: fmax | 8 × 3, float64 | 672.0 | 205.1 | 3.28× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,887.2 | 575.9 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,914.0 | 3,635.5 | 3.28× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,690.0 | 1,430.5 | 3.28× faster |
| Output reuse: fmin | 8 × 3, float64 | 676.2 | 206.2 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,975.5 | 3,649.0 | 3.28× faster |
| Array protocol: contains | 1,024 int64 elements | 1,872.5 | 570.3 | 3.28× faster |
| Arguments: searchsorted right | 512 elements | 1,003.5 | 305.0 | 3.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,448.5 | 1,352.0 | 3.29× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,930.5 | 887.7 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,908.0 | 3,603.5 | 3.30× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,652.0 | 1,406.5 | 3.31× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 854.5 | 258.0 | 3.31× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,129.5 | 3,360.0 | 3.31× faster |
| eye | 32 × 32 | 1,455.8 | 439.5 | 3.31× faster |
| moveaxis | 1 × 3 | 2,086.9 | 629.5 | 3.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,404.5 | 423.5 | 3.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,615.0 | 1,391.5 | 3.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,369.5 | 412.5 | 3.32× faster |
| cumsum | 1,024 elements | 3,893.4 | 1,172.5 | 3.32× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,014.0 | 606.0 | 3.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,018.0 | 3,307.5 | 3.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,587.5 | 1,375.5 | 3.34× faster |
| full like | 1,024 elements | 1,136.8 | 340.8 | 3.34× faster |
| moveaxis | 16 × 64 | 2,110.6 | 631.4 | 3.34× faster |
| Array method: any | 3 elements | 1,114.0 | 332.8 | 3.35× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 699.8 | 209.0 | 3.35× faster |
| Output reuse: argmin | 8 × 3, float64 | 880.8 | 262.7 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,413.0 | 3,399.0 | 3.36× faster |
| trace | 1 × 3 | 975.7 | 290.2 | 3.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,111.0 | 3,590.5 | 3.37× faster |
| absolute | 3 elements | 408.0 | 120.8 | 3.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,360.5 | 3,953.5 | 3.38× faster |
| Output reuse: positive | 512 × 3, float64 | 1,009.1 | 298.5 | 3.38× faster |
| nanmin | 1,024 elements, finite/NaN | 2,732.3 | 807.0 | 3.39× faster |
| Array method: sum | 1,024 elements | 827.3 | 244.2 | 3.39× faster |
| integer operator.positive | 1,024 elements, int64 | 672.0 | 198.0 | 3.39× faster |
| Output reuse: argmax | 8 × 3, float64 | 895.1 | 263.7 | 3.39× faster |
| 3D vector negation | pre-existing rows | 389.1 | 114.5 | 3.40× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,450.6 | 719.3 | 3.41× faster |
| Output reuse: not equal | 8 × 3, float64 | 652.8 | 191.2 | 3.41× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,407.4 | 702.1 | 3.43× faster |
| Output reuse: copysign | 8 × 3, float64 | 642.6 | 186.9 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,130.0 | 3,237.0 | 3.44× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,010.4 | 1,745.0 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,673.5 | 3,387.5 | 3.45× faster |
| 2D vector negation | pre-existing rows | 393.1 | 113.7 | 3.46× faster |
| Output reuse: equal | 8 × 3, float64 | 656.9 | 189.9 | 3.46× faster |
| Output reuse: less equal | 8 × 3, float64 | 653.3 | 188.7 | 3.46× faster |
| expand dims | 3 elements | 1,241.1 | 357.7 | 3.47× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,666.5 | 3,931.0 | 3.48× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,306.0 | 1,238.0 | 3.48× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,171.0 | 336.0 | 3.49× faster |
| rollaxis | 1 × 3 | 608.9 | 174.5 | 3.49× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,353.0 | 1,246.0 | 3.49× faster |
| Output reuse: less | 8 × 3, float64 | 653.3 | 187.0 | 3.49× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,528.0 | 3,870.0 | 3.50× faster |
| rollaxis | 16 × 64 | 610.0 | 174.3 | 3.50× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,686.2 | 1,051.1 | 3.51× faster |
| Arguments: index range | 8 × 3, float64 | 2,217.5 | 632.3 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,552.5 | 3,864.0 | 3.51× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,004.5 | 3,137.0 | 3.51× faster |
| take | 3 elements | 874.2 | 248.8 | 3.51× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,415.0 | 1,255.5 | 3.52× faster |
| hstack | 1,024 elements | 1,925.2 | 547.4 | 3.52× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,622.5 | 1,028.7 | 3.52× faster |
| cross | 1,024 × 3 | 22,581.7 | 6,402.9 | 3.53× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,422.0 | 403.0 | 3.53× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,211.6 | 909.4 | 3.53× faster |
| Output reuse: greater equal | 8 × 3, float64 | 650.8 | 184.2 | 3.53× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,195.0 | 338.0 | 3.54× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,009.4 | 568.0 | 3.54× faster |
| Output reuse: greater | 8 × 3, float64 | 666.5 | 188.3 | 3.54× faster |
| expand dims | 1,024 elements | 1,270.8 | 358.0 | 3.55× faster |
| abs | 3 elements | 430.1 | 120.9 | 3.56× faster |
| Array method: min | 3 elements | 591.0 | 165.9 | 3.56× faster |
| ix  | 1,024 elements | 1,912.2 | 536.6 | 3.56× faster |
| linspace: endpoint=False | 512 samples | 4,585.5 | 1,284.3 | 3.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,900.5 | 3,593.0 | 3.59× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,465.5 | 1,791.0 | 3.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,983.0 | 1,377.0 | 3.62× faster |
| in-place bitwise xor | 1,024 elements | 1,285.5 | 355.0 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,902.0 | 3,560.0 | 3.62× faster |
| stack | 3 elements | 1,816.6 | 501.0 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,907.5 | 3,552.5 | 3.63× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,963.0 | 1,362.5 | 3.64× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,497.6 | 6,991.8 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,080.0 | 3,037.5 | 3.65× faster |
| int64 | scalar 3 | 296.0 | 81.0 | 3.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,688.5 | 1,282.0 | 3.66× faster |
| intp | scalar 1,024 | 295.7 | 80.8 | 3.66× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,684.5 | 1,826.5 | 3.66× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,974.5 | 3,545.0 | 3.66× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,302.7 | 900.6 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,602.5 | 1,254.5 | 3.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,597.5 | 1,523.0 | 3.68× faster |
| ix  | 3 elements | 1,907.8 | 519.0 | 3.68× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 806.6 | 218.8 | 3.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,672.5 | 995.0 | 3.69× faster |
| ravel multi index | 3 elements | 951.1 | 256.8 | 3.70× faster |
| Array protocol: iter | 3 int64 elements | 575.2 | 155.3 | 3.70× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,138.5 | 576.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,663.0 | 1,255.5 | 3.71× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,605.2 | 431.5 | 3.72× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,750.5 | 1,813.0 | 3.72× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,980.0 | 1,066.5 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,153.5 | 1,109.5 | 3.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 3,438.5 | 916.5 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,705.0 | 720.5 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,853.0 | 1,285.0 | 3.78× faster |
| in-place power | 3 elements | 536.5 | 142.0 | 3.78× faster |
| Arguments: searchsorted right | 8 elements | 919.1 | 242.9 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,067.0 | 1,072.5 | 3.79× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,642.0 | 696.5 | 3.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,668.5 | 1,492.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,621.5 | 689.5 | 3.80× faster |
| in-place bitwise and | 1,024 elements | 1,318.0 | 346.5 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,574.5 | 676.0 | 3.81× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,477.0 | 1,438.0 | 3.81× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,483.0 | 1,436.0 | 3.82× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,733.6 | 977.8 | 3.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,456.0 | 1,427.5 | 3.82× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 847.4 | 221.2 | 3.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,556.0 | 406.0 | 3.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,631.5 | 424.0 | 3.85× faster |
| int64 | scalar 1,024 | 314.3 | 81.3 | 3.87× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 850.5 | 219.7 | 3.87× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,728.5 | 1,478.5 | 3.87× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,408.5 | 363.5 | 3.87× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,347.0 | 1,636.0 | 3.88× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 851.9 | 218.9 | 3.89× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,503.0 | 641.5 | 3.90× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,414.0 | 617.5 | 3.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,842.5 | 1,494.0 | 3.91× faster |
| intp | scalar 3 | 315.3 | 80.5 | 3.92× faster |
| rad2deg | 1,024 elements | 1,736.8 | 443.4 | 3.92× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,305.0 | 1,098.5 | 3.92× faster |
| 2D vector addition | indexed row, tuple as right operand | 854.9 | 218.0 | 3.92× faster |
| degrees | 1,024 elements | 1,755.1 | 445.6 | 3.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 858.5 | 217.9 | 3.94× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,425.5 | 615.5 | 3.94× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,757.2 | 445.7 | 3.94× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,514.0 | 637.5 | 3.94× faster |
| identity | 2 × 2 | 1,398.6 | 354.5 | 3.95× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,194.0 | 1,308.5 | 3.97× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 866.2 | 217.9 | 3.98× faster |
| 2D vector addition | indexed row, tuple as left operand | 876.2 | 220.3 | 3.98× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,617.0 | 1,412.0 | 3.98× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 878.8 | 220.8 | 3.98× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,528.5 | 633.5 | 3.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,549.0 | 638.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,253.5 | 564.0 | 4.00× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,436.5 | 2,360.5 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,270.0 | 565.0 | 4.02× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,315.0 | 576.0 | 4.02× faster |
| full like | 3 elements | 848.2 | 210.9 | 4.02× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 860.9 | 214.0 | 4.02× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,451.0 | 608.5 | 4.03× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,450.0 | 607.5 | 4.03× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,019.0 | 1,490.5 | 4.04× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,640.5 | 653.5 | 4.04× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 893.9 | 220.9 | 4.05× faster |
| broadcast shapes | 1,024 elements | 1,123.2 | 277.5 | 4.05× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,893.5 | 1,456.0 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,086.0 | 1,254.5 | 4.05× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 886.9 | 218.7 | 4.06× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,321.5 | 571.5 | 4.06× faster |
| 3D vector addition | indexed row, tuple as right operand | 888.4 | 218.6 | 4.06× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,623.5 | 644.5 | 4.07× faster |
| Output reuse: sum | 512 × 3, float64 | 8,885.7 | 2,182.8 | 4.07× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,412.0 | 592.5 | 4.07× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,587.9 | 2,355.2 | 4.07× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,390.0 | 587.0 | 4.07× faster |
| 3D vector addition | indexed row, tuple as left operand | 902.6 | 221.0 | 4.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,298.5 | 1,297.0 | 4.09× faster |
| linalg.det | 32 × 32 | 9,485.3 | 2,319.0 | 4.09× faster |
| full | 3 elements | 674.5 | 164.6 | 4.10× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,480.5 | 604.5 | 4.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,290.0 | 1,289.0 | 4.10× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,463.0 | 599.5 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,185.0 | 1,260.5 | 4.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,352.0 | 571.0 | 4.12× faster |
| determinant | 32 × 32 | 9,539.1 | 2,315.8 | 4.12× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,495.0 | 605.5 | 4.12× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,433.5 | 590.5 | 4.12× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 895.6 | 217.3 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,589.0 | 627.5 | 4.13× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 884.1 | 214.2 | 4.13× faster |
| broadcast shapes | 3 elements | 1,138.7 | 275.1 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,334.0 | 563.0 | 4.15× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,207.8 | 3,184.9 | 4.15× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,505.0 | 604.0 | 4.15× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,584.4 | 2,068.7 | 4.15× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,244.0 | 299.5 | 4.15× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,370.5 | 569.5 | 4.16× faster |
| identity | 32 × 32 | 1,869.4 | 448.6 | 4.17× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,642.5 | 1,352.5 | 4.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,347.0 | 562.5 | 4.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,627.0 | 629.0 | 4.18× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,351.0 | 562.0 | 4.18× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,205.2 | 287.7 | 4.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,915.6 | 695.6 | 4.19× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,362.5 | 563.0 | 4.20× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,746.0 | 1,369.0 | 4.20× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,166.3 | 277.8 | 4.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,435.5 | 579.5 | 4.20× faster |
| positive | 1,024 elements | 829.8 | 197.4 | 4.20× faster |
| meshgrid | two 32-element vectors | 11,392.6 | 2,706.9 | 4.21× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,257.0 | 536.0 | 4.21× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,475.5 | 587.5 | 4.21× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,490.5 | 589.0 | 4.23× faster |
| Array method: any | 1,024 elements | 1,407.3 | 332.4 | 4.23× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,580.0 | 609.0 | 4.24× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,344.5 | 552.5 | 4.24× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,459.5 | 579.0 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,272.5 | 534.0 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,456.0 | 576.5 | 4.26× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,440.0 | 1,275.5 | 4.26× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,678.0 | 625.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,506.0 | 1,281.0 | 4.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,509.0 | 581.5 | 4.31× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,396.0 | 554.5 | 4.32× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,481.0 | 573.5 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,559.5 | 591.5 | 4.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,718.0 | 627.5 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,547.5 | 1,280.5 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,477.0 | 571.0 | 4.34× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,437.4 | 1,944.6 | 4.34× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,815.5 | 1,108.5 | 4.34× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,557.0 | 587.5 | 4.35× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,484.0 | 570.5 | 4.35× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,570.0 | 590.0 | 4.36× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,505.0 | 575.0 | 4.36× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 893.5 | 205.0 | 4.36× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,430.5 | 557.5 | 4.36× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 722.1 | 165.4 | 4.37× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,709.0 | 620.5 | 4.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,488.0 | 569.5 | 4.37× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,718.0 | 622.0 | 4.37× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,573.5 | 1,272.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,545.5 | 580.5 | 4.39× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,423.5 | 552.5 | 4.39× faster |
| broadcast to | 1,024 elements | 2,036.3 | 464.1 | 4.39× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,303.0 | 524.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,173.5 | 1,174.0 | 4.41× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,693.0 | 610.5 | 4.41× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,554.5 | 578.5 | 4.42× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,835.7 | 415.7 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,304.5 | 521.5 | 4.42× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,233.2 | 279.0 | 4.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,747.5 | 1,073.0 | 4.42× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,489.5 | 562.5 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,502.5 | 565.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,611.0 | 588.5 | 4.44× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,383.5 | 537.1 | 4.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,622.5 | 590.0 | 4.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,527.0 | 568.0 | 4.45× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,382.5 | 535.5 | 4.45× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,334.0 | 524.5 | 4.45× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,353.0 | 527.5 | 4.46× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,725.5 | 611.0 | 4.46× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,610.5 | 585.0 | 4.46× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,651.5 | 594.0 | 4.46× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,844.0 | 637.1 | 4.46× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,453.0 | 549.5 | 4.46× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,400.0 | 537.0 | 4.47× faster |
| broadcast to | 3 elements | 2,080.0 | 464.7 | 4.48× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,398.5 | 535.5 | 4.48× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,223.0 | 496.0 | 4.48× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,605.0 | 579.5 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.5 | 311.5 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,579.5 | 573.5 | 4.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,849.5 | 633.1 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,365.0 | 1,191.5 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,270.5 | 1,169.5 | 4.51× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,863.6 | 412.7 | 4.52× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,678.0 | 593.0 | 4.52× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,409.0 | 311.5 | 4.52× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,921.5 | 6,391.0 | 4.53× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,787.1 | 394.9 | 4.53× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,623.0 | 579.5 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,305.5 | 1,172.0 | 4.53× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,397.0 | 529.5 | 4.53× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,361.0 | 520.5 | 4.54× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,452.5 | 540.5 | 4.54× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,693.0 | 593.5 | 4.54× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,894.0 | 6,361.0 | 4.54× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,448.5 | 539.0 | 4.54× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,667.0 | 587.0 | 4.54× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,551.5 | 561.5 | 4.54× faster |
| matmul | 3 elements | 760.7 | 167.4 | 4.54× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,499.5 | 550.0 | 4.54× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,498.5 | 549.5 | 4.55× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,421.5 | 532.5 | 4.55× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,434.0 | 535.0 | 4.55× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,342.5 | 1,171.5 | 4.56× faster |
| repeat | 3 elements | 894.4 | 196.1 | 4.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,014.0 | 1,317.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,396.0 | 524.5 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,464.0 | 1,196.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,470.0 | 540.5 | 4.57× faster |
| vecdot | 3 elements | 704.6 | 153.8 | 4.58× faster |
| Output reuse: std | 512 × 3, float64 | 28,733.9 | 6,270.0 | 4.58× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,624.0 | 572.0 | 4.59× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,323.0 | 506.0 | 4.59× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,554.0 | 556.0 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,270.5 | 1,146.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,378.5 | 1,168.5 | 4.60× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,482.9 | 755.7 | 4.61× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,657.0 | 576.5 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,195.0 | 1,126.5 | 4.61× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 891.0 | 193.0 | 4.62× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,519.5 | 545.5 | 4.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,553.5 | 552.5 | 4.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,433.0 | 526.0 | 4.63× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,873.0 | 619.5 | 4.64× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,419.3 | 736.0 | 4.65× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,486.0 | 534.5 | 4.65× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,552.0 | 547.5 | 4.66× faster |
| where | 3 elements | 788.9 | 168.7 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,418.0 | 1,156.5 | 4.68× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,425.0 | 517.5 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,188.0 | 1,106.5 | 4.69× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 953.9 | 203.3 | 4.69× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,544.0 | 542.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,711.5 | 576.0 | 4.71× faster |
| 2D vector subtraction | existing row, tuple as right operand | 698.8 | 148.4 | 4.71× faster |
| 2D vector subtraction | existing row, tuple as left operand | 702.5 | 149.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,907.0 | 616.0 | 4.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,831.5 | 1,023.0 | 4.72× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,659.5 | 563.0 | 4.72× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 722.1 | 152.7 | 4.73× faster |
| fabs | 1,024 elements | 1,771.3 | 374.1 | 4.73× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,403.3 | 718.5 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,298.5 | 274.0 | 4.74× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,292.0 | 483.5 | 4.74× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,572.0 | 542.5 | 4.74× faster |
| interp.unordered | 1,024 elements | 61,497.3 | 12,969.6 | 4.74× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,552.0 | 538.0 | 4.74× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 699.6 | 147.1 | 4.76× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,974.0 | 5,247.5 | 4.76× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,147.0 | 1,081.0 | 4.76× faster |
| 3D vector addition | existing row, tuple as right operand | 735.5 | 154.4 | 4.76× faster |
| Arguments: std dtype | 512 × 3, float64 | 28,995.9 | 6,070.5 | 4.78× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,718.0 | 569.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,265.5 | 1,102.0 | 4.78× faster |
| 2D vector addition | existing row, tuple as left operand | 705.7 | 147.6 | 4.78× faster |
| 2D vector addition | existing row, tuple as right operand | 702.1 | 146.6 | 4.79× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,273.1 | 1,100.9 | 4.79× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 707.2 | 147.6 | 4.79× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,842.5 | 1,010.5 | 4.79× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,650.5 | 553.0 | 4.79× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 738.2 | 153.6 | 4.81× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,192.0 | 248.0 | 4.81× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,538.5 | 528.0 | 4.81× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,388.0 | 496.5 | 4.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 702.8 | 146.0 | 4.81× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,470.5 | 513.0 | 4.82× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,425.0 | 503.5 | 4.82× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,518.0 | 522.0 | 4.82× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,811.6 | 789.8 | 4.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,352.0 | 280.0 | 4.83× faster |
| Output reuse: mean | 512 × 3, float64 | 11,162.1 | 2,309.7 | 4.83× faster |
| unique: return index | 512 elements | 14,372.7 | 2,967.2 | 4.84× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 952.0 | 196.5 | 4.84× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 950.0 | 196.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,589.5 | 531.5 | 4.87× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,310.0 | 1,910.5 | 4.87× faster |
| Arguments: std correction | 512 × 3, float64 | 29,023.9 | 5,947.2 | 4.88× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,418.5 | 699.5 | 4.89× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,512.0 | 514.0 | 4.89× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,492.5 | 510.0 | 4.89× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,737.4 | 560.0 | 4.89× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,447.0 | 500.5 | 4.89× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,602.5 | 531.5 | 4.90× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,596.0 | 529.5 | 4.90× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,506.0 | 511.0 | 4.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,322.0 | 1,084.5 | 4.91× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,517.5 | 513.0 | 4.91× faster |
| Output reuse: var | 512 × 3, float64 | 27,684.6 | 5,635.9 | 4.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,433.5 | 1,309.5 | 4.91× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,431.5 | 494.5 | 4.92× faster |
| std | 1,024 elements | 10,888.8 | 2,211.3 | 4.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,473.0 | 502.0 | 4.93× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,509.0 | 509.0 | 4.93× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,469.0 | 1,107.3 | 4.94× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,171.0 | 237.0 | 4.94× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,567.0 | 519.5 | 4.94× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,201.5 | 242.5 | 4.95× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,846.4 | 572.7 | 4.97× faster |
| 3D vector subtraction | existing row, tuple as left operand | 735.3 | 147.9 | 4.97× faster |
| 3D vector addition | existing row, tuple as left operand | 737.7 | 148.3 | 4.97× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,363.5 | 475.0 | 4.98× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,274.5 | 256.0 | 4.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,689.0 | 941.0 | 4.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 740.3 | 147.8 | 5.01× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,387.8 | 3,671.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,482.5 | 495.0 | 5.02× faster |
| 3D vector subtraction | existing row, tuple as right operand | 730.4 | 145.3 | 5.03× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,192.5 | 237.0 | 5.03× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,557.0 | 508.0 | 5.03× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,560.0 | 508.5 | 5.03× faster |
| Array method: mean | 1,024 elements | 2,273.1 | 450.3 | 5.05× faster |
| zeros like: dtype=bool | 8 elements | 1,059.6 | 209.4 | 5.06× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,731.8 | 538.1 | 5.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,540.0 | 496.5 | 5.12× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,618.0 | 511.0 | 5.12× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,213.0 | 236.5 | 5.13× faster |
| Arguments: var dtype | 512 × 3, float64 | 27,915.8 | 5,436.8 | 5.13× faster |
| outer | 3 elements | 1,776.7 | 345.5 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,628.0 | 511.0 | 5.14× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,361.8 | 264.7 | 5.14× faster |
| integer operator.matmul | 3 elements, int64 | 801.2 | 155.4 | 5.16× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,421.0 | 469.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,661.0 | 515.0 | 5.17× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,198.5 | 231.5 | 5.18× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,863.5 | 5,952.7 | 5.18× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,313.0 | 4,676.5 | 5.20× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,795.2 | 537.2 | 5.20× faster |
| Arguments: var correction | 512 × 3, float64 | 28,314.7 | 5,429.2 | 5.22× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,900.9 | 554.9 | 5.23× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,221.0 | 233.5 | 5.23× faster |
| meshgrid | two 3-element vectors | 10,214.2 | 1,940.9 | 5.26× faster |
| nansum | 1,024 elements, finite/NaN | 7,090.8 | 1,346.1 | 5.27× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,201.0 | 227.5 | 5.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,996.0 | 943.5 | 5.30× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,353.0 | 254.5 | 5.32× faster |
| searchsorted | 3 elements | 888.6 | 167.0 | 5.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,986.5 | 936.5 | 5.32× faster |
| array | 1,024 elements | 30,158.8 | 5,659.4 | 5.33× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,269.9 | 986.3 | 5.34× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,694.0 | 503.5 | 5.35× faster |
| zeros like: dtype=bool | 512 elements | 1,127.9 | 210.6 | 5.36× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,409.5 | 1,376.9 | 5.38× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,641.5 | 489.0 | 5.40× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,401.5 | 443.6 | 5.41× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 990.5 | 180.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,650.5 | 480.0 | 5.52× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,246.5 | 225.5 | 5.53× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 998.0 | 180.5 | 5.53× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,934.1 | 527.0 | 5.57× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,802.5 | 862.5 | 5.57× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,416.9 | 5,459.2 | 5.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 2,199.5 | 394.5 | 5.58× faster |
| zeros like: dtype=float | 8 elements | 1,060.7 | 189.6 | 5.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 2,284.0 | 405.5 | 5.63× faster |
| zeros like: dtype=int | 512 elements | 1,297.6 | 230.1 | 5.64× faster |
| zeros like: dtype=int | 8 elements | 1,075.4 | 189.8 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,537.5 | 447.0 | 5.68× faster |
| Array method: all | 3 elements | 1,024.1 | 177.7 | 5.76× faster |
| argsort | 3 elements, non-monotonic | 1,171.1 | 202.9 | 5.77× faster |
| inner | 3 elements | 736.8 | 127.2 | 5.79× faster |
| zeros like: dtype=float | 512 elements | 1,309.7 | 225.6 | 5.81× faster |
| Array method: sum | 3 elements | 593.4 | 102.1 | 5.81× faster |
| Arguments: interp period | 8 elements | 9,729.2 | 1,667.2 | 5.84× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,149.0 | 1,563.8 | 5.85× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,095.8 | 3,947.4 | 5.85× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,390.6 | 11,426.0 | 5.90× faster |
| argmax | 3 elements | 904.4 | 153.1 | 5.91× faster |
| isclose | 1,024 elements | 16,619.0 | 2,810.6 | 5.91× faster |
| argmin | 3 elements | 925.2 | 156.4 | 5.92× faster |
| around | 3 elements | 1,018.2 | 171.3 | 5.94× faster |
| tile | 1,024 elements | 2,712.0 | 454.8 | 5.96× faster |
| operator.matmul | 3 elements | 795.6 | 133.4 | 5.96× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,260.0 | 377.3 | 5.99× faster |
| interp.periodic | 3 elements | 9,061.6 | 1,512.7 | 5.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,710.0 | 618.0 | 6.00× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,044.2 | 11,318.2 | 6.01× faster |
| Array protocol: repr | 1,024 int64 elements | 30,128.8 | 4,954.0 | 6.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,748.5 | 612.0 | 6.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,782.0 | 611.0 | 6.19× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 5,897.2 | 948.6 | 6.22× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,814.3 | 5,884.2 | 6.26× faster |
| sum | 1,024 elements | 1,612.1 | 257.0 | 6.27× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,631.0 | 417.5 | 6.30× faster |
| 2D vector cross product | pre-existing rows | 463.0 | 73.2 | 6.33× faster |
| ptp | 3 elements | 1,965.9 | 310.8 | 6.33× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,474.8 | 862.5 | 6.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,306.0 | 1,773.0 | 6.38× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,851.1 | 2,014.4 | 6.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,526.0 | 395.0 | 6.39× faster |
| hstack | 3 elements | 1,207.5 | 188.4 | 6.41× faster |
| Array method: mean | 3 elements | 1,947.3 | 303.1 | 6.42× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,614.7 | 404.8 | 6.46× faster |
| in-place bitwise or | 3 elements | 950.0 | 146.5 | 6.48× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,822.6 | 1,657.9 | 6.53× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,685.2 | 257.9 | 6.53× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,667.0 | 255.1 | 6.53× faster |
| ones like | 3 elements | 1,062.8 | 162.6 | 6.54× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,148.2 | 634.2 | 6.54× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,234.3 | 635.9 | 6.66× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,435.0 | 364.5 | 6.68× faster |
| random.uniform | 3 elements | 1,648.6 | 244.9 | 6.73× faster |
| in-place bitwise and | 3 elements | 970.0 | 144.0 | 6.74× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,840.4 | 272.9 | 6.74× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 64,320.3 | 9,520.2 | 6.76× faster |
| Output reuse: all | 512 × 3, float64 | 8,393.5 | 1,238.9 | 6.77× faster |
| round | 3 elements | 876.8 | 129.4 | 6.78× faster |
| ravel multi index | 1,024 elements | 5,685.4 | 837.3 | 6.79× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,006.9 | 2,943.7 | 6.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,516.0 | 369.0 | 6.82× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,181.3 | 613.1 | 6.82× faster |
| linspace | 1,024 elements | 5,133.5 | 749.1 | 6.85× faster |
| zeros like | 1,024 elements | 1,235.6 | 179.9 | 6.87× faster |
| in-place right shift | 3 elements | 993.0 | 144.0 | 6.90× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,892.4 | 272.3 | 6.95× faster |
| in-place bitwise xor | 3 elements | 980.0 | 141.0 | 6.95× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,622.5 | 2,245.5 | 6.96× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,269.3 | 607.6 | 7.03× faster |
| linspace: dtype=int64 | 8 samples | 5,604.6 | 797.3 | 7.03× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,059.0 | 2,848.7 | 7.04× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,368.0 | 334.5 | 7.08× faster |
| Output reuse: amax | 8 × 3, float64 | 2,120.7 | 298.8 | 7.10× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,264.8 | 178.1 | 7.10× faster |
| Output reuse: sum | 8 × 3, float64 | 1,911.7 | 268.0 | 7.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,988.0 | 418.5 | 7.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,453.5 | 343.5 | 7.14× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,525.3 | 213.5 | 7.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,189.5 | 2,104.0 | 7.22× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,478.2 | 204.5 | 7.23× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,002.6 | 1,234.7 | 7.29× faster |
| indices | 2 × 2 | 2,269.2 | 308.3 | 7.36× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,443.5 | 330.0 | 7.40× faster |
| in-place left shift | 3 elements | 1,053.0 | 142.0 | 7.42× faster |
| isneginf | 3 elements | 1,226.9 | 165.0 | 7.44× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 71,595.3 | 9,595.1 | 7.46× faster |
| ones | 3 elements | 803.0 | 107.6 | 7.46× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,371.5 | 316.5 | 7.49× faster |
| Output reuse: amin | 512 × 3, float64 | 18,872.5 | 2,501.1 | 7.55× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,455.0 | 324.0 | 7.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,355.5 | 310.5 | 7.59× faster |
| Output reuse: any | 8 × 3, float64 | 1,965.4 | 258.6 | 7.60× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,611.7 | 601.6 | 7.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,515.5 | 326.5 | 7.70× faster |
| Output reuse: amin | 8 × 3, float64 | 2,094.6 | 270.9 | 7.73× faster |
| Output reuse: prod | 8 × 3, float64 | 1,880.3 | 241.7 | 7.78× faster |
| Output reuse: amax | 512 × 3, float64 | 18,929.9 | 2,429.2 | 7.79× faster |
| cumsum | 3 elements | 1,413.2 | 181.0 | 7.81× faster |
| 2D vector dot product | pre-existing rows | 542.5 | 68.9 | 7.87× faster |
| 3D vector dot product | pre-existing rows | 543.7 | 68.8 | 7.90× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,442.5 | 309.0 | 7.90× faster |
| dot | 3 elements | 544.4 | 68.7 | 7.92× faster |
| mean | 1,024 elements | 2,578.8 | 324.9 | 7.94× faster |
| Output reuse: all | 8 × 3, float64 | 1,961.7 | 246.6 | 7.95× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,841.5 | 3,367.0 | 7.97× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,740.0 | 593.8 | 7.98× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,917.1 | 3,984.5 | 8.01× faster |
| zeros like | 3 elements | 931.9 | 116.0 | 8.03× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,429.0 | 300.5 | 8.08× faster |
| diagflat | 32 elements | 4,310.7 | 531.3 | 8.11× faster |
| any | 3 elements | 1,778.5 | 217.6 | 8.17× faster |
| clip | 3 elements | 1,800.7 | 220.2 | 8.18× faster |
| unique: return index | 8 elements | 4,628.5 | 553.7 | 8.36× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,486.5 | 7,355.0 | 8.36× faster |
| Arguments: unique options | 512 elements | 32,210.0 | 3,847.8 | 8.37× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,820.9 | 574.2 | 8.40× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,477.0 | 174.3 | 8.47× faster |
| prod | 3 elements | 1,302.4 | 153.3 | 8.50× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,837.3 | 566.7 | 8.54× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,332.3 | 2,375.5 | 8.56× faster |
| linalg.det | 3 × 3 | 2,241.6 | 261.4 | 8.58× faster |
| determinant | 3 × 3 | 2,258.7 | 261.7 | 8.63× faster |
| diagflat | 3 elements | 3,722.3 | 427.9 | 8.70× faster |
| linspace: dtype=float64 | 8 samples | 4,774.1 | 546.9 | 8.73× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,244.0 | 3,327.5 | 8.79× faster |
| linspace: dtype=bool | 8 samples | 5,156.5 | 582.0 | 8.86× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,019.8 | 6,865.8 | 8.89× faster |
| 2D vector squared length | pre-existing rows | 589.3 | 66.2 | 8.90× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,450.7 | 6,841.4 | 8.98× faster |
| squared length | 3 elements | 587.5 | 65.3 | 9.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,508.2 | 6,833.3 | 9.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,634.0 | 2,286.1 | 9.03× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,742.9 | 6,836.2 | 9.03× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,622.7 | 178.9 | 9.07× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,095.1 | 2,201.7 | 9.13× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,838.5 | 201.4 | 9.13× faster |
| isposinf | 3 elements | 1,547.9 | 169.1 | 9.15× faster |
| 3D vector squared length | pre-existing rows | 592.6 | 64.7 | 9.16× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,202.6 | 2,195.3 | 9.20× faster |
| linspace: endpoint=False | 8 samples | 3,898.8 | 413.8 | 9.42× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,304.0 | 1,609.5 | 9.51× faster |
| cumprod | 3 elements | 1,298.4 | 136.1 | 9.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,369.0 | 1,588.5 | 9.68× faster |
| Output reuse: prod | 512 × 3, float64 | 8,595.8 | 881.3 | 9.75× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,706.0 | 171.5 | 9.95× faster |
| any | 1,024 elements | 2,170.4 | 217.7 | 9.97× faster |
| allclose | 1,024 elements | 18,900.9 | 1,872.3 | 10.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,841.3 | 182.1 | 10.11× faster |
| Output reuse: any | 512 × 3, float64 | 7,698.7 | 760.5 | 10.12× faster |
| linspace: retstep=True | 8 samples | 4,347.8 | 426.6 | 10.19× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,915.0 | 2,612.5 | 10.30× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,017.4 | 191.7 | 10.52× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,603.8 | 5,358.4 | 10.94× faster |
| sum method: out | 512 × 4 × 3, float64 | 59,908.7 | 5,445.4 | 11.00× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,022.1 | 274.5 | 11.01× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,870.6 | 346.6 | 11.17× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,234.4 | 5,290.7 | 11.20× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,034.5 | 270.7 | 11.21× faster |
| unravel index | 1,024 elements | 15,402.4 | 1,373.3 | 11.22× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 60,209.5 | 5,354.2 | 11.25× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,887.6 | 345.6 | 11.25× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,020.0 | 2,534.5 | 11.45× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,658.6 | 5,345.8 | 11.53× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,879.0 | 5,412.3 | 11.62× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,284.9 | 5,440.3 | 11.63× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,967.0 | 1,283.5 | 11.66× faster |
| sum | 3 elements | 1,343.2 | 115.0 | 11.68× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 62,914.3 | 5,382.4 | 11.69× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,448.2 | 5,426.0 | 11.69× faster |
| mean | 3 elements | 2,149.2 | 183.6 | 11.71× faster |
| amax | 3 elements | 1,314.4 | 112.2 | 11.71× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,665.0 | 5,417.9 | 11.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,406.0 | 1,055.0 | 11.76× faster |
| tile | 3 elements | 2,254.2 | 191.5 | 11.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,309.5 | 1,045.5 | 11.77× faster |
| nansum | 3 elements, finite/NaN | 3,507.0 | 297.0 | 11.81× faster |
| amin | 3 elements | 1,328.7 | 112.2 | 11.84× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,916.9 | 5,376.9 | 11.89× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,971.6 | 249.0 | 11.93× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,208.5 | 1,271.5 | 11.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,213.0 | 1,012.5 | 12.06× faster |
| roll | 1,024 elements | 6,051.7 | 495.9 | 12.20× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,103.9 | 1,310.4 | 12.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,646.5 | 1,028.5 | 12.30× faster |
| linalg.norm | 3 elements | 1,032.2 | 81.9 | 12.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,484.5 | 1,048.5 | 12.86× faster |
| argwhere | 3 elements | 1,852.1 | 144.0 | 12.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,463.5 | 1,036.5 | 12.99× faster |
| unique: axis=0, return counts | 512 × 2 | 195,073.6 | 14,622.8 | 13.34× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,922.9 | 219.1 | 13.34× faster |
| distance | 3 elements | 1,603.2 | 120.0 | 13.36× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,417.0 | 998.0 | 13.44× faster |
| 3D vector distance | pre-existing rows | 1,613.3 | 120.0 | 13.44× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,350.0 | 991.5 | 13.46× faster |
| 3D vector length (norm) | pre-existing rows | 1,089.6 | 80.7 | 13.50× faster |
| 2D vector length (norm) | pre-existing rows | 1,083.5 | 79.8 | 13.58× faster |
| 2D vector distance | pre-existing rows | 1,607.8 | 118.2 | 13.60× faster |
| all | 3 elements | 1,729.5 | 126.1 | 13.72× faster |
| squared distance | 3 elements | 1,052.0 | 75.4 | 13.95× faster |
| Output reuse: mean | 8 × 3, float64 | 3,766.5 | 269.8 | 13.96× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 276,379.4 | 19,701.0 | 14.03× faster |
| unique: axis=0, return index | 512 × 2 | 204,506.8 | 14,447.4 | 14.16× faster |
| roll | 3 elements | 5,436.0 | 376.4 | 14.44× faster |
| 2D vector squared distance | pre-existing rows | 1,063.5 | 73.6 | 14.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,705.5 | 325.0 | 14.48× faster |
| normalize | 3 elements | 1,724.3 | 118.5 | 14.55× faster |
| 3D vector squared distance | pre-existing rows | 1,092.1 | 75.0 | 14.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,915.5 | 335.0 | 14.67× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,529.5 | 170.4 | 14.84× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,722.5 | 788.0 | 14.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,878.5 | 790.0 | 15.04× faster |
| 3D vector normalization | pre-existing rows | 1,824.0 | 119.5 | 15.26× faster |
| random.randint | 3 elements | 4,421.2 | 287.3 | 15.39× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,872.7 | 14,842.4 | 15.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,933.0 | 752.0 | 15.87× faster |
| nanmin | 3 elements, finite/NaN | 2,307.6 | 144.0 | 16.02× faster |
| 2D vector normalization | pre-existing rows | 1,879.6 | 116.7 | 16.11× faster |
| Output reuse: var | 8 × 3, float64 | 9,421.1 | 578.5 | 16.29× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,012.5 | 732.0 | 16.41× faster |
| linspace | 3 elements | 4,084.9 | 248.2 | 16.46× faster |
| nanmax | 3 elements, finite/NaN | 2,311.4 | 138.7 | 16.66× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,843.0 | 767.0 | 16.74× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,135.2 | 185.7 | 16.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,712.5 | 750.0 | 16.95× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,956.9 | 855.2 | 17.49× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,644.6 | 263.7 | 17.61× faster |
| unique: return counts | 8 elements | 8,732.7 | 488.5 | 17.88× faster |
| Output reuse: std | 8 × 3, float64 | 9,982.8 | 558.0 | 17.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,065.0 | 729.0 | 17.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,909.0 | 716.0 | 18.03× faster |
| Arguments: unique equal nan | 8 elements | 8,975.2 | 463.1 | 19.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,780.0 | 540.5 | 19.94× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,480.0 | 503.1 | 20.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,755.5 | 502.0 | 21.43× faster |
| Array protocol: contains | 3 int64 elements | 1,538.0 | 68.3 | 22.52× faster |
| Arguments: var correction | 8 × 3, float64 | 10,434.1 | 463.0 | 22.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,343.5 | 496.0 | 22.87× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,214.3 | 792.0 | 23.00× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,721.2 | 452.8 | 23.68× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,875.7 | 449.4 | 24.20× faster |
| Arguments: unique options | 8 elements | 18,258.9 | 751.4 | 24.30× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,284.0 | 503.0 | 24.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,508.0 | 465.0 | 24.75× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,422.0 | 498.5 | 24.92× faster |
| Arguments: std correction | 8 × 3, float64 | 10,763.2 | 419.0 | 25.69× faster |
| isclose | 3 elements | 13,110.4 | 506.1 | 25.90× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,901.3 | 417.1 | 26.14× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,850.0 | 519.5 | 26.66× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,881.5 | 515.5 | 26.93× faster |
| unique | 3 elements | 7,260.0 | 263.2 | 27.58× faster |
| std | 3 elements | 9,157.9 | 280.4 | 32.66× faster |
| allclose | 3 elements | 14,695.1 | 351.3 | 41.83× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,694.1 | 887.4 | 49.24× faster |
| unique: axis=0, return index | 8 × 2 | 32,139.5 | 648.7 | 49.54× faster |
| unique: axis=0, return counts | 8 × 2 | 38,728.8 | 661.7 | 58.53× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,557.0 | 879.0 | 58.65× faster |
| cross | 3 elements | 14,602.1 | 124.9 | 116.91× faster |
| 3D vector cross product | pre-existing rows | 14,684.8 | 125.1 | 117.38× faster |
| Array protocol: repr | 3 int64 elements | 19,825.6 | 101.0 | 196.29× faster |
| coplanar | 4 points | 20,381.0 | 70.3 | 289.91× faster |
| coplanar | 1,024 points | 1,126,798.2 | 2,327.0 | 484.23× faster |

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

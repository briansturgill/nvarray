# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 13:19 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1864/1997**
Median nvarray vs NumPy: **2.47× faster** · Average nvarray vs NumPy: **4.31× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 777.3 | 3,217.6 | 4.14× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 771.9 | 2,903.2 | 3.76× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 769.5 | 2,500.8 | 3.25× slower |
| rint **NumPy wins** | 1,024 elements | 641.2 | 1,964.6 | 3.06× slower |
| floor **NumPy wins** | 1,024 elements | 591.5 | 1,658.0 | 2.80× slower |
| fmin.different **NumPy wins** | 1,024 elements | 716.8 | 1,963.0 | 2.74× slower |
| ceil **NumPy wins** | 1,024 elements | 609.0 | 1,643.7 | 2.70× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 769.7 | 2,039.7 | 2.65× slower |
| fmax **NumPy wins** | 1,024 elements | 757.2 | 2,006.4 | 2.65× slower |
| fmin **NumPy wins** | 1,024 elements | 770.2 | 2,002.0 | 2.60× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,423.7 | 3,302.7 | 2.32× slower |
| trunc **NumPy wins** | 1,024 elements | 656.1 | 1,454.3 | 2.22× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,155.5 | 12,447.2 | 2.02× slower |
| true divide **NumPy wins** | 1,024 elements | 951.8 | 1,860.1 | 1.95× slower |
| divide **NumPy wins** | 1,024 elements | 958.8 | 1,861.7 | 1.94× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,612.9 | 2,932.2 | 1.82× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,219.0 | 7,493.5 | 1.78× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,303.0 | 7,608.5 | 1.77× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,709.5 | 4,744.8 | 1.75× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,627.2 | 2,813.7 | 1.73× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 841.2 | 1,353.2 | 1.61× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,886.2 | 12,586.4 | 1.60× slower |
| right shift **NumPy wins** | 1,024 elements | 736.0 | 1,166.4 | 1.58× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,786.0 | 7,518.0 | 1.57× slower |
| sign **NumPy wins** | 1,024 elements | 1,198.9 | 1,859.4 | 1.55× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 638.0 | 985.2 | 1.54× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,588.7 | 2,451.2 | 1.54× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,208.5 | 6,457.0 | 1.53× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,273.0 | 6,540.5 | 1.53× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,971.5 | 7,579.0 | 1.52× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,132.4 | 4,753.4 | 1.52× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,961.4 | 6,007.2 | 1.52× slower |
| Array method: max **NumPy wins** | 1,024 elements | 717.6 | 1,086.3 | 1.51× slower |
| Array method: min **NumPy wins** | 1,024 elements | 718.2 | 1,084.3 | 1.51× slower |
| logical or **NumPy wins** | 1,024 elements | 1,612.6 | 2,431.1 | 1.51× slower |
| maximum **NumPy wins** | 1,024 elements | 684.3 | 1,024.2 | 1.50× slower |
| round **NumPy wins** | 1,024 elements | 1,308.5 | 1,890.8 | 1.45× slower |
| count nonzero **NumPy wins** | 1,024 elements | 783.3 | 1,115.8 | 1.42× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 694.7 | 984.2 | 1.42× slower |
| around **NumPy wins** | 1,024 elements | 1,376.8 | 1,949.3 | 1.42× slower |
| minimum **NumPy wins** | 1,024 elements | 685.7 | 969.1 | 1.41× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 1,192.0 | 1,680.5 | 1.41× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 845.8 | 1,176.7 | 1.39× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,418.3 | 1,964.3 | 1.38× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 674.0 | 927.4 | 1.38× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,788.0 | 6,565.5 | 1.37× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,107.3 | 2,886.3 | 1.37× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,161.8 | 1,586.1 | 1.37× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,069.5 | 2,820.0 | 1.36× slower |
| equal **NumPy wins** | 1,024 elements | 547.2 | 744.9 | 1.36× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,444.4 | 1,961.9 | 1.36× slower |
| not equal **NumPy wins** | 1,024 elements | 550.4 | 747.2 | 1.36× slower |
| bincount **NumPy wins** | 1,024 elements | 1,296.3 | 1,753.2 | 1.35× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,415.5 | 1,897.1 | 1.34× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 868.2 | 1,157.9 | 1.33× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,423.9 | 1,897.7 | 1.33× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,975.0 | 6,584.0 | 1.32× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,721.0 | 2,211.5 | 1.29× slower |
| unique **NumPy wins** | 1,024 elements | 10,055.5 | 12,773.4 | 1.27× slower |
| greater **NumPy wins** | 1,024 elements | 550.1 | 697.7 | 1.27× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,512.4 | 3,172.0 | 1.26× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,658.3 | 4,607.1 | 1.26× slower |
| isnan **NumPy wins** | 1,024 elements | 568.5 | 707.6 | 1.24× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,156.0 | 7,602.5 | 1.23× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,132.0 | 7,562.5 | 1.23× slower |
| less equal **NumPy wins** | 1,024 elements | 546.8 | 670.6 | 1.23× slower |
| less **NumPy wins** | 1,024 elements | 567.8 | 689.3 | 1.21× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,135.8 | 14,706.8 | 1.21× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, contiguous | 4,432.5 | 5,352.5 | 1.21× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,813.5 | 4,601.5 | 1.21× slower |
| logical and **NumPy wins** | 1,024 elements | 1,606.3 | 1,905.1 | 1.19× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,682.4 | 15,997.2 | 1.17× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 836.8 | 963.8 | 1.15× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 835.7 | 961.7 | 1.15× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,514.5 | 1,738.3 | 1.15× slower |
| greater equal **NumPy wins** | 1,024 elements | 579.5 | 664.0 | 1.15× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,891.4 | 17,005.0 | 1.14× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,640.5 | 5,296.0 | 1.14× slower |
| isinf **NumPy wins** | 1,024 elements | 592.1 | 674.2 | 1.14× slower |
| isfinite **NumPy wins** | 1,024 elements | 611.7 | 695.3 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,625.5 | 21,121.5 | 1.13× slower |
| left shift **NumPy wins** | 1,024 elements | 705.3 | 799.4 | 1.13× slower |
| sqrt out **NumPy wins** | 512 elements | 798.9 | 903.2 | 1.13× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,752.5 | 5,339.5 | 1.12× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,753.5 | 5,340.0 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,961.0 | 19,052.5 | 1.12× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,246.7 | 1,398.9 | 1.12× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,807.5 | 5,391.0 | 1.12× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,035.8 | 1,160.5 | 1.12× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 62,990.2 | 70,020.0 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,179.5 | 19,005.0 | 1.11× slower |
| Output reuse: greater equal **NumPy wins** | 512 × 3, float64 | 844.8 | 933.7 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,917.0 | 18,669.5 | 1.10× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,889.0 | 18,595.0 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,311.5 | 21,237.0 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,188.5 | 28,746.5 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,120.0 | 28,445.0 | 1.09× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,629.0 | 19,192.5 | 1.09× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 610.5 | 664.1 | 1.09× slower |
| vecdot **NumPy wins** | 1,024 elements | 856.4 | 922.1 | 1.08× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,106.5 | 29,044.0 | 1.07× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 8,838.0 | 9,459.8 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 82.7 | 88.3 | 1.07× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 622.2 | 663.9 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,731.5 | 21,031.5 | 1.07× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, reversed | 5,069.0 | 5,384.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 82.2 | 87.2 | 1.06× slower |
| log **NumPy wins** | 1,024 elements | 6,070.8 | 6,432.7 | 1.06× slower |
| argmax **NumPy wins** | 1,024 elements | 1,110.0 | 1,173.1 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.8 | 87.3 | 1.05× slower |
| argmin **NumPy wins** | 1,024 elements | 1,115.6 | 1,170.4 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.4 | 87.4 | 1.05× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 66,892.6 | 70,005.0 | 1.05× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,898.0 | 18,708.0 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,470.5 | 28,711.0 | 1.05× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,850.0 | 20,677.0 | 1.04× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,884.0 | 18,623.0 | 1.04× slower |
| mod **NumPy wins** | 1,024 elements | 8,122.2 | 8,431.5 | 1.04× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,172.0 | 17,692.0 | 1.03× slower |
| remainder **NumPy wins** | 1,024 elements | 8,114.2 | 8,323.0 | 1.03× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,251.0 | 18,719.0 | 1.03× slower |
| sinh **NumPy wins** | 1,024 elements | 14,129.7 | 14,385.9 | 1.02× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 777.8 | 790.2 | 1.02× slower |
| 2D logical or with broadcast output **NumPy wins** | 512 × 3, int64/int64, contiguous | 3,823.0 | 3,881.5 | 1.02× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,279.0 | 18,555.5 | 1.02× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,244.5 | 5,308.0 | 1.01× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,368.5 | 5,403.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.8 | 47.1 | 1.01× slower |
| mean function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 69,692.6 | 70,053.3 | 1.01× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,898.2 | 8,937.1 | 1.00× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,326.0 | 5,345.0 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 47.0 | 47.0 | same speed |
| integer abs | 1,024 elements, int64 | 626.5 | 626.5 | same speed |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 70,140.7 | 70,090.6 | 1.00× faster |
| logical not | 1,024 elements | 1,101.5 | 1,097.1 | 1.00× faster |
| integer greater | 1,024 elements, int64 | 668.2 | 663.6 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,076.3 | 20,916.3 | 1.01× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,528.7 | 2,508.5 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,778.0 | 40,409.0 | 1.01× faster |
| integer greater equal | 1,024 elements, int64 | 671.5 | 664.6 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,519.2 | 26,193.4 | 1.01× faster |
| arcsinh | 1,024 elements | 17,029.2 | 16,730.9 | 1.02× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,491.0 | 5,376.0 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,847.0 | 12,561.1 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,641.0 | 22,122.2 | 1.02× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,586.5 | 11,302.4 | 1.03× faster |
| pow | 1,024 elements | 16,757.2 | 16,343.7 | 1.03× faster |
| power | 1,024 elements | 16,745.4 | 16,325.9 | 1.03× faster |
| integer operator.equal | 1,024 elements, int64 | 675.0 | 657.4 | 1.03× faster |
| integer operator.not equal | 1,024 elements, int64 | 676.0 | 657.3 | 1.03× faster |
| expm1 | 1,024 elements | 7,461.3 | 7,251.9 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 10,686.9 | 10,369.9 | 1.03× faster |
| integer less | 1,024 elements, int64 | 684.0 | 663.7 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,466.0 | 48,947.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,504.5 | 20,817.5 | 1.03× faster |
| integer absolute | 1,024 elements, int64 | 647.5 | 626.2 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,948.5 | 24,115.5 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 25,128.1 | 24,284.7 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,636.5 | 20,905.5 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,588.0 | 20,858.5 | 1.03× faster |
| Output reuse: sin | 512 × 3, float64 | 10,677.0 | 10,310.9 | 1.04× faster |
| integer less equal | 1,024 elements, int64 | 686.8 | 663.2 | 1.04× faster |
| log1p | 1,024 elements | 8,368.0 | 8,070.9 | 1.04× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,129.2 | 1,087.6 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,268.0 | 24,290.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,018.5 | 17,298.5 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 42,100.5 | 40,400.5 | 1.04× faster |
| floor divide | 1,024 elements | 9,023.2 | 8,644.7 | 1.04× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,847.0 | 1,766.5 | 1.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,101.5 | 18,229.5 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,608.5 | 20,602.0 | 1.05× faster |
| arctan2 | 1,024 elements | 16,741.2 | 15,925.1 | 1.05× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,620.0 | 1,541.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,317.9 | 60,222.6 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 11,208.2 | 10,649.1 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 213.6 | 202.7 | 1.05× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 899.5 | 853.0 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 71,009.8 | 67,325.2 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,100.0 | 19,957.5 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,603.5 | 17,566.0 | 1.06× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,586.0 | 26,047.0 | 1.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,262.5 | 4,968.0 | 1.06× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,810.4 | 10,182.1 | 1.06× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,275.5 | 4,959.5 | 1.06× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 988.5 | 926.5 | 1.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,716.5 | 17,516.0 | 1.07× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,575.7 | 8,957.6 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,077.5 | 17,845.5 | 1.07× faster |
| tan | 1,024 elements | 8,243.2 | 7,695.7 | 1.07× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52,433.5 | 48,919.5 | 1.07× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,204.2 | 8,585.9 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 20,691.0 | 19,276.5 | 1.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,658.7 | 12,724.5 | 1.07× faster |
| log2 | 1,024 elements | 7,405.0 | 6,883.9 | 1.08× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 930.0 | 864.5 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,853.2 | 12,866.2 | 1.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,076.0 | 26,075.0 | 1.08× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,033.0 | 18,601.0 | 1.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,554.0 | 19,974.5 | 1.08× faster |
| sin | 1,024 elements | 7,080.3 | 6,552.9 | 1.08× faster |
| arcsin | 1,024 elements | 6,207.0 | 5,731.1 | 1.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,412.5 | 4,997.5 | 1.08× faster |
| square | 1,024 elements | 619.5 | 571.5 | 1.08× faster |
| log10 | 1,024 elements | 9,373.6 | 8,646.0 | 1.08× faster |
| in-place mod | 1,024 elements | 9,014.0 | 8,307.0 | 1.09× faster |
| normalize | 1,024 elements | 2,651.9 | 2,443.2 | 1.09× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,516.5 | 3,236.0 | 1.09× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 945.0 | 869.5 | 1.09× faster |
| integer operator.greater | 1,024 elements, int64 | 714.8 | 656.9 | 1.09× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,134.5 | 1,042.0 | 1.09× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 789.7 | 725.3 | 1.09× faster |
| Output reuse: less equal | 512 × 3, float64 | 841.1 | 770.8 | 1.09× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,445.5 | 4,989.5 | 1.09× faster |
| integer operator.greater equal | 1,024 elements, int64 | 719.7 | 658.4 | 1.09× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,605.9 | 3,281.3 | 1.10× faster |
| arccos | 1,024 elements | 6,639.4 | 6,040.4 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 286.3 | 260.4 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.8 | 128.0 | 1.10× faster |
| sin out | 512 elements | 4,085.1 | 3,710.5 | 1.10× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,263.0 | 1,146.5 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,198.0 | 19,169.0 | 1.11× faster |
| integer remainder | 1,024 elements, int64 | 8,476.9 | 7,655.9 | 1.11× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,463.3 | 7,637.1 | 1.11× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,029.5 | 928.5 | 1.11× faster |
| divmod | 1,024 elements | 10,233.5 | 9,226.8 | 1.11× faster |
| integer mod | 1,024 elements, int64 | 8,487.1 | 7,647.1 | 1.11× faster |
| integer operator.absolute | 1,024 elements, int64 | 688.3 | 619.4 | 1.11× faster |
| pow | 3 elements | 421.4 | 377.4 | 1.12× faster |
| integer operator.less | 1,024 elements, int64 | 735.6 | 657.6 | 1.12× faster |
| power | 3 elements | 422.2 | 377.3 | 1.12× faster |
| integer operator.less equal | 1,024 elements, int64 | 738.3 | 657.3 | 1.12× faster |
| Array method: transpose | 3 elements | 236.3 | 210.1 | 1.12× faster |
| cos | 1,024 elements | 7,672.8 | 6,816.5 | 1.13× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,008.0 | 2,664.4 | 1.13× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 23,752.0 | 20,900.0 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 139.4 | 122.6 | 1.14× faster |
| linalg.norm | 1,024 elements | 1,179.3 | 1,033.6 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 178.5 | 156.3 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 898.0 | 786.0 | 1.14× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,945.5 | 14,823.5 | 1.14× faster |
| Output reuse: exp | 512 × 3, float64 | 8,668.2 | 7,573.8 | 1.14× faster |
| Output reuse: signbit | 512 × 3, float64 | 600.5 | 523.3 | 1.15× faster |
| Output reuse: log1p | 8 × 3, float64 | 574.8 | 500.6 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.6 | 119.6 | 1.15× faster |
| Array method: transpose | 1,024 elements | 238.4 | 206.9 | 1.15× faster |
| Output reuse: sinh | 8 × 3, float64 | 737.1 | 638.0 | 1.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,203.0 | 7,052.0 | 1.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,742.0 | 1,497.0 | 1.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,159.5 | 2,714.5 | 1.16× faster |
| Output reuse: expm1 | 8 × 3, float64 | 563.6 | 484.2 | 1.16× faster |
| ptp | 1,024 elements | 2,519.3 | 2,164.2 | 1.16× faster |
| exp | 1,024 elements | 6,007.7 | 5,144.8 | 1.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,168.5 | 3,567.0 | 1.17× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,447.0 | 2,088.6 | 1.17× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,405.0 | 14,831.5 | 1.17× faster |
| square | 3 elements | 376.3 | 320.6 | 1.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,564.5 | 3,870.0 | 1.18× faster |
| remainder | 3 elements | 399.2 | 338.4 | 1.18× faster |
| Output reuse: degrees | 8 × 3, float64 | 414.1 | 350.6 | 1.18× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,454.0 | 2,921.5 | 1.18× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,406.0 | 3,721.0 | 1.18× faster |
| trunc | 3 elements | 382.8 | 323.0 | 1.19× faster |
| Output reuse: arctan | 8 × 3, float64 | 525.9 | 443.7 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,667.5 | 7,298.0 | 1.19× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,394.1 | 1,173.1 | 1.19× faster |
| Output reuse: log | 8 × 3, float64 | 538.7 | 451.2 | 1.19× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,438.5 | 15,423.5 | 1.20× faster |
| Output reuse: arcsin | 8 × 3, float64 | 541.3 | 452.4 | 1.20× faster |
| integer minimum | 1,024 elements, int64 | 651.3 | 540.9 | 1.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,238.0 | 3,498.5 | 1.21× faster |
| operator.divmod | 1,024 elements | 10,144.9 | 8,371.6 | 1.21× faster |
| integer divmod | 1,024 elements, int64 | 10,137.6 | 8,353.5 | 1.21× faster |
| Array method: astype | 1,024 elements | 781.9 | 644.2 | 1.21× faster |
| Array method: tobytes | 3 elements | 107.0 | 88.1 | 1.21× faster |
| Array method: tolist | 3 elements | 138.4 | 113.8 | 1.22× faster |
| Output reuse: trunc | 8 × 3, float64 | 396.7 | 325.2 | 1.22× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,192.2 | 1,796.4 | 1.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,798.0 | 3,110.5 | 1.22× faster |
| Output reuse: log10 | 8 × 3, float64 | 630.1 | 514.4 | 1.22× faster |
| Output reuse: log2 | 8 × 3, float64 | 567.6 | 462.3 | 1.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,815.5 | 2,274.5 | 1.24× faster |
| floor divide | 3 elements | 400.3 | 322.5 | 1.24× faster |
| integer maximum | 1,024 elements, int64 | 650.1 | 521.9 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,307.0 | 5,041.5 | 1.25× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,063.6 | 16,034.5 | 1.25× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 526.1 | 420.0 | 1.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,816.5 | 3,033.0 | 1.26× faster |
| subtract | 1,024 elements | 652.6 | 518.3 | 1.26× faster |
| arctan | 1,024 elements | 7,603.8 | 6,034.7 | 1.26× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,418.5 | 1,125.6 | 1.26× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,065.0 | 6,397.0 | 1.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,330.0 | 5,009.5 | 1.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,474.5 | 5,117.5 | 1.27× faster |
| multiply | 1,024 elements | 757.3 | 597.4 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,385.6 | 45,971.5 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,725.0 | 9,999.3 | 1.27× faster |
| where | 1,024 elements | 1,706.9 | 1,338.2 | 1.28× faster |
| Output reuse: square | 512 × 3, float64 | 769.1 | 602.7 | 1.28× faster |
| Output reuse: exp | 8 × 3, float64 | 536.7 | 420.4 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,970.9 | 50,862.2 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,547.0 | 9,805.8 | 1.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,838.5 | 2,218.0 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,902.5 | 3,043.0 | 1.28× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,293.0 | 1,782.5 | 1.29× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,006.0 | 782.0 | 1.29× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 962.0 | 746.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,509.5 | 5,041.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,763.0 | 2,912.5 | 1.29× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,958.0 | 3,058.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,076.5 | 831.5 | 1.29× faster |
| Output reuse: square | 8 × 3, float64 | 401.6 | 309.3 | 1.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,475.5 | 6,520.0 | 1.30× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,085.3 | 832.2 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,716.3 | 9,741.2 | 1.31× faster |
| random.randint | 1,024 elements | 11,589.0 | 8,861.3 | 1.31× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,035.5 | 1,548.5 | 1.31× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,019.5 | 774.5 | 1.32× faster |
| in-place power | 1,024 elements | 848.5 | 644.0 | 1.32× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,257.4 | 953.6 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,864.5 | 2,922.5 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,148.5 | 3,115.5 | 1.33× faster |
| Arguments: take clip | 512 × 3, float64 | 2,401.2 | 1,796.1 | 1.34× faster |
| clip | 1,024 elements | 2,300.6 | 1,715.0 | 1.34× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,918.5 | 2,921.0 | 1.34× faster |
| Output reuse: divide | 512 × 3, float64 | 1,470.5 | 1,095.6 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.6 | 116.1 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,605.5 | 6,357.0 | 1.35× faster |
| signbit | 1,024 elements | 539.1 | 395.5 | 1.36× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,359.9 | 996.4 | 1.36× faster |
| frombuffer.writable | 3 elements | 237.1 | 172.7 | 1.37× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,414.6 | 1,021.4 | 1.38× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,774.0 | 2,717.0 | 1.39× faster |
| squeeze | 1 × 3 | 287.8 | 206.9 | 1.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,990.5 | 6,437.5 | 1.40× faster |
| Array method: ravel | 3 elements | 137.8 | 98.6 | 1.40× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,396.0 | 998.0 | 1.40× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,894.9 | 1,351.0 | 1.40× faster |
| random.seed | seed value | 1,380.2 | 983.4 | 1.40× faster |
| Array method: ravel | 1,024 elements | 138.2 | 98.1 | 1.41× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,940.0 | 2,796.0 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,521.0 | 1,078.5 | 1.41× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 385.7 | 273.0 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,524.5 | 1,079.0 | 1.41× faster |
| integer floor divide | 1,024 elements, int64 | 8,317.4 | 5,885.2 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,336.0 | 15,090.5 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,989.5 | 15,542.0 | 1.41× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,590.5 | 1,118.5 | 1.42× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,121.5 | 788.5 | 1.42× faster |
| float64 | scalar 1,024 | 132.1 | 92.7 | 1.43× faster |
| hypot | 1,024 elements | 9,126.2 | 6,393.6 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,397.0 | 978.5 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,509.0 | 1,055.5 | 1.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,111.0 | 2,871.0 | 1.43× faster |
| operator.floordiv | 1,024 elements | 8,428.0 | 5,860.5 | 1.44× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,330.5 | 14,132.5 | 1.44× faster |
| amax | 1,024 elements | 1,487.7 | 1,034.0 | 1.44× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 551.6 | 383.0 | 1.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,179.5 | 2,902.0 | 1.44× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,813.5 | 15,146.0 | 1.44× faster |
| Array method: reshape | 1,024 elements | 230.3 | 159.9 | 1.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,285.0 | 5,748.5 | 1.44× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,653.5 | 2,534.0 | 1.44× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,490.1 | 1,032.9 | 1.44× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,189.6 | 824.5 | 1.44× faster |
| Arguments: take clip | 8 × 3, float64 | 974.6 | 675.4 | 1.44× faster |
| float64 | scalar 3 | 132.1 | 91.5 | 1.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,393.0 | 5,790.0 | 1.45× faster |
| amin | 1,024 elements | 1,499.7 | 1,032.8 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,387.5 | 14,714.0 | 1.45× faster |
| Arguments: astype dtype | 8 × 3, float64 | 390.8 | 268.7 | 1.45× faster |
| Array method: prod | 1,024 elements | 1,744.4 | 1,197.6 | 1.46× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,589.5 | 2,462.5 | 1.46× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,198.8 | 822.2 | 1.46× faster |
| Output reuse: floor divide | 8 × 3, float64 | 857.8 | 587.7 | 1.46× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,231.0 | 842.0 | 1.46× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,582.5 | 1,082.0 | 1.46× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,327.5 | 907.5 | 1.46× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,131.5 | 772.5 | 1.46× faster |
| take | 1,024 elements | 2,280.4 | 1,556.8 | 1.46× faster |
| Array method: reshape | 3 elements | 207.3 | 141.5 | 1.47× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,135.5 | 774.5 | 1.47× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,983.9 | 1,350.6 | 1.47× faster |
| integer multiply | 1,024 elements, int64 | 778.3 | 529.6 | 1.47× faster |
| add | 1,024 elements | 836.6 | 568.5 | 1.47× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,217.5 | 14,406.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,535.5 | 3,078.0 | 1.47× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,111.8 | 17,024.2 | 1.48× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,042.5 | 16,977.0 | 1.48× faster |
| interp | 1,024 elements | 7,301.8 | 4,947.4 | 1.48× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,025.0 | 14,229.5 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,958.0 | 1,997.5 | 1.48× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,379.5 | 931.5 | 1.48× faster |
| Output reuse: invert | 512 × 3, int64 | 728.1 | 491.6 | 1.48× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,668.5 | 2,470.5 | 1.48× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,382.0 | 930.5 | 1.49× faster |
| frombuffer | 3 elements | 251.8 | 169.5 | 1.49× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,824.0 | 2,573.5 | 1.49× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,447.0 | 973.5 | 1.49× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,505.5 | 3,029.0 | 1.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,818.0 | 3,238.0 | 1.49× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,731.5 | 2,500.0 | 1.49× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,822.5 | 14,619.0 | 1.49× faster |
| frombuffer | 1,024 elements | 252.9 | 169.3 | 1.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,494.5 | 3,008.5 | 1.49× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,037.1 | 694.0 | 1.49× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,633.5 | 3,099.0 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,815.0 | 4,547.0 | 1.50× faster |
| Arguments: take wrap | 8 × 3, float64 | 988.5 | 659.1 | 1.50× faster |
| iterable | 1,024 elements | 124.6 | 83.0 | 1.50× faster |
| Output reuse: remainder | 8 × 3, float64 | 835.8 | 556.6 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,848.5 | 2,561.0 | 1.50× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,816.2 | 17,159.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,606.0 | 1,067.0 | 1.51× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,167.0 | 774.0 | 1.51× faster |
| concatenate | 1,024 elements | 1,004.1 | 665.8 | 1.51× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,453.5 | 963.0 | 1.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,105.0 | 2,056.5 | 1.51× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,831.5 | 2,537.5 | 1.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,157.5 | 2,088.0 | 1.51× faster |
| atleast 1d | 1,024 elements | 246.9 | 163.2 | 1.51× faster |
| concatenate | 3 elements | 581.4 | 383.2 | 1.52× faster |
| mod | 3 elements | 513.7 | 338.4 | 1.52× faster |
| atleast 1d | 3 elements | 247.9 | 163.3 | 1.52× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,155.0 | 760.5 | 1.52× faster |
| iterable | 3 elements | 125.5 | 82.5 | 1.52× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,865.5 | 4,508.5 | 1.52× faster |
| Output reuse: power | 8 × 3, float64 | 1,062.2 | 697.2 | 1.52× faster |
| in-place floor divide | 1,024 elements | 2,024.0 | 1,328.5 | 1.52× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,428.0 | 936.0 | 1.53× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,373.5 | 899.0 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,249.0 | 2,124.7 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,798.5 | 3,136.5 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,853.0 | 3,170.5 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,444.5 | 12,046.5 | 1.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,915.0 | 11,682.5 | 1.53× faster |
| ndim | 1,024 elements | 184.5 | 120.2 | 1.53× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,327.0 | 864.5 | 1.53× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,166.0 | 758.5 | 1.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,963.0 | 1,927.0 | 1.54× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,396.5 | 907.5 | 1.54× faster |
| Arguments: fromiter count | 512 Python integers | 10,277.9 | 6,676.0 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,390.0 | 898.0 | 1.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,933.5 | 4,475.5 | 1.55× faster |
| flip | 3 elements | 414.4 | 267.4 | 1.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,098.0 | 12,321.5 | 1.55× faster |
| flip | 1,024 elements | 414.5 | 267.3 | 1.55× faster |
| integer true divide | 1,024 elements, int64 | 2,424.5 | 1,563.2 | 1.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,291.5 | 11,121.5 | 1.55× faster |
| fromiter | 1,024 elements | 19,954.1 | 12,829.7 | 1.56× faster |
| Output reuse: abs | 512 × 3, float64 | 777.7 | 499.3 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,375.0 | 11,787.0 | 1.56× faster |
| integer divide | 1,024 elements, int64 | 2,440.6 | 1,564.0 | 1.56× faster |
| ndim | 3 elements | 183.8 | 117.7 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,353.5 | 12,392.5 | 1.56× faster |
| interp.periodic | 1,024 elements | 38,422.5 | 24,594.6 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,197.0 | 765.5 | 1.56× faster |
| bitwise and | 1,024 elements | 680.1 | 434.7 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,234.0 | 787.5 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,600.0 | 11,198.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,242.5 | 785.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,436.5 | 907.5 | 1.58× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,176.0 | 741.5 | 1.59× faster |
| in-place right shift | 1,024 elements | 1,288.0 | 810.5 | 1.59× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,559.5 | 980.0 | 1.59× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,096.5 | 688.7 | 1.59× faster |
| nvarray | 3 elements | 168.9 | 105.8 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,483.5 | 928.0 | 1.60× faster |
| Arguments: transpose axes | 8 × 3, float64 | 477.2 | 298.3 | 1.60× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,493.8 | 3,432.1 | 1.60× faster |
| bitwise xor | 1,024 elements | 672.4 | 419.3 | 1.60× faster |
| integer subtract | 1,024 elements, int64 | 659.0 | 409.8 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,985.0 | 11,804.5 | 1.61× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,472.5 | 915.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,779.0 | 4,829.0 | 1.61× faster |
| zeros | 3 elements | 168.9 | 104.8 | 1.61× faster |
| copysign | 3 elements | 402.1 | 249.2 | 1.61× faster |
| Arguments: transpose axes | 512 × 3, float64 | 483.1 | 299.2 | 1.61× faster |
| Output reuse: tan | 8 × 3, float64 | 555.9 | 343.1 | 1.62× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,258.0 | 776.0 | 1.62× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,497.0 | 1,540.1 | 1.62× faster |
| bitwise or | 1,024 elements | 679.7 | 419.1 | 1.62× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,208.9 | 1,361.3 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,130.5 | 5,002.0 | 1.63× faster |
| Arguments: empty like shape | 8 × 3, float64 | 388.9 | 238.3 | 1.63× faster |
| empty | 3 elements | 166.9 | 102.2 | 1.63× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 28,313.0 | 17,324.5 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,599.5 | 2,808.5 | 1.64× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,251.5 | 761.5 | 1.64× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,194.0 | 726.0 | 1.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,285.5 | 1,995.0 | 1.65× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,163.0 | 706.0 | 1.65× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,154.5 | 700.5 | 1.65× faster |
| array equal | 1,024 elements | 1,632.8 | 990.7 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,464.0 | 2,708.5 | 1.65× faster |
| Output reuse: cos | 8 × 3, float64 | 539.0 | 327.0 | 1.65× faster |
| integer negative | 1,024 elements, int64 | 532.2 | 322.5 | 1.65× faster |
| indices | 32 × 32 | 3,141.1 | 1,895.9 | 1.66× faster |
| Arguments: fromiter count | 8 Python integers | 708.1 | 427.0 | 1.66× faster |
| Output reuse: logical not | 8 × 3, float64 | 421.6 | 253.0 | 1.67× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,092.3 | 654.8 | 1.67× faster |
| Output reuse: add | 512 × 3, float64 | 1,016.1 | 608.8 | 1.67× faster |
| var | 1,024 elements | 10,726.7 | 6,421.5 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,236.5 | 740.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,106.5 | 4,851.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,206.5 | 719.5 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,413.0 | 5,004.0 | 1.68× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.5 | 656.0 | 1.69× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,256.5 | 743.5 | 1.69× faster |
| diagonal | 32 × 32 | 601.5 | 355.6 | 1.69× faster |
| fromiter | 3 elements | 534.0 | 315.4 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 761.0 | 449.0 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,249.5 | 736.5 | 1.70× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,023.2 | 602.2 | 1.70× faster |
| Output reuse: sin | 8 × 3, float64 | 561.4 | 329.9 | 1.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 23,916.0 | 14,019.5 | 1.71× faster |
| diagonal | 1 × 3 | 612.1 | 358.4 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,248.5 | 731.0 | 1.71× faster |
| Output reuse: arccos | 8 × 3, float64 | 546.2 | 319.7 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,289.5 | 754.5 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,245.5 | 726.0 | 1.72× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,374.5 | 801.0 | 1.72× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 891.5 | 519.3 | 1.72× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,155.4 | 672.6 | 1.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,205.0 | 699.5 | 1.72× faster |
| Arguments: asarray copy | 512 × 3, float64 | 208.2 | 120.8 | 1.72× faster |
| array | 3 elements | 318.7 | 184.3 | 1.73× faster |
| operator.xor | 1,024 elements | 757.6 | 437.8 | 1.73× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,268.5 | 732.0 | 1.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,392.5 | 14,068.5 | 1.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,525.5 | 3,763.0 | 1.73× faster |
| Arguments: astype copy | 512 × 3, float64 | 207.8 | 119.8 | 1.73× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,255.0 | 723.5 | 1.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,978.0 | 14,390.0 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,980.5 | 2,867.5 | 1.74× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,035.5 | 595.5 | 1.74× faster |
| Arguments: array copy | 512 × 3, float64 | 213.4 | 122.7 | 1.74× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,219.5 | 701.0 | 1.74× faster |
| integer operator.multiply | 1,024 elements, int64 | 914.2 | 525.0 | 1.74× faster |
| integer operator.negative | 1,024 elements, int64 | 619.3 | 355.5 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,558.5 | 2,034.5 | 1.75× faster |
| empty like | 3 elements | 279.7 | 159.9 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,021.0 | 2,858.5 | 1.76× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 727.5 | 413.1 | 1.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,337.5 | 3,591.5 | 1.76× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,268.0 | 718.5 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,610.5 | 2,045.0 | 1.77× faster |
| array equiv | 1,024 elements | 1,942.5 | 1,099.9 | 1.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,687.5 | 14,542.0 | 1.77× faster |
| nvarray | 1,024 elements | 292.0 | 165.3 | 1.77× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,133.6 | 1,772.3 | 1.77× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,455.5 | 822.5 | 1.77× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,268.0 | 1,845.5 | 1.77× faster |
| Array protocol: unpickle | 3 int64 elements | 2,815.7 | 1,588.7 | 1.77× faster |
| zeros | 1,024 elements | 321.2 | 181.0 | 1.77× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,264.5 | 712.0 | 1.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,218.5 | 12,503.5 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,263.5 | 711.0 | 1.78× faster |
| negative | 1,024 elements | 565.9 | 318.2 | 1.78× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,742.5 | 4,914.0 | 1.78× faster |
| where(condition): 1d | 8 elements | 395.6 | 222.3 | 1.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,859.0 | 10,596.0 | 1.78× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 440.9 | 247.3 | 1.78× faster |
| Output reuse: take | 8 × 3, float64 | 1,532.2 | 857.6 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,275.5 | 1,832.0 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,134.0 | 634.0 | 1.79× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,082.5 | 2,280.0 | 1.79× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,345.5 | 751.0 | 1.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,067.0 | 2,269.5 | 1.79× faster |
| fabs | 3 elements | 366.7 | 204.6 | 1.79× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,014.5 | 2,797.5 | 1.79× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,107.3 | 617.4 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,376.5 | 10,205.5 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,456.5 | 2,473.0 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,330.5 | 12,376.5 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,909.5 | 12,142.0 | 1.80× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,220.0 | 1,229.5 | 1.81× faster |
| fmin | 3 elements | 434.3 | 240.3 | 1.81× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,574.5 | 871.0 | 1.81× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,291.0 | 714.0 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,242.5 | 10,087.5 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,497.0 | 11,882.5 | 1.81× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 451.0 | 249.1 | 1.81× faster |
| add | 3 elements | 379.5 | 209.5 | 1.81× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,343.0 | 741.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,793.5 | 2,092.0 | 1.81× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,059.0 | 583.5 | 1.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,506.0 | 12,951.5 | 1.81× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,032.0 | 568.5 | 1.82× faster |
| multiply | 3 elements | 379.4 | 209.0 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,940.0 | 2,169.5 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,027.5 | 10,463.0 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,791.0 | 13,069.0 | 1.82× faster |
| subtract | 3 elements | 378.5 | 207.9 | 1.82× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,140.0 | 1.82× faster |
| size | 3 elements | 218.7 | 120.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,056.0 | 579.0 | 1.82× faster |
| bincount | 3 elements | 351.5 | 192.4 | 1.83× faster |
| Arguments: empty like shape | 512 × 3, float64 | 437.8 | 239.5 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,055.0 | 4,952.0 | 1.83× faster |
| Output reuse: stack | 512 × 3, float64 | 7,176.5 | 3,907.4 | 1.84× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,244.0 | 2,852.0 | 1.84× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,914.0 | 2,126.0 | 1.84× faster |
| integer operator.subtract | 1,024 elements, int64 | 792.6 | 430.3 | 1.84× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,225.3 | 1,750.3 | 1.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,739.0 | 2,028.5 | 1.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,647.5 | 2,520.5 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,069.5 | 2,206.0 | 1.84× faster |
| Arguments: bincount weights | 8 elements | 513.8 | 278.5 | 1.84× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,081.0 | 585.5 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,288.5 | 1,781.0 | 1.85× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,093.0 | 591.5 | 1.85× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,370.5 | 3,442.5 | 1.85× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,293.5 | 698.0 | 1.85× faster |
| var | 3 elements | 9,169.2 | 4,946.7 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,710.0 | 2,539.5 | 1.85× faster |
| sinh | 3 elements | 401.9 | 216.2 | 1.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,666.5 | 2,507.0 | 1.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,051.5 | 12,382.5 | 1.86× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,513.0 | 1,349.9 | 1.86× faster |
| Array method: all | 1,024 elements | 1,275.2 | 684.7 | 1.86× faster |
| atleast 2d | 1,024 elements | 473.7 | 254.2 | 1.86× faster |
| size | 1,024 elements | 224.6 | 120.4 | 1.87× faster |
| arcsinh | 3 elements | 409.8 | 219.6 | 1.87× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,064.0 | 569.5 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,267.0 | 2,281.5 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,876.0 | 2,606.5 | 1.87× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,072.5 | 573.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,769.5 | 2,548.0 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,143.5 | 12,354.5 | 1.87× faster |
| integer add | 1,024 elements, int64 | 662.8 | 353.6 | 1.87× faster |
| integer operator.add | 1,024 elements, int64 | 803.8 | 428.5 | 1.88× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,250.0 | 666.0 | 1.88× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,179.5 | 2,223.0 | 1.88× faster |
| Output reuse: radians | 8 × 3, float64 | 415.9 | 221.2 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 394.9 | 209.8 | 1.88× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,507.8 | 2,394.1 | 1.88× faster |
| empty | 1,024 elements | 220.2 | 116.9 | 1.88× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,007.1 | 533.8 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,062.5 | 563.0 | 1.89× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,225.5 | 1.89× faster |
| copy | 3 elements | 425.5 | 225.2 | 1.89× faster |
| Array method: copy | 3 elements | 241.3 | 127.6 | 1.89× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 780.8 | 412.7 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,390.5 | 2,847.5 | 1.89× faster |
| Arguments: tobytes order | 512 × 3, float64 | 977.0 | 516.0 | 1.89× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,203.0 | 2,746.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,493.0 | 2,365.5 | 1.90× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,082.0 | 569.0 | 1.90× faster |
| Array method: flatten | 3 elements | 247.4 | 130.1 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,134.5 | 11,632.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,247.5 | 2,228.5 | 1.91× faster |
| squeeze | 1 × 16 × 64 | 292.1 | 153.1 | 1.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,680.0 | 3,500.5 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,959.0 | 1,025.5 | 1.91× faster |
| logical xor | 3 elements | 386.4 | 201.8 | 1.91× faster |
| fmin.different | 3 elements | 394.1 | 205.8 | 1.91× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,114.5 | 581.5 | 1.92× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 455.0 | 237.0 | 1.92× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,770.5 | 1,442.5 | 1.92× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,696.0 | 2,445.0 | 1.92× faster |
| fmax | 3 elements | 464.5 | 241.8 | 1.92× faster |
| Output reuse: divide | 8 × 3, float64 | 660.9 | 343.7 | 1.92× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,091.5 | 567.5 | 1.92× faster |
| atleast 2d | 3 elements | 490.7 | 254.5 | 1.93× faster |
| log1p | 3 elements | 386.8 | 200.6 | 1.93× faster |
| frombuffer.writable | 1,024 elements | 330.7 | 171.4 | 1.93× faster |
| column stack | 1,024 elements | 2,543.6 | 1,316.3 | 1.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,615.0 | 2,904.5 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,432.5 | 11,585.5 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,767.5 | 11,237.5 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,759.5 | 906.5 | 1.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,179.5 | 2,667.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,189.5 | 1,641.5 | 1.94× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,160.0 | 2,140.5 | 1.94× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,094.5 | 563.0 | 1.94× faster |
| absolute | 1,024 elements | 612.3 | 314.7 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,302.5 | 1,696.5 | 1.95× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,107.5 | 2,623.0 | 1.95× faster |
| abs | 1,024 elements | 611.4 | 313.9 | 1.95× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,675.5 | 2,912.0 | 1.95× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,209.5 | 1,133.5 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,964.0 | 1,007.5 | 1.95× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,086.5 | 557.0 | 1.95× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,111.0 | 2,106.5 | 1.95× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,103.0 | 565.0 | 1.95× faster |
| searchsorted | 1,024 elements | 13,605.6 | 6,964.9 | 1.95× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,091.5 | 558.5 | 1.95× faster |
| arange | 1,024 elements | 662.0 | 338.5 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,579.5 | 2,338.5 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 663.5 | 1.96× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,054.5 | 537.5 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,968.5 | 2,532.0 | 1.96× faster |
| arcsin | 3 elements | 381.7 | 194.5 | 1.96× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,952.5 | 1,504.0 | 1.96× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,068.0 | 544.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,884.0 | 11,141.0 | 1.96× faster |
| Output reuse: ceil | 8 × 3, float64 | 404.9 | 206.1 | 1.96× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,968.5 | 1,508.5 | 1.97× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,953.5 | 1,500.5 | 1.97× faster |
| log10 | 3 elements | 387.8 | 197.0 | 1.97× faster |
| array split | 1,024 elements | 5,719.2 | 2,905.1 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,522.5 | 2,295.5 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,172.0 | 1,607.0 | 1.97× faster |
| rint | 3 elements | 366.5 | 185.5 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,420.5 | 2,236.5 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,425.5 | 2,238.0 | 1.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,615.5 | 2,333.5 | 1.98× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,159.0 | 584.5 | 1.98× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,155.0 | 582.0 | 1.98× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 457.5 | 230.5 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,702.0 | 2,368.5 | 1.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,523.0 | 2,277.0 | 1.99× faster |
| expm1 | 3 elements | 381.8 | 192.1 | 1.99× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,059.5 | 533.0 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,609.5 | 809.5 | 1.99× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,408.0 | 2,214.0 | 1.99× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,134.5 | 3,581.5 | 1.99× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,005.5 | 1,506.5 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,064.5 | 1,534.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,201.5 | 601.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,017.5 | 2,509.5 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,379.0 | 689.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,611.5 | 2,803.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,410.0 | 3,701.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,081.0 | 539.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,601.0 | 799.0 | 2.00× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,199.2 | 13,542.6 | 2.01× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,382.0 | 687.5 | 2.01× faster |
| empty like | 1,024 elements | 312.9 | 155.6 | 2.01× faster |
| rad2deg | 3 elements | 336.0 | 166.8 | 2.01× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,458.0 | 2,708.0 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,183.5 | 1,579.5 | 2.02× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,267.5 | 1,620.0 | 2.02× faster |
| degrees | 3 elements | 336.7 | 166.8 | 2.02× faster |
| log | 3 elements | 379.8 | 188.1 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,771.0 | 2,855.5 | 2.02× faster |
| invert | 1,024 elements | 598.4 | 296.0 | 2.02× faster |
| bitwise invert | 1,024 elements | 597.1 | 294.9 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,185.0 | 585.0 | 2.03× faster |
| bitwise not | 1,024 elements | 598.8 | 295.3 | 2.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,430.5 | 1,690.5 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,758.0 | 1,850.5 | 2.03× faster |
| Output reuse: sign | 8 × 3, float64 | 424.3 | 208.9 | 2.03× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,103.0 | 543.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,961.5 | 2,930.5 | 2.03× faster |
| Output reuse: add | 8 × 3, float64 | 658.7 | 323.5 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,973.5 | 2,925.0 | 2.04× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,361.0 | 666.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,037.0 | 2,462.5 | 2.05× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,066.6 | 521.2 | 2.05× faster |
| copy | 1,024 elements | 641.3 | 313.3 | 2.05× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 457.5 | 223.5 | 2.05× faster |
| prod | 1,024 elements | 2,344.6 | 1,145.2 | 2.05× faster |
| Output reuse: rint | 8 × 3, float64 | 409.1 | 199.5 | 2.05× faster |
| logical or | 3 elements | 387.9 | 189.0 | 2.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,825.5 | 2,349.0 | 2.05× faster |
| sin out | 8 elements | 445.5 | 216.8 | 2.05× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 758.0 | 368.8 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.5 | 2,330.0 | 2.06× faster |
| cumprod | 1,024 elements | 5,229.5 | 2,537.2 | 2.06× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,093.0 | 530.0 | 2.06× faster |
| exp | 3 elements | 382.1 | 185.1 | 2.06× faster |
| split | 1,024 elements | 6,234.6 | 3,020.1 | 2.06× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,076.0 | 521.0 | 2.07× faster |
| deg2rad | 3 elements | 336.7 | 163.0 | 2.07× faster |
| divide | 3 elements | 367.4 | 177.8 | 2.07× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 467.0 | 226.0 | 2.07× faster |
| arctan | 3 elements | 383.5 | 185.5 | 2.07× faster |
| true divide | 3 elements | 367.2 | 177.4 | 2.07× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.5 | 535.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,453.0 | 2,150.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,014.0 | 2,419.0 | 2.07× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,190.0 | 574.0 | 2.07× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,025.2 | 1,940.5 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,614.5 | 1,740.0 | 2.08× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,349.8 | 649.3 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,193.0 | 573.5 | 2.08× faster |
| radians | 3 elements | 337.0 | 162.0 | 2.08× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,725.0 | 5,633.9 | 2.08× faster |
| Output reuse: sqrt | 8 × 3, float64 | 392.0 | 188.3 | 2.08× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,167.5 | 559.5 | 2.09× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 762.2 | 365.2 | 2.09× faster |
| arctan2 | 3 elements | 414.5 | 198.4 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,179.5 | 1,519.5 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,507.0 | 2,153.5 | 2.09× faster |
| nonzero | 1,024 elements | 2,899.7 | 1,384.4 | 2.09× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,129.5 | 1,971.3 | 2.09× faster |
| Arguments: interp period | 512 elements | 16,579.3 | 7,914.2 | 2.09× faster |
| isneginf | 1,024 elements | 1,728.8 | 825.2 | 2.10× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,186.0 | 566.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,523.0 | 1,681.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,848.5 | 2,789.5 | 2.10× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 765.9 | 364.5 | 2.10× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,075.0 | 511.5 | 2.10× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,169.5 | 555.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,184.0 | 561.5 | 2.11× faster |
| Output reuse: multiply | 8 × 3, float64 | 665.8 | 315.7 | 2.11× faster |
| Array method: astype | 3 elements | 308.2 | 146.1 | 2.11× faster |
| where(condition): 2d | 8 × 2 | 677.9 | 321.2 | 2.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,974.0 | 2,827.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,239.5 | 586.5 | 2.11× faster |
| Output reuse: subtract | 8 × 3, float64 | 674.1 | 318.6 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,219.0 | 576.0 | 2.12× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 487.0 | 230.0 | 2.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,245.5 | 1,532.0 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,065.0 | 502.5 | 2.12× faster |
| arange | 3 elements | 358.0 | 168.9 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,731.0 | 816.5 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,208.5 | 568.0 | 2.13× faster |
| Array method: flatten | 1,024 elements | 413.5 | 194.2 | 2.13× faster |
| integer divmod | 3 elements, int64 | 956.8 | 449.2 | 2.13× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,196.0 | 559.5 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 739.5 | 345.5 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 732.0 | 341.0 | 2.15× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,922.0 | 1,361.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,653.0 | 2,167.0 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,168.5 | 544.0 | 2.15× faster |
| signbit | 3 elements | 370.0 | 172.0 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,176.5 | 546.5 | 2.15× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,686.5 | 1,710.5 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,230.0 | 1,498.5 | 2.16× faster |
| operator.divmod | 3 elements | 1,020.2 | 473.3 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,829.0 | 8,724.5 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 482.5 | 223.5 | 2.16× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,261.0 | 1,509.5 | 2.16× faster |
| integer floor divide | 3 elements, int64 | 396.6 | 183.4 | 2.16× faster |
| Output reuse: concatenate | 8 × 3, float64 | 818.1 | 378.1 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 743.0 | 343.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,620.5 | 2,132.5 | 2.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,357.0 | 5,700.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,276.0 | 588.0 | 2.17× faster |
| log2 | 3 elements | 412.9 | 189.8 | 2.18× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,294.0 | 594.0 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,092.5 | 960.5 | 2.18× faster |
| 3D vector subtraction | pre-existing rows | 438.9 | 201.3 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,697.0 | 1,695.5 | 2.18× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,067.0 | 489.0 | 2.18× faster |
| Array method: copy | 1,024 elements | 411.5 | 188.5 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,815.5 | 831.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,832.5 | 1,752.0 | 2.19× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,055.5 | 1,394.5 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,642.0 | 8,508.0 | 2.19× faster |
| 2D vector component-wise multiplication | pre-existing rows | 442.3 | 201.6 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,863.5 | 2,216.5 | 2.19× faster |
| 3D vector component-wise multiplication | pre-existing rows | 446.7 | 203.5 | 2.20× faster |
| 3D vector addition | pre-existing rows | 443.3 | 201.9 | 2.20× faster |
| integer operator.invert | 1,024 elements, int64 | 636.1 | 289.7 | 2.20× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,535.3 | 5,704.1 | 2.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,353.0 | 615.5 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,060.0 | 8,209.5 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,662.0 | 2,573.0 | 2.20× faster |
| 2D vector subtraction | pre-existing rows | 439.7 | 199.7 | 2.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,774.0 | 2,167.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,299.0 | 589.5 | 2.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,746.0 | 2,152.5 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,175.5 | 533.0 | 2.21× faster |
| array split | 3 elements | 5,044.5 | 2,285.3 | 2.21× faster |
| Output reuse: minimum | 8 × 3, float64 | 681.9 | 308.4 | 2.21× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,236.0 | 559.0 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,795.5 | 1,714.0 | 2.21× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,297.0 | 585.5 | 2.22× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,445.8 | 2,455.7 | 2.22× faster |
| 2D vector addition | pre-existing rows | 443.1 | 199.5 | 2.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,286.5 | 579.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,858.5 | 2,186.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,345.0 | 8,251.5 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,219.5 | 548.5 | 2.22× faster |
| Output reuse: maximum | 8 × 3, float64 | 675.6 | 303.1 | 2.23× faster |
| isnan | 3 elements | 382.9 | 171.7 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 866.5 | 388.5 | 2.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,668.5 | 11,057.0 | 2.23× faster |
| greater equal | 3 elements | 395.2 | 177.0 | 2.23× faster |
| isinf | 3 elements | 384.8 | 172.1 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,952.0 | 11,597.5 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,399.0 | 625.0 | 2.24× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,326.5 | 592.5 | 2.24× faster |
| integer remainder | 3 elements, int64 | 395.7 | 176.5 | 2.24× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,997.5 | 2,228.5 | 2.24× faster |
| integer mod | 3 elements, int64 | 395.7 | 176.4 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,219.5 | 543.5 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,830.0 | 11,495.5 | 2.25× faster |
| Array protocol: pickle | 3 int64 elements | 4,049.4 | 1,801.4 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,395.5 | 620.5 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,303.5 | 1,468.0 | 2.25× faster |
| squared distance | 1,024 elements | 1,584.4 | 703.7 | 2.25× faster |
| right shift | 3 elements | 372.6 | 165.3 | 2.25× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,933.4 | 2,187.8 | 2.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,691.5 | 1,192.5 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,225.0 | 542.0 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,766.5 | 1,223.5 | 2.26× faster |
| copysign | 1,024 elements | 1,292.4 | 571.2 | 2.26× faster |
| bitwise xor | 3 elements | 373.2 | 164.7 | 2.27× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,273.0 | 560.5 | 2.27× faster |
| Output reuse: signbit | 8 × 3, float64 | 397.3 | 174.7 | 2.27× faster |
| Output reuse: isnan | 8 × 3, float64 | 408.0 | 179.3 | 2.28× faster |
| bitwise and | 3 elements | 372.7 | 163.6 | 2.28× faster |
| flatnonzero | 1,024 elements | 3,375.4 | 1,479.0 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,816.0 | 1,232.5 | 2.28× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 4,125.5 | 1,805.1 | 2.29× faster |
| where(condition): 1d | 512 elements | 1,489.0 | 651.1 | 2.29× faster |
| isfinite | 3 elements | 390.4 | 170.7 | 2.29× faster |
| left shift | 3 elements | 378.0 | 165.2 | 2.29× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,263.8 | 1,426.2 | 2.29× faster |
| logical and | 3 elements | 389.3 | 169.9 | 2.29× faster |
| bitwise or | 3 elements | 374.9 | 163.3 | 2.30× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,909.0 | 2,136.5 | 2.30× faster |
| Output reuse: isinf | 8 × 3, float64 | 411.4 | 179.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,034.0 | 2,189.5 | 2.30× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,291.0 | 561.5 | 2.30× faster |
| transpose | 16 × 64 | 367.0 | 159.4 | 2.30× faster |
| hypot | 3 elements | 385.4 | 167.3 | 2.30× faster |
| sqrt out | 8 elements | 387.4 | 168.1 | 2.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,921.0 | 2,131.5 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,708.0 | 11,134.0 | 2.31× faster |
| Output reuse: vecdot | 8 × 3, float64 | 887.1 | 383.7 | 2.31× faster |
| Output reuse: isfinite | 8 × 3, float64 | 422.3 | 182.6 | 2.31× faster |
| split | 3 elements | 5,563.1 | 2,402.9 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 942.5 | 405.5 | 2.32× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,333.0 | 572.5 | 2.33× faster |
| transpose | 1 × 3 | 365.4 | 156.9 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,316.5 | 565.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,289.0 | 553.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,307.0 | 560.5 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,796.5 | 770.0 | 2.33× faster |
| Output reuse: abs | 8 × 3, float64 | 408.0 | 174.6 | 2.34× faster |
| Output reuse: right shift | 8 × 3, int64 | 766.5 | 327.9 | 2.34× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,771.0 | 2,040.5 | 2.34× faster |
| integer power | 1,024 elements, int64 | 2,369.7 | 1,013.0 | 2.34× faster |
| integer pow | 1,024 elements, int64 | 2,370.3 | 1,013.0 | 2.34× faster |
| linspace: dtype=int64 | 512 samples | 7,015.1 | 2,997.1 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 879.0 | 375.5 | 2.34× faster |
| Output reuse: invert | 8 × 3, int64 | 394.0 | 168.3 | 2.34× faster |
| integer pow | 3 elements, int64 | 375.3 | 160.3 | 2.34× faster |
| integer power | 3 elements, int64 | 375.9 | 160.3 | 2.34× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,320.5 | 563.0 | 2.35× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,740.3 | 2,446.5 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,871.0 | 1,223.5 | 2.35× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,375.0 | 1,863.5 | 2.35× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,285.0 | 547.0 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,362.0 | 2,279.0 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,721.5 | 3,280.5 | 2.35× faster |
| integer not equal | 3 elements, int64 | 381.7 | 162.1 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,371.5 | 2,279.5 | 2.36× faster |
| integer greater equal | 3 elements, int64 | 384.0 | 162.2 | 2.37× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,260.4 | 954.7 | 2.37× faster |
| integer greater | 3 elements, int64 | 383.9 | 162.0 | 2.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,782.5 | 1,174.0 | 2.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,854.0 | 1,625.5 | 2.37× faster |
| Output reuse: round | 8 × 3, float64 | 934.9 | 393.8 | 2.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,849.5 | 1,199.5 | 2.38× faster |
| not equal | 3 elements | 392.3 | 165.1 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,396.5 | 587.5 | 2.38× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 867.5 | 364.8 | 2.38× faster |
| tan | 3 elements | 351.0 | 147.6 | 2.38× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,057.0 | 1,285.5 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,445.5 | 1,866.5 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 950.5 | 399.0 | 2.38× faster |
| greater | 3 elements | 394.4 | 165.5 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,254.0 | 2,204.0 | 2.38× faster |
| floor | 3 elements | 347.4 | 145.7 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 866.0 | 363.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 22,841.0 | 9,569.0 | 2.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,375.5 | 576.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 945.0 | 395.5 | 2.39× faster |
| Output reuse: positive | 8 × 3, float64 | 404.6 | 169.0 | 2.39× faster |
| Output reuse: left shift | 8 × 3, int64 | 782.0 | 326.3 | 2.40× faster |
| ceil | 3 elements | 347.4 | 144.9 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,389.0 | 579.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 966.5 | 402.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 957.0 | 398.5 | 2.40× faster |
| less equal | 3 elements | 393.9 | 164.0 | 2.40× faster |
| nonzero | 3 elements | 504.3 | 209.7 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,177.0 | 3,399.5 | 2.41× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,915.0 | 1,211.0 | 2.41× faster |
| Output reuse: negative | 8 × 3, float64 | 425.0 | 176.3 | 2.41× faster |
| cos | 3 elements | 351.3 | 145.4 | 2.42× faster |
| integer subtract | 3 elements, int64 | 371.9 | 153.9 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,395.5 | 2,230.5 | 2.42× faster |
| minimum | 3 elements | 391.3 | 161.4 | 2.42× faster |
| equal | 3 elements | 394.1 | 162.5 | 2.43× faster |
| integer add | 3 elements, int64 | 373.2 | 153.8 | 2.43× faster |
| less | 3 elements | 395.7 | 162.9 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 688.5 | 282.5 | 2.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,340.5 | 550.0 | 2.44× faster |
| sin | 3 elements | 351.7 | 144.2 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 878.0 | 359.5 | 2.44× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,239.0 | 1,326.0 | 2.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,865.0 | 1,582.0 | 2.44× faster |
| isscalar | 1,024 elements | 680.4 | 277.8 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,732.5 | 1,520.5 | 2.45× faster |
| in-place mod | 3 elements | 887.5 | 361.0 | 2.46× faster |
| isscalar | 3 elements | 682.6 | 277.1 | 2.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,710.0 | 1,506.0 | 2.46× faster |
| maximum | 3 elements | 390.6 | 158.5 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,504.5 | 9,537.0 | 2.46× faster |
| integer equal | 3 elements, int64 | 400.5 | 162.3 | 2.47× faster |
| integer multiply | 3 elements, int64 | 379.8 | 153.9 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 881.5 | 357.0 | 2.47× faster |
| integer operator.remainder | 3 elements, int64 | 417.0 | 168.8 | 2.47× faster |
| Output reuse: fabs | 8 × 3, float64 | 418.5 | 169.4 | 2.47× faster |
| result type | 1,024 elements | 183.6 | 74.3 | 2.47× faster |
| integer less equal | 3 elements, int64 | 401.1 | 162.1 | 2.47× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 750.0 | 303.0 | 2.48× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,216.5 | 491.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,522.5 | 9,896.0 | 2.48× faster |
| shape | 3 elements | 205.0 | 82.7 | 2.48× faster |
| integer less | 3 elements, int64 | 401.4 | 161.5 | 2.49× faster |
| divmod | 3 elements | 959.7 | 385.9 | 2.49× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,170.2 | 871.7 | 2.49× faster |
| shape | 1,024 elements | 205.9 | 82.7 | 2.49× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,314.0 | 1,330.5 | 2.49× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,197.0 | 1,283.0 | 2.49× faster |
| result type | 3 elements | 183.9 | 73.8 | 2.49× faster |
| linspace: dtype=float64 | 512 samples | 5,670.1 | 2,274.7 | 2.49× faster |
| arccos | 3 elements | 346.0 | 138.5 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,076.5 | 1,231.0 | 2.50× faster |
| interp.unordered | 3 elements | 796.9 | 318.1 | 2.51× faster |
| random.rand | 3 elements | 520.2 | 207.5 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,773.5 | 9,863.0 | 2.51× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,375.0 | 547.0 | 2.51× faster |
| vstack | 1,024 elements | 2,366.1 | 941.1 | 2.51× faster |
| in-place floor divide | 3 elements | 923.0 | 367.0 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,337.5 | 531.5 | 2.52× faster |
| integer operator.power | 1,024 elements, int64 | 2,457.1 | 974.6 | 2.52× faster |
| unravel index | 3 elements | 798.3 | 316.4 | 2.52× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,241.5 | 492.0 | 2.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,348.0 | 1,721.5 | 2.53× faster |
| Output reuse: take | 512 × 3, float64 | 3,576.3 | 1,414.2 | 2.53× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 707.0 | 279.5 | 2.53× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,404.0 | 555.0 | 2.53× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 725.0 | 286.5 | 2.53× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 825.0 | 326.0 | 2.53× faster |
| frombuffer.offset | 3 elements | 474.7 | 187.2 | 2.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,928.5 | 1,547.5 | 2.54× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,367.0 | 538.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,189.0 | 1,252.5 | 2.55× faster |
| reshape | 1,024 elements | 654.5 | 256.6 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 749.0 | 293.5 | 2.55× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 704.5 | 276.0 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 682.0 | 267.0 | 2.55× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,394.6 | 10,331.1 | 2.55× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,463.5 | 572.0 | 2.56× faster |
| integer operator.power | 3 elements, int64 | 396.1 | 154.8 | 2.56× faster |
| operator.floordiv | 3 elements | 443.2 | 173.2 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,375.5 | 537.5 | 2.56× faster |
| count nonzero | 3 elements | 272.0 | 106.2 | 2.56× faster |
| frombuffer.offset | 1,024 elements | 474.3 | 185.1 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,222.0 | 1,255.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,444.0 | 562.0 | 2.57× faster |
| Output reuse: hypot | 8 × 3, float64 | 845.8 | 329.1 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 684.5 | 266.0 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,159.5 | 450.5 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,041.0 | 1,181.5 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,204.5 | 1,244.0 | 2.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,356.0 | 526.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,637.0 | 1,410.0 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 905.5 | 351.0 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,608.5 | 1,782.0 | 2.59× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,328.5 | 513.5 | 2.59× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 771.0 | 298.0 | 2.59× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,354.5 | 1,296.5 | 2.59× faster |
| 3D vector component-wise division | pre-existing rows | 428.3 | 165.4 | 2.59× faster |
| repeat | 1,024 elements | 2,849.5 | 1,095.8 | 2.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 761.0 | 292.5 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,373.5 | 527.5 | 2.60× faster |
| interp | 3 elements | 797.2 | 306.1 | 2.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,321.0 | 507.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,795.5 | 2,605.0 | 2.61× faster |
| integer operator.greater equal | 3 elements, int64 | 409.8 | 157.0 | 2.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,509.5 | 1,726.0 | 2.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,356.0 | 519.0 | 2.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,579.5 | 1,752.5 | 2.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,947.5 | 2,658.5 | 2.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,689.5 | 1,410.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,382.0 | 528.0 | 2.62× faster |
| integer operator.not equal | 3 elements, int64 | 410.7 | 156.9 | 2.62× faster |
| 2D vector component-wise division | pre-existing rows | 427.6 | 163.3 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,345.5 | 1,659.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 935.5 | 357.0 | 2.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,619.5 | 2,144.0 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,398.5 | 533.5 | 2.62× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 403.3 | 153.8 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,640.5 | 1,388.0 | 2.62× faster |
| integer operator.greater | 3 elements, int64 | 410.8 | 156.6 | 2.62× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,951.0 | 742.3 | 2.63× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,413.0 | 537.5 | 2.63× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 720.5 | 274.0 | 2.63× faster |
| positive | 3 elements | 343.2 | 130.4 | 2.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,655.5 | 1,388.0 | 2.63× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,693.5 | 2,159.0 | 2.64× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 742.3 | 280.5 | 2.65× faster |
| column stack | 3 elements | 1,554.0 | 585.6 | 2.65× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 730.0 | 275.0 | 2.65× faster |
| round.decimals | 3 elements | 2,407.6 | 906.9 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,732.5 | 1,405.5 | 2.66× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,743.5 | 1,409.0 | 2.66× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,323.0 | 1,618.5 | 2.67× faster |
| bitwise not | 3 elements | 349.9 | 130.8 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,449.5 | 541.0 | 2.68× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 735.5 | 274.5 | 2.68× faster |
| integer minimum | 3 elements, int64 | 383.6 | 143.0 | 2.68× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,414.0 | 527.0 | 2.68× faster |
| unique: return counts | 512 elements | 12,528.0 | 4,668.9 | 2.68× faster |
| diff | 1,024 elements | 2,306.5 | 859.5 | 2.68× faster |
| fliplr | 1,024 elements | 354.9 | 132.2 | 2.68× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,408.8 | 524.7 | 2.68× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,426.5 | 529.5 | 2.69× faster |
| matmul | 1,024 elements | 901.3 | 334.2 | 2.70× faster |
| integer operator.less | 3 elements, int64 | 427.2 | 158.3 | 2.70× faster |
| reshape | 3 elements | 644.3 | 238.4 | 2.70× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 617.9 | 228.6 | 2.70× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,364.0 | 504.5 | 2.70× faster |
| integer abs | 3 elements, int64 | 339.2 | 125.4 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,246.0 | 1,200.0 | 2.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,954.5 | 4,785.0 | 2.71× faster |
| operator.right shift | 3 elements | 428.6 | 158.2 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,356.0 | 500.0 | 2.71× faster |
| integer operator.equal | 3 elements, int64 | 425.9 | 157.0 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,702.0 | 1,364.0 | 2.71× faster |
| invert | 3 elements | 355.9 | 131.1 | 2.71× faster |
| bitwise invert | 3 elements | 355.1 | 130.8 | 2.71× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,623.5 | 10,172.5 | 2.72× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,208.4 | 444.9 | 2.72× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,820.0 | 1,406.0 | 2.72× faster |
| fliplr | 3 elements | 354.2 | 130.3 | 2.72× faster |
| integer maximum | 3 elements, int64 | 382.2 | 140.6 | 2.72× faster |
| integer absolute | 3 elements, int64 | 340.9 | 125.4 | 2.72× faster |
| integer operator.less equal | 3 elements, int64 | 427.3 | 157.1 | 2.72× faster |
| integer positive | 3 elements, int64 | 354.2 | 130.2 | 2.72× faster |
| around.decimals | 3 elements | 2,423.9 | 890.6 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,423.0 | 1,256.0 | 2.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,413.5 | 518.5 | 2.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,462.0 | 1,267.0 | 2.73× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,372.0 | 502.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,157.0 | 2,252.5 | 2.73× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,209.5 | 5,545.5 | 2.74× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,262.0 | 5,551.5 | 2.75× faster |
| operator.xor | 3 elements | 436.3 | 158.5 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,362.0 | 494.5 | 2.75× faster |
| logical not | 3 elements | 367.0 | 133.1 | 2.76× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,424.5 | 515.5 | 2.76× faster |
| integer operator.bitwise and | 3 elements, int64 | 438.0 | 158.2 | 2.77× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,288.5 | 464.5 | 2.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,136.5 | 2,932.0 | 2.78× faster |
| integer negative | 3 elements, int64 | 360.4 | 129.8 | 2.78× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,471.0 | 529.5 | 2.78× faster |
| Arguments: index range | 512 × 3, float64 | 26,845.8 | 9,654.3 | 2.78× faster |
| integer operator.bitwise or | 3 elements, int64 | 436.5 | 156.9 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,337.0 | 480.5 | 2.78× faster |
| sign | 3 elements | 371.2 | 133.3 | 2.78× faster |
| sort | 3 elements, non-monotonic | 786.4 | 282.0 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,359.5 | 487.0 | 2.79× faster |
| sqrt | 3 elements | 337.6 | 120.9 | 2.79× faster |
| diag | 3 elements | 976.6 | 349.6 | 2.79× faster |
| operator.left shift | 3 elements | 440.8 | 157.4 | 2.80× faster |
| dot | 1,024 elements | 651.2 | 232.4 | 2.80× faster |
| vstack | 3 elements | 1,769.0 | 630.7 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,214.5 | 1,502.0 | 2.81× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,743.0 | 5,251.0 | 2.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 422.6 | 150.0 | 2.82× faster |
| Array protocol: iter | 1,024 int64 elements | 29,021.7 | 10,262.7 | 2.83× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,507.8 | 533.1 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,710.0 | 2,018.5 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,458.5 | 515.5 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,411.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,705.0 | 2,011.5 | 2.84× faster |
| integer divide | 3 elements, int64 | 835.3 | 294.3 | 2.84× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,909.0 | 5,241.5 | 2.84× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,536.8 | 3,351.8 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,353.5 | 475.0 | 2.85× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,543.9 | 540.2 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,469.0 | 1,560.5 | 2.86× faster |
| Output reuse: clip | 8 × 3, float64 | 1,851.8 | 646.2 | 2.87× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,300.1 | 1,150.8 | 2.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,798.5 | 2,701.5 | 2.89× faster |
| linspace: dtype=bool | 512 samples | 6,330.9 | 2,191.1 | 2.89× faster |
| integer true divide | 3 elements, int64 | 840.6 | 290.9 | 2.89× faster |
| negative | 3 elements | 352.6 | 121.7 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,386.5 | 477.0 | 2.91× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,228.7 | 765.7 | 2.91× faster |
| diag | 32 elements | 1,289.2 | 442.8 | 2.91× faster |
| inner | 1,024 elements | 872.8 | 299.4 | 2.92× faster |
| abs | 3 elements | 352.1 | 120.7 | 2.92× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,560.2 | 534.4 | 2.92× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,877.5 | 2,690.5 | 2.93× faster |
| distance | 1,024 elements | 2,453.5 | 837.9 | 2.93× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,931.1 | 659.2 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,615.5 | 2,257.0 | 2.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,387.0 | 472.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,435.5 | 1,508.5 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,403.5 | 1,497.5 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,895.0 | 1,664.0 | 2.94× faster |
| 2D vector absolute value | pre-existing rows | 355.0 | 120.6 | 2.94× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 592.7 | 201.3 | 2.94× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,460.5 | 496.0 | 2.94× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,915.0 | 4,385.5 | 2.94× faster |
| broadcast arrays | 3 elements | 1,071.5 | 362.6 | 2.96× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,058.5 | 1,372.0 | 2.96× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,916.0 | 1,323.0 | 2.96× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,786.0 | 1,277.0 | 2.96× faster |
| integer operator.subtract | 3 elements, int64 | 431.4 | 145.5 | 2.96× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,727.2 | 4,277.2 | 2.98× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,441.0 | 1,490.5 | 2.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,982.0 | 2,007.5 | 2.98× faster |
| absolute | 3 elements | 360.6 | 121.0 | 2.98× faster |
| integer positive | 1,024 elements, int64 | 588.2 | 197.3 | 2.98× faster |
| broadcast arrays | 1,024 elements | 1,080.7 | 362.1 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,802.5 | 1,274.0 | 2.98× faster |
| bool | scalar 1,024 | 255.9 | 85.4 | 3.00× faster |
| Output reuse: radians | 512 × 3, float64 | 2,427.6 | 808.5 | 3.00× faster |
| array equiv | 3 elements | 1,498.1 | 497.5 | 3.01× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,442.5 | 479.0 | 3.01× faster |
| bool | scalar 3 | 255.7 | 84.9 | 3.01× faster |
| integer operator.add | 3 elements, int64 | 437.9 | 145.2 | 3.02× faster |
| stack | 1,024 elements | 2,586.1 | 857.5 | 3.02× faster |
| 3D vector absolute value | pre-existing rows | 363.8 | 120.5 | 3.02× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,508.5 | 1,492.0 | 3.02× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,388.5 | 458.0 | 3.03× faster |
| integer operator.multiply | 3 elements, int64 | 444.6 | 146.2 | 3.04× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,537.0 | 9,708.5 | 3.04× faster |
| Arguments: stack dtype | 512 × 3, float64 | 6,749.2 | 2,217.9 | 3.04× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,444.5 | 3.05× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,654.0 | 1,846.5 | 3.06× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,839.9 | 600.1 | 3.07× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,806.0 | 1,240.0 | 3.07× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,699.0 | 1,529.0 | 3.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,478.0 | 1,453.5 | 3.08× faster |
| isposinf | 1,024 elements | 2,237.8 | 726.1 | 3.08× faster |
| flatnonzero | 3 elements | 922.9 | 299.4 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,980.5 | 1,290.0 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,001.0 | 1,619.0 | 3.09× faster |
| operator.matmul | 1,024 elements | 918.4 | 297.3 | 3.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,883.7 | 608.7 | 3.09× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,141.0 | 367.5 | 3.10× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,084.5 | 349.2 | 3.11× faster |
| linspace: retstep=True | 512 samples | 5,282.6 | 1,698.0 | 3.11× faster |
| squared length | 1,024 elements | 715.5 | 229.6 | 3.12× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,005.3 | 963.5 | 3.12× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,090.5 | 1,311.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,362.0 | 435.5 | 3.13× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,592.7 | 1,784.7 | 3.13× faster |
| full like | 1,024 elements | 1,145.7 | 365.4 | 3.14× faster |
| trace | 32 × 32 | 1,046.9 | 333.7 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,391.5 | 3,945.0 | 3.14× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 788.5 | 251.0 | 3.14× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,939.0 | 1,253.5 | 3.14× faster |
| 3D vector unary plus | pre-existing rows | 390.3 | 124.2 | 3.14× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,571.5 | 1,452.5 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,651.0 | 3,695.5 | 3.15× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,425.5 | 452.0 | 3.15× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,880.0 | 1,228.5 | 3.16× faster |
| diff | 3 elements | 1,733.2 | 548.1 | 3.16× faster |
| Output reuse: stack | 8 × 3, float64 | 2,289.3 | 723.5 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,467.5 | 463.5 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,656.5 | 3,676.0 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,639.5 | 3,985.5 | 3.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,498.5 | 1,418.0 | 3.17× faster |
| integer operator.true divide | 3 elements, int64 | 889.1 | 280.0 | 3.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,017.0 | 1,265.0 | 3.18× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,541.5 | 1,426.5 | 3.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,807.0 | 4,014.5 | 3.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,418.0 | 442.5 | 3.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,054.0 | 1,265.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,718.0 | 3,653.5 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,604.5 | 3,595.5 | 3.23× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,286.5 | 1,327.5 | 3.23× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,244.9 | 695.0 | 3.23× faster |
| Arguments: searchsorted right | 512 elements | 976.1 | 301.3 | 3.24× faster |
| radians | 1,024 elements | 1,739.0 | 536.6 | 3.24× faster |
| full | 1,024 elements | 983.8 | 303.5 | 3.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,527.0 | 1,396.5 | 3.24× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,242.3 | 2,233.6 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,676.5 | 3,909.0 | 3.24× faster |
| all | 1,024 elements | 2,042.4 | 629.8 | 3.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,529.5 | 1,392.5 | 3.25× faster |
| 2D vector unary plus | pre-existing rows | 404.1 | 124.1 | 3.26× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 369.5 | 113.4 | 3.26× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,559.0 | 1,399.0 | 3.26× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,438.5 | 1,362.0 | 3.26× faster |
| deg2rad | 1,024 elements | 1,756.0 | 538.7 | 3.26× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,264.3 | 693.3 | 3.27× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,035.0 | 1,231.0 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,815.5 | 3,603.5 | 3.28× faster |
| in-place bitwise xor | 1,024 elements | 1,176.5 | 358.5 | 3.28× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,326.0 | 1,317.0 | 3.28× faster |
| in-place bitwise or | 1,024 elements | 1,179.0 | 358.5 | 3.29× faster |
| Output reuse: sum | 512 × 3, float64 | 8,953.8 | 2,721.7 | 3.29× faster |
| eye | 2 × 2 | 1,090.8 | 331.4 | 3.29× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,444.0 | 438.5 | 3.29× faster |
| ix  | 1,024 elements | 1,881.7 | 571.3 | 3.29× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,322.0 | 401.0 | 3.30× faster |
| integer operator.positive | 3 elements, int64 | 406.8 | 123.3 | 3.30× faster |
| in-place bitwise and | 1,024 elements | 1,174.0 | 355.5 | 3.30× faster |
| cumsum | 1,024 elements | 3,891.8 | 1,176.8 | 3.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,572.0 | 1,382.0 | 3.31× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,685.4 | 1,112.8 | 3.31× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,910.6 | 877.9 | 3.32× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,969.8 | 594.0 | 3.32× faster |
| integer operator.invert | 3 elements, int64 | 410.3 | 123.7 | 3.32× faster |
| moveaxis | 16 × 64 | 2,097.8 | 632.1 | 3.32× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,917.4 | 577.1 | 3.32× faster |
| integer operator.absolute | 3 elements, int64 | 396.8 | 119.4 | 3.32× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,626.3 | 1,091.0 | 3.32× faster |
| Output reuse: fmax | 8 × 3, float64 | 685.2 | 206.1 | 3.32× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,001.5 | 3,309.0 | 3.32× faster |
| array equal | 3 elements | 1,325.1 | 398.5 | 3.33× faster |
| Array method: prod | 3 elements | 688.7 | 207.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,419.0 | 426.5 | 3.33× faster |
| integer operator.negative | 3 elements, int64 | 415.5 | 124.6 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,412.0 | 423.0 | 3.34× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 683.3 | 204.6 | 3.34× faster |
| nanmax | 1,024 elements, finite/NaN | 2,990.1 | 894.5 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,693.5 | 3,497.5 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,387.0 | 3,403.5 | 3.35× faster |
| take | 3 elements | 827.0 | 247.1 | 3.35× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,396.5 | 416.5 | 3.35× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,418.5 | 423.0 | 3.35× faster |
| Array method: sum | 1,024 elements | 776.9 | 231.2 | 3.36× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 685.8 | 204.0 | 3.36× faster |
| moveaxis | 1 × 3 | 2,122.0 | 631.1 | 3.36× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,442.0 | 1,316.5 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,173.5 | 3,607.5 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,993.5 | 3,253.5 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,232.0 | 3,319.0 | 3.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,276.5 | 3,625.5 | 3.39× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,656.0 | 4,029.5 | 3.39× faster |
| Output reuse: fmin | 8 × 3, float64 | 696.2 | 205.2 | 3.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,411.0 | 3,951.5 | 3.39× faster |
| Output reuse: copysign | 8 × 3, float64 | 678.1 | 199.6 | 3.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,251.0 | 1,839.0 | 3.40× faster |
| ravel multi index | 3 elements | 913.6 | 268.6 | 3.40× faster |
| Output reuse: argmin | 8 × 3, float64 | 886.3 | 260.5 | 3.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,368.5 | 1,577.5 | 3.40× faster |
| rollaxis | 16 × 64 | 617.8 | 181.2 | 3.41× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,221.0 | 1,237.0 | 3.41× faster |
| Output reuse: positive | 512 × 3, float64 | 1,017.4 | 297.8 | 3.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,384.5 | 1,575.5 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,217.5 | 3,567.5 | 3.42× faster |
| Arguments: index range | 8 × 3, float64 | 2,152.8 | 628.3 | 3.43× faster |
| Output reuse: argmax | 8 × 3, float64 | 895.7 | 261.4 | 3.43× faster |
| Output reuse: not equal | 8 × 3, float64 | 671.1 | 195.8 | 3.43× faster |
| Array method: max | 3 elements | 559.3 | 163.0 | 3.43× faster |
| Array method: min | 3 elements | 557.6 | 162.4 | 3.43× faster |
| Output reuse: equal | 8 × 3, float64 | 668.9 | 194.7 | 3.44× faster |
| ix  | 3 elements | 1,863.7 | 542.2 | 3.44× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,413.5 | 3,902.0 | 3.44× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,997.9 | 870.4 | 3.44× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,203.0 | 349.0 | 3.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,565.0 | 3,934.0 | 3.45× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,397.5 | 1,552.0 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,349.0 | 3,263.0 | 3.48× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,013.6 | 578.5 | 3.48× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,408.1 | 690.3 | 3.49× faster |
| hstack | 1,024 elements | 1,895.1 | 543.2 | 3.49× faster |
| outer | 1,024 elements | 12,162.3 | 3,484.3 | 3.49× faster |
| rollaxis | 1 × 3 | 613.9 | 175.8 | 3.49× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,465.0 | 1,272.0 | 3.51× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,580.0 | 1,304.0 | 3.51× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,261.0 | 1,782.0 | 3.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,457.5 | 414.5 | 3.52× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,242.4 | 1,774.4 | 3.52× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,661.9 | 1,038.5 | 3.53× faster |
| Output reuse: less | 8 × 3, float64 | 670.2 | 189.7 | 3.53× faster |
| Array protocol: contains | 1,024 int64 elements | 1,825.9 | 516.7 | 3.53× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,930.0 | 1,393.5 | 3.54× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,153.5 | 325.5 | 3.54× faster |
| intp | scalar 1,024 | 289.6 | 81.7 | 3.54× faster |
| cross | 1,024 × 3 | 22,796.9 | 6,430.7 | 3.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,395.0 | 393.5 | 3.55× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,305.9 | 368.3 | 3.55× faster |
| Output reuse: greater | 8 × 3, float64 | 667.2 | 188.1 | 3.55× faster |
| 3D vector negation | pre-existing rows | 410.8 | 115.7 | 3.55× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,886.0 | 3,061.0 | 3.56× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 51,667.7 | 14,523.5 | 3.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,912.0 | 3,622.5 | 3.56× faster |
| trace | 1 × 3 | 1,035.3 | 290.3 | 3.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,427.0 | 1,240.5 | 3.57× faster |
| Output reuse: greater equal | 8 × 3, float64 | 669.9 | 187.6 | 3.57× faster |
| 2D vector negation | pre-existing rows | 410.7 | 114.9 | 3.57× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,567.9 | 716.8 | 3.58× faster |
| stack | 3 elements | 1,870.4 | 521.9 | 3.58× faster |
| intp | scalar 3 | 289.5 | 80.7 | 3.59× faster |
| int64 | scalar 1,024 | 293.1 | 81.7 | 3.59× faster |
| Output reuse: less equal | 8 × 3, float64 | 671.3 | 187.1 | 3.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,368.0 | 1,217.0 | 3.59× faster |
| eye | 32 × 32 | 1,522.7 | 423.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,185.0 | 329.0 | 3.60× faster |
| int64 | scalar 3 | 292.0 | 81.0 | 3.60× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,333.0 | 369.5 | 3.61× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,525.5 | 1,254.0 | 3.61× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,130.0 | 589.0 | 3.62× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,156.5 | 1,149.0 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,882.0 | 3,557.5 | 3.62× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,975.0 | 1,373.0 | 3.62× faster |
| where(condition): 2d | 512 × 2 | 5,493.2 | 1,513.5 | 3.63× faster |
| nanmin | 1,024 elements, finite/NaN | 2,923.2 | 801.9 | 3.65× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,923.0 | 1,073.5 | 3.65× faster |
| integer operator.positive | 1,024 elements, int64 | 677.3 | 185.0 | 3.66× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,893.0 | 3,521.0 | 3.66× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,190.5 | 3,050.5 | 3.67× faster |
| Array method: any | 3 elements | 1,209.2 | 329.3 | 3.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,777.7 | 1,025.1 | 3.69× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,653.5 | 1,262.5 | 3.69× faster |
| in-place power | 3 elements | 509.0 | 138.0 | 3.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,320.5 | 3,593.5 | 3.71× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,882.0 | 1,046.0 | 3.71× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,050.5 | 6,987.7 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,944.0 | 1,057.5 | 3.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,630.5 | 1,509.0 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,843.0 | 1,029.5 | 3.73× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,912.0 | 1,306.0 | 3.76× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 816.2 | 216.8 | 3.76× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 8,237.3 | 2,186.0 | 3.77× faster |
| linspace: endpoint=False | 512 samples | 4,769.9 | 1,265.2 | 3.77× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,336.0 | 884.2 | 3.77× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,585.2 | 419.7 | 3.78× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,647.5 | 1,494.5 | 3.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,704.5 | 1,505.0 | 3.79× faster |
| Array protocol: iter | 3 int64 elements | 572.5 | 151.0 | 3.79× faster |
| full like | 3 elements | 880.7 | 231.4 | 3.81× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,613.4 | 421.0 | 3.83× faster |
| argwhere | 1,024 elements | 5,256.2 | 1,371.1 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,879.0 | 1,532.5 | 3.84× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,583.0 | 1,453.0 | 3.84× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,754.0 | 1,756.5 | 3.85× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 845.8 | 219.7 | 3.85× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,079.5 | 539.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,385.0 | 618.0 | 3.86× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,503.0 | 388.5 | 3.87× faster |
| rad2deg | 1,024 elements | 1,776.3 | 458.9 | 3.87× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,400.0 | 619.0 | 3.88× faster |
| 2D vector addition | indexed row, tuple as right operand | 842.2 | 217.2 | 3.88× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 847.5 | 218.3 | 3.88× faster |
| degrees | 1,024 elements | 1,745.0 | 448.9 | 3.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,654.5 | 1,454.0 | 3.89× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 860.0 | 220.7 | 3.90× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,277.5 | 584.0 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,558.0 | 655.0 | 3.91× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 830.8 | 212.7 | 3.91× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,192.0 | 561.0 | 3.91× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,531.5 | 646.0 | 3.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,320.0 | 591.5 | 3.92× faster |
| broadcast shapes | 1,024 elements | 1,104.3 | 280.8 | 3.93× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,393.0 | 607.5 | 3.94× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,502.5 | 635.0 | 3.94× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 876.7 | 222.2 | 3.95× faster |
| 3D vector addition | indexed row, tuple as left operand | 873.2 | 221.3 | 3.95× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 881.0 | 223.0 | 3.95× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,270.5 | 574.5 | 3.95× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,229.0 | 563.0 | 3.96× faster |
| Arguments: searchsorted right | 8 elements | 947.7 | 239.2 | 3.96× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,012.0 | 1,261.0 | 3.97× faster |
| broadcast shapes | 3 elements | 1,120.3 | 280.9 | 3.99× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 883.9 | 221.5 | 3.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,293.0 | 574.0 | 3.99× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 864.5 | 216.4 | 3.99× faster |
| identity | 2 × 2 | 1,417.2 | 354.2 | 4.00× faster |
| 2D vector addition | indexed row, tuple as left operand | 879.7 | 219.5 | 4.01× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,196.0 | 298.0 | 4.01× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,513.5 | 626.0 | 4.02× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,408.0 | 599.0 | 4.02× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,297.5 | 571.0 | 4.02× faster |
| expand dims | 3 elements | 1,313.8 | 326.3 | 4.03× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 863.5 | 214.4 | 4.03× faster |
| 3D vector addition | indexed row, tuple as right operand | 881.1 | 218.6 | 4.03× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,581.8 | 2,377.1 | 4.03× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,343.0 | 580.5 | 4.04× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,479.5 | 614.0 | 4.04× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,282.0 | 565.0 | 4.04× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,149.5 | 532.0 | 4.04× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,505.5 | 620.0 | 4.04× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,113.5 | 3,241.9 | 4.05× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,442.0 | 603.5 | 4.05× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,576.4 | 2,364.4 | 4.05× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,389.5 | 589.5 | 4.05× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,034.7 | 501.3 | 4.06× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,145.8 | 282.1 | 4.06× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,153.5 | 530.0 | 4.06× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,343.5 | 575.0 | 4.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,338.0 | 1,308.5 | 4.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,015.0 | 1,227.5 | 4.09× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 910.8 | 222.8 | 4.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,117.5 | 1,248.5 | 4.10× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,292.5 | 315.0 | 4.10× faster |
| expand dims | 1,024 elements | 1,354.5 | 329.7 | 4.11× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,393.5 | 582.5 | 4.11× faster |
| repeat | 3 elements | 844.8 | 205.5 | 4.11× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,276.0 | 553.5 | 4.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,221.0 | 540.0 | 4.11× faster |
| fabs | 1,024 elements | 1,764.2 | 428.7 | 4.12× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,337.0 | 567.5 | 4.12× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,208.0 | 536.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,542.5 | 616.5 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,357.0 | 571.5 | 4.12× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,355.0 | 571.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,402.0 | 582.0 | 4.13× faster |
| full | 3 elements | 719.3 | 174.2 | 4.13× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,391.5 | 578.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,454.0 | 593.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,284.5 | 552.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,434.0 | 587.0 | 4.15× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 915.4 | 220.3 | 4.16× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,392.5 | 575.5 | 4.16× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,431.0 | 1,304.0 | 4.16× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,295.0 | 550.5 | 4.17× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,223.1 | 533.0 | 4.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 574.5 | 4.18× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,333.0 | 319.0 | 4.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,478.0 | 1,309.0 | 4.18× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,275.5 | 543.5 | 4.19× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,586.0 | 1,334.0 | 4.19× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,486.5 | 1,308.5 | 4.19× faster |
| ones | 1,024 elements | 1,075.3 | 255.8 | 4.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,388.0 | 567.5 | 4.21× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,450.5 | 582.0 | 4.21× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,401.0 | 569.0 | 4.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,164.0 | 1,223.5 | 4.22× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,205.8 | 285.6 | 4.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,586.5 | 612.5 | 4.22× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,787.3 | 423.2 | 4.22× faster |
| meshgrid | two 32-element vectors | 11,155.4 | 2,633.3 | 4.24× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,355.5 | 1,264.0 | 4.24× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,378.5 | 561.0 | 4.24× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,260.0 | 532.5 | 4.24× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,217.0 | 1,228.0 | 4.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,545.5 | 1,069.5 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,453.5 | 575.5 | 4.26× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,242.5 | 526.0 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,299.5 | 539.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,325.5 | 545.0 | 4.27× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,225.5 | 521.0 | 4.27× faster |
| identity | 32 × 32 | 1,900.5 | 444.7 | 4.27× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,574.0 | 602.0 | 4.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,549.0 | 596.0 | 4.28× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,433.6 | 1,737.4 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,208.0 | 516.0 | 4.28× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,309.0 | 537.5 | 4.30× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,226.5 | 517.5 | 4.30× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,956.0 | 687.0 | 4.30× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,195.7 | 277.8 | 4.30× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,351.2 | 778.2 | 4.31× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,282.0 | 529.5 | 4.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,118.0 | 491.0 | 4.31× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,236.5 | 518.0 | 4.32× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,433.5 | 563.0 | 4.32× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,161.5 | 500.0 | 4.32× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,567.0 | 592.0 | 4.34× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,271.0 | 293.0 | 4.34× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,408.4 | 1,938.1 | 4.34× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,276.5 | 293.5 | 4.35× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,481.8 | 798.3 | 4.36× faster |
| positive | 1,024 elements | 835.7 | 191.3 | 4.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,241.0 | 512.5 | 4.37× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,433.5 | 556.5 | 4.37× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,600.8 | 1,966.2 | 4.37× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,811.5 | 414.0 | 4.38× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,567.0 | 586.5 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,534.5 | 1,036.0 | 4.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,034.0 | 1,378.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,338.5 | 533.5 | 4.38× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,390.5 | 545.0 | 4.39× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,114.5 | 1,166.0 | 4.39× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,200.0 | 501.5 | 4.39× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,269.5 | 517.0 | 4.39× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,463.5 | 561.0 | 4.39× faster |
| Output reuse: std | 512 × 3, float64 | 29,755.0 | 6,769.9 | 4.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,517.0 | 1,255.0 | 4.40× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,293.0 | 520.5 | 4.41× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,829.5 | 415.0 | 4.41× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,327.5 | 1,207.5 | 4.41× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,357.0 | 533.5 | 4.42× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,280.5 | 515.5 | 4.42× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 861.0 | 194.5 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,373.0 | 536.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,400.5 | 1,218.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,108.0 | 475.0 | 4.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,007.0 | 677.5 | 4.44× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,370.5 | 1,435.0 | 4.44× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,260.0 | 1,183.5 | 4.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,331.5 | 1,198.5 | 4.45× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,527.5 | 568.0 | 4.45× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,617.5 | 588.0 | 4.45× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,399.0 | 538.5 | 4.45× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 870.0 | 195.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,181.0 | 1,160.5 | 4.46× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,283.0 | 511.0 | 4.47× faster |
| Output reuse: mean | 512 × 3, float64 | 11,597.0 | 2,594.6 | 4.47× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 915.5 | 204.6 | 4.47× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,129.0 | 252.0 | 4.48× faster |
| determinant | 32 × 32 | 9,510.9 | 2,122.0 | 4.48× faster |
| broadcast to | 1,024 elements | 2,101.7 | 468.5 | 4.49× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,857.2 | 636.6 | 4.49× faster |
| Array method: any | 1,024 elements | 1,471.0 | 327.7 | 4.49× faster |
| broadcast to | 3 elements | 2,099.6 | 467.6 | 4.49× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,307.0 | 513.5 | 4.49× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,532.0 | 563.5 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,436.0 | 1,209.5 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,250.5 | 500.5 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,511.5 | 1,224.5 | 4.50× faster |
| linalg.det | 32 × 32 | 9,572.9 | 2,125.3 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,352.5 | 521.5 | 4.51× faster |
| ravel multi index | 1,024 elements | 5,750.4 | 1,272.7 | 4.52× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,502.0 | 552.5 | 4.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,541.0 | 1,222.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,862.5 | 1,072.0 | 4.54× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,551.0 | 562.0 | 4.54× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,506.5 | 552.0 | 4.54× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,351.5 | 517.5 | 4.54× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,402.5 | 527.5 | 4.55× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,625.1 | 6,503.9 | 4.55× faster |
| Output reuse: var | 512 × 3, float64 | 28,778.4 | 6,317.2 | 4.56× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,376.0 | 521.5 | 4.56× faster |
| Arguments: std correction | 512 × 3, float64 | 29,836.5 | 6,544.4 | 4.56× faster |
| std | 1,024 elements | 11,280.4 | 2,473.5 | 4.56× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,393.5 | 524.5 | 4.56× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 902.0 | 197.5 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,509.5 | 549.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,390.0 | 522.5 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,370.0 | 517.5 | 4.58× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,471.0 | 539.5 | 4.58× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,425.5 | 529.5 | 4.58× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,568.5 | 560.5 | 4.58× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,482.0 | 541.5 | 4.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,258.5 | 492.0 | 4.59× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,509.0 | 546.5 | 4.59× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,150.0 | 250.0 | 4.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,372.5 | 515.5 | 4.60× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,920.6 | 6,490.0 | 4.61× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,143.5 | 247.5 | 4.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,458.8 | 748.5 | 4.62× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,392.0 | 516.5 | 4.63× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,999.5 | 1,079.0 | 4.63× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,977.2 | 2,152.4 | 4.64× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,367.5 | 510.0 | 4.64× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.5 | 560.0 | 4.64× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,893.6 | 622.9 | 4.65× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,280.0 | 490.5 | 4.65× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,995.5 | 1,073.5 | 4.65× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,345.5 | 504.0 | 4.65× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,521.5 | 541.5 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,380.5 | 510.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,444.0 | 523.5 | 4.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,087.0 | 661.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,528.5 | 541.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,298.0 | 490.0 | 4.69× faster |
| vecdot | 3 elements | 736.1 | 156.9 | 4.69× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,508.0 | 534.0 | 4.70× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,146.4 | 1,095.4 | 4.70× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,281.5 | 485.5 | 4.70× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,549.5 | 542.0 | 4.70× faster |
| ones like | 1,024 elements | 1,387.3 | 294.9 | 4.70× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,267.0 | 481.5 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,359.0 | 501.0 | 4.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,587.5 | 1,399.0 | 4.71× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,161.0 | 246.5 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,357.5 | 500.5 | 4.71× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,152.7 | 1,092.7 | 4.72× faster |
| matmul | 3 elements | 788.4 | 166.9 | 4.72× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,475.8 | 733.7 | 4.74× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,685.8 | 6,043.6 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 505.5 | 4.75× faster |
| searchsorted | 3 elements | 869.1 | 183.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,718.5 | 993.5 | 4.75× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,772.5 | 6,058.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,560.0 | 539.0 | 4.75× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,779.0 | 6,059.0 | 4.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,150.0 | 242.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,351.0 | 494.5 | 4.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,319.5 | 487.5 | 4.76× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,134.0 | 238.0 | 4.76× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,315.0 | 484.5 | 4.78× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,481.5 | 518.0 | 4.79× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,542.0 | 530.5 | 4.79× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 954.0 | 198.5 | 4.81× faster |
| 2D vector subtraction | existing row, tuple as left operand | 716.1 | 148.5 | 4.82× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,541.5 | 526.5 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,462.5 | 509.5 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,598.0 | 536.5 | 4.84× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,061.0 | 1,045.0 | 4.84× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,309.0 | 476.5 | 4.85× faster |
| 2D vector subtraction | existing row, tuple as right operand | 706.4 | 145.5 | 4.85× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,165.5 | 240.0 | 4.86× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 705.7 | 145.3 | 4.86× faster |
| unique: return index | 512 elements | 14,478.6 | 2,980.5 | 4.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,166.5 | 240.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,353.0 | 484.0 | 4.86× faster |
| Arguments: var correction | 512 × 3, float64 | 28,906.7 | 5,942.9 | 4.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,860.0 | 998.5 | 4.87× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,951.3 | 811.6 | 4.87× faster |
| 2D vector addition | existing row, tuple as right operand | 711.6 | 146.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,464.0 | 505.5 | 4.87× faster |
| 2D vector addition | existing row, tuple as left operand | 721.0 | 147.9 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,455.0 | 503.0 | 4.88× faster |
| where | 3 elements | 818.2 | 167.6 | 4.88× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,250.0 | 256.0 | 4.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,489.0 | 509.5 | 4.89× faster |
| interp.unordered | 1,024 elements | 61,484.6 | 12,579.7 | 4.89× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,368.0 | 484.0 | 4.89× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,390.5 | 488.5 | 4.89× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 697.0 | 142.3 | 4.90× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,254.5 | 256.0 | 4.90× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 722.6 | 147.2 | 4.91× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,742.6 | 558.1 | 4.91× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,307.1 | 265.6 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,525.0 | 513.0 | 4.92× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,406.0 | 485.0 | 4.96× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,637.8 | 531.4 | 4.96× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,830.4 | 568.7 | 4.98× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 732.9 | 147.0 | 4.99× faster |
| 3D vector subtraction | existing row, tuple as left operand | 747.2 | 149.7 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,561.5 | 512.0 | 5.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 749.0 | 149.3 | 5.02× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,400.4 | 1,867.1 | 5.03× faster |
| 3D vector addition | existing row, tuple as left operand | 753.1 | 149.5 | 5.04× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,847.0 | 962.0 | 5.04× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 910.5 | 180.5 | 5.04× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,133.0 | 224.5 | 5.05× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,287.0 | 452.0 | 5.06× faster |
| Array protocol: repr | 1,024 int64 elements | 29,616.7 | 5,847.7 | 5.06× faster |
| 3D vector subtraction | existing row, tuple as right operand | 741.7 | 146.4 | 5.07× faster |
| 3D vector addition | existing row, tuple as right operand | 744.9 | 146.9 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,490.5 | 490.5 | 5.08× faster |
| outer | 3 elements | 1,813.4 | 356.9 | 5.08× faster |
| zeros like: dtype=bool | 8 elements | 1,029.5 | 202.6 | 5.08× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,720.6 | 535.2 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,476.0 | 487.0 | 5.08× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 766.2 | 150.5 | 5.09× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 757.5 | 148.2 | 5.11× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 735.0 | 143.6 | 5.12× faster |
| array | 1,024 elements | 30,295.8 | 5,882.6 | 5.15× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,005.0 | 195.0 | 5.15× faster |
| nansum | 1,024 elements, finite/NaN | 7,088.7 | 1,358.2 | 5.22× faster |
| meshgrid | two 3-element vectors | 10,222.6 | 1,958.4 | 5.22× faster |
| Array method: sum | 3 elements | 551.9 | 105.5 | 5.23× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,957.0 | 4,764.5 | 5.24× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,248.5 | 4,617.5 | 5.25× faster |
| Array method: mean | 1,024 elements | 2,318.1 | 439.1 | 5.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,718.0 | 890.0 | 5.30× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,079.0 | 765.6 | 5.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,414.8 | 451.5 | 5.35× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,569.4 | 1,582.5 | 5.42× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,996.1 | 551.3 | 5.43× faster |
| zeros like: dtype=bool | 512 elements | 1,107.7 | 200.7 | 5.52× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,628.8 | 1,016.3 | 5.54× faster |
| Arguments: interp period | 8 elements | 9,315.6 | 1,675.0 | 5.56× faster |
| inner | 3 elements | 725.4 | 130.4 | 5.56× faster |
| zeros like: dtype=int | 8 elements | 1,030.7 | 185.2 | 5.57× faster |
| argsort | 3 elements, non-monotonic | 1,161.4 | 206.8 | 5.62× faster |
| integer operator.matmul | 3 elements, int64 | 796.5 | 141.7 | 5.62× faster |
| Arguments: var dtype | 512 × 3, float64 | 33,489.9 | 5,944.6 | 5.63× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,599.0 | 3,978.7 | 5.68× faster |
| zeros like: dtype=float | 8 elements | 1,062.8 | 186.7 | 5.69× faster |
| Arguments: unique equal nan | 512 elements | 23,847.5 | 4,186.6 | 5.70× faster |
| Array method: all | 3 elements | 991.7 | 172.1 | 5.76× faster |
| interp.periodic | 3 elements | 9,110.3 | 1,580.5 | 5.76× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,179.6 | 888.8 | 5.83× faster |
| argmax | 3 elements | 905.7 | 154.9 | 5.85× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,202.2 | 375.5 | 5.86× faster |
| argmin | 3 elements | 905.1 | 154.3 | 5.87× faster |
| zeros like: dtype=int | 512 elements | 1,272.2 | 216.0 | 5.89× faster |
| around | 3 elements | 1,028.5 | 174.3 | 5.90× faster |
| zeros like: dtype=float | 512 elements | 1,279.7 | 216.1 | 5.92× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,117.6 | 11,302.6 | 6.03× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,674.5 | 609.5 | 6.03× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,577.1 | 423.7 | 6.08× faster |
| in-place left shift | 3 elements | 926.0 | 152.0 | 6.09× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 69,556.9 | 11,376.9 | 6.11× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,782.5 | 617.5 | 6.13× faster |
| 2D vector cross product | pre-existing rows | 448.4 | 73.2 | 6.13× faster |
| isclose | 1,024 elements | 17,375.6 | 2,826.8 | 6.15× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,511.0 | 408.0 | 6.15× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,197.5 | 352.5 | 6.23× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,599.4 | 5,833.4 | 6.27× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,883.5 | 618.5 | 6.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,403.5 | 379.0 | 6.34× faster |
| operator.matmul | 3 elements | 835.1 | 131.4 | 6.36× faster |
| hstack | 3 elements | 1,199.9 | 188.7 | 6.36× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,591.2 | 248.7 | 6.40× faster |
| ones like | 3 elements | 1,059.5 | 165.0 | 6.42× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,661.6 | 257.3 | 6.46× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,351.0 | 362.5 | 6.49× faster |
| in-place bitwise and | 3 elements | 896.0 | 138.0 | 6.49× faster |
| Array method: mean | 3 elements | 1,992.6 | 306.7 | 6.50× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,019.8 | 2,003.6 | 6.50× faster |
| in-place bitwise xor | 3 elements | 908.5 | 139.0 | 6.54× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,783.4 | 272.1 | 6.55× faster |
| sum | 1,024 elements | 1,558.1 | 237.0 | 6.57× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,204.6 | 943.1 | 6.58× faster |
| in-place bitwise or | 3 elements | 909.5 | 138.0 | 6.59× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 62,688.9 | 9,509.5 | 6.59× faster |
| in-place right shift | 3 elements | 926.0 | 140.0 | 6.61× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,802.3 | 271.2 | 6.65× faster |
| Output reuse: sum | 8 × 3, float64 | 1,860.0 | 278.9 | 6.67× faster |
| tile | 1,024 elements | 2,816.7 | 420.9 | 6.69× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,279.7 | 639.3 | 6.69× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,571.5 | 383.5 | 6.71× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,250.5 | 633.2 | 6.71× faster |
| Output reuse: all | 512 × 3, float64 | 8,362.5 | 1,235.3 | 6.77× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,392.3 | 641.5 | 6.85× faster |
| ptp | 3 elements | 2,105.9 | 307.2 | 6.86× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,264.9 | 182.9 | 6.92× faster |
| random.uniform | 3 elements | 1,765.4 | 254.9 | 6.93× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 65,703.5 | 9,434.4 | 6.96× faster |
| linspace | 1,024 elements | 5,268.7 | 752.0 | 7.01× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,446.8 | 633.6 | 7.02× faster |
| zeros like | 1,024 elements | 1,255.1 | 178.3 | 7.04× faster |
| indices | 2 × 2 | 2,211.3 | 313.7 | 7.05× faster |
| round | 3 elements | 894.5 | 126.2 | 7.09× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,369.0 | 333.0 | 7.11× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,391.0 | 336.0 | 7.12× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,858.7 | 2,786.7 | 7.13× faster |
| cumsum | 3 elements | 1,329.1 | 184.9 | 7.19× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,468.2 | 203.3 | 7.22× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,132.0 | 1,263.7 | 7.23× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,609.0 | 4,027.5 | 7.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,438.5 | 1,553.0 | 7.37× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 7,643.1 | 1,037.7 | 7.37× faster |
| linspace: dtype=int64 | 8 samples | 5,691.2 | 770.8 | 7.38× faster |
| isneginf | 3 elements | 1,254.9 | 169.4 | 7.41× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,241.0 | 300.5 | 7.46× faster |
| Output reuse: prod | 8 × 3, float64 | 1,812.9 | 242.4 | 7.48× faster |
| ones | 3 elements | 793.7 | 105.8 | 7.50× faster |
| Output reuse: all | 8 × 3, float64 | 1,828.1 | 243.6 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,367.5 | 315.0 | 7.52× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,048.5 | 405.0 | 7.53× faster |
| Output reuse: amax | 8 × 3, float64 | 2,052.0 | 272.0 | 7.54× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,352.5 | 311.5 | 7.55× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,312.0 | 303.5 | 7.62× faster |
| diagflat | 32 elements | 4,218.9 | 553.1 | 7.63× faster |
| Output reuse: amin | 512 × 3, float64 | 18,773.8 | 2,451.3 | 7.66× faster |
| Output reuse: amin | 8 × 3, float64 | 2,085.5 | 272.2 | 7.66× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,501.5 | 321.5 | 7.78× faster |
| unique: return index | 8 elements | 4,563.4 | 582.8 | 7.83× faster |
| Arguments: unique options | 512 elements | 31,017.9 | 3,955.0 | 7.84× faster |
| zeros like | 3 elements | 905.4 | 115.1 | 7.87× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,656.6 | 210.4 | 7.87× faster |
| Output reuse: amax | 512 × 3, float64 | 18,815.1 | 2,379.8 | 7.91× faster |
| Output reuse: any | 8 × 3, float64 | 1,860.6 | 234.8 | 7.92× faster |
| clip | 3 elements | 1,741.0 | 218.9 | 7.95× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,763.8 | 595.6 | 8.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,228.0 | 4,023.5 | 8.01× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,257.0 | 281.0 | 8.03× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,248.5 | 279.5 | 8.04× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,140.5 | 3,373.5 | 8.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,594.0 | 1,931.5 | 8.07× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,869.4 | 601.8 | 8.09× faster |
| any | 3 elements | 1,753.2 | 216.4 | 8.10× faster |
| mean | 1,024 elements | 2,637.8 | 325.2 | 8.11× faster |
| 2D vector dot product | pre-existing rows | 547.1 | 67.3 | 8.13× faster |
| sum function: out | 512 × 4 × 3, float64 | 61,360.3 | 7,538.3 | 8.14× faster |
| diagflat | 3 elements | 3,727.5 | 457.9 | 8.14× faster |
| 3D vector dot product | pre-existing rows | 547.1 | 67.2 | 8.14× faster |
| dot | 3 elements | 551.1 | 66.9 | 8.24× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,450.2 | 175.5 | 8.26× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,897.1 | 2,391.4 | 8.32× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,952.6 | 595.0 | 8.32× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,896.6 | 585.3 | 8.37× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,495.0 | 297.0 | 8.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,143.0 | 1,767.5 | 8.57× faster |
| linalg.det | 3 × 3 | 2,291.8 | 266.0 | 8.62× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,212.5 | 1,765.5 | 8.62× faster |
| prod | 3 elements | 1,304.9 | 151.3 | 8.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,279.5 | 1,764.5 | 8.66× faster |
| determinant | 3 × 3 | 2,310.3 | 265.7 | 8.70× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,324.0 | 1,755.5 | 8.73× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,455.3 | 2,212.2 | 8.79× faster |
| squared length | 3 elements | 583.0 | 66.1 | 8.82× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,269.2 | 2,297.6 | 8.82× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,610.5 | 181.5 | 8.87× faster |
| 3D vector squared length | pre-existing rows | 585.9 | 65.9 | 8.89× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,028.6 | 2,251.3 | 8.90× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,824.2 | 204.1 | 8.94× faster |
| linspace: dtype=float64 | 8 samples | 4,902.9 | 546.9 | 8.96× faster |
| 2D vector squared length | pre-existing rows | 588.8 | 65.5 | 8.99× faster |
| isposinf | 3 elements | 1,612.5 | 179.3 | 8.99× faster |
| linspace: dtype=bool | 8 samples | 5,275.5 | 582.4 | 9.06× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,634.7 | 6,905.2 | 9.07× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,446.8 | 6,857.1 | 9.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,324.0 | 1,681.5 | 9.11× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,970.5 | 6,878.2 | 9.16× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,501.1 | 6,792.7 | 9.20× faster |
| cumprod | 3 elements | 1,275.7 | 136.8 | 9.33× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,842.1 | 188.3 | 9.78× faster |
| any | 1,024 elements | 2,114.3 | 215.0 | 9.83× faster |
| Output reuse: prod | 512 × 3, float64 | 8,620.3 | 875.2 | 9.85× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,680.2 | 170.0 | 9.88× faster |
| 2D vector length (norm) | pre-existing rows | 1,091.5 | 109.7 | 9.95× faster |
| linspace: endpoint=False | 8 samples | 3,907.3 | 391.7 | 9.98× faster |
| allclose | 1,024 elements | 19,122.8 | 1,905.4 | 10.04× faster |
| linspace: retstep=True | 8 samples | 4,555.4 | 445.7 | 10.22× faster |
| Output reuse: any | 512 × 3, float64 | 7,586.6 | 735.0 | 10.32× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,016.4 | 193.7 | 10.41× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,547.1 | 5,383.6 | 10.69× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,910.7 | 270.6 | 10.76× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,979.6 | 5,373.1 | 10.79× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,942.2 | 271.2 | 10.85× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,802.2 | 343.9 | 11.06× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,849.2 | 345.4 | 11.14× faster |
| amin | 3 elements | 1,251.8 | 112.3 | 11.15× faster |
| amax | 3 elements | 1,255.6 | 112.6 | 11.15× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,577.1 | 5,420.6 | 11.18× faster |
| sum | 3 elements | 1,271.4 | 113.4 | 11.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,542.0 | 5,399.1 | 11.21× faster |
| unravel index | 1,024 elements | 15,387.6 | 1,368.7 | 11.24× faster |
| nansum | 3 elements, finite/NaN | 3,605.9 | 319.2 | 11.30× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,932.3 | 253.3 | 11.58× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 61,716.3 | 5,273.6 | 11.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,380.5 | 1,053.5 | 11.75× faster |
| tile | 3 elements | 2,306.4 | 195.2 | 11.82× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,759.9 | 5,386.4 | 11.84× faster |
| mean | 3 elements | 2,330.9 | 196.6 | 11.86× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,065.2 | 5,394.7 | 11.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,835.7 | 1,332.5 | 11.88× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,931.7 | 5,457.2 | 11.90× faster |
| roll | 1,024 elements | 6,418.7 | 534.8 | 12.00× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 65,110.5 | 5,416.6 | 12.02× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,699.0 | 1,048.5 | 12.11× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,068.7 | 5,368.8 | 12.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,178.0 | 982.0 | 12.40× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,583.5 | 993.0 | 12.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,411.0 | 1,029.0 | 13.03× faster |
| linalg.norm | 3 elements | 1,051.3 | 79.7 | 13.19× faster |
| 2D vector distance | pre-existing rows | 1,585.2 | 118.7 | 13.35× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,466.5 | 1,006.0 | 13.39× faster |
| distance | 3 elements | 1,620.2 | 120.4 | 13.46× faster |
| 3D vector distance | pre-existing rows | 1,616.2 | 120.0 | 13.47× faster |
| unique: axis=0, return counts | 512 × 2 | 195,218.6 | 14,492.1 | 13.47× faster |
| argwhere | 3 elements | 1,963.1 | 145.3 | 13.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,640.5 | 1,008.0 | 13.53× faster |
| 3D vector length (norm) | pre-existing rows | 1,091.4 | 80.6 | 13.54× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,954.4 | 217.8 | 13.56× faster |
| Output reuse: mean | 8 × 3, float64 | 3,819.4 | 277.9 | 13.74× faster |
| 2D vector squared distance | pre-existing rows | 1,047.4 | 75.8 | 13.82× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,434.0 | 965.0 | 13.92× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,427.8 | 19,547.8 | 13.94× faster |
| all | 3 elements | 1,724.3 | 122.8 | 14.04× faster |
| squared distance | 3 elements | 1,067.7 | 75.8 | 14.09× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 75,641.4 | 5,367.8 | 14.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,514.5 | 319.5 | 14.13× faster |
| 3D vector squared distance | pre-existing rows | 1,090.8 | 76.8 | 14.20× faster |
| unique: axis=0, return index | 512 × 2 | 205,019.4 | 14,364.9 | 14.27× faster |
| roll | 3 elements | 5,634.0 | 385.9 | 14.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,867.5 | 332.5 | 14.64× faster |
| random.randint | 3 elements | 4,257.4 | 289.6 | 14.70× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,557.1 | 167.3 | 15.28× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,071.8 | 14,912.5 | 15.29× faster |
| normalize | 3 elements | 1,789.1 | 116.7 | 15.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,715.5 | 759.0 | 15.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,126.0 | 779.0 | 15.57× faster |
| 3D vector normalization | pre-existing rows | 1,842.9 | 117.1 | 15.74× faster |
| 2D vector normalization | pre-existing rows | 1,841.8 | 116.3 | 15.84× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,143.0 | 763.5 | 15.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,118.5 | 758.5 | 15.98× faster |
| linspace | 3 elements | 4,075.8 | 249.0 | 16.37× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,259.5 | 867.5 | 16.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,818.5 | 777.0 | 16.50× faster |
| Output reuse: var | 8 × 3, float64 | 9,762.3 | 589.6 | 16.56× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,174.0 | 189.7 | 16.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,812.5 | 733.5 | 17.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,929.5 | 734.0 | 17.62× faster |
| Output reuse: std | 8 × 3, float64 | 10,381.7 | 574.9 | 18.06× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,751.3 | 262.9 | 18.07× faster |
| unique: return counts | 8 elements | 8,810.6 | 486.8 | 18.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,942.0 | 711.0 | 18.20× faster |
| nanmin | 3 elements, finite/NaN | 2,580.1 | 140.1 | 18.42× faster |
| Arguments: unique equal nan | 8 elements | 8,446.9 | 458.4 | 18.43× faster |
| nanmax | 3 elements, finite/NaN | 2,629.6 | 139.5 | 18.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,966.5 | 522.5 | 20.99× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,134.4 | 480.9 | 21.07× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,808.5 | 498.0 | 21.70× faster |
| Array protocol: contains | 3 int64 elements | 1,471.7 | 67.7 | 21.74× faster |
| Arguments: var correction | 8 × 3, float64 | 9,919.6 | 449.1 | 22.09× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,557.9 | 826.8 | 22.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,503.5 | 500.0 | 23.01× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,683.8 | 463.3 | 23.06× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,364.0 | 491.5 | 23.12× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,918.3 | 424.6 | 23.36× faster |
| Arguments: unique options | 8 elements | 18,283.8 | 777.6 | 23.51× faster |
| Arguments: std correction | 8 × 3, float64 | 10,500.6 | 437.5 | 24.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,505.1 | 433.8 | 24.22× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,889.0 | 514.5 | 25.05× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,606.0 | 498.5 | 25.29× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,887.5 | 529.0 | 26.25× faster |
| isclose | 3 elements | 13,445.5 | 502.4 | 26.76× faster |
| unique | 3 elements | 7,173.0 | 265.4 | 27.03× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,232.0 | 524.0 | 27.16× faster |
| std | 3 elements | 9,896.9 | 288.9 | 34.26× faster |
| allclose | 3 elements | 15,251.1 | 380.6 | 40.07× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,796.2 | 866.0 | 48.26× faster |
| unique: axis=0, return index | 8 × 2 | 32,138.4 | 646.4 | 49.72× faster |
| unique: axis=0, return counts | 8 × 2 | 38,412.4 | 664.9 | 57.77× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,353.2 | 885.6 | 57.99× faster |
| 3D vector cross product | pre-existing rows | 15,071.3 | 124.7 | 120.86× faster |
| cross | 3 elements | 15,124.9 | 124.4 | 121.58× faster |
| Array protocol: repr | 3 int64 elements | 19,347.6 | 98.9 | 195.63× faster |
| coplanar | 4 points | 19,986.1 | 70.4 | 283.89× faster |
| coplanar | 1,024 points | 1,122,268.9 | 1,718.4 | 653.09× faster |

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

# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 17:09 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1871/1997**
Median nvarray vs NumPy: **2.39× faster** · Average nvarray vs NumPy: **4.23× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 770.8 | 2,997.7 | 3.89× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 748.9 | 2,876.4 | 3.84× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 754.4 | 2,867.4 | 3.80× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 749.9 | 2,503.3 | 3.34× slower |
| trunc **NumPy wins** | 1,024 elements | 659.7 | 2,105.7 | 3.19× slower |
| floor **NumPy wins** | 1,024 elements | 601.8 | 1,916.4 | 3.18× slower |
| rint **NumPy wins** | 1,024 elements | 627.8 | 1,961.6 | 3.12× slower |
| ceil **NumPy wins** | 1,024 elements | 626.1 | 1,659.7 | 2.65× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,369.9 | 3,313.6 | 2.42× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,996.0 | 9,240.5 | 2.31× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,363.5 | 9,291.0 | 2.13× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,152.8 | 12,528.0 | 2.04× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,889.5 | 9,425.5 | 1.93× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,796.0 | 9,215.0 | 1.92× slower |
| fmin.different **NumPy wins** | 1,024 elements | 677.2 | 1,287.8 | 1.90× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,775.0 | 3,359.0 | 1.89× slower |
| fmax **NumPy wins** | 1,024 elements | 729.1 | 1,338.2 | 1.84× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,610.6 | 2,936.5 | 1.82× slower |
| fmin **NumPy wins** | 1,024 elements | 736.6 | 1,340.1 | 1.82× slower |
| true divide **NumPy wins** | 1,024 elements | 967.1 | 1,742.9 | 1.80× slower |
| divide **NumPy wins** | 1,024 elements | 972.0 | 1,739.1 | 1.79× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,814.7 | 12,694.6 | 1.62× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,839.7 | 5,969.1 | 1.55× slower |
| Array method: max **NumPy wins** | 1,024 elements | 731.8 | 1,118.9 | 1.53× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 635.2 | 962.1 | 1.51× slower |
| Array method: min **NumPy wins** | 1,024 elements | 727.7 | 1,097.5 | 1.51× slower |
| logical or **NumPy wins** | 1,024 elements | 1,616.1 | 2,435.4 | 1.51× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,743.7 | 4,042.4 | 1.47× slower |
| around **NumPy wins** | 1,024 elements | 1,338.8 | 1,956.2 | 1.46× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,264.0 | 6,220.5 | 1.46× slower |
| round **NumPy wins** | 1,024 elements | 1,307.7 | 1,900.2 | 1.45× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,264.0 | 6,163.5 | 1.45× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 1,155.5 | 1,670.0 | 1.45× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,398.3 | 1,984.0 | 1.42× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 829.6 | 1,173.8 | 1.41× slower |
| count nonzero **NumPy wins** | 1,024 elements | 787.6 | 1,105.2 | 1.40× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,415.4 | 1,984.9 | 1.40× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 660.1 | 923.9 | 1.40× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 833.6 | 1,155.1 | 1.39× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,099.3 | 2,908.9 | 1.39× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 841.0 | 1,163.1 | 1.38× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 711.0 | 980.3 | 1.38× slower |
| right shift **NumPy wins** | 1,024 elements | 853.6 | 1,167.4 | 1.37× slower |
| maximum **NumPy wins** | 1,024 elements | 754.7 | 1,026.7 | 1.36× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,073.5 | 2,794.5 | 1.35× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,416.3 | 1,896.6 | 1.34× slower |
| minimum **NumPy wins** | 1,024 elements | 761.3 | 1,012.2 | 1.33× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,427.8 | 1,896.9 | 1.33× slower |
| equal **NumPy wins** | 1,024 elements | 554.4 | 733.4 | 1.32× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,579.7 | 2,087.6 | 1.32× slower |
| not equal **NumPy wins** | 1,024 elements | 574.2 | 747.7 | 1.30× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,454.3 | 3,192.1 | 1.30× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,145.6 | 4,086.6 | 1.30× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,588.7 | 4,584.2 | 1.28× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,622.8 | 4,625.4 | 1.28× slower |
| vecdot **NumPy wins** | 1,024 elements | 758.0 | 957.9 | 1.26× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, contiguous | 4,292.5 | 5,382.0 | 1.25× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,965.0 | 6,169.0 | 1.24× slower |
| greater **NumPy wins** | 1,024 elements | 558.1 | 688.5 | 1.23× slower |
| isnan **NumPy wins** | 1,024 elements | 565.7 | 692.9 | 1.22× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,433.5 | 5,412.5 | 1.22× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,096.5 | 6,219.0 | 1.22× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,110.6 | 14,708.9 | 1.21× slower |
| greater equal **NumPy wins** | 1,024 elements | 555.4 | 669.7 | 1.21× slower |
| argmax **NumPy wins** | 1,024 elements | 1,173.0 | 1,407.8 | 1.20× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,492.2 | 1,787.3 | 1.20× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,614.4 | 1,933.6 | 1.20× slower |
| less **NumPy wins** | 1,024 elements | 579.5 | 690.8 | 1.19× slower |
| unique **NumPy wins** | 1,024 elements | 10,006.4 | 11,852.7 | 1.18× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,678.6 | 16,163.2 | 1.18× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,630.0 | 5,408.0 | 1.17× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,608.5 | 5,375.5 | 1.17× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,602.5 | 5,354.0 | 1.16× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 826.4 | 959.9 | 1.16× slower |
| isfinite **NumPy wins** | 1,024 elements | 604.9 | 701.6 | 1.16× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 825.7 | 956.5 | 1.16× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,877.9 | 17,221.6 | 1.16× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,176.6 | 1,361.8 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,468.0 | 21,206.0 | 1.15× slower |
| less equal **NumPy wins** | 1,024 elements | 547.1 | 625.1 | 1.14× slower |
| isinf **NumPy wins** | 1,024 elements | 589.7 | 673.2 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,666.5 | 18,869.5 | 1.13× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,248.6 | 1,403.2 | 1.12× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 832.3 | 932.9 | 1.12× slower |
| left shift **NumPy wins** | 1,024 elements | 712.1 | 796.8 | 1.12× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 62,953.5 | 70,179.9 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,900.0 | 18,829.5 | 1.11× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 596.5 | 662.7 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,132.0 | 21,251.5 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,141.0 | 28,538.0 | 1.09× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,081.0 | 69,934.2 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,001.5 | 28,280.0 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,934.0 | 18,403.0 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,885.0 | 18,335.5 | 1.09× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, reversed | 4,946.5 | 5,362.5 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,653.5 | 21,087.0 | 1.07× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 619.7 | 664.4 | 1.07× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 26,978.0 | 28,876.0 | 1.07× slower |
| logical and **NumPy wins** | 1,024 elements | 1,619.9 | 1,731.4 | 1.07× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 10,315.3 | 10,991.3 | 1.07× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,050.0 | 5,355.0 | 1.06× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,416.8 | 2,560.0 | 1.06× slower |
| sign **NumPy wins** | 1,024 elements | 1,203.2 | 1,272.8 | 1.06× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,432.6 | 72,246.0 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,753.0 | 18,643.0 | 1.05× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,624.0 | 20,571.0 | 1.05× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,818.5 | 18,673.5 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 82.5 | 86.4 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,311.5 | 28,585.5 | 1.05× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,167.0 | 5,376.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.0 | 86.3 | 1.04× slower |
| logical not **NumPy wins** | 1,024 elements | 1,089.5 | 1,131.9 | 1.04× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 668.0 | 693.1 | 1.04× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,158.5 | 17,742.5 | 1.03× slower |
| remainder **NumPy wins** | 1,024 elements | 8,101.3 | 8,362.7 | 1.03× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 769.1 | 792.8 | 1.03× slower |
| mod **NumPy wins** | 1,024 elements | 8,089.1 | 8,337.1 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.9 | 86.3 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 83.9 | 85.7 | 1.02× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 8,816.9 | 8,991.9 | 1.02× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,211.8 | 9,389.4 | 1.02× slower |
| argmin **NumPy wins** | 1,024 elements | 1,168.1 | 1,185.0 | 1.01× slower |
| mean function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 69,145.3 | 70,050.1 | 1.01× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,362.5 | 5,399.0 | 1.01× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 655.6 | 658.2 | 1.00× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,899.0 | 8,900.3 | 1.00× slower |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,351.0 | 5,348.0 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 47.1 | 47.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 47.0 | 46.9 | 1.00× faster |
| integer less | 1,024 elements, int64 | 667.2 | 664.6 | 1.00× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,034.5 | 20,926.9 | 1.01× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,171.5 | 18,069.0 | 1.01× faster |
| integer greater | 1,024 elements, int64 | 667.9 | 663.9 | 1.01× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,250.5 | 18,137.5 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,812.0 | 40,470.0 | 1.01× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 886.0 | 877.5 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,493.7 | 26,212.0 | 1.01× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,652.0 | 19,431.5 | 1.01× faster |
| sinh | 1,024 elements | 13,893.5 | 13,675.1 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,215.5 | 40,464.5 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,047.5 | 49,093.5 | 1.02× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,563.5 | 2,513.4 | 1.02× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,575.2 | 11,330.9 | 1.02× faster |
| arcsinh | 1,024 elements | 17,261.0 | 16,886.5 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,832.1 | 12,543.6 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,647.8 | 22,124.7 | 1.02× faster |
| pow | 1,024 elements | 16,755.9 | 16,366.3 | 1.02× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,835.5 | 1,792.5 | 1.02× faster |
| log | 1,024 elements | 6,061.6 | 5,914.0 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 25,091.4 | 24,472.9 | 1.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,561.5 | 1,522.0 | 1.03× faster |
| power | 1,024 elements | 16,758.5 | 16,329.2 | 1.03× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,614.5 | 1,573.0 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,444.5 | 49,089.0 | 1.03× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,117.3 | 1,086.8 | 1.03× faster |
| arctan | 1,024 elements | 6,187.1 | 6,015.7 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,446.5 | 20,848.5 | 1.03× faster |
| floor divide | 1,024 elements | 9,011.7 | 8,758.9 | 1.03× faster |
| sqrt out | 512 elements | 809.6 | 785.8 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,729.5 | 17,207.0 | 1.03× faster |
| Array method: astype | 1,024 elements | 785.4 | 762.1 | 1.03× faster |
| integer operator.not equal | 1,024 elements, int64 | 677.9 | 657.7 | 1.03× faster |
| sin out | 512 elements | 3,993.2 | 3,867.3 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,595.0 | 20,884.5 | 1.03× faster |
| expm1 | 1,024 elements | 7,471.0 | 7,224.4 | 1.03× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,642.5 | 17,035.5 | 1.04× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,557.8 | 9,224.1 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,756.5 | 20,994.5 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,745.5 | 26,705.5 | 1.04× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,053.3 | 1,012.9 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,865.0 | 19,092.5 | 1.04× faster |
| log1p | 1,024 elements | 8,352.8 | 8,026.5 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,273.0 | 24,248.5 | 1.04× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,110.0 | 1,065.0 | 1.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,450.1 | 8,100.4 | 1.04× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,430.6 | 1,369.4 | 1.04× faster |
| integer remainder | 1,024 elements, int64 | 8,473.7 | 8,111.0 | 1.04× faster |
| integer mod | 1,024 elements, int64 | 8,478.7 | 8,115.1 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,132.5 | 24,053.0 | 1.04× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 987.5 | 944.5 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,001.0 | 17,191.0 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,126.5 | 21,097.5 | 1.05× faster |
| arctan2 | 1,024 elements | 16,693.2 | 15,912.8 | 1.05× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,245.5 | 1,187.0 | 1.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,262.0 | 5,013.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,676.1 | 59,683.9 | 1.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,116.0 | 3,916.0 | 1.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,520.0 | 17,607.5 | 1.05× faster |
| sin | 1,024 elements | 6,938.8 | 6,596.3 | 1.05× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 941.0 | 893.5 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,081.5 | 20,005.5 | 1.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,008.5 | 18,013.0 | 1.06× faster |
| integer maximum | 1,024 elements, int64 | 706.2 | 668.5 | 1.06× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,660.6 | 12,926.3 | 1.06× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,772.7 | 10,188.7 | 1.06× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,338.5 | 5,030.5 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,974.5 | 17,868.0 | 1.06× faster |
| Output reuse: tan | 512 × 3, float64 | 11,377.7 | 10,692.4 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,826.0 | 17,691.5 | 1.06× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,333.5 | 5,001.5 | 1.07× faster |
| arcsin | 1,024 elements | 6,407.0 | 6,001.3 | 1.07× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 71,020.1 | 66,455.0 | 1.07× faster |
| tan | 1,024 elements | 8,253.8 | 7,715.9 | 1.07× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 948.0 | 885.0 | 1.07× faster |
| remainder | 3 elements | 388.8 | 362.8 | 1.07× faster |
| Output reuse: greater equal | 512 × 3, float64 | 826.9 | 771.0 | 1.07× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 778.8 | 726.0 | 1.07× faster |
| log10 | 1,024 elements | 9,357.4 | 8,716.7 | 1.07× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,278.5 | 26,341.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 220.5 | 205.1 | 1.08× faster |
| in-place mod | 1,024 elements | 9,071.5 | 8,436.5 | 1.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,569.0 | 20,017.5 | 1.08× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,015.5 | 941.5 | 1.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,398.0 | 5,003.5 | 1.08× faster |
| mod | 3 elements | 392.8 | 363.8 | 1.08× faster |
| log2 | 1,024 elements | 7,425.3 | 6,876.9 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,889.6 | 12,843.1 | 1.08× faster |
| Array method: transpose | 3 elements | 242.1 | 223.0 | 1.09× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,214.8 | 1,118.2 | 1.09× faster |
| integer operator.less | 1,024 elements, int64 | 717.7 | 659.2 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,022.0 | 19,251.5 | 1.09× faster |
| power | 3 elements | 412.4 | 377.2 | 1.09× faster |
| ptp | 1,024 elements | 2,377.4 | 2,171.8 | 1.09× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.2 | 129.5 | 1.10× faster |
| pow | 3 elements | 413.1 | 375.9 | 1.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,190.0 | 3,812.5 | 1.10× faster |
| Array method: tolist | 3 elements | 126.6 | 114.9 | 1.10× faster |
| normalize | 1,024 elements | 2,667.6 | 2,420.5 | 1.10× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,614.7 | 3,277.9 | 1.10× faster |
| integer operator.greater | 1,024 elements, int64 | 726.0 | 658.3 | 1.10× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,572.5 | 3,228.5 | 1.11× faster |
| Output reuse: sinh | 8 × 3, float64 | 708.9 | 640.3 | 1.11× faster |
| divmod | 1,024 elements | 10,251.5 | 9,251.3 | 1.11× faster |
| bitwise or | 1,024 elements | 917.6 | 827.5 | 1.11× faster |
| Output reuse: cos | 512 × 3, float64 | 10,698.1 | 9,642.7 | 1.11× faster |
| integer operator.less equal | 1,024 elements, int64 | 731.4 | 657.9 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 288.4 | 259.3 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 887.5 | 797.5 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,468.5 | 19,197.5 | 1.12× faster |
| integer operator.greater equal | 1,024 elements, int64 | 735.6 | 657.5 | 1.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 7,973.5 | 7,114.0 | 1.12× faster |
| cos | 1,024 elements | 7,639.7 | 6,811.1 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.0 | 120.7 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 139.3 | 123.6 | 1.13× faster |
| arccos | 1,024 elements | 6,668.2 | 5,908.6 | 1.13× faster |
| bincount | 1,024 elements | 1,271.6 | 1,124.0 | 1.13× faster |
| Output reuse: log10 | 8 × 3, float64 | 593.6 | 524.1 | 1.13× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,026.1 | 2,667.7 | 1.13× faster |
| Output reuse: signbit | 512 × 3, float64 | 592.2 | 521.4 | 1.14× faster |
| Output reuse: log1p | 8 × 3, float64 | 568.8 | 500.1 | 1.14× faster |
| Output reuse: exp | 512 × 3, float64 | 8,644.6 | 7,598.4 | 1.14× faster |
| integer greater equal | 1,024 elements, int64 | 912.3 | 799.2 | 1.14× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,925.0 | 14,825.0 | 1.14× faster |
| Output reuse: expm1 | 8 × 3, float64 | 553.4 | 484.3 | 1.14× faster |
| integer minimum | 1,024 elements, int64 | 884.5 | 772.8 | 1.14× faster |
| Output reuse: log | 8 × 3, float64 | 510.4 | 444.8 | 1.15× faster |
| Array method: transpose | 1,024 elements | 238.4 | 207.6 | 1.15× faster |
| Output reuse: arcsin | 8 × 3, float64 | 527.2 | 458.2 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.6 | 118.5 | 1.15× faster |
| linalg.norm | 1,024 elements | 1,186.1 | 1,028.6 | 1.15× faster |
| Output reuse: log2 | 8 × 3, float64 | 534.0 | 462.6 | 1.15× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,295.4 | 15,836.0 | 1.16× faster |
| exp | 1,024 elements | 6,003.8 | 5,177.1 | 1.16× faster |
| Output reuse: degrees | 8 × 3, float64 | 405.6 | 349.6 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 179.9 | 154.5 | 1.16× faster |
| bitwise xor | 1,024 elements | 884.8 | 759.7 | 1.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,682.0 | 3,160.5 | 1.17× faster |
| Arguments: array copy | 8 × 3, float64 | 139.9 | 119.9 | 1.17× faster |
| Output reuse: trunc | 8 × 3, float64 | 391.2 | 335.0 | 1.17× faster |
| trunc | 3 elements | 375.6 | 321.4 | 1.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,436.0 | 2,939.0 | 1.17× faster |
| Output reuse: arctan | 8 × 3, float64 | 519.9 | 444.1 | 1.17× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,160.5 | 5,255.5 | 1.17× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,405.5 | 14,829.0 | 1.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,500.5 | 7,231.0 | 1.18× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,362.4 | 1,158.6 | 1.18× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 475.3 | 402.4 | 1.18× faster |
| Array method: tobytes | 3 elements | 108.2 | 91.6 | 1.18× faster |
| add | 1,024 elements | 672.3 | 569.1 | 1.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,644.5 | 3,071.0 | 1.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,715.5 | 3,115.5 | 1.19× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,289.5 | 2,750.0 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,499.0 | 2,925.0 | 1.20× faster |
| interp | 1,024 elements | 7,289.3 | 6,093.5 | 1.20× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,225.0 | 1,859.9 | 1.20× faster |
| Output reuse: exp | 8 × 3, float64 | 507.5 | 423.6 | 1.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,729.0 | 2,273.5 | 1.20× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,176.0 | 5,128.5 | 1.20× faster |
| integer divmod | 1,024 elements, int64 | 10,082.8 | 8,370.2 | 1.20× faster |
| operator.divmod | 1,024 elements | 10,131.4 | 8,402.8 | 1.21× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,190.5 | 1,814.5 | 1.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,729.5 | 3,080.5 | 1.21× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,113.1 | 16,490.8 | 1.22× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,959.8 | 14,661.7 | 1.22× faster |
| Arguments: bincount weights | 512 elements | 1,012.0 | 825.7 | 1.23× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 968.5 | 788.5 | 1.23× faster |
| square | 3 elements | 374.6 | 304.8 | 1.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,298.5 | 5,071.0 | 1.24× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,961.0 | 1,574.0 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,326.0 | 5,074.5 | 1.25× faster |
| floor divide | 3 elements | 391.7 | 313.3 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,056.5 | 844.0 | 1.25× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,302.9 | 1,839.6 | 1.25× faster |
| multiply | 1,024 elements | 707.8 | 564.3 | 1.25× faster |
| random.randint | 1,024 elements | 11,312.7 | 8,999.7 | 1.26× faster |
| Output reuse: invert | 512 × 3, int64 | 692.9 | 549.9 | 1.26× faster |
| take | 1,024 elements | 2,276.9 | 1,805.0 | 1.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,412.0 | 5,074.5 | 1.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,430.0 | 5,085.5 | 1.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,756.0 | 2,176.0 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,558.1 | 9,884.4 | 1.27× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 999.0 | 785.5 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,503.0 | 51,245.0 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,562.1 | 9,823.3 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,761.3 | 45,895.1 | 1.28× faster |
| Output reuse: square | 8 × 3, float64 | 396.0 | 308.6 | 1.28× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 967.5 | 753.0 | 1.28× faster |
| Arguments: astype dtype | 8 × 3, float64 | 346.8 | 268.8 | 1.29× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,339.2 | 1,035.8 | 1.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,829.5 | 2,960.0 | 1.29× faster |
| Output reuse: square | 512 × 3, float64 | 767.2 | 590.6 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,699.7 | 9,759.8 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,569.5 | 1,198.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 7,986.0 | 6,063.0 | 1.32× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.9 | 119.1 | 1.32× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.0 | 285.0 | 1.32× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,469.0 | 1,107.0 | 1.33× faster |
| square | 1,024 elements | 619.9 | 463.2 | 1.34× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,918.0 | 2,926.0 | 1.34× faster |
| signbit | 1,024 elements | 540.9 | 403.8 | 1.34× faster |
| clip | 1,024 elements | 2,312.8 | 1,723.4 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.2 | 116.3 | 1.34× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,974.0 | 2,211.0 | 1.35× faster |
| Array method: reshape | 1,024 elements | 209.6 | 155.0 | 1.35× faster |
| subtract | 1,024 elements | 802.8 | 593.6 | 1.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,401.0 | 15,003.5 | 1.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,043.5 | 2,972.0 | 1.36× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,409.0 | 3,239.5 | 1.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,799.0 | 3,522.5 | 1.36× faster |
| Output reuse: divide | 512 × 3, float64 | 1,476.9 | 1,077.4 | 1.37× faster |
| integer abs | 1,024 elements, int64 | 613.0 | 447.1 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,452.0 | 6,163.0 | 1.37× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,979.5 | 2,893.5 | 1.38× faster |
| amax | 1,024 elements | 1,440.6 | 1,045.7 | 1.38× faster |
| random.seed | seed value | 1,375.1 | 997.8 | 1.38× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 506.5 | 367.3 | 1.38× faster |
| integer absolute | 1,024 elements, int64 | 613.7 | 445.0 | 1.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,572.5 | 15,612.5 | 1.38× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,950.5 | 2,855.0 | 1.38× faster |
| Arguments: take clip | 8 × 3, float64 | 991.8 | 715.2 | 1.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,245.5 | 15,298.0 | 1.39× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,651.3 | 3,340.7 | 1.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,844.5 | 2,043.0 | 1.39× faster |
| amin | 1,024 elements | 1,464.2 | 1,049.5 | 1.40× faster |
| hypot | 1,024 elements | 9,141.7 | 6,532.7 | 1.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,798.5 | 3,428.5 | 1.40× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,428.1 | 1,020.3 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,626.5 | 2,589.0 | 1.40× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,359.0 | 969.5 | 1.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,733.0 | 6,208.5 | 1.41× faster |
| squeeze | 1 × 3 | 286.6 | 203.7 | 1.41× faster |
| Output reuse: subtract | 512 × 3, float64 | 980.2 | 696.4 | 1.41× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,477.3 | 1,049.0 | 1.41× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,114.5 | 2,919.5 | 1.41× faster |
| integer floor divide | 1,024 elements, int64 | 8,289.0 | 5,877.8 | 1.41× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,188.9 | 840.6 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,375.5 | 3,086.0 | 1.42× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,236.0 | 871.5 | 1.42× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,170.2 | 3,644.2 | 1.42× faster |
| frombuffer.writable | 3 elements | 237.7 | 167.5 | 1.42× faster |
| Output reuse: abs | 512 × 3, float64 | 780.7 | 550.0 | 1.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,422.5 | 3,115.5 | 1.42× faster |
| frombuffer.writable | 1,024 elements | 238.0 | 167.6 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,161.5 | 5,741.5 | 1.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,097.0 | 2,173.0 | 1.43× faster |
| Array method: prod | 1,024 elements | 1,717.4 | 1,205.0 | 1.43× faster |
| Arguments: take wrap | 8 × 3, float64 | 996.1 | 697.4 | 1.43× faster |
| operator.floordiv | 1,024 elements | 8,382.9 | 5,862.6 | 1.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,042.5 | 6,316.5 | 1.43× faster |
| nvarray | 1,024 elements | 365.4 | 254.9 | 1.43× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,210.2 | 842.0 | 1.44× faster |
| nonzero | 1,024 elements | 2,900.1 | 2,016.8 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,546.0 | 1,074.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,384.0 | 957.5 | 1.45× faster |
| float64 | scalar 1,024 | 132.2 | 91.2 | 1.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,778.0 | 2,604.0 | 1.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,689.5 | 2,539.0 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,497.5 | 14,772.5 | 1.46× faster |
| Output reuse: floor divide | 8 × 3, float64 | 852.2 | 585.1 | 1.46× faster |
| Array method: ravel | 1,024 elements | 142.1 | 97.5 | 1.46× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,427.0 | 978.0 | 1.46× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,634.5 | 2,490.0 | 1.46× faster |
| Array method: ravel | 3 elements | 141.9 | 97.2 | 1.46× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,553.5 | 3,113.0 | 1.46× faster |
| float64 | scalar 3 | 132.4 | 90.5 | 1.46× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,322.0 | 903.5 | 1.46× faster |
| Arguments: fromiter count | 8 Python integers | 681.6 | 465.5 | 1.46× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,791.0 | 2,588.5 | 1.46× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,553.5 | 1,059.0 | 1.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,480.0 | 5,778.0 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,931.5 | 1,997.0 | 1.47× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 819.4 | 557.4 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,695.5 | 2,512.0 | 1.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,755.5 | 11,382.5 | 1.47× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,377.5 | 934.5 | 1.47× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,310.0 | 887.5 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,632.0 | 3,137.5 | 1.48× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,449.5 | 13,823.0 | 1.48× faster |
| fromiter | 1,024 elements | 19,745.9 | 13,335.4 | 1.48× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,835.1 | 17,392.0 | 1.49× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,610.4 | 17,230.5 | 1.49× faster |
| frombuffer | 1,024 elements | 248.0 | 166.7 | 1.49× faster |
| Arguments: fromiter count | 512 Python integers | 10,246.9 | 6,882.5 | 1.49× faster |
| integer multiply | 1,024 elements, int64 | 795.4 | 533.1 | 1.49× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,422.5 | 952.0 | 1.49× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,436.0 | 960.5 | 1.50× faster |
| Arguments: transpose axes | 512 × 3, float64 | 478.0 | 319.6 | 1.50× faster |
| atleast 1d | 3 elements | 244.7 | 163.5 | 1.50× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,291.0 | 14,213.5 | 1.50× faster |
| frombuffer | 3 elements | 249.5 | 166.4 | 1.50× faster |
| concatenate | 1,024 elements | 1,002.7 | 667.8 | 1.50× faster |
| atleast 1d | 1,024 elements | 244.9 | 162.9 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,851.0 | 2,561.0 | 1.50× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,712.0 | 14,426.5 | 1.51× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,474.5 | 979.0 | 1.51× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,167.5 | 17,349.8 | 1.51× faster |
| Arguments: transpose axes | 8 × 3, float64 | 476.1 | 315.6 | 1.51× faster |
| 3D vector subtraction | pre-existing rows | 395.9 | 262.4 | 1.51× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,388.0 | 919.0 | 1.51× faster |
| Array method: reshape | 3 elements | 209.7 | 138.6 | 1.51× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,405.5 | 928.0 | 1.51× faster |
| interp.periodic | 1,024 elements | 38,147.6 | 25,150.7 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,424.0 | 2,913.0 | 1.52× faster |
| Output reuse: power | 8 × 3, float64 | 1,062.2 | 698.5 | 1.52× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,636.5 | 1,072.5 | 1.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,939.0 | 11,755.5 | 1.53× faster |
| Output reuse: remainder | 8 × 3, float64 | 830.5 | 542.7 | 1.53× faster |
| integer true divide | 1,024 elements, int64 | 2,378.8 | 1,553.1 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,497.0 | 2,936.0 | 1.53× faster |
| integer divide | 1,024 elements, int64 | 2,376.2 | 1,550.5 | 1.53× faster |
| iterable | 3 elements | 129.3 | 84.3 | 1.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,182.5 | 12,464.0 | 1.54× faster |
| zeros | 1,024 elements | 285.8 | 185.3 | 1.54× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,314.8 | 2,147.6 | 1.54× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,648.5 | 1,068.0 | 1.54× faster |
| iterable | 1,024 elements | 129.9 | 83.9 | 1.55× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,360.3 | 3,458.3 | 1.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,169.0 | 12,338.5 | 1.55× faster |
| concatenate | 3 elements | 578.7 | 371.9 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,980.0 | 11,553.5 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,335.0 | 13,705.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,568.0 | 1,006.0 | 1.56× faster |
| Output reuse: tan | 8 × 3, float64 | 544.4 | 348.7 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,658.0 | 11,949.0 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,489.0 | 953.5 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,680.0 | 11,907.5 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,556.0 | 11,153.5 | 1.57× faster |
| Output reuse: logical not | 8 × 3, float64 | 400.3 | 254.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,485.5 | 942.5 | 1.58× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,257.0 | 796.0 | 1.58× faster |
| integer negative | 1,024 elements, int64 | 543.7 | 343.9 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,456.5 | 920.5 | 1.58× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,076.8 | 680.5 | 1.58× faster |
| diagonal | 32 × 32 | 604.8 | 382.0 | 1.58× faster |
| Output reuse: take | 8 × 3, float64 | 1,472.7 | 929.1 | 1.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,286.5 | 2,073.0 | 1.59× faster |
| flatnonzero | 1,024 elements | 3,370.2 | 2,123.5 | 1.59× faster |
| flip | 1,024 elements | 408.4 | 257.0 | 1.59× faster |
| where(condition): 1d | 8 elements | 374.9 | 235.3 | 1.59× faster |
| in-place floor divide | 1,024 elements | 2,003.5 | 1,257.0 | 1.59× faster |
| Output reuse: sin | 8 × 3, float64 | 544.0 | 341.1 | 1.59× faster |
| flip | 3 elements | 409.6 | 256.7 | 1.60× faster |
| integer operator.absolute | 1,024 elements, int64 | 698.3 | 437.1 | 1.60× faster |
| Arguments: take clip | 512 × 3, float64 | 2,401.8 | 1,499.4 | 1.60× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,472.3 | 1,536.2 | 1.61× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,068.8 | 662.8 | 1.61× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,473.0 | 912.5 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 387.8 | 239.9 | 1.62× faster |
| nvarray | 3 elements | 170.7 | 105.5 | 1.62× faster |
| integer subtract | 1,024 elements, int64 | 702.0 | 433.1 | 1.62× faster |
| Output reuse: multiply | 512 × 3, float64 | 971.1 | 598.3 | 1.62× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,167.5 | 718.5 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,487.0 | 914.5 | 1.63× faster |
| array equal | 1,024 elements | 1,598.1 | 982.7 | 1.63× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,388.0 | 2,082.5 | 1.63× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,428.0 | 876.5 | 1.63× faster |
| Output reuse: add | 512 × 3, float64 | 969.2 | 594.5 | 1.63× faster |
| zeros | 3 elements | 170.7 | 104.6 | 1.63× faster |
| Output reuse: arccos | 8 × 3, float64 | 529.2 | 323.9 | 1.63× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,191.5 | 729.0 | 1.63× faster |
| integer add | 1,024 elements, int64 | 710.5 | 434.6 | 1.63× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,186.0 | 725.0 | 1.64× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 398.5 | 243.0 | 1.64× faster |
| var | 1,024 elements | 10,069.9 | 6,139.5 | 1.64× faster |
| Output reuse: cos | 8 × 3, float64 | 528.7 | 321.3 | 1.65× faster |
| indices | 32 × 32 | 3,082.5 | 1,858.0 | 1.66× faster |
| Output reuse: negative | 512 × 3, float64 | 741.3 | 446.8 | 1.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,997.0 | 4,806.0 | 1.66× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,206.5 | 725.0 | 1.66× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,206.5 | 725.0 | 1.66× faster |
| diagonal | 1 × 3 | 608.0 | 364.6 | 1.67× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 448.5 | 268.9 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,074.5 | 643.5 | 1.67× faster |
| in-place right shift | 1,024 elements | 1,320.0 | 790.0 | 1.67× faster |
| where | 1,024 elements | 1,681.5 | 1,004.5 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,376.5 | 822.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,189.5 | 710.0 | 1.68× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,151.7 | 1,284.1 | 1.68× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 408.5 | 243.5 | 1.68× faster |
| empty | 3 elements | 169.8 | 100.9 | 1.68× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,244.5 | 738.5 | 1.69× faster |
| integer operator.multiply | 1,024 elements, int64 | 882.4 | 523.4 | 1.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,874.0 | 4,665.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,873.0 | 2,865.5 | 1.70× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 452.7 | 265.6 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,124.0 | 3,590.5 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,222.5 | 716.5 | 1.71× faster |
| ndim | 1,024 elements | 184.1 | 107.7 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,218.5 | 712.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,214.0 | 1,878.0 | 1.71× faster |
| ndim | 3 elements | 184.5 | 107.8 | 1.71× faster |
| bitwise and | 1,024 elements | 727.7 | 424.9 | 1.71× faster |
| array equiv | 1,024 elements | 1,871.3 | 1,092.6 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,207.0 | 704.5 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,353.5 | 790.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,241.5 | 724.5 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,541.0 | 2,065.5 | 1.71× faster |
| fromiter | 3 elements | 547.1 | 318.8 | 1.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,148.0 | 14,069.0 | 1.72× faster |
| operator.xor | 1,024 elements | 708.1 | 411.5 | 1.72× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,121.2 | 651.5 | 1.72× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,117.1 | 649.0 | 1.72× faster |
| in-place power | 1,024 elements | 813.5 | 472.0 | 1.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,276.0 | 740.0 | 1.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,108.5 | 14,537.5 | 1.73× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,776.5 | 2,184.7 | 1.73× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,220.5 | 706.0 | 1.73× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,266.5 | 731.5 | 1.73× faster |
| copysign | 3 elements | 395.9 | 228.6 | 1.73× faster |
| Arguments: bincount weights | 8 elements | 500.6 | 289.0 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,858.5 | 2,800.0 | 1.74× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,202.0 | 1,269.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,449.0 | 3,712.5 | 1.74× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,839.0 | 2,206.0 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 411.5 | 236.0 | 1.74× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,270.0 | 728.0 | 1.74× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,372.0 | 785.5 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,974.5 | 2,847.5 | 1.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,058.0 | 14,337.5 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,232.0 | 1,848.5 | 1.75× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,772.5 | 2,156.5 | 1.75× faster |
| array | 3 elements | 322.0 | 184.0 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,700.5 | 12,395.5 | 1.75× faster |
| fabs | 3 elements | 361.9 | 206.6 | 1.75× faster |
| size | 1,024 elements | 218.4 | 124.6 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,266.5 | 722.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,299.5 | 740.0 | 1.76× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,264.5 | 720.0 | 1.76× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,281.0 | 729.0 | 1.76× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,029.0 | 585.5 | 1.76× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,278.5 | 727.0 | 1.76× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,297.5 | 735.5 | 1.76× faster |
| size | 3 elements | 221.2 | 125.3 | 1.77× faster |
| var | 3 elements | 8,401.1 | 4,755.4 | 1.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,523.5 | 13,848.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,462.5 | 2,516.5 | 1.77× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,083.5 | 610.5 | 1.77× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,813.0 | 2,146.5 | 1.78× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,866.1 | 1,050.5 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,321.0 | 4,683.5 | 1.78× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,110.5 | 2,875.5 | 1.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,658.0 | 10,498.0 | 1.78× faster |
| integer operator.subtract | 1,024 elements, int64 | 742.2 | 417.4 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,757.0 | 2,107.5 | 1.78× faster |
| subtract | 3 elements | 367.8 | 206.3 | 1.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,127.5 | 12,406.5 | 1.78× faster |
| Output reuse: stack | 512 × 3, float64 | 7,102.7 | 3,981.6 | 1.78× faster |
| multiply | 3 elements | 368.8 | 206.6 | 1.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,593.0 | 2,572.5 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,899.0 | 10,023.0 | 1.79× faster |
| integer operator.add | 1,024 elements, int64 | 749.6 | 419.4 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,130.5 | 632.5 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,018.5 | 2,248.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,240.0 | 12,435.0 | 1.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,434.0 | 13,101.0 | 1.79× faster |
| fmax | 3 elements | 426.8 | 238.5 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,248.0 | 4,608.0 | 1.79× faster |
| add | 3 elements | 370.6 | 207.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,628.5 | 2,583.5 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,928.5 | 2,188.5 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,289.0 | 717.0 | 1.80× faster |
| empty like | 3 elements | 282.7 | 157.2 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,964.5 | 10,539.5 | 1.80× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,202.5 | 1,777.8 | 1.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,727.0 | 4,832.5 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,223.0 | 1,782.0 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,095.5 | 9,988.5 | 1.81× faster |
| Output reuse: radians | 8 × 3, float64 | 405.3 | 223.4 | 1.81× faster |
| column stack | 1,024 elements | 2,577.9 | 1,420.6 | 1.81× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,053.0 | 2,229.5 | 1.82× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,205.0 | 662.5 | 1.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,769.5 | 12,511.5 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,136.0 | 624.0 | 1.82× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,697.5 | 2,030.0 | 1.82× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,011.5 | 555.0 | 1.82× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 750.9 | 411.8 | 1.82× faster |
| Arguments: empty like shape | 512 × 3, float64 | 437.5 | 239.4 | 1.83× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,929.0 | 2,149.0 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,523.5 | 11,763.5 | 1.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,503.5 | 12,841.5 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,103.0 | 601.5 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,599.5 | 2,507.0 | 1.83× faster |
| atleast 2d | 3 elements | 464.8 | 253.1 | 1.84× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,082.0 | 589.0 | 1.84× faster |
| fmin | 3 elements | 438.0 | 238.4 | 1.84× faster |
| atleast 2d | 1,024 elements | 465.3 | 252.8 | 1.84× faster |
| Array protocol: unpickle | 3 int64 elements | 2,906.0 | 1,578.7 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,282.0 | 696.0 | 1.84× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,253.0 | 680.0 | 1.84× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 754.6 | 409.5 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,403.0 | 2,389.0 | 1.84× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,293.0 | 701.5 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,131.0 | 2,239.5 | 1.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,821.0 | 2,613.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,750.0 | 11,784.5 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,054.0 | 4,902.5 | 1.85× faster |
| Arguments: tobytes order | 512 × 3, float64 | 957.6 | 518.3 | 1.85× faster |
| arcsinh | 3 elements | 402.9 | 217.3 | 1.85× faster |
| where(condition): 2d | 8 × 2 | 660.6 | 355.6 | 1.86× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,028.5 | 2,706.5 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,275.5 | 686.5 | 1.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,747.5 | 2,554.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,028.0 | 553.0 | 1.86× faster |
| Array method: all | 1,024 elements | 1,291.2 | 694.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,702.5 | 914.5 | 1.86× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,118.0 | 2,746.5 | 1.86× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 997.9 | 535.2 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,446.0 | 2,384.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,148.0 | 615.0 | 1.87× faster |
| bincount | 3 elements | 352.5 | 188.8 | 1.87× faster |
| Output reuse: rint | 8 × 3, float64 | 373.0 | 199.3 | 1.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,338.0 | 714.5 | 1.87× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 420.0 | 224.0 | 1.88× faster |
| bitwise not | 1,024 elements | 568.2 | 303.0 | 1.88× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 417.0 | 222.0 | 1.88× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,788.0 | 1,483.0 | 1.88× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,240.0 | 1,191.5 | 1.88× faster |
| empty | 1,024 elements | 221.0 | 117.5 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,056.0 | 1,624.0 | 1.88× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,079.0 | 2,166.5 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,411.5 | 2,343.0 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,086.5 | 577.0 | 1.88× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 421.0 | 223.5 | 1.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,280.5 | 3,334.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,554.5 | 2,942.5 | 1.89× faster |
| bitwise invert | 1,024 elements | 566.9 | 299.7 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,484.0 | 3,425.0 | 1.89× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,179.0 | 622.5 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,525.5 | 804.5 | 1.90× faster |
| 2D vector subtraction | pre-existing rows | 403.8 | 212.8 | 1.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,076.5 | 567.0 | 1.90× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,151.5 | 606.5 | 1.90× faster |
| invert | 1,024 elements | 568.1 | 298.9 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,083.5 | 570.0 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,957.5 | 2,607.0 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,384.5 | 727.0 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,304.5 | 2,259.5 | 1.91× faster |
| Array method: flatten | 3 elements | 248.8 | 130.5 | 1.91× faster |
| 2D vector component-wise division | pre-existing rows | 385.0 | 201.9 | 1.91× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,147.5 | 2,172.5 | 1.91× faster |
| Output reuse: ceil | 8 × 3, float64 | 391.7 | 205.1 | 1.91× faster |
| sinh | 3 elements | 410.9 | 215.1 | 1.91× faster |
| degrees | 3 elements | 329.1 | 172.1 | 1.91× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,890.5 | 1,507.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,419.0 | 2,303.0 | 1.92× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,335.5 | 695.0 | 1.92× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,467.0 | 14,290.3 | 1.92× faster |
| Array method: copy | 3 elements | 243.7 | 126.7 | 1.92× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,311.0 | 681.5 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 393.5 | 204.4 | 1.93× faster |
| Output reuse: concatenate | 8 × 3, float64 | 760.6 | 394.4 | 1.93× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,331.5 | 690.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,891.5 | 1,495.0 | 1.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,541.0 | 796.0 | 1.94× faster |
| logical xor | 3 elements | 371.2 | 191.6 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 20,774.0 | 10,700.5 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,132.5 | 1,612.0 | 1.94× faster |
| sin out | 8 elements | 428.2 | 219.7 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,149.0 | 1,615.0 | 1.95× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,093.5 | 560.5 | 1.95× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.7 | 203.8 | 1.96× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.5 | 566.5 | 1.96× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,946.5 | 1,505.5 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,595.5 | 2,858.5 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,603.5 | 2,860.0 | 1.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,158.0 | 2,121.5 | 1.96× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.5 | 567.0 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,455.0 | 742.2 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,023.5 | 11,232.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,825.0 | 2,970.5 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,420.0 | 1,743.5 | 1.96× faster |
| expm1 | 3 elements | 376.3 | 191.7 | 1.96× faster |
| log10 | 3 elements | 383.5 | 195.3 | 1.96× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,212.0 | 617.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,607.0 | 2,344.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,995.0 | 1,523.5 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 291.2 | 148.1 | 1.97× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,319.0 | 670.5 | 1.97× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,882.0 | 2,987.5 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,522.5 | 2,297.0 | 1.97× faster |
| logical or | 3 elements | 376.0 | 190.9 | 1.97× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,352.2 | 2,713.9 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,112.0 | 1,577.5 | 1.97× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,332.0 | 675.0 | 1.97× faster |
| array split | 1,024 elements | 5,725.2 | 2,901.2 | 1.97× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,381.0 | 699.5 | 1.97× faster |
| Output reuse: sqrt | 8 × 3, float64 | 380.7 | 192.7 | 1.98× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,012.5 | 1,524.0 | 1.98× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,731.5 | 1,380.5 | 1.98× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,201.5 | 3,637.0 | 1.98× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,728.7 | 2,383.6 | 1.98× faster |
| arange | 1,024 elements | 676.7 | 341.1 | 1.98× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,063.4 | 535.7 | 1.99× faster |
| integer operator.negative | 1,024 elements, int64 | 635.1 | 319.7 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,217.0 | 10,677.0 | 1.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.5 | 557.5 | 1.99× faster |
| Output reuse: divide | 8 × 3, float64 | 648.9 | 326.0 | 1.99× faster |
| deg2rad | 3 elements | 328.6 | 165.0 | 1.99× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.0 | 560.5 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,188.0 | 11,129.0 | 1.99× faster |
| log1p | 3 elements | 386.3 | 193.7 | 1.99× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.0 | 200.0 | 2.00× faster |
| divide | 3 elements | 356.1 | 178.2 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,320.5 | 660.5 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,843.5 | 2,921.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,018.5 | 2,508.0 | 2.00× faster |
| rad2deg | 3 elements | 344.1 | 171.9 | 2.00× faster |
| 3D vector addition | pre-existing rows | 399.0 | 199.0 | 2.01× faster |
| arcsin | 3 elements | 373.9 | 186.4 | 2.01× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,677.0 | 5,819.0 | 2.01× faster |
| true divide | 3 elements | 356.8 | 177.8 | 2.01× faster |
| empty like | 1,024 elements | 312.8 | 155.7 | 2.01× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,467.5 | 2,721.0 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,669.5 | 830.0 | 2.01× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,891.0 | 2,926.5 | 2.01× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,105.0 | 548.5 | 2.01× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,158.5 | 575.0 | 2.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,906.0 | 946.0 | 2.01× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 811.8 | 402.9 | 2.01× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,771.0 | 2,862.5 | 2.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,170.0 | 1,572.0 | 2.02× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,239.0 | 1,606.0 | 2.02× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,114.5 | 552.5 | 2.02× faster |
| 2D vector addition | pre-existing rows | 398.8 | 197.7 | 2.02× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,274.9 | 1,127.6 | 2.02× faster |
| log | 3 elements | 373.9 | 185.3 | 2.02× faster |
| negative | 1,024 elements | 601.4 | 297.1 | 2.02× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.5 | 551.5 | 2.03× faster |
| cumprod | 1,024 elements | 5,158.5 | 2,545.6 | 2.03× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,485.2 | 2,706.8 | 2.03× faster |
| fmin.different | 3 elements | 401.7 | 198.2 | 2.03× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,993.5 | 2,463.5 | 2.03× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,792.0 | 1,869.0 | 2.03× faster |
| arctan2 | 3 elements | 402.8 | 198.5 | 2.03× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,442.0 | 3,664.5 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,363.0 | 671.0 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,461.0 | 2,688.0 | 2.03× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,533.0 | 1,738.5 | 2.03× faster |
| arange | 3 elements | 365.4 | 179.6 | 2.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,896.0 | 930.0 | 2.04× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,096.5 | 537.0 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,427.0 | 2,166.5 | 2.04× faster |
| Output reuse: take | 512 × 3, float64 | 3,483.1 | 1,703.4 | 2.04× faster |
| rint | 3 elements | 369.4 | 180.6 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,430.0 | 1,674.5 | 2.05× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,873.5 | 1,891.0 | 2.05× faster |
| split | 1,024 elements | 6,152.2 | 3,003.0 | 2.05× faster |
| signbit | 3 elements | 370.4 | 180.6 | 2.05× faster |
| radians | 3 elements | 336.8 | 164.2 | 2.05× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,196.5 | 583.0 | 2.05× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.5 | 535.0 | 2.05× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,053.5 | 1,973.4 | 2.05× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,894.5 | 1,407.5 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,562.5 | 1,731.5 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,406.0 | 1,654.5 | 2.06× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.5 | 539.5 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,473.0 | 2,170.5 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,522.0 | 2,194.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,543.5 | 1,718.5 | 2.06× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,625.5 | 1,758.0 | 2.06× faster |
| Output reuse: add | 8 × 3, float64 | 659.2 | 319.3 | 2.06× faster |
| exp | 3 elements | 378.9 | 183.5 | 2.06× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,088.5 | 527.0 | 2.07× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.5 | 540.0 | 2.07× faster |
| arctan | 3 elements | 380.0 | 183.7 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,209.0 | 583.5 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,485.5 | 2,162.0 | 2.07× faster |
| isneginf | 1,024 elements | 1,719.0 | 826.6 | 2.08× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,524.5 | 2,174.5 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 767.0 | 368.5 | 2.08× faster |
| Output reuse: sign | 8 × 3, float64 | 409.8 | 196.3 | 2.09× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 762.0 | 364.1 | 2.09× faster |
| prod | 1,024 elements | 2,401.3 | 1,145.6 | 2.10× faster |
| Arguments: interp period | 512 elements | 16,528.0 | 7,880.0 | 2.10× faster |
| integer divmod | 3 elements, int64 | 953.4 | 454.5 | 2.10× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 758.2 | 360.4 | 2.10× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,115.7 | 1,479.8 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,266.5 | 1,549.5 | 2.11× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,421.4 | 5,890.9 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,727.5 | 3,184.0 | 2.11× faster |
| Output reuse: multiply | 8 × 3, float64 | 662.4 | 313.4 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,346.5 | 636.5 | 2.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 766.0 | 361.8 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,968.0 | 2,345.5 | 2.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,531.0 | 2,138.0 | 2.12× faster |
| absolute | 1,024 elements | 629.7 | 297.0 | 2.12× faster |
| integer floor divide | 3 elements, int64 | 384.3 | 181.1 | 2.12× faster |
| abs | 1,024 elements | 630.7 | 296.9 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,213.5 | 571.0 | 2.13× faster |
| Output reuse: subtract | 8 × 3, float64 | 670.8 | 315.3 | 2.13× faster |
| log2 | 3 elements | 396.6 | 186.4 | 2.13× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 783.5 | 368.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 1,737.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,752.0 | 2,228.5 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,633.0 | 1,233.0 | 2.14× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,990.1 | 930.9 | 2.14× faster |
| integer remainder | 3 elements, int64 | 383.5 | 179.3 | 2.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,773.0 | 827.5 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,742.5 | 3,145.5 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,169.0 | 544.5 | 2.15× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,105.0 | 514.5 | 2.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,355.0 | 630.5 | 2.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,697.5 | 2,184.0 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 848.0 | 393.0 | 2.16× faster |
| integer operator.invert | 1,024 elements, int64 | 633.1 | 293.2 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 792.5 | 367.0 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,782.0 | 8,231.5 | 2.16× faster |
| integer mod | 3 elements, int64 | 386.9 | 178.9 | 2.16× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,043.5 | 944.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,406.0 | 8,499.5 | 2.17× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,405.6 | 12,177.1 | 2.17× faster |
| linspace: dtype=int64 | 512 samples | 6,897.8 | 3,175.8 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 804.0 | 370.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,235.5 | 568.5 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,214.0 | 557.5 | 2.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,736.5 | 1,256.5 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,811.0 | 2,208.0 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 715.0 | 328.0 | 2.18× faster |
| operator.divmod | 3 elements | 1,031.3 | 472.7 | 2.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,398.5 | 640.5 | 2.18× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,203.5 | 550.5 | 2.19× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,209.0 | 553.0 | 2.19× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,275.0 | 583.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,583.5 | 8,484.0 | 2.19× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,195.5 | 544.5 | 2.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,277.0 | 1,490.5 | 2.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,132.7 | 1,424.4 | 2.20× faster |
| integer greater equal | 3 elements, int64 | 366.8 | 166.7 | 2.20× faster |
| Output reuse: signbit | 8 × 3, float64 | 385.5 | 175.1 | 2.20× faster |
| right shift | 3 elements | 366.2 | 166.2 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,207.5 | 547.5 | 2.21× faster |
| Output reuse: isinf | 8 × 3, float64 | 392.8 | 177.9 | 2.21× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,193.5 | 540.5 | 2.21× faster |
| searchsorted | 1,024 elements | 13,587.3 | 6,152.8 | 2.21× faster |
| copy | 3 elements | 434.6 | 196.8 | 2.21× faster |
| sqrt out | 8 elements | 376.5 | 170.4 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,898.5 | 2,216.5 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 398.8 | 180.3 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,832.5 | 3,088.5 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 804.5 | 363.5 | 2.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,570.0 | 5,676.0 | 2.21× faster |
| Array method: flatten | 1,024 elements | 420.9 | 190.0 | 2.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,882.5 | 2,204.0 | 2.22× faster |
| squared distance | 1,024 elements | 1,683.8 | 760.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,238.5 | 1,461.0 | 2.22× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 760.5 | 343.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,872.5 | 2,197.5 | 2.22× faster |
| integer power | 3 elements, int64 | 363.8 | 164.0 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 710.0 | 320.0 | 2.22× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,271.5 | 573.0 | 2.22× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,224.5 | 551.5 | 2.22× faster |
| array split | 3 elements | 4,983.2 | 2,244.1 | 2.22× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,850.0 | 1,732.5 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 864.5 | 389.0 | 2.22× faster |
| left shift | 3 elements | 369.8 | 166.1 | 2.23× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,267.0 | 569.0 | 2.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,515.5 | 2,027.0 | 2.23× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,292.5 | 580.0 | 2.23× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,241.5 | 556.5 | 2.23× faster |
| integer not equal | 3 elements, int64 | 365.3 | 163.7 | 2.23× faster |
| isfinite | 3 elements | 377.6 | 169.2 | 2.23× faster |
| integer pow | 3 elements, int64 | 364.0 | 163.1 | 2.23× faster |
| isnan | 3 elements | 385.0 | 172.5 | 2.23× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,231.0 | 551.5 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 883.5 | 395.5 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,509.0 | 11,417.5 | 2.23× faster |
| Output reuse: minimum | 8 × 3, float64 | 684.7 | 306.3 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 711.5 | 318.0 | 2.24× faster |
| integer equal | 3 elements, int64 | 365.3 | 163.2 | 2.24× faster |
| Output reuse: invert | 8 × 3, int64 | 375.4 | 167.7 | 2.24× faster |
| Output reuse: maximum | 8 × 3, float64 | 677.2 | 302.2 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 867.5 | 387.0 | 2.24× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,097.5 | 489.5 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,047.0 | 8,041.0 | 2.24× faster |
| bitwise and | 3 elements | 369.1 | 164.3 | 2.25× faster |
| hypot | 3 elements | 376.1 | 167.3 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 874.5 | 389.0 | 2.25× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,202.0 | 534.0 | 2.25× faster |
| 3D vector component-wise division | pre-existing rows | 385.3 | 171.1 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,319.0 | 585.5 | 2.25× faster |
| Output reuse: isfinite | 8 × 3, float64 | 404.7 | 179.5 | 2.25× faster |
| Array method: copy | 1,024 elements | 421.0 | 186.7 | 2.25× faster |
| bitwise or | 3 elements | 367.7 | 163.0 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,619.5 | 11,351.5 | 2.26× faster |
| Output reuse: abs | 8 × 3, float64 | 388.0 | 171.8 | 2.26× faster |
| isinf | 3 elements | 382.8 | 169.4 | 2.26× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,246.9 | 994.2 | 2.26× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,752.0 | 1,216.5 | 2.26× faster |
| Output reuse: round | 8 × 3, float64 | 926.2 | 409.3 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,912.5 | 2,170.5 | 2.26× faster |
| not equal | 3 elements | 376.5 | 166.2 | 2.27× faster |
| integer greater | 3 elements, int64 | 369.7 | 163.1 | 2.27× faster |
| integer less equal | 3 elements, int64 | 369.3 | 162.9 | 2.27× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,314.5 | 579.0 | 2.27× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.5 | 486.5 | 2.27× faster |
| transpose | 16 × 64 | 365.0 | 160.7 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,703.5 | 1,188.0 | 2.28× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,283.0 | 563.5 | 2.28× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 685.5 | 301.0 | 2.28× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,737.0 | 1,640.0 | 2.28× faster |
| integer less | 3 elements, int64 | 372.0 | 163.2 | 2.28× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.5 | 486.0 | 2.28× faster |
| less equal | 3 elements | 377.7 | 165.5 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,292.0 | 566.0 | 2.28× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,294.5 | 566.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,298.0 | 567.0 | 2.29× faster |
| copysign | 1,024 elements | 1,249.2 | 545.4 | 2.29× faster |
| greater | 3 elements | 379.3 | 165.6 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,290.0 | 563.0 | 2.29× faster |
| Output reuse: vecdot | 8 × 3, float64 | 898.0 | 391.9 | 2.29× faster |
| greater equal | 3 elements | 379.1 | 165.4 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,938.0 | 2,153.5 | 2.29× faster |
| Output reuse: positive | 8 × 3, float64 | 391.5 | 170.7 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,258.0 | 548.5 | 2.29× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,831.0 | 1,233.5 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,266.5 | 10,985.5 | 2.30× faster |
| unique: return counts | 512 elements | 12,495.6 | 5,428.0 | 2.30× faster |
| equal | 3 elements | 379.7 | 164.9 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,203.5 | 522.5 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,060.5 | 10,877.5 | 2.30× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,833.5 | 1,663.5 | 2.30× faster |
| floor | 3 elements | 339.0 | 146.9 | 2.31× faster |
| Output reuse: negative | 8 × 3, float64 | 396.1 | 171.4 | 2.31× faster |
| Output reuse: right shift | 8 × 3, int64 | 764.0 | 330.4 | 2.31× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,282.5 | 554.0 | 2.31× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,252.0 | 540.5 | 2.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,988.5 | 2,153.0 | 2.32× faster |
| less | 3 elements | 379.4 | 163.5 | 2.32× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,297.0 | 1,848.0 | 2.33× faster |
| Array method: astype | 3 elements | 333.1 | 143.2 | 2.33× faster |
| Array protocol: pickle | 3 int64 elements | 4,219.7 | 1,812.1 | 2.33× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,621.5 | 1,553.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 824.5 | 353.5 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,681.5 | 3,291.0 | 2.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,366.0 | 584.5 | 2.34× faster |
| Output reuse: left shift | 8 × 3, int64 | 760.8 | 325.2 | 2.34× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 701.0 | 299.5 | 2.34× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,278.0 | 546.0 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 898.0 | 383.5 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 646.5 | 276.0 | 2.34× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,327.5 | 566.5 | 2.34× faster |
| split | 3 elements | 5,533.0 | 2,355.6 | 2.35× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,220.0 | 519.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,751.0 | 2,020.5 | 2.35× faster |
| ceil | 3 elements | 344.6 | 146.5 | 2.35× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,296.0 | 550.0 | 2.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,745.0 | 740.5 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,624.5 | 1,538.0 | 2.36× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 670.5 | 284.5 | 2.36× faster |
| integer multiply | 3 elements, int64 | 364.1 | 154.3 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 733.0 | 310.5 | 2.36× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,321.0 | 1,829.5 | 2.36× faster |
| diff | 1,024 elements | 2,237.5 | 946.5 | 2.36× faster |
| Output reuse: fabs | 8 × 3, float64 | 403.9 | 170.7 | 2.37× faster |
| integer pow | 1,024 elements, int64 | 2,405.2 | 1,015.6 | 2.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,992.0 | 1,685.5 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,386.0 | 585.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,328.0 | 560.5 | 2.37× faster |
| integer subtract | 3 elements, int64 | 362.3 | 152.8 | 2.37× faster |
| unravel index | 3 elements | 740.0 | 312.0 | 2.37× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,083.6 | 1,719.8 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,296.5 | 546.0 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,426.5 | 1,864.0 | 2.37× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 667.5 | 281.0 | 2.38× faster |
| logical and | 3 elements | 374.9 | 157.8 | 2.38× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,951.5 | 1,241.0 | 2.38× faster |
| minimum | 3 elements | 381.0 | 159.7 | 2.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,008.5 | 1,261.0 | 2.39× faster |
| maximum | 3 elements | 380.7 | 159.3 | 2.39× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,295.5 | 542.0 | 2.39× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,411.0 | 590.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,700.0 | 9,909.5 | 2.39× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 783.5 | 327.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,739.0 | 9,890.0 | 2.40× faster |
| nonzero | 3 elements | 505.4 | 210.2 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,103.0 | 3,369.0 | 2.41× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,051.5 | 1,268.5 | 2.41× faster |
| integer operator.remainder | 3 elements, int64 | 406.9 | 169.1 | 2.41× faster |
| sin | 3 elements | 347.6 | 144.3 | 2.41× faster |
| integer power | 1,024 elements, int64 | 2,384.9 | 989.5 | 2.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,467.0 | 1,853.0 | 2.41× faster |
| repeat | 1,024 elements | 2,781.4 | 1,153.4 | 2.41× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,073.1 | 858.3 | 2.42× faster |
| operator.floordiv | 3 elements | 415.3 | 171.9 | 2.42× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,453.8 | 1,015.6 | 2.42× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,816.0 | 1,165.5 | 2.42× faster |
| vstack | 1,024 elements | 2,279.9 | 942.6 | 2.42× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,337.0 | 552.5 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,302.5 | 2,187.0 | 2.42× faster |
| Array protocol: iter | 1,024 int64 elements | 29,286.9 | 12,076.1 | 2.43× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,860.0 | 1,590.0 | 2.43× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,467.5 | 1,839.0 | 2.43× faster |
| shape | 3 elements | 203.4 | 83.7 | 2.43× faster |
| transpose | 1 × 3 | 361.2 | 148.6 | 2.43× faster |
| isscalar | 3 elements | 680.5 | 279.9 | 2.43× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,341.0 | 551.5 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 22,972.0 | 9,443.5 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,045.0 | 1,250.0 | 2.44× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,279.5 | 524.5 | 2.44× faster |
| shape | 1,024 elements | 204.1 | 83.6 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,846.5 | 9,339.0 | 2.45× faster |
| bitwise invert | 3 elements | 330.8 | 135.1 | 2.45× faster |
| isscalar | 1,024 elements | 681.0 | 278.1 | 2.45× faster |
| bitwise not | 3 elements | 330.6 | 134.9 | 2.45× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,345.0 | 548.5 | 2.45× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,329.5 | 542.0 | 2.45× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,233.5 | 1,318.0 | 2.45× faster |
| integer add | 3 elements, int64 | 379.3 | 154.6 | 2.45× faster |
| copy | 1,024 elements | 646.7 | 262.6 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,347.5 | 2,168.5 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,163.5 | 1,281.0 | 2.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,334.0 | 540.0 | 2.47× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 655.0 | 265.0 | 2.47× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 717.9 | 290.4 | 2.47× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 675.5 | 273.0 | 2.47× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,184.0 | 1,286.0 | 2.48× faster |
| interp.unordered | 3 elements | 775.4 | 313.0 | 2.48× faster |
| divmod | 3 elements | 960.1 | 387.4 | 2.48× faster |
| invert | 3 elements | 333.0 | 134.3 | 2.48× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,318.5 | 2,144.0 | 2.48× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,344.6 | 541.3 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,073.0 | 431.0 | 2.49× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,177.5 | 1,274.5 | 2.49× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,377.5 | 552.5 | 2.49× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.5 | 561.0 | 2.50× faster |
| integer operator.less | 3 elements, int64 | 394.0 | 157.4 | 2.50× faster |
| arccos | 3 elements | 342.5 | 136.8 | 2.50× faster |
| integer operator.power | 3 elements, int64 | 386.0 | 153.9 | 2.51× faster |
| Arguments: tobytes order | 8 × 3, float64 | 380.8 | 151.7 | 2.51× faster |
| integer operator.power | 1,024 elements, int64 | 2,452.9 | 977.0 | 2.51× faster |
| integer operator.greater | 3 elements, int64 | 394.7 | 157.2 | 2.51× faster |
| integer positive | 3 elements, int64 | 332.4 | 132.3 | 2.51× faster |
| integer operator.equal | 3 elements, int64 | 394.6 | 157.0 | 2.51× faster |
| cos | 3 elements | 365.2 | 145.3 | 2.51× faster |
| integer operator.less equal | 3 elements, int64 | 394.8 | 157.0 | 2.51× faster |
| integer operator.not equal | 3 elements, int64 | 394.3 | 156.8 | 2.51× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,441.0 | 573.0 | 2.51× faster |
| operator.xor | 3 elements | 396.0 | 157.3 | 2.52× faster |
| integer operator.bitwise or | 3 elements, int64 | 394.0 | 156.4 | 2.52× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,326.5 | 526.5 | 2.52× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.9 | 156.7 | 2.52× faster |
| result type | 1,024 elements | 233.5 | 92.6 | 2.52× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,389.5 | 551.0 | 2.52× faster |
| integer operator.greater equal | 3 elements, int64 | 395.6 | 156.8 | 2.52× faster |
| reshape | 1,024 elements | 630.3 | 249.8 | 2.52× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,257.5 | 1,290.5 | 2.52× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,724.0 | 2,661.0 | 2.53× faster |
| interp | 3 elements | 779.3 | 308.2 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 743.5 | 294.0 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,583.0 | 1,414.5 | 2.53× faster |
| linspace: dtype=float64 | 512 samples | 5,606.5 | 2,212.3 | 2.53× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,880.5 | 741.8 | 2.54× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 646.5 | 255.0 | 2.54× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 741.0 | 292.0 | 2.54× faster |
| matmul | 1,024 elements | 887.3 | 349.1 | 2.54× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,368.5 | 538.0 | 2.54× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,945.2 | 1,942.5 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,335.0 | 522.5 | 2.56× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,882.0 | 2,690.0 | 2.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,349.0 | 527.0 | 2.56× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 581.5 | 226.9 | 2.56× faster |
| Output reuse: hypot | 8 × 3, float64 | 845.5 | 329.4 | 2.57× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,718.0 | 1,837.5 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,335.5 | 519.0 | 2.57× faster |
| integer abs | 3 elements, int64 | 330.8 | 128.4 | 2.58× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 942.7 | 365.3 | 2.58× faster |
| positive | 3 elements | 340.2 | 131.7 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,508.0 | 2,131.5 | 2.58× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,348.5 | 1,295.0 | 2.59× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,388.0 | 536.5 | 2.59× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 701.5 | 271.0 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,526.0 | 2,134.0 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,566.5 | 2,149.0 | 2.59× faster |
| integer absolute | 3 elements, int64 | 331.2 | 127.8 | 2.59× faster |
| sign | 3 elements | 345.5 | 133.3 | 2.59× faster |
| tan | 3 elements | 381.9 | 147.0 | 2.60× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,411.0 | 1,696.5 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,328.5 | 1,279.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,262.5 | 1,253.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,410.0 | 541.5 | 2.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,707.5 | 1,420.0 | 2.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,640.5 | 1,394.0 | 2.61× faster |
| frombuffer.offset | 3 elements | 480.1 | 183.8 | 2.61× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,723.5 | 2,190.5 | 2.61× faster |
| operator.right shift | 3 elements | 412.9 | 158.0 | 2.61× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,714.0 | 1,421.0 | 2.61× faster |
| integer negative | 3 elements, int64 | 352.9 | 135.0 | 2.61× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,393.0 | 1,679.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,694.0 | 1,411.5 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,635.0 | 1,388.5 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,355.0 | 517.5 | 2.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,396.5 | 533.0 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,600.0 | 2,135.0 | 2.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,749.0 | 2,191.0 | 2.62× faster |
| logical not | 3 elements | 339.3 | 129.3 | 2.62× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,097.5 | 10,314.5 | 2.63× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,661.0 | 1,390.0 | 2.63× faster |
| integer minimum | 3 elements, int64 | 382.6 | 144.9 | 2.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,372.0 | 1,655.5 | 2.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,300.0 | 5,028.5 | 2.64× faster |
| random.rand | 3 elements | 533.7 | 201.6 | 2.65× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,463.0 | 550.5 | 2.66× faster |
| round.decimals | 3 elements | 2,355.0 | 884.9 | 2.66× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,375.5 | 516.0 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.5 | 1,388.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,379.5 | 516.0 | 2.67× faster |
| 3D vector unary plus | pre-existing rows | 354.8 | 132.5 | 2.68× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,291.5 | 482.0 | 2.68× faster |
| count nonzero | 3 elements | 270.8 | 101.0 | 2.68× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,260.0 | 1,215.5 | 2.68× faster |
| Arguments: unique equal nan | 512 elements | 11,012.4 | 4,102.7 | 2.68× faster |
| frombuffer.offset | 1,024 elements | 483.5 | 180.1 | 2.68× faster |
| column stack | 3 elements | 1,574.6 | 586.4 | 2.69× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,276.5 | 1,592.0 | 2.69× faster |
| operator.left shift | 3 elements | 420.2 | 156.4 | 2.69× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,501.5 | 929.7 | 2.69× faster |
| in-place mod | 3 elements | 906.0 | 336.0 | 2.70× faster |
| diag | 3 elements | 970.2 | 359.2 | 2.70× faster |
| integer operator.multiply | 3 elements, int64 | 394.0 | 145.5 | 2.71× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 413.1 | 152.1 | 2.72× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,178.1 | 433.5 | 2.72× faster |
| dot | 1,024 elements | 641.1 | 235.6 | 2.72× faster |
| integer maximum | 3 elements, int64 | 385.1 | 141.1 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,351.0 | 493.5 | 2.74× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,405.5 | 513.0 | 2.74× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,468.8 | 535.9 | 2.74× faster |
| integer operator.subtract | 3 elements, int64 | 401.6 | 146.4 | 2.74× faster |
| integer operator.invert | 3 elements, int64 | 350.1 | 127.4 | 2.75× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,986.1 | 1,083.1 | 2.76× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,391.0 | 1,590.5 | 2.76× faster |
| integer true divide | 3 elements, int64 | 808.9 | 292.6 | 2.76× faster |
| integer divide | 3 elements, int64 | 808.5 | 292.3 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,370.5 | 494.5 | 2.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,347.0 | 1,565.0 | 2.78× faster |
| around.decimals | 3 elements | 2,430.3 | 874.2 | 2.78× faster |
| reshape | 3 elements | 648.9 | 233.4 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,339.0 | 479.5 | 2.79× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,895.4 | 4,583.1 | 2.81× faster |
| squared length | 1,024 elements | 659.5 | 234.3 | 2.81× faster |
| sqrt | 3 elements | 333.3 | 118.4 | 2.82× faster |
| Output reuse: clip | 8 × 3, float64 | 1,823.4 | 646.7 | 2.82× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 601.0 | 213.1 | 2.82× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,199.9 | 778.6 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,327.5 | 469.0 | 2.83× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,559.5 | 5,491.5 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,348.0 | 475.5 | 2.83× faster |
| linspace: dtype=bool | 512 samples | 6,178.4 | 2,177.6 | 2.84× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,478.5 | 1,577.5 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,346.0 | 474.0 | 2.84× faster |
| inner | 1,024 elements | 807.4 | 284.0 | 2.84× faster |
| integer operator.positive | 3 elements, int64 | 352.6 | 123.6 | 2.85× faster |
| 3D vector absolute value | pre-existing rows | 342.5 | 119.9 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,195.5 | 1,468.5 | 2.86× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,832.5 | 5,188.5 | 2.86× faster |
| fliplr | 3 elements | 349.5 | 122.1 | 2.86× faster |
| 2D vector unary plus | pre-existing rows | 353.9 | 123.6 | 2.86× faster |
| Arguments: index range | 512 × 3, float64 | 26,868.1 | 9,383.6 | 2.86× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,881.5 | 2,748.5 | 2.87× faster |
| fliplr | 1,024 elements | 351.9 | 122.7 | 2.87× faster |
| broadcast arrays | 3 elements | 1,041.1 | 362.1 | 2.88× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,807.6 | 628.3 | 2.88× faster |
| integer operator.add | 3 elements, int64 | 422.9 | 146.7 | 2.88× faster |
| stack | 1,024 elements | 2,533.2 | 877.1 | 2.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,723.0 | 2,672.5 | 2.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,298.0 | 2,178.5 | 2.89× faster |
| 2D vector absolute value | pre-existing rows | 343.9 | 118.9 | 2.89× faster |
| integer operator.absolute | 3 elements, int64 | 351.0 | 121.3 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,886.5 | 1,686.5 | 2.90× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,302.5 | 449.5 | 2.90× faster |
| abs | 3 elements | 348.3 | 120.1 | 2.90× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,733.5 | 2,665.5 | 2.90× faster |
| absolute | 3 elements | 347.2 | 119.6 | 2.90× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,893.7 | 651.2 | 2.91× faster |
| distance | 1,024 elements | 2,341.3 | 804.8 | 2.91× faster |
| negative | 3 elements | 349.8 | 120.2 | 2.91× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,854.5 | 1,315.5 | 2.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,734.5 | 1,274.5 | 2.93× faster |
| diag | 32 elements | 1,332.8 | 454.2 | 2.93× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,221.7 | 756.2 | 2.94× faster |
| sort | 3 elements, non-monotonic | 820.1 | 279.1 | 2.94× faster |
| vstack | 3 elements | 1,778.8 | 605.2 | 2.94× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,836.0 | 1,303.0 | 2.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,529.0 | 2,217.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,819.5 | 1,292.0 | 2.96× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,502.7 | 1,859.5 | 2.96× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,516.5 | 3,211.9 | 2.96× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,818.5 | 1,288.5 | 2.96× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,867.0 | 1,640.5 | 2.97× faster |
| Output reuse: radians | 512 × 3, float64 | 2,403.7 | 809.7 | 2.97× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,852.0 | 1,297.5 | 2.97× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,772.0 | 1,269.0 | 2.97× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,586.0 | 1,877.5 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,593.5 | 1,543.5 | 2.98× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,467.5 | 493.0 | 2.98× faster |
| integer operator.true divide | 3 elements, int64 | 832.0 | 279.5 | 2.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,212.0 | 4,433.5 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,901.0 | 1,308.0 | 2.98× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,799.0 | 1,272.5 | 2.99× faster |
| broadcast arrays | 1,024 elements | 1,076.1 | 360.3 | 2.99× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,213.7 | 741.0 | 2.99× faster |
| trace | 32 × 32 | 1,020.8 | 341.0 | 2.99× faster |
| result type | 3 elements | 220.7 | 73.7 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,344.0 | 448.5 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,199.0 | 400.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,477.0 | 1,490.5 | 3.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,888.3 | 628.2 | 3.01× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,049.2 | 348.7 | 3.01× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,638.5 | 1,540.0 | 3.01× faster |
| array equiv | 3 elements | 1,470.6 | 488.0 | 3.01× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,306.5 | 432.0 | 3.02× faster |
| linspace: retstep=True | 512 samples | 5,143.8 | 1,700.6 | 3.02× faster |
| isposinf | 1,024 elements | 2,174.0 | 718.1 | 3.03× faster |
| operator.matmul | 1,024 elements | 902.8 | 297.8 | 3.03× faster |
| integer operator.negative | 3 elements, int64 | 386.9 | 127.5 | 3.03× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,446.0 | 1,465.0 | 3.03× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,364.5 | 1,437.5 | 3.04× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,389.0 | 457.0 | 3.04× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,157.0 | 380.5 | 3.04× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,034.5 | 1,326.5 | 3.04× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,294.0 | 9,619.0 | 3.05× faster |
| nanmax | 1,024 elements, finite/NaN | 2,732.4 | 896.7 | 3.05× faster |
| eye | 2 × 2 | 1,010.4 | 331.3 | 3.05× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,424.5 | 466.0 | 3.06× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 795.0 | 260.0 | 3.06× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,412.0 | 461.0 | 3.06× faster |
| in-place floor divide | 3 elements | 969.5 | 316.5 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,346.5 | 4,995.0 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,153.0 | 3,629.5 | 3.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,998.0 | 3,899.5 | 3.08× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,902.5 | 1,266.5 | 3.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,018.5 | 1,304.0 | 3.08× faster |
| Output reuse: stack | 8 × 3, float64 | 2,226.3 | 722.3 | 3.08× faster |
| diff | 3 elements | 1,714.2 | 556.0 | 3.08× faster |
| integer positive | 1,024 elements, int64 | 594.5 | 192.4 | 3.09× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,393.0 | 449.5 | 3.10× faster |
| bool | scalar 3 | 257.5 | 83.0 | 3.10× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,809.0 | 4,773.0 | 3.10× faster |
| cross | 1,024 × 3 | 22,829.1 | 7,356.3 | 3.10× faster |
| trace | 1 × 3 | 1,016.1 | 327.3 | 3.10× faster |
| bool | scalar 1,024 | 259.2 | 83.2 | 3.12× faster |
| all | 1,024 elements | 1,965.7 | 630.4 | 3.12× faster |
| flatnonzero | 3 elements | 928.7 | 296.2 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,397.0 | 3,946.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,318.5 | 1,374.5 | 3.14× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,950.2 | 618.1 | 3.16× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,813.8 | 891.4 | 3.16× faster |
| Arguments: searchsorted right | 512 elements | 969.2 | 306.7 | 3.16× faster |
| array equal | 3 elements | 1,257.0 | 397.2 | 3.16× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,433.0 | 1,396.0 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,559.0 | 3,637.5 | 3.18× faster |
| Array method: prod | 3 elements | 657.3 | 206.7 | 3.18× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,474.8 | 463.5 | 3.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,240.0 | 3,834.0 | 3.19× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,864.4 | 896.8 | 3.19× faster |
| full | 1,024 elements | 950.7 | 297.5 | 3.20× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,447.9 | 452.2 | 3.20× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,123.5 | 2,224.3 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,371.0 | 428.0 | 3.20× faster |
| deg2rad | 1,024 elements | 1,745.2 | 544.3 | 3.21× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,699.0 | 1,151.5 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,456.5 | 3,566.0 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,430.5 | 3,555.0 | 3.22× faster |
| moveaxis | 1 × 3 | 2,044.7 | 635.1 | 3.22× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,949.0 | 604.7 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,442.0 | 3,847.0 | 3.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,563.5 | 1,409.5 | 3.24× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,057.5 | 1,253.0 | 3.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,519.5 | 1,394.0 | 3.24× faster |
| radians | 1,024 elements | 1,766.8 | 544.8 | 3.24× faster |
| cumsum | 1,024 elements | 3,785.5 | 1,165.4 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,105.5 | 340.0 | 3.25× faster |
| moveaxis | 16 × 64 | 2,058.1 | 631.8 | 3.26× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,489.0 | 1,376.0 | 3.26× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 375.2 | 115.0 | 3.26× faster |
| 3D vector negation | pre-existing rows | 365.5 | 112.0 | 3.26× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,524.5 | 1,384.0 | 3.27× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,280.5 | 1,307.0 | 3.28× faster |
| 2D vector negation | pre-existing rows | 365.5 | 111.6 | 3.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,588.5 | 1,399.0 | 3.28× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,499.7 | 456.2 | 3.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,554.5 | 1,383.0 | 3.29× faster |
| Output reuse: fmax | 8 × 3, float64 | 672.5 | 204.0 | 3.30× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 679.2 | 205.7 | 3.30× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,289.5 | 390.5 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,845.0 | 3,586.0 | 3.30× faster |
| Output reuse: argmin | 8 × 3, float64 | 905.3 | 273.0 | 3.32× faster |
| Array method: sum | 1,024 elements | 782.0 | 235.6 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,881.5 | 3,875.5 | 3.32× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,365.0 | 1,312.0 | 3.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,125.5 | 3,942.5 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,048.5 | 615.0 | 3.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,055.5 | 3,918.5 | 3.33× faster |
| in-place bitwise or | 1,024 elements | 1,182.0 | 354.5 | 3.33× faster |
| Output reuse: positive | 512 × 3, float64 | 1,004.1 | 300.9 | 3.34× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,354.5 | 1,304.5 | 3.34× faster |
| Array method: min | 3 elements | 555.2 | 166.3 | 3.34× faster |
| Output reuse: fmin | 8 × 3, float64 | 682.9 | 204.3 | 3.34× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,399.6 | 717.7 | 3.34× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,641.9 | 1,088.0 | 3.35× faster |
| Arguments: index range | 8 × 3, float64 | 2,094.2 | 624.6 | 3.35× faster |
| Output reuse: argmax | 8 × 3, float64 | 915.5 | 272.3 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,936.5 | 3,252.5 | 3.36× faster |
| in-place bitwise and | 1,024 elements | 1,169.0 | 347.5 | 3.36× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,143.0 | 339.0 | 3.37× faster |
| eye | 32 × 32 | 1,441.0 | 427.3 | 3.37× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 688.3 | 204.1 | 3.37× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,497.9 | 1,036.7 | 3.37× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,352.0 | 400.0 | 3.38× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,190.1 | 943.0 | 3.38× faster |
| where(condition): 2d | 512 × 2 | 5,479.1 | 1,618.9 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,476.5 | 1,322.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 10,991.5 | 3,244.0 | 3.39× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,250.0 | 1,844.5 | 3.39× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,676.5 | 3,433.5 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,669.5 | 3,428.5 | 3.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,222.5 | 1,827.5 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,857.5 | 3,479.5 | 3.41× faster |
| Output reuse: not equal | 8 × 3, float64 | 656.7 | 192.7 | 3.41× faster |
| Array method: max | 3 elements | 561.8 | 164.7 | 3.41× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,912.0 | 1,439.5 | 3.41× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,825.7 | 7,563.4 | 3.41× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,099.8 | 907.6 | 3.42× faster |
| Array method: any | 3 elements | 1,117.3 | 326.9 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,536.5 | 3,375.0 | 3.42× faster |
| in-place power | 3 elements | 472.0 | 138.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,935.0 | 3,196.5 | 3.42× faster |
| full like | 1,024 elements | 1,164.8 | 340.1 | 3.42× faster |
| in-place bitwise xor | 1,024 elements | 1,141.5 | 332.0 | 3.44× faster |
| hstack | 1,024 elements | 1,894.1 | 550.6 | 3.44× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,103.0 | 3,801.0 | 3.45× faster |
| Output reuse: equal | 8 × 3, float64 | 655.9 | 190.1 | 3.45× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,677.5 | 1,065.5 | 3.45× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,404.5 | 1,276.0 | 3.45× faster |
| Output reuse: less equal | 8 × 3, float64 | 652.1 | 188.8 | 3.45× faster |
| stack | 3 elements | 1,788.3 | 517.5 | 3.46× faster |
| Array protocol: contains | 1,024 int64 elements | 1,890.7 | 547.0 | 3.46× faster |
| Output reuse: greater equal | 8 × 3, float64 | 662.3 | 191.4 | 3.46× faster |
| nanmin | 1,024 elements, finite/NaN | 2,769.7 | 798.2 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,893.5 | 1,410.0 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,345.5 | 3,267.0 | 3.47× faster |
| Output reuse: copysign | 8 × 3, float64 | 650.0 | 187.1 | 3.47× faster |
| Output reuse: greater | 8 × 3, float64 | 656.0 | 188.3 | 3.48× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,205.0 | 1,206.0 | 3.49× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,790.8 | 1,369.8 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,081.0 | 3,159.5 | 3.51× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,604.0 | 1,312.5 | 3.51× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,539.5 | 1,289.0 | 3.52× faster |
| rollaxis | 1 × 3 | 612.9 | 173.7 | 3.53× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 842.2 | 238.4 | 3.53× faster |
| rollaxis | 16 × 64 | 613.5 | 173.6 | 3.53× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,591.6 | 2,703.3 | 3.55× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,394.1 | 674.7 | 3.55× faster |
| Output reuse: less | 8 × 3, float64 | 657.1 | 185.1 | 3.55× faster |
| intp | scalar 3 | 289.8 | 81.6 | 3.55× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,910.0 | 1,100.5 | 3.55× faster |
| take | 3 elements | 894.5 | 251.5 | 3.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,629.0 | 3,550.5 | 3.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,904.7 | 534.9 | 3.56× faster |
| ix  | 1,024 elements | 1,902.7 | 533.4 | 3.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,362.5 | 1,222.5 | 3.57× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,692.5 | 1,313.5 | 3.57× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,849.0 | 1,076.0 | 3.58× faster |
| degrees | 1,024 elements | 1,756.3 | 490.3 | 3.58× faster |
| intp | scalar 1,024 | 289.9 | 80.9 | 3.58× faster |
| linspace: endpoint=False | 512 samples | 4,541.1 | 1,266.2 | 3.59× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 856.7 | 238.8 | 3.59× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,087.0 | 581.5 | 3.59× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,936.5 | 1,096.5 | 3.59× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,605.2 | 1,002.9 | 3.59× faster |
| int64 | scalar 1,024 | 291.8 | 81.1 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,428.0 | 396.5 | 3.60× faster |
| rad2deg | 1,024 elements | 1,775.2 | 492.8 | 3.60× faster |
| int64 | scalar 3 | 291.9 | 81.0 | 3.60× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,794.5 | 1,326.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,742.5 | 2,969.0 | 3.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,371.5 | 1,206.5 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,601.0 | 3,467.5 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,813.0 | 3,525.5 | 3.63× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,760.5 | 1,306.0 | 3.65× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,217.0 | 607.5 | 3.65× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,339.0 | 366.0 | 3.66× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,051.5 | 560.5 | 3.66× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,286.0 | 351.0 | 3.66× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,466.5 | 672.5 | 3.67× faster |
| ravel multi index | 3 elements | 963.9 | 261.9 | 3.68× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 806.3 | 218.9 | 3.68× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,269.5 | 614.5 | 3.69× faster |
| Output reuse: sum | 512 × 3, float64 | 9,018.4 | 2,441.8 | 3.69× faster |
| integer operator.positive | 1,024 elements, int64 | 664.5 | 179.7 | 3.70× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,658.5 | 3,421.5 | 3.70× faster |
| ix  | 3 elements | 1,917.0 | 516.9 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,099.5 | 564.5 | 3.72× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,283.0 | 613.5 | 3.72× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,324.5 | 624.5 | 3.72× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,675.0 | 1,523.0 | 3.73× faster |
| 2D vector addition | indexed row, tuple as left operand | 832.4 | 222.7 | 3.74× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,310.0 | 615.0 | 3.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,799.5 | 1,541.0 | 3.76× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,633.6 | 434.0 | 3.76× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,627.5 | 1,760.0 | 3.77× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,634.8 | 434.0 | 3.77× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,703.2 | 981.5 | 3.77× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,106.0 | 557.5 | 3.78× faster |
| argwhere | 1,024 elements | 5,203.4 | 1,376.8 | 3.78× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,588.5 | 1,476.5 | 3.78× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,238.0 | 591.0 | 3.79× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,326.0 | 1,404.5 | 3.79× faster |
| expand dims | 1,024 elements | 1,240.8 | 326.9 | 3.80× faster |
| expand dims | 3 elements | 1,239.5 | 326.3 | 3.80× faster |
| Array protocol: iter | 3 int64 elements | 580.4 | 152.7 | 3.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,152.0 | 566.0 | 3.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,586.5 | 1,468.5 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,110.0 | 554.5 | 3.81× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 838.7 | 220.4 | 3.81× faster |
| 3D vector addition | indexed row, tuple as left operand | 865.1 | 227.3 | 3.81× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,204.0 | 579.0 | 3.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,354.5 | 618.0 | 3.81× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,149.0 | 564.0 | 3.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,954.5 | 1,299.5 | 3.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,701.0 | 1,495.0 | 3.81× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,322.0 | 608.5 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,837.5 | 2,839.5 | 3.82× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,384.0 | 624.5 | 3.82× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,221.5 | 581.0 | 3.82× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,195.0 | 573.6 | 3.83× faster |
| identity | 2 × 2 | 1,368.7 | 357.4 | 3.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,296.5 | 599.5 | 3.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,384.5 | 621.0 | 3.84× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,368.0 | 1,394.5 | 3.85× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,068.1 | 3,389.8 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,919.5 | 1,273.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,280.0 | 589.5 | 3.87× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 857.0 | 221.5 | 3.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,215.5 | 572.5 | 3.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,186.5 | 565.0 | 3.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,346.5 | 1,381.5 | 3.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,297.0 | 593.5 | 3.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,245.5 | 580.0 | 3.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,344.5 | 605.0 | 3.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 864.7 | 222.8 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,304.5 | 593.5 | 3.88× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,242.0 | 576.5 | 3.89× faster |
| broadcast shapes | 3 elements | 1,094.8 | 281.3 | 3.89× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,411.5 | 617.5 | 3.91× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,385.5 | 610.5 | 3.91× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,170.5 | 299.5 | 3.91× faster |
| 2D vector addition | indexed row, tuple as right operand | 855.9 | 219.0 | 3.91× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,422.5 | 619.5 | 3.91× faster |
| outer | 1,024 elements | 12,084.1 | 3,087.7 | 3.91× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,550.0 | 396.0 | 3.91× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,232.0 | 570.0 | 3.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,269.5 | 579.5 | 3.92× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,169.0 | 553.5 | 3.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,421.5 | 617.5 | 3.92× faster |
| Arguments: searchsorted right | 8 elements | 943.9 | 240.6 | 3.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,589.5 | 659.0 | 3.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,616.5 | 1,428.5 | 3.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,322.5 | 590.5 | 3.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,444.5 | 620.5 | 3.94× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 854.7 | 216.9 | 3.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 859.1 | 217.9 | 3.94× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,088.0 | 529.5 | 3.94× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,299.0 | 583.0 | 3.94× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,026.8 | 1,780.6 | 3.95× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,151.5 | 545.0 | 3.95× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 862.9 | 218.4 | 3.95× faster |
| 3D vector addition | indexed row, tuple as right operand | 865.3 | 219.0 | 3.95× faster |
| broadcast shapes | 1,024 elements | 1,099.2 | 277.5 | 3.96× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,346.0 | 592.0 | 3.96× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,403.5 | 606.5 | 3.96× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,559.5 | 645.5 | 3.97× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,458.5 | 619.5 | 3.97× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,141.4 | 287.0 | 3.98× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 846.9 | 212.8 | 3.98× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,348.0 | 589.0 | 3.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,242.5 | 562.0 | 3.99× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,734.6 | 434.7 | 3.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,251.0 | 564.0 | 3.99× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 852.6 | 213.6 | 3.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,332.0 | 584.0 | 3.99× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,090.5 | 523.5 | 3.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,453.5 | 614.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,371.0 | 593.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,443.5 | 611.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,429.0 | 605.5 | 4.01× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,284.5 | 569.0 | 4.01× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,848.9 | 708.4 | 4.02× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,107.5 | 524.0 | 4.02× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,477.5 | 615.5 | 4.03× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,448.0 | 607.5 | 4.03× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,429.5 | 601.5 | 4.04× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,101.0 | 520.0 | 4.04× faster |
| identity | 32 × 32 | 1,812.0 | 447.5 | 4.05× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,391.5 | 590.5 | 4.05× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,310.5 | 569.5 | 4.06× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,130.9 | 278.7 | 4.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 887.8 | 218.4 | 4.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,421.5 | 595.0 | 4.07× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,303.5 | 566.0 | 4.07× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,373.0 | 583.0 | 4.07× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,314.5 | 568.0 | 4.07× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,236.5 | 548.0 | 4.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,425.0 | 593.0 | 4.09× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,308.5 | 564.0 | 4.09× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,275.5 | 554.0 | 4.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,807.0 | 682.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,307.0 | 1,288.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,325.0 | 563.5 | 4.13× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,505.0 | 607.0 | 4.13× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,147.4 | 278.0 | 4.13× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,462.0 | 596.0 | 4.13× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,509.0 | 606.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,527.5 | 610.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,513.0 | 605.0 | 4.15× faster |
| meshgrid | two 32-element vectors | 11,180.9 | 2,690.1 | 4.16× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,274.5 | 547.0 | 4.16× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,432.0 | 1,065.5 | 4.16× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,442.5 | 587.0 | 4.16× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,318.0 | 556.0 | 4.17× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,195.5 | 286.0 | 4.18× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,461.0 | 587.5 | 4.19× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,262.0 | 539.5 | 4.19× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,126.0 | 507.0 | 4.19× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,351.5 | 560.5 | 4.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,297.5 | 547.5 | 4.20× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,272.5 | 539.5 | 4.21× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,482.5 | 588.5 | 4.22× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,267.5 | 537.0 | 4.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,374.0 | 562.0 | 4.22× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,410.0 | 570.0 | 4.23× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,734.9 | 646.3 | 4.23× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,359.0 | 556.5 | 4.24× faster |
| full like | 3 elements | 902.8 | 212.9 | 4.24× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,736.9 | 645.4 | 4.24× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,224.5 | 524.5 | 4.24× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,364.5 | 557.5 | 4.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,679.5 | 1,103.0 | 4.24× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,812.9 | 426.9 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,308.5 | 543.5 | 4.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,387.0 | 561.5 | 4.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,402.5 | 565.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,529.0 | 593.5 | 4.26× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,217.5 | 520.0 | 4.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 880.5 | 206.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,213.0 | 517.5 | 4.28× faster |
| repeat | 3 elements | 842.4 | 196.9 | 4.28× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,190.5 | 512.0 | 4.28× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,428.5 | 567.5 | 4.28× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,368.0 | 553.0 | 4.28× faster |
| ones | 1,024 elements | 1,095.7 | 255.8 | 4.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,304.5 | 538.0 | 4.28× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,370.6 | 786.5 | 4.29× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,828.8 | 426.7 | 4.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,937.5 | 1,384.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,233.0 | 1,219.0 | 4.29× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,307.9 | 770.4 | 4.29× faster |
| Array method: any | 1,024 elements | 1,407.0 | 327.5 | 4.30× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,612.5 | 1,305.5 | 4.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,293.0 | 532.5 | 4.31× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,512.5 | 582.5 | 4.31× faster |
| Output reuse: std | 512 × 3, float64 | 29,722.5 | 6,878.8 | 4.32× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 886.0 | 205.0 | 4.32× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,360.5 | 546.0 | 4.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,373.5 | 548.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,073.5 | 1,170.0 | 4.34× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,164.5 | 268.5 | 4.34× faster |
| Output reuse: var | 512 × 3, float64 | 28,722.1 | 6,617.0 | 4.34× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,327.5 | 1,456.0 | 4.35× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,396.4 | 551.4 | 4.35× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,328.0 | 535.5 | 4.35× faster |
| full | 3 elements | 731.7 | 167.8 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,396.5 | 1,237.5 | 4.36× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,351.0 | 538.5 | 4.37× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,410.0 | 552.0 | 4.37× faster |
| positive | 1,024 elements | 835.3 | 191.3 | 4.37× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,490.6 | 1,714.6 | 4.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,404.0 | 549.5 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,514.5 | 574.5 | 4.38× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,349.0 | 308.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,470.5 | 563.5 | 4.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,170.5 | 495.0 | 4.38× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 930.2 | 212.0 | 4.39× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,466.5 | 562.0 | 4.39× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,602.6 | 2,187.8 | 4.39× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,294.0 | 522.5 | 4.39× faster |
| broadcast to | 1,024 elements | 2,078.5 | 473.4 | 4.39× faster |
| matmul | 3 elements | 778.6 | 176.9 | 4.40× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,262.5 | 514.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,850.5 | 647.5 | 4.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,327.0 | 528.5 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,528.0 | 1,255.0 | 4.40× faster |
| vecdot | 3 elements | 682.5 | 154.9 | 4.41× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,368.5 | 537.5 | 4.41× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,426.0 | 550.5 | 4.41× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,968.5 | 6,793.4 | 4.41× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,279.5 | 516.5 | 4.41× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,438.5 | 552.0 | 4.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,494.5 | 564.5 | 4.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,307.0 | 521.5 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,302.5 | 1,198.5 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,510.5 | 1,245.0 | 4.43× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,187.0 | 268.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,453.0 | 553.5 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,494.5 | 562.5 | 4.43× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,604.9 | 587.1 | 4.44× faster |
| determinant | 32 × 32 | 9,497.8 | 2,136.8 | 4.44× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,365.5 | 532.0 | 4.45× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,550.0 | 572.5 | 4.45× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,098.5 | 246.5 | 4.46× faster |
| Arguments: var correction | 512 × 3, float64 | 28,611.6 | 6,419.1 | 4.46× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,590.0 | 580.5 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,096.0 | 1,142.0 | 4.46× faster |
| Arguments: std correction | 512 × 3, float64 | 29,623.8 | 6,628.8 | 4.47× faster |
| broadcast to | 3 elements | 2,096.0 | 468.8 | 4.47× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,782.1 | 6,656.6 | 4.47× faster |
| linalg.det | 32 × 32 | 9,557.1 | 2,134.4 | 4.48× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,252.0 | 1,172.0 | 4.48× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,326.0 | 519.0 | 4.48× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,096.4 | 1,134.6 | 4.49× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,332.0 | 519.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,353.5 | 1,190.5 | 4.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,413.4 | 2,092.7 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,501.0 | 555.5 | 4.50× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,098.8 | 1,132.3 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,193.5 | 265.0 | 4.50× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,055.1 | 6,449.0 | 4.51× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,380.0 | 527.5 | 4.51× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,438.5 | 539.5 | 4.52× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,504.0 | 1,217.0 | 4.52× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,413.0 | 533.5 | 4.52× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,796.5 | 1,059.5 | 4.53× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,454.0 | 542.0 | 4.53× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,941.9 | 6,389.3 | 4.53× faster |
| ravel multi index | 1,024 elements | 5,746.9 | 1,266.7 | 4.54× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,329.6 | 732.7 | 4.54× faster |
| unique: return index | 512 elements | 14,413.6 | 3,170.9 | 4.55× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,997.0 | 1,097.0 | 4.56× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,885.9 | 2,168.3 | 4.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,398.5 | 1,400.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,508.0 | 547.0 | 4.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,559.5 | 1,208.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,290.0 | 1,149.0 | 4.60× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 895.5 | 194.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,073.5 | 1,098.5 | 4.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,511.5 | 543.5 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,306.0 | 1,145.0 | 4.63× faster |
| ones like | 1,024 elements | 1,363.8 | 293.2 | 4.65× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,418.0 | 1,164.5 | 4.65× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,819.5 | 6,189.0 | 4.66× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,315.0 | 496.5 | 4.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,062.0 | 1,085.5 | 4.66× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,078.0 | 231.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,441.5 | 950.5 | 4.67× faster |
| fabs | 1,024 elements | 1,756.5 | 375.3 | 4.68× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,786.0 | 6,132.0 | 4.69× faster |
| Output reuse: mean | 512 × 3, float64 | 11,488.7 | 2,446.7 | 4.70× faster |
| 2D vector addition | existing row, tuple as left operand | 703.4 | 149.4 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,253.0 | 1,115.5 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,378.5 | 505.0 | 4.71× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,093.0 | 232.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,424.0 | 514.5 | 4.71× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,877.8 | 820.9 | 4.72× faster |
| where | 3 elements | 802.3 | 169.7 | 4.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 707.3 | 149.2 | 4.74× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 8,179.0 | 1,724.2 | 4.74× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 693.6 | 146.1 | 4.75× faster |
| 2D vector subtraction | existing row, tuple as left operand | 709.9 | 149.3 | 4.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,771.1 | 582.4 | 4.76× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,097.0 | 230.5 | 4.76× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,402.0 | 714.1 | 4.76× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,105.0 | 231.0 | 4.78× faster |
| 2D vector subtraction | existing row, tuple as right operand | 697.7 | 145.6 | 4.79× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 903.0 | 188.0 | 4.80× faster |
| 2D vector addition | existing row, tuple as right operand | 705.7 | 146.9 | 4.80× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 703.6 | 145.8 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,904.5 | 1,014.5 | 4.83× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,576.6 | 532.9 | 4.84× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,121.0 | 231.0 | 4.85× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 721.0 | 148.1 | 4.87× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,121.0 | 230.0 | 4.87× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,615.5 | 532.9 | 4.91× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 691.9 | 140.7 | 4.92× faster |
| 3D vector subtraction | existing row, tuple as left operand | 738.3 | 150.0 | 4.92× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,301.1 | 264.1 | 4.93× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,962.0 | 1,005.5 | 4.93× faster |
| 3D vector addition | existing row, tuple as left operand | 745.1 | 150.8 | 4.94× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 741.6 | 150.0 | 4.94× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 938.5 | 189.5 | 4.95× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,105.5 | 223.0 | 4.96× faster |
| 3D vector subtraction | existing row, tuple as right operand | 729.7 | 146.5 | 4.98× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,530.0 | 1,710.9 | 4.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,106.0 | 221.5 | 4.99× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 735.8 | 147.0 | 5.01× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,828.0 | 964.0 | 5.01× faster |
| 3D vector addition | existing row, tuple as right operand | 743.8 | 147.9 | 5.03× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,818.6 | 559.1 | 5.04× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,860.4 | 765.3 | 5.04× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 945.5 | 187.0 | 5.06× faster |
| std | 1,024 elements | 10,696.4 | 2,110.7 | 5.07× faster |
| outer | 3 elements | 1,740.9 | 343.2 | 5.07× faster |
| bitwise xor | 3 elements | 844.9 | 165.1 | 5.12× faster |
| Array method: mean | 1,024 elements | 2,248.3 | 439.1 | 5.12× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 729.3 | 142.3 | 5.13× faster |
| integer operator.matmul | 3 elements, int64 | 782.5 | 152.3 | 5.14× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,775.0 | 925.0 | 5.16× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,299.5 | 4,695.0 | 5.18× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,911.0 | 4,803.5 | 5.19× faster |
| interp.unordered | 1,024 elements | 61,460.8 | 11,849.3 | 5.19× faster |
| Array method: sum | 3 elements | 548.3 | 105.3 | 5.21× faster |
| Array protocol: repr | 1,024 int64 elements | 30,097.4 | 5,774.8 | 5.21× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,472.2 | 1,041.7 | 5.25× faster |
| meshgrid | two 3-element vectors | 10,115.4 | 1,914.7 | 5.28× faster |
| zeros like: dtype=bool | 8 elements | 1,054.6 | 199.6 | 5.28× faster |
| searchsorted | 3 elements | 867.0 | 163.9 | 5.29× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,673.0 | 874.5 | 5.34× faster |
| nansum | 1,024 elements, finite/NaN | 7,160.6 | 1,335.4 | 5.36× faster |
| argsort | 3 elements, non-monotonic | 1,139.2 | 212.2 | 5.37× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 4,979.8 | 921.6 | 5.40× faster |
| Arguments: interp period | 8 elements | 9,288.9 | 1,664.5 | 5.58× faster |
| around | 3 elements | 965.4 | 172.3 | 5.60× faster |
| array | 1,024 elements | 30,166.1 | 5,357.5 | 5.63× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,564.5 | 455.0 | 5.64× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,550.1 | 11,923.4 | 5.67× faster |
| argmin | 3 elements | 916.9 | 161.8 | 5.67× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,182.3 | 383.6 | 5.69× faster |
| zeros like: dtype=bool | 512 elements | 1,154.1 | 202.0 | 5.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,344.5 | 410.0 | 5.72× faster |
| in-place left shift | 3 elements | 923.5 | 160.0 | 5.77× faster |
| zeros like: dtype=int | 8 elements | 1,072.6 | 185.4 | 5.79× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,639.5 | 629.0 | 5.79× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,362.0 | 408.0 | 5.79× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,674.5 | 633.5 | 5.80× faster |
| zeros like: dtype=float | 8 elements | 1,069.7 | 184.3 | 5.80× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,491.5 | 600.5 | 5.81× faster |
| in-place right shift | 3 elements | 902.0 | 155.0 | 5.82× faster |
| isclose | 1,024 elements | 16,621.2 | 2,840.6 | 5.85× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,351.8 | 1,425.2 | 5.86× faster |
| inner | 3 elements | 696.2 | 118.6 | 5.87× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,219.7 | 3,943.5 | 5.89× faster |
| Array method: all | 3 elements | 1,032.7 | 175.0 | 5.90× faster |
| hstack | 3 elements | 1,201.4 | 203.3 | 5.91× faster |
| operator.matmul | 3 elements | 778.6 | 131.6 | 5.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,584.5 | 436.5 | 5.92× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,644.1 | 2,133.3 | 5.93× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,538.5 | 426.6 | 5.95× faster |
| zeros like: dtype=int | 512 elements | 1,303.0 | 218.1 | 5.97× faster |
| argmax | 3 elements | 925.0 | 153.4 | 6.03× faster |
| interp.periodic | 3 elements | 9,006.7 | 1,491.0 | 6.04× faster |
| 2D vector cross product | pre-existing rows | 444.9 | 73.6 | 6.04× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,524.1 | 10,123.1 | 6.08× faster |
| zeros like: dtype=float | 512 elements | 1,317.6 | 215.2 | 6.12× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,275.7 | 1,023.2 | 6.13× faster |
| Array method: mean | 3 elements | 1,874.2 | 305.0 | 6.14× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 91,638.0 | 14,883.9 | 6.16× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,643.7 | 5,909.1 | 6.20× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,508.4 | 10,008.7 | 6.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,180.0 | 346.5 | 6.29× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,296.0 | 364.0 | 6.31× faster |
| ptp | 3 elements | 1,947.1 | 308.5 | 6.31× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,216.7 | 667.8 | 6.31× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,307.5 | 364.5 | 6.33× faster |
| sum | 1,024 elements | 1,538.7 | 242.4 | 6.35× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,415.5 | 375.5 | 6.43× faster |
| Output reuse: sum | 8 × 3, float64 | 1,823.6 | 283.0 | 6.44× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,779.9 | 275.5 | 6.46× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,228.4 | 653.1 | 6.47× faster |
| in-place bitwise or | 3 elements | 903.0 | 139.0 | 6.50× faster |
| in-place bitwise xor | 3 elements | 919.0 | 140.0 | 6.56× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,245.5 | 341.5 | 6.58× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,699.6 | 257.5 | 6.60× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,990.7 | 1,360.7 | 6.61× faster |
| Output reuse: all | 512 × 3, float64 | 8,281.8 | 1,253.3 | 6.61× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,214.0 | 335.0 | 6.61× faster |
| in-place bitwise and | 3 elements | 917.5 | 138.5 | 6.62× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,297.0 | 346.0 | 6.64× faster |
| ones like | 3 elements | 1,069.2 | 160.8 | 6.65× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,205.5 | 331.5 | 6.65× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,216.0 | 330.5 | 6.70× faster |
| tile | 1,024 elements | 2,853.7 | 425.6 | 6.71× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,318.0 | 643.8 | 6.71× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,776.0 | 264.3 | 6.72× faster |
| zeros like | 1,024 elements | 1,209.5 | 179.2 | 6.75× faster |
| Output reuse: amin | 512 × 3, float64 | 18,793.6 | 2,780.9 | 6.76× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,686.3 | 249.5 | 6.76× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,953.5 | 435.0 | 6.79× faster |
| linspace | 1,024 elements | 5,215.6 | 762.5 | 6.84× faster |
| round | 3 elements | 881.5 | 128.4 | 6.87× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,383.0 | 635.5 | 6.90× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,354.0 | 340.0 | 6.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,915.0 | 1,720.0 | 6.93× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,316.5 | 331.5 | 6.99× faster |
| indices | 2 × 2 | 2,183.1 | 312.0 | 7.00× faster |
| random.uniform | 3 elements | 1,678.3 | 239.5 | 7.01× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,240.7 | 175.9 | 7.05× faster |
| Output reuse: all | 8 × 3, float64 | 1,808.1 | 255.0 | 7.09× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,436.5 | 202.4 | 7.10× faster |
| ones | 3 elements | 772.8 | 108.2 | 7.14× faster |
| Output reuse: amin | 8 × 3, float64 | 2,035.2 | 284.9 | 7.14× faster |
| Output reuse: prod | 8 × 3, float64 | 1,802.7 | 252.2 | 7.15× faster |
| cumsum | 3 elements | 1,302.1 | 181.1 | 7.19× faster |
| linspace: dtype=int64 | 8 samples | 5,561.8 | 772.2 | 7.20× faster |
| Output reuse: amax | 8 × 3, float64 | 2,018.2 | 279.8 | 7.21× faster |
| Output reuse: any | 8 × 3, float64 | 1,832.5 | 246.6 | 7.43× faster |
| isneginf | 3 elements | 1,216.5 | 163.5 | 7.44× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,717.4 | 632.6 | 7.46× faster |
| diagflat | 32 elements | 4,211.1 | 564.3 | 7.46× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,051.0 | 3,969.0 | 7.57× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,493.7 | 7,626.3 | 7.67× faster |
| diagflat | 3 elements | 3,565.7 | 463.2 | 7.70× faster |
| 3D vector dot product | pre-existing rows | 540.0 | 69.9 | 7.73× faster |
| Output reuse: amax | 512 × 3, float64 | 18,775.0 | 2,426.1 | 7.74× faster |
| 2D vector dot product | pre-existing rows | 542.7 | 70.1 | 7.74× faster |
| dot | 3 elements | 542.8 | 70.1 | 7.74× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,927.0 | 2,567.0 | 7.76× faster |
| clip | 3 elements | 1,714.0 | 220.7 | 7.77× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,664.3 | 212.0 | 7.85× faster |
| mean | 1,024 elements | 2,477.8 | 314.4 | 7.88× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,465.0 | 1,949.0 | 7.93× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,227.9 | 4,050.1 | 7.96× faster |
| zeros like | 3 elements | 932.0 | 117.1 | 7.96× faster |
| unique: return index | 8 elements | 4,778.0 | 591.8 | 8.07× faster |
| Arguments: unique options | 512 elements | 31,452.7 | 3,880.8 | 8.10× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,437.9 | 175.8 | 8.18× faster |
| cumprod | 3 elements | 1,238.3 | 150.8 | 8.21× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,391.0 | 3,322.5 | 8.24× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 12,528.3 | 1,518.1 | 8.25× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,567.5 | 1,037.5 | 8.26× faster |
| any | 3 elements | 1,783.0 | 215.2 | 8.29× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,905.5 | 1,797.5 | 8.29× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,130.5 | 1,803.5 | 8.39× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,253.5 | 1,813.0 | 8.41× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,254.5 | 1,808.5 | 8.43× faster |
| determinant | 3 × 3 | 2,227.2 | 262.5 | 8.48× faster |
| prod | 3 elements | 1,302.8 | 152.8 | 8.53× faster |
| linalg.det | 3 × 3 | 2,285.5 | 262.7 | 8.70× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,612.3 | 6,972.8 | 8.84× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,812.9 | 6,921.6 | 8.93× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,107.5 | 2,215.4 | 9.08× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,984.8 | 2,309.9 | 9.08× faster |
| isposinf | 3 elements | 1,532.1 | 168.5 | 9.09× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,604.7 | 176.1 | 9.11× faster |
| linspace: dtype=float64 | 8 samples | 4,796.5 | 526.3 | 9.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,202.5 | 1,667.5 | 9.12× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,378.6 | 2,226.5 | 9.15× faster |
| squared length | 3 elements | 590.0 | 64.3 | 9.18× faster |
| 3D vector squared length | pre-existing rows | 590.5 | 64.2 | 9.20× faster |
| 2D vector squared length | pre-existing rows | 589.2 | 64.0 | 9.21× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,862.3 | 201.3 | 9.25× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,633.7 | 173.0 | 9.44× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 70,007.3 | 7,410.3 | 9.45× faster |
| any | 1,024 elements | 2,066.3 | 216.2 | 9.56× faster |
| amax | 3 elements | 1,210.1 | 125.4 | 9.65× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,865.1 | 5,994.6 | 9.65× faster |
| Output reuse: prod | 512 × 3, float64 | 8,784.6 | 907.2 | 9.68× faster |
| linspace: endpoint=False | 8 samples | 3,826.9 | 394.0 | 9.71× faster |
| linspace: dtype=bool | 8 samples | 5,404.6 | 554.7 | 9.74× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,751.7 | 178.8 | 9.80× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,891.3 | 2,006.4 | 9.91× faster |
| mean function: out | 512 × 4 × 3, float64 | 128,659.4 | 12,905.8 | 9.97× faster |
| allclose | 1,024 elements | 18,486.2 | 1,818.2 | 10.17× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,882.2 | 282.5 | 10.20× faster |
| linspace: retstep=True | 8 samples | 4,448.3 | 432.1 | 10.29× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,934.4 | 283.6 | 10.35× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,015.8 | 192.7 | 10.46× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,746.5 | 5,452.3 | 10.59× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,598.2 | 5,803.4 | 10.61× faster |
| sum | 3 elements | 1,238.3 | 116.4 | 10.64× faster |
| amin | 3 elements | 1,212.6 | 113.1 | 10.72× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,691.4 | 344.0 | 10.73× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,764.5 | 347.0 | 10.85× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,895.8 | 264.6 | 10.94× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,827.0 | 5,342.5 | 11.01× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,600.3 | 5,439.1 | 11.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,590.7 | 5,431.5 | 11.16× faster |
| roll | 1,024 elements | 6,051.5 | 542.1 | 11.16× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,308.0 | 1,097.5 | 11.21× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,074.0 | 1,065.5 | 11.33× faster |
| mean | 3 elements | 2,122.8 | 186.3 | 11.39× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,896.3 | 1,375.3 | 11.56× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,570.0 | 5,466.1 | 11.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,372.3 | 5,446.7 | 11.63× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,845.9 | 5,441.3 | 11.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,253.5 | 1,041.0 | 11.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,061.0 | 1,022.5 | 11.80× faster |
| nansum | 3 elements, finite/NaN | 3,496.9 | 293.8 | 11.90× faster |
| tile | 3 elements | 2,343.6 | 193.7 | 12.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,904.5 | 1,061.5 | 12.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,674.0 | 380.5 | 12.28× faster |
| 2D vector distance | pre-existing rows | 1,563.8 | 127.2 | 12.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,993.0 | 1,051.0 | 12.36× faster |
| argwhere | 3 elements | 1,937.4 | 156.1 | 12.41× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 70,410.0 | 5,538.2 | 12.71× faster |
| unique: axis=0, return counts | 512 × 2 | 194,908.0 | 15,148.4 | 12.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,964.5 | 1,001.0 | 12.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,963.5 | 991.0 | 13.08× faster |
| Output reuse: any | 512 × 3, float64 | 7,622.0 | 577.1 | 13.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,531.5 | 342.0 | 13.25× faster |
| all | 3 elements | 1,643.8 | 124.0 | 13.26× faster |
| 3D vector distance | pre-existing rows | 1,586.6 | 119.6 | 13.27× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 72,043.7 | 5,362.8 | 13.43× faster |
| linalg.norm | 3 elements | 1,072.9 | 79.3 | 13.53× faster |
| 3D vector length (norm) | pre-existing rows | 1,077.8 | 79.2 | 13.61× faster |
| unique: axis=0, return index | 512 × 2 | 204,838.2 | 15,010.1 | 13.65× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,971.2 | 217.7 | 13.65× faster |
| roll | 3 elements | 5,433.4 | 396.8 | 13.69× faster |
| distance | 3 elements | 1,560.9 | 113.9 | 13.70× faster |
| squared distance | 3 elements | 1,025.7 | 74.5 | 13.77× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,279.7 | 19,685.1 | 13.78× faster |
| 2D vector length (norm) | pre-existing rows | 1,079.0 | 77.9 | 13.85× faster |
| Output reuse: mean | 8 × 3, float64 | 3,924.5 | 282.3 | 13.90× faster |
| 3D vector squared distance | pre-existing rows | 1,028.9 | 73.9 | 13.92× faster |
| 2D vector squared distance | pre-existing rows | 1,025.3 | 73.0 | 14.05× faster |
| random.randint | 3 elements | 4,062.3 | 284.4 | 14.28× faster |
| unravel index | 1,024 elements | 15,391.0 | 1,065.9 | 14.44× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,415.1 | 15,573.2 | 14.73× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,453.9 | 165.7 | 14.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,533.0 | 777.5 | 14.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,735.5 | 775.0 | 15.14× faster |
| normalize | 3 elements | 1,815.4 | 118.1 | 15.37× faster |
| linspace | 3 elements | 4,017.4 | 259.9 | 15.46× faster |
| 3D vector normalization | pre-existing rows | 1,841.6 | 117.9 | 15.62× faster |
| Output reuse: var | 8 × 3, float64 | 9,587.2 | 605.3 | 15.84× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,792.5 | 744.0 | 15.85× faster |
| 2D vector normalization | pre-existing rows | 1,859.6 | 116.9 | 15.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,577.0 | 727.5 | 15.91× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,528.4 | 280.9 | 16.12× faster |
| Output reuse: std | 8 × 3, float64 | 10,092.8 | 624.4 | 16.16× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,387.0 | 759.0 | 16.32× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,375.5 | 758.0 | 16.33× faster |
| nanmin | 3 elements, finite/NaN | 2,305.8 | 138.0 | 16.71× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,099.6 | 185.5 | 16.71× faster |
| nanmax | 3 elements, finite/NaN | 2,321.8 | 138.2 | 16.80× faster |
| unique: return counts | 8 elements | 8,714.0 | 506.5 | 17.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,508.5 | 726.5 | 17.22× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,728.7 | 838.9 | 17.56× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,850.0 | 726.5 | 17.69× faster |
| Arguments: unique equal nan | 8 elements | 8,620.4 | 474.0 | 18.19× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,863.8 | 517.4 | 19.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,761.5 | 553.5 | 19.44× faster |
| Arguments: var correction | 8 × 3, float64 | 9,792.9 | 487.6 | 20.08× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,450.0 | 510.6 | 20.47× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,604.5 | 515.0 | 20.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,098.5 | 534.5 | 20.76× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,850.6 | 460.5 | 21.39× faster |
| Arguments: std correction | 8 × 3, float64 | 10,255.8 | 476.5 | 21.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,292.0 | 519.5 | 21.74× faster |
| Array protocol: contains | 3 int64 elements | 1,494.9 | 67.2 | 22.25× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,380.7 | 462.1 | 22.46× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,819.3 | 806.1 | 23.35× faster |
| unique | 3 elements | 7,323.0 | 309.4 | 23.67× faster |
| Arguments: unique options | 8 elements | 18,611.2 | 784.5 | 23.72× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,761.5 | 512.0 | 24.92× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,921.5 | 513.0 | 25.19× faster |
| isclose | 3 elements | 13,077.4 | 516.3 | 25.33× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,206.0 | 533.0 | 26.65× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,315.0 | 525.5 | 27.24× faster |
| std | 3 elements | 9,026.4 | 283.4 | 31.85× faster |
| allclose | 3 elements | 14,664.7 | 358.9 | 40.86× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,870.3 | 930.9 | 44.98× faster |
| unique: axis=0, return index | 8 × 2 | 31,995.4 | 681.9 | 46.92× faster |
| unique: axis=0, return counts | 8 × 2 | 38,671.0 | 694.5 | 55.68× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,622.4 | 889.6 | 58.03× faster |
| 3D vector cross product | pre-existing rows | 14,882.9 | 139.4 | 106.76× faster |
| cross | 3 elements | 14,967.1 | 124.0 | 120.70× faster |
| Array protocol: repr | 3 int64 elements | 19,594.7 | 103.0 | 190.24× faster |
| coplanar | 4 points | 20,300.7 | 69.1 | 293.79× faster |
| coplanar | 1,024 points | 1,206,756.9 | 1,699.6 | 710.02× faster |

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

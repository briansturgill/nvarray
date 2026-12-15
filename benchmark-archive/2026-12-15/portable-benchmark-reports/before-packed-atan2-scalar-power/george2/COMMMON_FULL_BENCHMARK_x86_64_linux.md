# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 13:21 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1872/1997**
Median nvarray vs NumPy: **2.50× faster** · Average nvarray vs NumPy: **4.37× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 791.4 | 2,892.6 | 3.66× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 826.7 | 2,847.2 | 3.44× slower |
| rint **NumPy wins** | 1,024 elements | 618.9 | 1,962.2 | 3.17× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 830.8 | 2,200.1 | 2.65× slower |
| floor **NumPy wins** | 1,024 elements | 647.9 | 1,662.6 | 2.57× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 815.8 | 2,040.2 | 2.50× slower |
| ceil **NumPy wins** | 1,024 elements | 634.3 | 1,484.9 | 2.34× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,007.0 | 8,859.0 | 2.21× slower |
| trunc **NumPy wins** | 1,024 elements | 656.7 | 1,443.4 | 2.20× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,524.3 | 3,311.9 | 2.17× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,231.0 | 8,992.0 | 2.13× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,184.4 | 12,450.0 | 2.01× slower |
| true divide **NumPy wins** | 1,024 elements | 1,001.7 | 1,957.5 | 1.95× slower |
| divide **NumPy wins** | 1,024 elements | 1,011.0 | 1,969.5 | 1.95× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,685.4 | 3,189.2 | 1.89× slower |
| fmin.different **NumPy wins** | 1,024 elements | 685.3 | 1,286.6 | 1.88× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,804.0 | 8,898.5 | 1.85× slower |
| fmax **NumPy wins** | 1,024 elements | 723.0 | 1,327.4 | 1.84× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,882.5 | 8,958.0 | 1.83× slower |
| fmin **NumPy wins** | 1,024 elements | 748.9 | 1,327.4 | 1.77× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 809.0 | 1,430.2 | 1.77× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,734.8 | 4,740.9 | 1.73× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,668.1 | 2,787.3 | 1.67× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,807.8 | 12,615.1 | 1.62× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,086.6 | 3,260.2 | 1.56× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,175.5 | 6,444.0 | 1.54× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 887.1 | 1,352.8 | 1.52× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,178.0 | 6,349.5 | 1.52× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,616.2 | 2,451.7 | 1.52× slower |
| around **NumPy wins** | 1,024 elements | 1,289.8 | 1,948.3 | 1.51× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,164.0 | 4,740.0 | 1.50× slower |
| sign **NumPy wins** | 1,024 elements | 1,242.5 | 1,860.7 | 1.50× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,688.0 | 24,916.0 | 1.49× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 675.8 | 972.4 | 1.44× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,239.1 | 6,066.4 | 1.43× slower |
| Array method: max **NumPy wins** | 1,024 elements | 768.9 | 1,085.7 | 1.41× slower |
| count nonzero **NumPy wins** | 1,024 elements | 784.1 | 1,104.1 | 1.41× slower |
| Array method: min **NumPy wins** | 1,024 elements | 776.8 | 1,085.6 | 1.40× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,909.5 | 24,935.0 | 1.39× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,877.0 | 24,863.5 | 1.39× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,564.0 | 27,104.0 | 1.39× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,868.0 | 6,662.5 | 1.37× slower |
| right shift **NumPy wins** | 1,024 elements | 856.0 | 1,170.7 | 1.37× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,986.5 | 23,057.5 | 1.36× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,111.5 | 2,859.5 | 1.35× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,416.5 | 24,938.0 | 1.35× slower |
| bincount **NumPy wins** | 1,024 elements | 1,314.9 | 1,779.6 | 1.35× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,790.5 | 6,433.0 | 1.34× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,184.5 | 1,585.9 | 1.34× slower |
| round **NumPy wins** | 1,024 elements | 1,411.7 | 1,887.8 | 1.34× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,480.4 | 1,975.5 | 1.33× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,465.1 | 4,623.9 | 1.33× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,502.5 | 24,592.5 | 1.33× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 891.9 | 1,178.0 | 1.32× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,497.7 | 1,975.5 | 1.32× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,555.2 | 4,672.6 | 1.31× slower |
| minimum **NumPy wins** | 1,024 elements | 788.1 | 1,035.0 | 1.31× slower |
| maximum **NumPy wins** | 1,024 elements | 792.6 | 1,039.3 | 1.31× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 713.7 | 928.1 | 1.30× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 1,272.5 | 1,653.0 | 1.30× slower |
| argmax **NumPy wins** | 1,024 elements | 1,084.2 | 1,407.7 | 1.30× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,467.5 | 1,897.8 | 1.29× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,992.0 | 21,963.5 | 1.29× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,476.8 | 1,900.3 | 1.29× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,796.5 | 2,293.5 | 1.28× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 760.9 | 962.7 | 1.27× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,984.5 | 21,174.5 | 1.25× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 932.7 | 1,160.6 | 1.24× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,195.1 | 15,061.4 | 1.24× slower |
| isnan **NumPy wins** | 1,024 elements | 573.3 | 706.0 | 1.23× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, contiguous | 4,337.5 | 5,322.5 | 1.23× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,212.6 | 7,505.5 | 1.21× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,678.6 | 3,191.3 | 1.19× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,545.0 | 5,358.5 | 1.18× slower |
| not equal **NumPy wins** | 1,024 elements | 648.7 | 759.8 | 1.17× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,529.4 | 1,789.7 | 1.17× slower |
| isfinite **NumPy wins** | 1,024 elements | 598.7 | 699.7 | 1.17× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,631.5 | 5,399.0 | 1.17× slower |
| vecdot **NumPy wins** | 1,024 elements | 741.7 | 863.6 | 1.16× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,711.8 | 15,953.4 | 1.16× slower |
| isinf **NumPy wins** | 1,024 elements | 583.9 | 675.7 | 1.16× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,658.5 | 5,373.5 | 1.15× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,023.2 | 1,173.7 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,788.5 | 22,697.5 | 1.15× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,664.5 | 25,763.7 | 1.14× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,665.0 | 5,291.5 | 1.13× slower |
| equal **NumPy wins** | 1,024 elements | 655.4 | 739.4 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,295.0 | 20,604.5 | 1.13× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,247.5 | 20,550.5 | 1.13× slower |
| logical or **NumPy wins** | 1,024 elements | 1,721.8 | 1,934.2 | 1.12× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 62,755.7 | 69,994.0 | 1.12× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,273.2 | 1,414.8 | 1.11× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,260.0 | 10,245.1 | 1.11× slower |
| sqrt out **NumPy wins** | 512 elements | 819.4 | 902.8 | 1.10× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,920.4 | 69,866.7 | 1.09× slower |
| unique **NumPy wins** | 1,024 elements | 10,557.3 | 11,496.0 | 1.09× slower |
| arctan **NumPy wins** | 1,024 elements | 6,223.6 | 6,741.0 | 1.08× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 890.0 | 963.3 | 1.08× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 890.6 | 959.0 | 1.08× slower |
| greater **NumPy wins** | 1,024 elements | 644.0 | 692.7 | 1.08× slower |
| argmin **NumPy wins** | 1,024 elements | 1,093.3 | 1,170.8 | 1.07× slower |
| less **NumPy wins** | 1,024 elements | 645.8 | 690.7 | 1.07× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,394.6 | 2,546.0 | 1.06× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,883.7 | 15,761.9 | 1.06× slower |
| less equal **NumPy wins** | 1,024 elements | 637.4 | 673.0 | 1.06× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, reversed | 5,030.0 | 5,306.0 | 1.05× slower |
| greater equal **NumPy wins** | 1,024 elements | 631.4 | 661.6 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.0 | 86.8 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.2 | 86.5 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 83.1 | 85.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 83.6 | 85.9 | 1.03× slower |
| remainder **NumPy wins** | 1,024 elements | 8,168.4 | 8,368.1 | 1.02× slower |
| left shift **NumPy wins** | 1,024 elements | 782.3 | 800.3 | 1.02× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,182.5 | 5,299.5 | 1.02× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,229.5 | 5,346.5 | 1.02× slower |
| mod **NumPy wins** | 1,024 elements | 8,181.6 | 8,360.2 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 46.9 | 47.6 | 1.01× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,234.5 | 5,295.5 | 1.01× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,291.5 | 5,353.0 | 1.01× slower |
| mean function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 69,187.7 | 69,839.0 | 1.01× slower |
| logical not **NumPy wins** | 1,024 elements | 1,123.3 | 1,133.4 | 1.01× slower |
| logical and **NumPy wins** | 1,024 elements | 1,709.4 | 1,724.0 | 1.01× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,280.5 | 5,307.0 | 1.01× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,944.3 | 8,978.9 | 1.00× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,271.5 | 5,282.0 | 1.00× slower |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,268.0 | 5,233.0 | 1.01× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,813.1 | 68,330.5 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 47.2 | 46.8 | 1.01× faster |
| integer equal | 1,024 elements, int64 | 671.5 | 664.2 | 1.01× faster |
| integer absolute | 1,024 elements, int64 | 645.8 | 634.0 | 1.02× faster |
| integer abs | 1,024 elements, int64 | 642.2 | 628.2 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 25,096.5 | 24,521.2 | 1.02× faster |
| operator.left shift | 1,024 elements | 815.5 | 793.7 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,562.2 | 9,282.6 | 1.03× faster |
| Output reuse: greater equal | 512 × 3, float64 | 889.2 | 863.0 | 1.03× faster |
| log | 1,024 elements | 6,069.3 | 5,883.1 | 1.03× faster |
| integer not equal | 1,024 elements, int64 | 689.9 | 663.4 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,980.3 | 60,119.0 | 1.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,209.5 | 4,972.0 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,478.9 | 67,141.0 | 1.05× faster |
| Output reuse: log | 512 × 3, float64 | 8,860.5 | 8,432.6 | 1.05× faster |
| floor divide | 1,024 elements | 9,142.7 | 8,584.9 | 1.06× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,182.5 | 1,109.1 | 1.07× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,282.3 | 2,138.8 | 1.07× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,467.1 | 1,371.2 | 1.07× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,527.5 | 3,277.0 | 1.08× faster |
| Array method: transpose | 3 elements | 240.4 | 221.7 | 1.08× faster |
| pow | 1,024 elements | 16,803.3 | 15,492.5 | 1.08× faster |
| Array method: tolist | 3 elements | 125.0 | 115.2 | 1.09× faster |
| power | 3 elements | 427.1 | 393.4 | 1.09× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 961.0 | 884.5 | 1.09× faster |
| power | 1,024 elements | 16,798.9 | 15,459.8 | 1.09× faster |
| Array method: tolist | 1,024 elements | 13,915.6 | 12,781.3 | 1.09× faster |
| integer greater equal | 1,024 elements, int64 | 724.8 | 665.1 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 286.9 | 262.1 | 1.09× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,598.3 | 3,285.9 | 1.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 964.5 | 879.0 | 1.10× faster |
| integer operator.equal | 1,024 elements, int64 | 722.2 | 657.2 | 1.10× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,385.4 | 16,685.6 | 1.10× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,773.9 | 2,516.3 | 1.10× faster |
| mod | 3 elements | 403.7 | 364.1 | 1.11× faster |
| in-place mod | 1,024 elements | 9,165.0 | 8,254.0 | 1.11× faster |
| integer greater | 1,024 elements, int64 | 738.1 | 664.3 | 1.11× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,545.7 | 7,674.0 | 1.11× faster |
| integer mod | 1,024 elements, int64 | 8,563.4 | 7,688.3 | 1.11× faster |
| integer remainder | 1,024 elements, int64 | 8,568.4 | 7,692.2 | 1.11× faster |
| ptp | 1,024 elements | 2,429.7 | 2,170.7 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 928.0 | 827.5 | 1.12× faster |
| Array method: tobytes | 1,024 elements | 216.8 | 193.3 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.6 | 128.0 | 1.12× faster |
| log1p | 1,024 elements | 8,358.2 | 7,446.2 | 1.12× faster |
| pow | 3 elements | 424.7 | 377.5 | 1.13× faster |
| normalize | 1,024 elements | 2,770.9 | 2,453.6 | 1.13× faster |
| Array method: transpose | 1,024 elements | 242.5 | 214.3 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 135.7 | 119.8 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 135.4 | 119.1 | 1.14× faster |
| Output reuse: less equal | 512 × 3, float64 | 883.8 | 775.4 | 1.14× faster |
| arctan2 | 1,024 elements | 16,692.0 | 14,635.9 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 932.5 | 817.5 | 1.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,706.0 | 1,491.5 | 1.14× faster |
| integer less | 1,024 elements, int64 | 764.2 | 666.7 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 140.3 | 122.1 | 1.15× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,158.5 | 1,003.0 | 1.16× faster |
| Output reuse: log | 8 × 3, float64 | 521.4 | 450.6 | 1.16× faster |
| exp | 1,024 elements | 5,987.2 | 5,173.6 | 1.16× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,011.5 | 872.0 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 140.4 | 121.0 | 1.16× faster |
| integer less equal | 1,024 elements, int64 | 771.2 | 664.0 | 1.16× faster |
| integer operator.not equal | 1,024 elements, int64 | 762.5 | 656.3 | 1.16× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,201.3 | 17,369.4 | 1.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,144.5 | 3,546.0 | 1.17× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,133.1 | 2,666.2 | 1.18× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,664.5 | 7,292.5 | 1.19× faster |
| divmod | 1,024 elements | 10,281.3 | 8,653.1 | 1.19× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,172.5 | 5,192.0 | 1.19× faster |
| Output reuse: arctan | 8 × 3, float64 | 529.1 | 444.2 | 1.19× faster |
| Output reuse: log1p | 8 × 3, float64 | 577.4 | 484.4 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,401.5 | 5,358.5 | 1.19× faster |
| remainder | 3 elements | 405.0 | 338.8 | 1.20× faster |
| Array method: tobytes | 3 elements | 107.0 | 89.3 | 1.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,151.0 | 3,464.0 | 1.20× faster |
| linalg.norm | 1,024 elements | 1,251.6 | 1,044.1 | 1.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,324.5 | 5,274.5 | 1.20× faster |
| integer operator.absolute | 1,024 elements, int64 | 748.1 | 623.5 | 1.20× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,854.4 | 10,696.7 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,395.0 | 6,984.0 | 1.20× faster |
| operator.divmod | 1,024 elements | 10,133.3 | 8,427.4 | 1.20× faster |
| Output reuse: arcsin | 8 × 3, float64 | 534.3 | 444.2 | 1.20× faster |
| integer divmod | 1,024 elements, int64 | 10,103.5 | 8,396.1 | 1.20× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,389.8 | 1,154.7 | 1.20× faster |
| interp | 1,024 elements | 7,352.4 | 6,104.8 | 1.20× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,208.0 | 2,662.0 | 1.21× faster |
| Array method: tolist.rows | 3 × 3 float64 | 187.6 | 155.5 | 1.21× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,473.0 | 2,877.0 | 1.21× faster |
| square | 3 elements | 369.8 | 306.2 | 1.21× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,195.4 | 1,815.9 | 1.21× faster |
| trunc | 3 elements | 376.5 | 311.1 | 1.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,723.0 | 3,070.0 | 1.21× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,155.5 | 5,073.0 | 1.21× faster |
| integer operator.less equal | 1,024 elements, int64 | 797.8 | 656.7 | 1.21× faster |
| Output reuse: degrees | 8 × 3, float64 | 417.2 | 343.3 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,793.0 | 3,113.5 | 1.22× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 485.4 | 397.7 | 1.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,812.0 | 2,301.0 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,712.0 | 3,032.0 | 1.22× faster |
| log2 | 1,024 elements | 7,383.1 | 6,014.9 | 1.23× faster |
| integer operator.less | 1,024 elements, int64 | 807.6 | 657.4 | 1.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,519.5 | 5,290.5 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,690.0 | 2,990.5 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,850.0 | 3,118.5 | 1.23× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,061.0 | 858.0 | 1.24× faster |
| Output reuse: signbit | 512 × 3, float64 | 647.5 | 523.0 | 1.24× faster |
| Output reuse: trunc | 8 × 3, float64 | 405.2 | 326.1 | 1.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,711.5 | 2,980.0 | 1.25× faster |
| Output reuse: exp | 8 × 3, float64 | 520.9 | 417.0 | 1.25× faster |
| Output reuse: log2 | 8 × 3, float64 | 551.9 | 439.2 | 1.26× faster |
| Array method: astype | 1,024 elements | 807.1 | 641.2 | 1.26× faster |
| integer operator.greater | 1,024 elements, int64 | 827.7 | 656.5 | 1.26× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,919.0 | 51,271.7 | 1.27× faster |
| Output reuse: exp | 512 × 3, float64 | 8,661.2 | 6,829.2 | 1.27× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,707.5 | 3,700.5 | 1.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,844.5 | 2,233.5 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,337.0 | 4,974.0 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,574.1 | 9,847.2 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,248.8 | 45,452.0 | 1.28× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,068.3 | 831.0 | 1.29× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,857.9 | 8,424.5 | 1.29× faster |
| floor divide | 3 elements | 408.5 | 316.8 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,024.5 | 790.5 | 1.30× faster |
| integer operator.multiply | 1,024 elements, int64 | 962.3 | 741.8 | 1.30× faster |
| Output reuse: square | 8 × 3, float64 | 403.6 | 310.0 | 1.30× faster |
| Output reuse: invert | 512 × 3, int64 | 710.7 | 545.3 | 1.30× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,663.6 | 13,538.2 | 1.30× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,227.5 | 937.3 | 1.31× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,337.2 | 1,020.3 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,916.8 | 9,854.9 | 1.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,762.5 | 2,868.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,607.0 | 6,548.5 | 1.31× faster |
| square | 1,024 elements | 641.8 | 487.7 | 1.32× faster |
| Output reuse: log10 | 8 × 3, float64 | 612.7 | 465.4 | 1.32× faster |
| random.randint | 1,024 elements | 11,597.3 | 8,766.3 | 1.32× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,094.5 | 827.0 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,934.1 | 9,744.8 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,502.0 | 6,403.5 | 1.33× faster |
| Arguments: astype dtype | 8 × 3, float64 | 355.4 | 266.3 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.1 | 116.5 | 1.34× faster |
| Output reuse: expm1 | 8 × 3, float64 | 563.0 | 418.9 | 1.34× faster |
| Array method: reshape | 1,024 elements | 206.8 | 153.8 | 1.34× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.5 | 2,967.0 | 1.35× faster |
| signbit | 1,024 elements | 535.8 | 397.3 | 1.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,951.5 | 2,924.0 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.4 | 116.0 | 1.36× faster |
| Output reuse: square | 512 × 3, float64 | 806.4 | 593.8 | 1.36× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,161.0 | 3,768.2 | 1.37× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,279.5 | 931.0 | 1.37× faster |
| hypot | 1,024 elements | 9,168.9 | 6,633.4 | 1.38× faster |
| squeeze | 1 × 3 | 285.2 | 206.3 | 1.38× faster |
| Output reuse: divide | 512 × 3, float64 | 1,503.4 | 1,076.4 | 1.40× faster |
| expm1 | 1,024 elements | 7,460.4 | 5,335.3 | 1.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,912.5 | 6,352.0 | 1.40× faster |
| random.seed | seed value | 1,379.3 | 978.0 | 1.41× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 389.2 | 275.4 | 1.41× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,773.5 | 3,373.6 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,423.5 | 15,132.5 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,725.0 | 15,330.0 | 1.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,164.0 | 6,465.0 | 1.42× faster |
| take | 1,024 elements | 2,209.1 | 1,557.4 | 1.42× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,487.7 | 1,045.3 | 1.42× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,636.5 | 2,554.5 | 1.42× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 520.0 | 365.0 | 1.42× faster |
| interp.periodic | 1,024 elements | 38,011.7 | 26,668.6 | 1.43× faster |
| Array method: prod | 1,024 elements | 1,701.7 | 1,192.5 | 1.43× faster |
| Array method: ravel | 3 elements | 137.9 | 96.6 | 1.43× faster |
| Array method: ravel | 1,024 elements | 138.0 | 96.6 | 1.43× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,168.5 | 2,916.5 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,476.0 | 1,032.5 | 1.43× faster |
| amax | 1,024 elements | 1,478.5 | 1,032.8 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,061.5 | 14,708.0 | 1.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,061.5 | 2,834.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,448.5 | 1,010.5 | 1.43× faster |
| amin | 1,024 elements | 1,482.2 | 1,033.3 | 1.43× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,464.6 | 1,020.6 | 1.44× faster |
| nonzero | 1,024 elements | 2,913.8 | 2,028.8 | 1.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,417.0 | 3,053.5 | 1.45× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,184.3 | 817.1 | 1.45× faster |
| sin out | 512 elements | 4,050.2 | 2,792.2 | 1.45× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,202.0 | 14,614.0 | 1.45× faster |
| integer floor divide | 1,024 elements, int64 | 8,437.0 | 5,811.9 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,077.0 | 2,117.0 | 1.45× faster |
| operator.floordiv | 1,024 elements | 8,441.2 | 5,806.5 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,649.5 | 14,879.0 | 1.46× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,033.5 | 14,452.0 | 1.46× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,525.5 | 3,109.0 | 1.46× faster |
| log10 | 1,024 elements | 9,350.8 | 6,414.9 | 1.46× faster |
| frombuffer | 1,024 elements | 249.3 | 171.0 | 1.46× faster |
| multiply | 1,024 elements | 867.8 | 595.2 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,780.5 | 3,274.0 | 1.46× faster |
| float64 | scalar 1,024 | 132.2 | 90.5 | 1.46× faster |
| Arguments: take clip | 8 × 3, float64 | 998.2 | 683.3 | 1.46× faster |
| frombuffer.writable | 3 elements | 252.0 | 172.5 | 1.46× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,142.7 | 779.8 | 1.47× faster |
| Output reuse: floor divide | 8 × 3, float64 | 863.7 | 589.2 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,908.0 | 1,983.5 | 1.47× faster |
| frombuffer.writable | 1,024 elements | 253.9 | 173.1 | 1.47× faster |
| float64 | scalar 3 | 132.5 | 90.2 | 1.47× faster |
| clip | 1,024 elements | 2,530.8 | 1,722.8 | 1.47× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,614.2 | 7,873.5 | 1.48× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,406.0 | 2,976.5 | 1.48× faster |
| Output reuse: power | 8 × 3, float64 | 1,051.6 | 710.0 | 1.48× faster |
| frombuffer | 3 elements | 251.7 | 169.9 | 1.48× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,796.5 | 2,562.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,697.5 | 2,494.5 | 1.48× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,695.5 | 5,858.5 | 1.48× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,521.5 | 1,025.0 | 1.48× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,737.0 | 2,513.5 | 1.49× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,512.0 | 1,016.5 | 1.49× faster |
| atleast 1d | 1,024 elements | 243.7 | 163.8 | 1.49× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,209.2 | 812.5 | 1.49× faster |
| atleast 1d | 3 elements | 244.4 | 163.8 | 1.49× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,463.0 | 980.0 | 1.49× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,098.5 | 14,129.0 | 1.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,663.5 | 3,121.5 | 1.49× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,697.5 | 2,474.4 | 1.49× faster |
| iterable | 3 elements | 125.4 | 83.8 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.5 | 1,001.5 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,096.5 | 2,064.5 | 1.50× faster |
| iterable | 1,024 elements | 125.4 | 83.6 | 1.50× faster |
| fromiter | 1,024 elements | 19,910.7 | 13,249.5 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,323.5 | 880.5 | 1.50× faster |
| Array method: reshape | 3 elements | 207.2 | 137.7 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,819.5 | 3,196.0 | 1.51× faster |
| Arguments: fromiter count | 512 Python integers | 10,341.1 | 6,853.0 | 1.51× faster |
| concatenate | 3 elements | 578.6 | 383.2 | 1.51× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,006.4 | 666.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,610.0 | 3,049.5 | 1.51× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,732.0 | 2,462.5 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,870.0 | 2,553.5 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,398.5 | 5,533.5 | 1.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,924.0 | 1,924.0 | 1.52× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,472.5 | 968.0 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,334.5 | 12,694.5 | 1.52× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,343.5 | 881.5 | 1.52× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,092.9 | 17,101.7 | 1.53× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,273.4 | 17,216.1 | 1.53× faster |
| Output reuse: remainder | 8 × 3, float64 | 839.6 | 549.4 | 1.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,014.0 | 11,784.5 | 1.53× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 840.1 | 548.2 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,365.5 | 2,844.5 | 1.53× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,235.5 | 12,508.0 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,534.5 | 994.5 | 1.54× faster |
| zeros | 1,024 elements | 284.8 | 184.5 | 1.54× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,790.6 | 17,347.7 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,513.5 | 980.0 | 1.54× faster |
| concatenate | 1,024 elements | 1,023.2 | 662.4 | 1.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,224.5 | 12,430.0 | 1.55× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,310.5 | 846.0 | 1.55× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,646.4 | 8,758.7 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,523.0 | 975.5 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,291.5 | 11,072.5 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,806.5 | 13,960.5 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,907.5 | 11,440.5 | 1.57× faster |
| integer multiply | 1,024 elements, int64 | 831.4 | 529.6 | 1.57× faster |
| integer minimum | 1,024 elements, int64 | 799.0 | 507.8 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,497.0 | 949.5 | 1.58× faster |
| Arguments: transpose axes | 512 × 3, float64 | 479.1 | 303.8 | 1.58× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,292.5 | 818.5 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,702.0 | 11,200.0 | 1.58× faster |
| Arguments: transpose axes | 8 × 3, float64 | 477.1 | 301.4 | 1.58× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,392.6 | 3,406.3 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,258.5 | 12,160.0 | 1.58× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,013.0 | 637.7 | 1.59× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,133.7 | 713.2 | 1.59× faster |
| Output reuse: sin | 512 × 3, float64 | 10,384.6 | 6,529.4 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,013.0 | 11,929.0 | 1.59× faster |
| integer add | 1,024 elements, int64 | 726.0 | 454.7 | 1.60× faster |
| flip | 3 elements | 414.5 | 259.4 | 1.60× faster |
| flatnonzero | 1,024 elements | 3,393.6 | 2,114.8 | 1.60× faster |
| nvarray | 3 elements | 169.8 | 105.8 | 1.60× faster |
| flip | 1,024 elements | 416.4 | 259.0 | 1.61× faster |
| integer divide | 1,024 elements, int64 | 2,491.8 | 1,549.0 | 1.61× faster |
| integer true divide | 1,024 elements, int64 | 2,495.0 | 1,549.2 | 1.61× faster |
| Output reuse: sinh | 8 × 3, float64 | 717.3 | 445.3 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 387.6 | 240.5 | 1.61× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,542.5 | 957.0 | 1.61× faster |
| Output reuse: logical not | 8 × 3, float64 | 412.9 | 256.0 | 1.61× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,367.0 | 843.5 | 1.62× faster |
| Output reuse: abs | 512 × 3, float64 | 797.1 | 490.9 | 1.62× faster |
| array equiv | 1,024 elements | 1,840.8 | 1,129.0 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,289.5 | 11,810.5 | 1.63× faster |
| zeros | 3 elements | 169.7 | 103.7 | 1.64× faster |
| where(condition): 1d | 8 elements | 373.0 | 227.7 | 1.64× faster |
| integer maximum | 1,024 elements, int64 | 841.9 | 513.9 | 1.64× faster |
| indices | 32 × 32 | 3,037.3 | 1,852.8 | 1.64× faster |
| subtract | 1,024 elements | 835.4 | 508.4 | 1.64× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,185.5 | 1,934.5 | 1.65× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,552.0 | 942.0 | 1.65× faster |
| array equal | 1,024 elements | 1,663.7 | 1,008.4 | 1.65× faster |
| add | 1,024 elements | 862.7 | 520.7 | 1.66× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,499.5 | 3,316.5 | 1.66× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,358.7 | 2,023.3 | 1.66× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 986.5 | 592.5 | 1.66× faster |
| Arguments: take clip | 512 × 3, float64 | 2,445.4 | 1,468.7 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,334.0 | 2,000.0 | 1.67× faster |
| absolute | 1,024 elements | 645.8 | 387.0 | 1.67× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,659.5 | 993.5 | 1.67× faster |
| Arguments: fromiter count | 8 Python integers | 716.0 | 428.4 | 1.67× faster |
| empty | 1,024 elements | 198.3 | 118.6 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,439.0 | 860.5 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 410.5 | 245.0 | 1.68× faster |
| Output reuse: cos | 512 × 3, float64 | 10,728.2 | 6,397.4 | 1.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,123.0 | 4,841.0 | 1.68× faster |
| var | 1,024 elements | 10,180.9 | 6,062.6 | 1.68× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,140.9 | 678.3 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,440.5 | 5,007.0 | 1.69× faster |
| abs | 1,024 elements | 642.7 | 381.2 | 1.69× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,588.5 | 1,535.0 | 1.69× faster |
| empty | 3 elements | 169.1 | 100.0 | 1.69× faster |
| fromiter | 3 elements | 532.8 | 314.9 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,417.0 | 3,788.5 | 1.69× faster |
| where | 1,024 elements | 1,712.6 | 1,009.5 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,445.0 | 2,609.5 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,139.5 | 4,777.0 | 1.70× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,838.0 | 15,128.5 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,536.0 | 2,067.0 | 1.71× faster |
| copysign | 3 elements | 397.0 | 232.0 | 1.71× faster |
| integer subtract | 1,024 elements, int64 | 697.8 | 406.1 | 1.72× faster |
| diagonal | 1 × 3 | 614.5 | 357.0 | 1.72× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,443.5 | 837.5 | 1.72× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,208.5 | 698.5 | 1.73× faster |
| diagonal | 32 × 32 | 614.2 | 354.9 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,237.0 | 1,870.0 | 1.73× faster |
| in-place floor divide | 1,024 elements | 2,072.5 | 1,195.0 | 1.73× faster |
| ndim | 3 elements | 184.6 | 106.3 | 1.74× faster |
| ndim | 1,024 elements | 184.2 | 106.0 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,021.5 | 2,885.5 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,701.5 | 4,995.5 | 1.74× faster |
| array | 3 elements | 319.3 | 183.3 | 1.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,402.0 | 2,526.5 | 1.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,016.5 | 2,877.5 | 1.74× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,636.5 | 938.0 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 405.0 | 231.5 | 1.75× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,455.5 | 14,542.0 | 1.75× faster |
| Arguments: bincount weights | 8 elements | 511.3 | 292.0 | 1.75× faster |
| Array protocol: unpickle | 3 int64 elements | 2,772.1 | 1,579.7 | 1.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,947.0 | 2,812.0 | 1.76× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 26,757.5 | 15,206.5 | 1.76× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,241.5 | 705.5 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,865.5 | 2,194.0 | 1.76× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,024.0 | 15,335.0 | 1.76× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,796.5 | 2,153.5 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,635.5 | 2,062.0 | 1.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,654.5 | 12,834.5 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,044.5 | 2,856.5 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,533.5 | 2,565.0 | 1.77× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,397.5 | 790.0 | 1.77× faster |
| Output reuse: take | 8 × 3, float64 | 1,523.9 | 861.1 | 1.77× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,019.5 | 9,610.0 | 1.77× faster |
| empty like | 3 elements | 279.5 | 157.8 | 1.77× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 409.5 | 231.0 | 1.77× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,040.5 | 586.0 | 1.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,432.0 | 14,311.5 | 1.78× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 785.5 | 441.8 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 11,051.9 | 6,200.9 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,228.0 | 688.0 | 1.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,416.5 | 2,472.5 | 1.79× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,255.5 | 1,261.5 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,491.5 | 2,511.0 | 1.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,052.0 | 14,557.5 | 1.79× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,278.0 | 714.0 | 1.79× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 413.5 | 231.0 | 1.79× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,281.0 | 715.5 | 1.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,827.0 | 2,136.0 | 1.79× faster |
| size | 3 elements | 218.1 | 121.7 | 1.79× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,631.0 | 909.5 | 1.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,966.0 | 13,918.0 | 1.79× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,283.5 | 715.5 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,509.0 | 3,070.0 | 1.79× faster |
| fabs | 3 elements | 360.6 | 200.5 | 1.80× faster |
| in-place right shift | 1,024 elements | 1,417.5 | 788.0 | 1.80× faster |
| bitwise xor | 1,024 elements | 768.2 | 426.7 | 1.80× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,462.5 | 9,698.0 | 1.80× faster |
| size | 1,024 elements | 218.7 | 121.3 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 793.1 | 439.7 | 1.80× faster |
| atleast 2d | 3 elements | 462.0 | 256.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,244.0 | 1,797.5 | 1.80× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 417.0 | 230.5 | 1.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,578.5 | 3,634.0 | 1.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,823.0 | 2,110.0 | 1.81× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,297.0 | 714.5 | 1.82× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,909.5 | 2,153.5 | 1.82× faster |
| atleast 2d | 1,024 elements | 462.3 | 254.6 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,123.5 | 5,021.0 | 1.82× faster |
| fmax | 3 elements | 427.2 | 235.0 | 1.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,431.0 | 13,984.5 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,907.5 | 12,043.5 | 1.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,699.0 | 2,583.0 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,921.0 | 10,396.0 | 1.82× faster |
| column stack | 1,024 elements | 2,579.7 | 1,417.1 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,324.5 | 727.5 | 1.82× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 429.0 | 235.5 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,274.5 | 699.5 | 1.82× faster |
| Output reuse: arccos | 8 × 3, float64 | 545.7 | 299.5 | 1.82× faster |
| fmin | 3 elements | 428.2 | 234.9 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,953.5 | 10,396.0 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,316.5 | 722.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,616.5 | 886.5 | 1.82× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,765.0 | 2,064.5 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,323.5 | 725.5 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,775.5 | 2,069.5 | 1.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,632.0 | 2,538.0 | 1.83× faster |
| Arguments: empty like shape | 512 × 3, float64 | 436.1 | 238.9 | 1.83× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,090.0 | 597.0 | 1.83× faster |
| subtract | 3 elements | 384.7 | 210.6 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,293.0 | 707.5 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,131.5 | 9,914.5 | 1.83× faster |
| Output reuse: add | 512 × 3, float64 | 1,091.4 | 596.4 | 1.83× faster |
| add | 3 elements | 381.6 | 208.5 | 1.83× faster |
| multiply | 3 elements | 379.5 | 207.3 | 1.83× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 451.9 | 246.5 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,156.0 | 630.5 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,402.0 | 10,025.0 | 1.84× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,140.5 | 621.0 | 1.84× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 457.6 | 248.9 | 1.84× faster |
| Output reuse: stack | 512 × 3, float64 | 7,215.5 | 3,920.3 | 1.84× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,335.0 | 725.0 | 1.84× faster |
| var | 3 elements | 8,712.7 | 4,730.9 | 1.84× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,317.0 | 715.0 | 1.84× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,236.2 | 1,756.5 | 1.84× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,347.5 | 1,274.0 | 1.84× faster |
| expm1 | 3 elements | 375.1 | 203.1 | 1.85× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,269.5 | 687.0 | 1.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,936.5 | 12,403.5 | 1.85× faster |
| integer negative | 1,024 elements, int64 | 598.5 | 323.3 | 1.85× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,291.5 | 697.5 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,168.5 | 4,939.5 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,765.5 | 12,258.5 | 1.86× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,154.2 | 620.9 | 1.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,450.0 | 780.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,102.0 | 2,206.5 | 1.86× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,719.5 | 1,462.0 | 1.86× faster |
| Output reuse: rint | 8 × 3, float64 | 388.5 | 208.8 | 1.86× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,984.5 | 2,139.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,076.5 | 2,724.0 | 1.86× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,312.0 | 704.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,221.0 | 1,191.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,666.5 | 2,501.5 | 1.87× faster |
| Output reuse: radians | 8 × 3, float64 | 412.1 | 220.8 | 1.87× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,111.6 | 594.8 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,847.5 | 11,684.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,083.0 | 2,182.5 | 1.87× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,349.0 | 720.5 | 1.87× faster |
| searchsorted | 1,024 elements | 13,581.9 | 7,235.3 | 1.88× faster |
| array split | 1,024 elements | 5,613.8 | 2,988.6 | 1.88× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,114.0 | 2,187.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,308.5 | 695.5 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,429.5 | 2,354.0 | 1.88× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,030.0 | 2,673.0 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,814.0 | 11,590.5 | 1.88× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,070.5 | 2,162.5 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,630.5 | 2,454.0 | 1.89× faster |
| log | 3 elements | 372.0 | 197.1 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,145.5 | 2,195.5 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,644.0 | 870.5 | 1.89× faster |
| integer operator.subtract | 1,024 elements, int64 | 837.9 | 442.6 | 1.89× faster |
| Array method: copy | 3 elements | 241.9 | 127.7 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,502.5 | 3,432.5 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,643.0 | 2,443.0 | 1.90× faster |
| Array method: flatten | 3 elements | 246.8 | 129.5 | 1.91× faster |
| Arguments: tobytes order | 512 × 3, float64 | 976.0 | 512.1 | 1.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,548.0 | 12,333.5 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,328.5 | 695.5 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,517.0 | 794.0 | 1.91× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 774.1 | 404.9 | 1.91× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,642.2 | 2,427.0 | 1.91× faster |
| Array method: all | 1,024 elements | 1,325.0 | 692.4 | 1.91× faster |
| arcsin | 3 elements | 373.1 | 194.9 | 1.91× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,319.5 | 689.0 | 1.92× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,010.1 | 1,048.6 | 1.92× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,879.5 | 1,501.0 | 1.92× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,874.0 | 13,997.2 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,024.0 | 10,950.0 | 1.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,392.0 | 12,680.0 | 1.92× faster |
| log1p | 3 elements | 379.7 | 197.3 | 1.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,107.0 | 2,133.0 | 1.93× faster |
| bincount | 3 elements | 367.8 | 190.8 | 1.93× faster |
| in-place power | 1,024 elements | 897.0 | 465.0 | 1.93× faster |
| log2 | 3 elements | 375.7 | 194.7 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,588.0 | 2,895.0 | 1.93× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,323.5 | 684.5 | 1.93× faster |
| exp | 3 elements | 373.3 | 193.0 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,239.5 | 2,191.5 | 1.93× faster |
| squeeze | 1 × 16 × 64 | 290.5 | 150.0 | 1.94× faster |
| operator.xor | 1,024 elements | 780.2 | 402.4 | 1.94× faster |
| bitwise and | 1,024 elements | 731.9 | 376.9 | 1.94× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,923.5 | 2,532.5 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,777.0 | 3,479.0 | 1.95× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,682.0 | 11,129.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,241.0 | 1,663.5 | 1.95× faster |
| Output reuse: ceil | 8 × 3, float64 | 398.4 | 204.4 | 1.95× faster |
| integer operator.add | 1,024 elements, int64 | 827.5 | 424.5 | 1.95× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,738.5 | 11,148.0 | 1.95× faster |
| bitwise or | 1,024 elements | 741.5 | 380.2 | 1.95× faster |
| arctan | 3 elements | 375.3 | 192.4 | 1.95× faster |
| rint | 3 elements | 359.9 | 184.5 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,140.5 | 10,835.0 | 1.95× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,871.0 | 1,470.0 | 1.95× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,169.5 | 598.5 | 1.95× faster |
| split | 1,024 elements | 6,341.4 | 3,243.4 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,380.5 | 705.5 | 1.96× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,132.5 | 578.5 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,135.5 | 1,599.0 | 1.96× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 755.2 | 385.1 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,407.0 | 1,736.5 | 1.96× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 757.5 | 385.8 | 1.96× faster |
| nvarray | 1,024 elements | 327.7 | 166.8 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,821.5 | 2,961.0 | 1.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,343.5 | 683.0 | 1.97× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,347.5 | 684.5 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,120.5 | 1,585.0 | 1.97× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,480.0 | 3,798.5 | 1.97× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,733.5 | 2,909.5 | 1.97× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.5 | 562.5 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,235.5 | 11,264.5 | 1.97× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,080.0 | 547.0 | 1.97× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,847.0 | 2,960.5 | 1.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,477.0 | 2,265.5 | 1.98× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,740.0 | 2,904.0 | 1.98× faster |
| fmin.different | 3 elements | 390.2 | 197.4 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,539.0 | 2,802.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,389.5 | 11,324.5 | 1.98× faster |
| bitwise not | 1,024 elements | 616.4 | 311.7 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,453.5 | 733.1 | 1.98× faster |
| Output reuse: sign | 8 × 3, float64 | 416.8 | 210.2 | 1.98× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,995.5 | 1,509.5 | 1.98× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,880.0 | 2,458.5 | 1.98× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,122.5 | 565.5 | 1.98× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,979.0 | 2,503.0 | 1.99× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,171.0 | 588.5 | 1.99× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.5 | 653.5 | 1.99× faster |
| logical xor | 3 elements | 383.4 | 192.5 | 1.99× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,692.5 | 2,354.0 | 1.99× faster |
| Output reuse: divide | 8 × 3, float64 | 653.8 | 327.7 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 799.7 | 400.6 | 2.00× faster |
| sinh | 3 elements | 398.1 | 199.3 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 539.1 | 269.6 | 2.00× faster |
| log10 | 3 elements | 386.1 | 192.8 | 2.00× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,053.7 | 526.1 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,223.5 | 610.0 | 2.01× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,347.0 | 671.0 | 2.01× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,683.5 | 838.5 | 2.01× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,115.0 | 554.5 | 2.01× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,325.5 | 658.5 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,107.0 | 1,543.0 | 2.01× faster |
| Array method: copy | 1,024 elements | 423.5 | 210.3 | 2.01× faster |
| 3D vector subtraction | pre-existing rows | 407.1 | 202.1 | 2.01× faster |
| 2D vector subtraction | pre-existing rows | 406.4 | 201.6 | 2.02× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,673.5 | 830.0 | 2.02× faster |
| Output reuse: floor | 8 × 3, float64 | 398.6 | 197.6 | 2.02× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,821.0 | 2,885.0 | 2.02× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,903.5 | 1,438.5 | 2.02× faster |
| rad2deg | 3 elements | 338.8 | 167.8 | 2.02× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,954.5 | 2,452.5 | 2.02× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,105.0 | 546.5 | 2.02× faster |
| degrees | 3 elements | 338.8 | 167.5 | 2.02× faster |
| negative | 1,024 elements | 623.6 | 308.0 | 2.02× faster |
| 2D vector component-wise multiplication | pre-existing rows | 409.9 | 202.4 | 2.03× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,064.0 | 2,006.7 | 2.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,810.0 | 893.5 | 2.03× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,431.0 | 2,186.5 | 2.03× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,331.0 | 656.5 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,245.0 | 1,600.0 | 2.03× faster |
| 2D vector addition | pre-existing rows | 409.4 | 201.8 | 2.03× faster |
| where(condition): 2d | 8 × 2 | 663.2 | 326.9 | 2.03× faster |
| 3D vector addition | pre-existing rows | 410.1 | 202.1 | 2.03× faster |
| arange | 1,024 elements | 690.5 | 340.2 | 2.03× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,092.0 | 538.0 | 2.03× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,314.0 | 3,602.5 | 2.03× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,462.5 | 2,197.0 | 2.03× faster |
| Output reuse: sqrt | 8 × 3, float64 | 385.5 | 189.2 | 2.04× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,147.5 | 563.0 | 2.04× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,064.0 | 522.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,752.0 | 2,814.5 | 2.04× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 542.5 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,436.0 | 1,677.5 | 2.05× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,141.5 | 557.0 | 2.05× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,132.5 | 552.5 | 2.05× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,539.4 | 2,699.6 | 2.05× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,091.0 | 1,506.0 | 2.05× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,068.0 | 519.5 | 2.06× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,073.5 | 522.0 | 2.06× faster |
| Output reuse: sin | 8 × 3, float64 | 555.3 | 269.9 | 2.06× faster |
| integer operator.negative | 1,024 elements, int64 | 657.2 | 319.1 | 2.06× faster |
| prod | 1,024 elements | 2,360.5 | 1,146.0 | 2.06× faster |
| deg2rad | 3 elements | 339.1 | 164.5 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,885.5 | 1,884.0 | 2.06× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,547.4 | 2,689.6 | 2.06× faster |
| invert | 1,024 elements | 616.4 | 298.5 | 2.06× faster |
| Array method: flatten | 1,024 elements | 439.3 | 212.6 | 2.07× faster |
| bitwise invert | 1,024 elements | 644.9 | 312.1 | 2.07× faster |
| Output reuse: multiply | 8 × 3, float64 | 681.9 | 330.0 | 2.07× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.5 | 537.0 | 2.07× faster |
| array split | 3 elements | 4,928.1 | 2,377.6 | 2.07× faster |
| cumprod | 1,024 elements | 5,254.3 | 2,533.4 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,452.5 | 2,144.5 | 2.08× faster |
| 3D vector component-wise multiplication | pre-existing rows | 413.1 | 198.8 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,158.0 | 1,519.0 | 2.08× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,019.0 | 971.0 | 2.08× faster |
| radians | 3 elements | 339.4 | 163.2 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,876.0 | 1,382.5 | 2.08× faster |
| true divide | 3 elements | 368.0 | 176.7 | 2.08× faster |
| operator.divmod | 3 elements | 1,020.7 | 489.9 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,144.5 | 1,509.0 | 2.08× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,334.0 | 640.0 | 2.08× faster |
| divide | 3 elements | 368.1 | 176.5 | 2.09× faster |
| sin out | 8 elements | 446.6 | 214.0 | 2.09× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.5 | 534.0 | 2.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,321.0 | 5,883.5 | 2.09× faster |
| isneginf | 1,024 elements | 1,721.4 | 821.5 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,174.5 | 560.5 | 2.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,520.5 | 2,156.5 | 2.10× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,424.0 | 2,107.0 | 2.10× faster |
| Output reuse: add | 8 × 3, float64 | 673.6 | 320.8 | 2.10× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,777.0 | 2,275.0 | 2.10× faster |
| signbit | 3 elements | 365.9 | 174.2 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,530.0 | 1,676.5 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,135.0 | 539.0 | 2.11× faster |
| empty like | 1,024 elements | 330.7 | 156.9 | 2.11× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,543.5 | 2,155.5 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,778.0 | 843.5 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,335.0 | 633.0 | 2.11× faster |
| logical or | 3 elements | 396.3 | 187.8 | 2.11× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,731.7 | 5,556.2 | 2.11× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,874.0 | 887.5 | 2.11× faster |
| arcsinh | 3 elements | 403.8 | 190.9 | 2.12× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,686.0 | 1,742.0 | 2.12× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,361.2 | 643.3 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,389.0 | 655.5 | 2.12× faster |
| Output reuse: tan | 8 × 3, float64 | 556.6 | 262.6 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,726.5 | 1,757.0 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,064.5 | 501.5 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,767.5 | 3,184.5 | 2.13× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,353.0 | 636.5 | 2.13× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,105.0 | 519.0 | 2.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,778.0 | 3,176.0 | 2.13× faster |
| integer divmod | 3 elements, int64 | 966.8 | 452.3 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,370.5 | 640.5 | 2.14× faster |
| integer operator.invert | 1,024 elements, int64 | 654.4 | 305.5 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,822.5 | 1,776.5 | 2.15× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,846.5 | 1,322.0 | 2.15× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,405.0 | 652.5 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,892.0 | 877.0 | 2.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,122.0 | 519.5 | 2.16× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,156.1 | 1,459.4 | 2.16× faster |
| Output reuse: take | 512 × 3, float64 | 3,542.9 | 1,637.7 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,661.0 | 1,690.0 | 2.17× faster |
| arccos | 3 elements | 348.1 | 160.5 | 2.17× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 765.7 | 352.8 | 2.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,672.0 | 1,691.5 | 2.17× faster |
| isinf | 3 elements | 377.2 | 173.6 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,277.0 | 11,629.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,992.0 | 916.0 | 2.17× faster |
| copy | 3 elements | 427.4 | 196.3 | 2.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,730.0 | 1,253.5 | 2.18× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.0 | 510.5 | 2.18× faster |
| arange | 3 elements | 384.9 | 176.7 | 2.18× faster |
| Output reuse: subtract | 8 × 3, float64 | 693.2 | 318.0 | 2.18× faster |
| Arguments: interp period | 512 elements | 17,101.2 | 7,841.3 | 2.18× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 820.0 | 375.3 | 2.18× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,237.0 | 566.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,884.5 | 2,231.5 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 699.5 | 318.5 | 2.20× faster |
| arctan2 | 3 elements | 415.7 | 189.0 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,190.0 | 541.0 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,192.5 | 542.0 | 2.20× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,572.1 | 5,705.3 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,853.0 | 2,201.5 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,245.0 | 564.5 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,839.5 | 2,194.0 | 2.21× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,056.8 | 1,385.4 | 2.21× faster |
| split | 3 elements | 5,406.9 | 2,445.1 | 2.21× faster |
| isnan | 3 elements | 378.7 | 171.1 | 2.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,119.5 | 505.0 | 2.22× faster |
| isfinite | 3 elements | 378.2 | 170.6 | 2.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,564.5 | 2,057.5 | 2.22× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,301.5 | 1,488.0 | 2.22× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.0 | 500.0 | 2.22× faster |
| Output reuse: left shift | 8 × 3, int64 | 756.9 | 340.0 | 2.23× faster |
| integer floor divide | 3 elements, int64 | 400.6 | 179.9 | 2.23× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 817.3 | 367.0 | 2.23× faster |
| integer mod | 3 elements, int64 | 398.6 | 178.7 | 2.23× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,498.9 | 1,119.8 | 2.23× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,257.5 | 563.0 | 2.23× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,251.0 | 560.0 | 2.23× faster |
| Array method: astype | 3 elements | 317.7 | 142.2 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,886.0 | 2,186.0 | 2.24× faster |
| integer remainder | 3 elements, int64 | 399.3 | 178.5 | 2.24× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.5 | 495.5 | 2.24× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,797.5 | 2,142.5 | 2.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,231.0 | 1,440.0 | 2.24× faster |
| sin | 3 elements | 352.0 | 156.8 | 2.24× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,686.0 | 1,195.5 | 2.25× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,092.5 | 11,162.5 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,719.0 | 764.0 | 2.25× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,922.5 | 3,076.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 744.5 | 330.5 | 2.25× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,353.0 | 600.5 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,635.0 | 8,258.0 | 2.26× faster |
| Output reuse: minimum | 8 × 3, float64 | 696.6 | 308.3 | 2.26× faster |
| Output reuse: isfinite | 8 × 3, float64 | 405.0 | 178.8 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,341.0 | 11,178.0 | 2.27× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,222.0 | 539.0 | 2.27× faster |
| copysign | 1,024 elements | 1,244.3 | 548.8 | 2.27× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,922.0 | 8,341.5 | 2.27× faster |
| right shift | 3 elements | 373.2 | 164.4 | 2.27× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,834.5 | 8,294.0 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 723.5 | 318.5 | 2.27× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 664.0 | 292.0 | 2.27× faster |
| integer power | 3 elements, int64 | 381.3 | 167.5 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 803.0 | 352.5 | 2.28× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,302.0 | 571.5 | 2.28× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,450.5 | 1,953.0 | 2.28× faster |
| Output reuse: maximum | 8 × 3, float64 | 692.9 | 303.6 | 2.28× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.1 | 175.3 | 2.28× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 306.5 | 2.28× faster |
| diff | 1,024 elements | 2,347.8 | 1,028.0 | 2.28× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,415.0 | 619.5 | 2.28× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,397.0 | 11,118.5 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,195.0 | 522.5 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,247.0 | 545.0 | 2.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,843.5 | 1,677.5 | 2.29× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,082.5 | 7,891.0 | 2.29× faster |
| Output reuse: isnan | 8 × 3, float64 | 409.5 | 178.6 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,883.5 | 8,234.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,407.0 | 613.5 | 2.29× faster |
| Output reuse: isinf | 8 × 3, float64 | 411.5 | 179.4 | 2.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,760.0 | 1,639.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,276.0 | 556.0 | 2.29× faster |
| Output reuse: right shift | 8 × 3, int64 | 765.8 | 333.1 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,633.0 | 10,712.5 | 2.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,135.0 | 493.0 | 2.30× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,343.0 | 1,885.0 | 2.30× faster |
| Array protocol: pickle | 3 int64 elements | 4,191.6 | 1,818.8 | 2.30× faster |
| unique: return counts | 512 elements | 12,680.6 | 5,494.7 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 865.5 | 375.0 | 2.31× faster |
| left shift | 3 elements | 376.1 | 162.8 | 2.31× faster |
| integer pow | 3 elements, int64 | 380.8 | 164.8 | 2.31× faster |
| vstack | 1,024 elements | 2,254.3 | 975.6 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,936.0 | 2,135.0 | 2.31× faster |
| sinh | 1,024 elements | 14,164.6 | 6,114.5 | 2.32× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,162.5 | 7,400.0 | 2.32× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,241.0 | 535.0 | 2.32× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,209.5 | 7,845.0 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,369.5 | 590.0 | 2.32× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,327.4 | 1,002.4 | 2.32× faster |
| bitwise xor | 3 elements | 377.5 | 162.5 | 2.32× faster |
| sqrt out | 8 elements | 385.4 | 165.9 | 2.32× faster |
| bitwise or | 3 elements | 379.4 | 163.2 | 2.32× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,169.5 | 933.1 | 2.33× faster |
| bitwise and | 3 elements | 378.3 | 162.7 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,973.0 | 2,138.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,664.5 | 1,145.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,302.0 | 559.5 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,338.5 | 1,862.0 | 2.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,854.0 | 2,083.0 | 2.33× faster |
| integer less | 3 elements, int64 | 379.5 | 162.7 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 675.5 | 289.5 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,227.0 | 7,808.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,227.0 | 525.0 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.5 | 342.5 | 2.34× faster |
| hypot | 3 elements | 386.3 | 165.1 | 2.34× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,626.5 | 1,548.5 | 2.34× faster |
| Output reuse: negative | 8 × 3, float64 | 398.8 | 169.8 | 2.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,835.5 | 781.5 | 2.35× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,267.5 | 538.5 | 2.35× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,306.5 | 555.0 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 831.0 | 353.0 | 2.35× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,226.5 | 521.0 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,369.0 | 580.0 | 2.36× faster |
| floor | 3 elements | 349.7 | 148.1 | 2.36× faster |
| Output reuse: abs | 8 × 3, float64 | 405.0 | 171.5 | 2.36× faster |
| cos | 3 elements | 372.2 | 157.6 | 2.36× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,267.5 | 536.5 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,661.5 | 10,859.5 | 2.36× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,115.5 | 472.0 | 2.36× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,117.5 | 2,165.0 | 2.36× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,267.0 | 536.0 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 877.0 | 371.0 | 2.36× faster |
| shape | 1,024 elements | 202.9 | 85.8 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,439.5 | 7,779.5 | 2.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,277.0 | 538.5 | 2.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.0 | 468.5 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 885.5 | 373.0 | 2.37× faster |
| nonzero | 3 elements | 501.8 | 211.2 | 2.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 749.0 | 315.0 | 2.38× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,247.5 | 524.5 | 2.38× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,905.5 | 1,221.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,347.0 | 566.0 | 2.38× faster |
| Output reuse: invert | 8 × 3, int64 | 399.0 | 167.6 | 2.38× faster |
| Output reuse: positive | 8 × 3, float64 | 400.2 | 168.1 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 817.5 | 343.0 | 2.38× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,711.0 | 7,430.0 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 863.0 | 362.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,390.5 | 582.0 | 2.39× faster |
| shape | 3 elements | 203.9 | 85.3 | 2.39× faster |
| unravel index | 3 elements | 742.5 | 310.6 | 2.39× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,295.5 | 541.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 824.0 | 344.0 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,262.5 | 527.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 887.0 | 370.0 | 2.40× faster |
| ceil | 3 elements | 350.9 | 146.2 | 2.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,837.0 | 1,181.5 | 2.40× faster |
| integer equal | 3 elements, int64 | 393.2 | 163.5 | 2.40× faster |
| tan | 3 elements | 385.0 | 159.9 | 2.41× faster |
| integer not equal | 3 elements, int64 | 392.5 | 163.0 | 2.41× faster |
| minimum | 3 elements | 391.1 | 162.4 | 2.41× faster |
| 3D vector component-wise division | pre-existing rows | 395.2 | 163.7 | 2.41× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,781.0 | 1,564.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 892.0 | 368.5 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,123.0 | 3,355.5 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,291.5 | 9,613.0 | 2.42× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,291.5 | 533.0 | 2.42× faster |
| Output reuse: fabs | 8 × 3, float64 | 413.1 | 170.4 | 2.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,858.5 | 1,178.5 | 2.43× faster |
| integer power | 1,024 elements, int64 | 2,460.0 | 1,013.7 | 2.43× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,321.0 | 1,368.3 | 2.43× faster |
| maximum | 3 elements | 394.0 | 162.3 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,241.0 | 510.5 | 2.43× faster |
| integer greater | 3 elements, int64 | 398.1 | 163.6 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,353.5 | 3,431.5 | 2.43× faster |
| integer greater equal | 3 elements, int64 | 398.9 | 163.8 | 2.44× faster |
| result type | 1,024 elements | 183.2 | 75.2 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,432.0 | 9,616.0 | 2.44× faster |
| result type | 3 elements | 183.5 | 75.3 | 2.44× faster |
| integer multiply | 3 elements, int64 | 374.9 | 153.8 | 2.44× faster |
| transpose | 16 × 64 | 363.6 | 149.1 | 2.44× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,064.6 | 846.4 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,807.0 | 1,150.5 | 2.44× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 833.5 | 341.5 | 2.44× faster |
| integer less equal | 3 elements, int64 | 398.0 | 163.0 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 820.5 | 336.0 | 2.44× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,915.5 | 8,973.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,730.5 | 708.5 | 2.44× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,315.5 | 538.5 | 2.44× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 695.0 | 284.0 | 2.45× faster |
| 2D vector component-wise division | pre-existing rows | 395.9 | 161.7 | 2.45× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 688.0 | 281.0 | 2.45× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,219.5 | 2,130.5 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,681.5 | 1,502.0 | 2.45× faster |
| transpose | 1 × 3 | 362.8 | 147.7 | 2.46× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,309.0 | 532.5 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,309.0 | 532.5 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,382.0 | 562.0 | 2.46× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,160.5 | 9,011.5 | 2.46× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,326.5 | 538.5 | 2.46× faster |
| integer operator.remainder | 3 elements, int64 | 421.8 | 171.2 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,415.5 | 1,790.5 | 2.47× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,244.8 | 1,720.4 | 2.47× faster |
| Output reuse: hypot | 8 × 3, float64 | 849.5 | 344.2 | 2.47× faster |
| less | 3 elements | 406.1 | 164.5 | 2.47× faster |
| not equal | 3 elements | 404.5 | 163.7 | 2.47× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,287.0 | 520.5 | 2.47× faster |
| linspace: dtype=int64 | 512 samples | 7,461.3 | 3,016.8 | 2.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,292.5 | 522.5 | 2.47× faster |
| less equal | 3 elements | 405.0 | 163.7 | 2.47× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,239.5 | 1,308.5 | 2.48× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,075.5 | 1,241.0 | 2.48× faster |
| greater equal | 3 elements | 406.5 | 164.0 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 732.5 | 295.5 | 2.48× faster |
| copy | 1,024 elements | 665.1 | 268.2 | 2.48× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,070.5 | 8,490.5 | 2.48× faster |
| isscalar | 3 elements | 671.5 | 270.5 | 2.48× faster |
| equal | 3 elements | 406.5 | 163.7 | 2.48× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,395.0 | 2,172.0 | 2.48× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,055.0 | 1,229.0 | 2.49× faster |
| Output reuse: round | 8 × 3, float64 | 1,023.9 | 411.8 | 2.49× faster |
| isscalar | 1,024 elements | 671.5 | 270.0 | 2.49× faster |
| operator.floordiv | 3 elements | 430.6 | 173.1 | 2.49× faster |
| integer subtract | 3 elements, int64 | 377.4 | 151.5 | 2.49× faster |
| interp.unordered | 3 elements | 783.8 | 314.1 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,930.5 | 1,172.5 | 2.50× faster |
| integer operator.power | 1,024 elements, int64 | 2,528.0 | 1,011.2 | 2.50× faster |
| Output reuse: vecdot | 8 × 3, float64 | 947.5 | 378.9 | 2.50× faster |
| greater | 3 elements | 409.4 | 163.7 | 2.50× faster |
| integer pow | 1,024 elements, int64 | 2,473.2 | 987.3 | 2.51× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,391.5 | 555.0 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,403.5 | 559.5 | 2.51× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,231.5 | 889.0 | 2.51× faster |
| logical and | 3 elements | 396.7 | 158.0 | 2.51× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,007.5 | 1,196.5 | 2.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,460.5 | 2,168.5 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 656.5 | 260.5 | 2.52× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,269.5 | 1,295.0 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,230.0 | 1,277.0 | 2.53× faster |
| reshape | 1,024 elements | 627.1 | 247.7 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 660.0 | 260.5 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,249.0 | 492.5 | 2.54× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,690.0 | 2,630.5 | 2.54× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 736.0 | 289.0 | 2.55× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,311.0 | 514.5 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,582.5 | 1,798.0 | 2.55× faster |
| Arguments: tobytes order | 8 × 3, float64 | 383.1 | 150.3 | 2.55× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,474.0 | 11,554.5 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 657.0 | 257.5 | 2.55× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,363.0 | 534.0 | 2.55× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,327.5 | 520.0 | 2.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,309.5 | 512.5 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,150.0 | 1,232.5 | 2.56× faster |
| integer add | 3 elements, int64 | 394.0 | 154.0 | 2.56× faster |
| squared distance | 1,024 elements | 1,798.5 | 702.3 | 2.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,862.5 | 1,896.5 | 2.56× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,392.5 | 543.0 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,338.0 | 521.5 | 2.57× faster |
| interp | 3 elements | 782.8 | 305.1 | 2.57× faster |
| random.rand | 3 elements | 520.1 | 202.7 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,404.0 | 547.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,804.5 | 2,649.5 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,519.5 | 1,759.0 | 2.57× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 933.8 | 363.1 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,648.0 | 1,416.5 | 2.58× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,378.5 | 535.0 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,599.0 | 9,155.0 | 2.58× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,370.0 | 531.0 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,396.0 | 1,316.0 | 2.58× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 819.0 | 317.0 | 2.58× faster |
| integer operator.power | 3 elements, int64 | 403.7 | 156.1 | 2.59× faster |
| linspace: dtype=float64 | 512 samples | 5,961.0 | 2,303.8 | 2.59× faster |
| around.decimals | 3 elements | 2,296.0 | 886.4 | 2.59× faster |
| in-place floor divide | 3 elements | 930.0 | 359.0 | 2.59× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 590.6 | 227.8 | 2.59× faster |
| repeat | 1,024 elements | 2,823.4 | 1,088.9 | 2.59× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,440.5 | 10,573.5 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,451.0 | 559.0 | 2.60× faster |
| sign | 3 elements | 351.4 | 135.3 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,472.0 | 2,104.5 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,348.5 | 518.0 | 2.60× faster |
| divmod | 3 elements | 999.3 | 382.7 | 2.61× faster |
| operator.xor | 3 elements | 409.1 | 156.5 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,421.5 | 9,327.0 | 2.62× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,294.2 | 10,031.8 | 2.62× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 723.4 | 275.7 | 2.62× faster |
| logical not | 3 elements | 346.8 | 132.0 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,561.5 | 2,116.5 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,500.0 | 2,093.0 | 2.63× faster |
| round.decimals | 3 elements | 2,256.2 | 858.0 | 2.63× faster |
| arcsinh | 1,024 elements | 17,013.2 | 6,469.7 | 2.63× faster |
| integer operator.equal | 3 elements, int64 | 414.5 | 157.6 | 2.63× faster |
| positive | 3 elements | 343.1 | 130.4 | 2.63× faster |
| integer operator.bitwise or | 3 elements, int64 | 411.8 | 156.4 | 2.63× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,368.5 | 518.5 | 2.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,757.0 | 2,181.0 | 2.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,156.5 | 4,981.0 | 2.64× faster |
| integer operator.greater equal | 3 elements, int64 | 418.0 | 157.9 | 2.65× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,701.0 | 1,398.0 | 2.65× faster |
| diag | 3 elements | 960.6 | 362.8 | 2.65× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,798.0 | 2,189.0 | 2.65× faster |
| Arguments: unique equal nan | 512 elements | 11,288.3 | 4,251.3 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,594.5 | 2,106.5 | 2.66× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,033.5 | 7,543.0 | 2.66× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,416.0 | 533.0 | 2.66× faster |
| bitwise invert | 3 elements | 343.9 | 129.3 | 2.66× faster |
| integer operator.not equal | 3 elements, int64 | 417.0 | 156.6 | 2.66× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,383.5 | 1,269.5 | 2.67× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 397.0 | 148.9 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,680.0 | 1,379.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 694.0 | 260.0 | 2.67× faster |
| invert | 3 elements | 344.3 | 128.8 | 2.67× faster |
| integer operator.bitwise and | 3 elements, int64 | 415.7 | 155.4 | 2.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 1,393.5 | 2.68× faster |
| integer negative | 3 elements, int64 | 344.7 | 128.7 | 2.68× faster |
| integer absolute | 3 elements, int64 | 340.3 | 126.9 | 2.68× faster |
| in-place mod | 3 elements | 961.5 | 358.5 | 2.68× faster |
| integer minimum | 3 elements, int64 | 384.7 | 143.4 | 2.68× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,237.5 | 1,206.5 | 2.68× faster |
| integer maximum | 3 elements, int64 | 384.4 | 143.2 | 2.68× faster |
| integer abs | 3 elements, int64 | 341.3 | 127.1 | 2.69× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,384.0 | 1,259.0 | 2.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,721.0 | 1,383.0 | 2.69× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 20,166.5 | 7,491.5 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,681.5 | 1,367.5 | 2.69× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,424.5 | 528.5 | 2.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,105.5 | 410.0 | 2.70× faster |
| matmul | 1,024 elements | 904.6 | 335.2 | 2.70× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,406.5 | 521.0 | 2.70× faster |
| integer positive | 3 elements, int64 | 351.7 | 130.2 | 2.70× faster |
| integer operator.less equal | 3 elements, int64 | 423.9 | 156.9 | 2.70× faster |
| count nonzero | 3 elements | 268.2 | 99.2 | 2.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,369.0 | 506.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,344.0 | 496.0 | 2.71× faster |
| operator.right shift | 3 elements | 423.3 | 156.2 | 2.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,735.0 | 1,376.5 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,368.0 | 504.0 | 2.71× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,002.7 | 737.6 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,310.5 | 482.0 | 2.72× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,232.5 | 1,188.5 | 2.72× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,379.5 | 506.5 | 2.72× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,926.7 | 1,808.4 | 2.72× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,379.0 | 505.5 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,443.5 | 1,627.0 | 2.73× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,319.5 | 483.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,381.5 | 1,237.5 | 2.73× faster |
| dot | 1,024 elements | 650.2 | 237.5 | 2.74× faster |
| frombuffer.offset | 1,024 elements | 500.0 | 182.3 | 2.74× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,322.0 | 482.0 | 2.74× faster |
| sort | 3 elements, non-monotonic | 785.7 | 286.3 | 2.74× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,397.0 | 508.5 | 2.75× faster |
| operator.left shift | 3 elements | 428.6 | 156.0 | 2.75× faster |
| column stack | 3 elements | 1,575.7 | 573.1 | 2.75× faster |
| integer operator.greater | 3 elements, int64 | 431.2 | 156.7 | 2.75× faster |
| integer operator.multiply | 3 elements, int64 | 402.9 | 146.4 | 2.75× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,463.0 | 1,620.0 | 2.75× faster |
| bitwise not | 3 elements | 355.5 | 128.9 | 2.76× faster |
| frombuffer.offset | 3 elements | 501.0 | 181.3 | 2.76× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,876.5 | 678.6 | 2.77× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,469.6 | 530.9 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,384.0 | 499.5 | 2.77× faster |
| reshape | 3 elements | 639.6 | 230.7 | 2.77× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,367.5 | 493.0 | 2.77× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,468.6 | 528.7 | 2.78× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,482.3 | 532.3 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,370.0 | 1,210.0 | 2.79× faster |
| operator.matmul | 1,024 elements | 835.1 | 299.3 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,341.0 | 480.5 | 2.79× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,826.0 | 5,308.0 | 2.79× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 571.5 | 204.6 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,384.0 | 1,568.5 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,447.5 | 1,591.0 | 2.80× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,606.5 | 5,577.0 | 2.80× faster |
| sin | 1,024 elements | 6,877.6 | 2,456.8 | 2.80× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,907.0 | 1,394.5 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,365.5 | 487.0 | 2.80× faster |
| Arguments: index range | 512 × 3, float64 | 26,958.0 | 9,608.1 | 2.81× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,417.0 | 504.5 | 2.81× faster |
| integer operator.less | 3 elements, int64 | 441.9 | 157.3 | 2.81× faster |
| integer operator.subtract | 3 elements, int64 | 408.4 | 145.1 | 2.81× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,355.0 | 1,547.0 | 2.82× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,815.6 | 643.5 | 2.82× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,383.0 | 490.0 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,808.0 | 1,343.0 | 2.84× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,188.9 | 418.5 | 2.84× faster |
| fliplr | 3 elements | 352.9 | 124.1 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,490.5 | 2,281.0 | 2.85× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,328.5 | 5,385.5 | 2.85× faster |
| inner | 1,024 elements | 823.2 | 289.2 | 2.85× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,436.5 | 504.5 | 2.85× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,905.2 | 668.6 | 2.85× faster |
| integer divide | 3 elements, int64 | 836.9 | 293.3 | 2.85× faster |
| fliplr | 1,024 elements | 351.2 | 123.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,402.5 | 490.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,399.0 | 2,235.5 | 2.86× faster |
| integer true divide | 3 elements, int64 | 840.9 | 293.4 | 2.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,732.0 | 2,694.0 | 2.87× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,538.2 | 9,224.9 | 2.88× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,408.5 | 7,429.0 | 2.88× faster |
| squared length | 1,024 elements | 670.7 | 232.6 | 2.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,740.5 | 2,682.0 | 2.89× faster |
| linspace: dtype=bool | 512 samples | 6,454.9 | 2,234.2 | 2.89× faster |
| diag | 32 elements | 1,304.0 | 451.1 | 2.89× faster |
| vstack | 3 elements | 1,732.7 | 599.4 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,659.0 | 1,265.5 | 2.89× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,749.0 | 5,099.0 | 2.89× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,308.5 | 452.0 | 2.89× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,277.0 | 439.0 | 2.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,436.0 | 493.0 | 2.91× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,724.0 | 934.0 | 2.92× faster |
| sqrt | 3 elements | 337.9 | 115.7 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,345.5 | 460.0 | 2.92× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,556.0 | 531.8 | 2.93× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,421.8 | 3,214.4 | 2.93× faster |
| stack | 1,024 elements | 2,539.4 | 865.3 | 2.93× faster |
| negative | 3 elements | 353.7 | 120.5 | 2.94× faster |
| distance | 1,024 elements | 2,446.8 | 833.0 | 2.94× faster |
| 2D vector absolute value | pre-existing rows | 351.6 | 119.7 | 2.94× faster |
| abs | 3 elements | 353.5 | 120.3 | 2.94× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,998.5 | 2,721.5 | 2.94× faster |
| array equiv | 3 elements | 1,507.9 | 513.0 | 2.94× faster |
| absolute | 3 elements | 354.1 | 120.2 | 2.95× faster |
| 3D vector absolute value | pre-existing rows | 354.5 | 120.2 | 2.95× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,215.9 | 750.6 | 2.95× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,967.5 | 7,437.5 | 2.95× faster |
| Array protocol: iter | 1,024 int64 elements | 29,214.9 | 9,891.2 | 2.95× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,392.0 | 470.5 | 2.96× faster |
| flatnonzero | 3 elements | 885.1 | 298.7 | 2.96× faster |
| integer positive | 1,024 elements, int64 | 617.1 | 208.2 | 2.96× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,644.5 | 1,566.5 | 2.96× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,386.5 | 1,479.0 | 2.97× faster |
| integer operator.negative | 3 elements, int64 | 417.4 | 140.7 | 2.97× faster |
| 3D vector unary plus | pre-existing rows | 366.1 | 123.3 | 2.97× faster |
| Output reuse: clip | 8 × 3, float64 | 1,979.7 | 666.6 | 2.97× faster |
| 2D vector unary plus | pre-existing rows | 365.8 | 123.1 | 2.97× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,488.2 | 1,844.0 | 2.98× faster |
| integer operator.positive | 3 elements, int64 | 366.5 | 123.0 | 2.98× faster |
| integer operator.invert | 3 elements, int64 | 364.9 | 122.3 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,512.5 | 1,507.0 | 2.99× faster |
| integer operator.absolute | 3 elements, int64 | 364.8 | 121.8 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,048.6 | 349.7 | 3.00× faster |
| integer operator.add | 3 elements, int64 | 438.1 | 146.1 | 3.00× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,822.7 | 4,274.4 | 3.00× faster |
| isposinf | 1,024 elements | 2,170.1 | 722.9 | 3.00× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,488.5 | 495.8 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,452.5 | 482.5 | 3.01× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,826.5 | 1,269.0 | 3.02× faster |
| broadcast arrays | 3 elements | 1,080.2 | 357.2 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,358.5 | 449.0 | 3.03× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,835.5 | 1,265.5 | 3.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,183.0 | 4,348.5 | 3.03× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,554.0 | 1,501.5 | 3.03× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,928.8 | 635.3 | 3.04× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,458.0 | 1,468.0 | 3.04× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,474.0 | 1,473.0 | 3.04× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 827.5 | 272.0 | 3.04× faster |
| broadcast arrays | 1,024 elements | 1,088.3 | 356.0 | 3.06× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,261.1 | 739.1 | 3.06× faster |
| Output reuse: radians | 512 × 3, float64 | 2,440.8 | 796.6 | 3.06× faster |
| integer operator.true divide | 3 elements, int64 | 859.7 | 279.6 | 3.07× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,949.5 | 1,283.0 | 3.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,762.0 | 1,220.5 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,363.0 | 442.0 | 3.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,052.0 | 1,314.0 | 3.08× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,241.5 | 1,690.0 | 3.10× faster |
| bool | scalar 1,024 | 259.9 | 83.7 | 3.11× faster |
| Array method: prod | 3 elements | 651.6 | 209.8 | 3.11× faster |
| arccos | 1,024 elements | 6,391.7 | 2,047.3 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,516.5 | 3,997.0 | 3.13× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,931.0 | 1,254.0 | 3.13× faster |
| bool | scalar 3 | 259.8 | 82.8 | 3.14× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,075.0 | 1,298.0 | 3.14× faster |
| in-place bitwise and | 1,024 elements | 1,245.0 | 396.0 | 3.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,823.0 | 1,215.0 | 3.15× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 364.1 | 115.4 | 3.16× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,107.0 | 1,615.5 | 3.16× faster |
| Output reuse: stack | 8 × 3, float64 | 2,249.3 | 709.8 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,858.5 | 1,217.5 | 3.17× faster |
| all | 1,024 elements | 2,047.7 | 645.6 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,358.5 | 428.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,395.0 | 439.0 | 3.18× faster |
| array equal | 3 elements | 1,261.9 | 396.8 | 3.18× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,959.2 | 615.9 | 3.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,701.5 | 3,988.0 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,415.0 | 3,579.0 | 3.19× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,135.9 | 982.7 | 3.19× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,248.0 | 1,331.0 | 3.19× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,324.0 | 414.5 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,665.0 | 3,642.0 | 3.20× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,518.0 | 1,410.5 | 3.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,436.0 | 1,384.5 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,703.5 | 3,956.0 | 3.21× faster |
| eye | 2 × 2 | 1,061.3 | 329.6 | 3.22× faster |
| trace | 32 × 32 | 1,002.9 | 311.1 | 3.22× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,550.5 | 1,411.5 | 3.22× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,262.0 | 2,252.3 | 3.22× faster |
| linspace: retstep=True | 512 samples | 5,464.5 | 1,694.8 | 3.22× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,555.5 | 1,410.5 | 3.23× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,276.5 | 704.7 | 3.23× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,167.0 | 361.0 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,889.0 | 3,677.0 | 3.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,555.0 | 1,408.5 | 3.23× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,374.5 | 425.0 | 3.23× faster |
| moveaxis | 16 × 64 | 2,041.7 | 630.4 | 3.24× faster |
| full | 1,024 elements | 966.9 | 296.9 | 3.26× faster |
| Output reuse: less | 8 × 3, float64 | 664.4 | 203.9 | 3.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,436.5 | 3,815.0 | 3.26× faster |
| cumsum | 1,024 elements | 3,887.7 | 1,191.5 | 3.26× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,586.0 | 1,403.5 | 3.27× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,325.0 | 1,323.5 | 3.27× faster |
| moveaxis | 1 × 3 | 2,062.1 | 629.2 | 3.28× faster |
| diff | 3 elements | 1,718.8 | 523.8 | 3.28× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,331.0 | 405.0 | 3.29× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,099.0 | 1,245.5 | 3.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,531.5 | 1,376.0 | 3.29× faster |
| Output reuse: fmax | 8 × 3, float64 | 687.5 | 208.2 | 3.30× faster |
| Arguments: searchsorted right | 512 elements | 989.9 | 299.7 | 3.30× faster |
| 3D vector negation | pre-existing rows | 380.0 | 114.9 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,303.5 | 1,300.0 | 3.31× faster |
| 2D vector negation | pre-existing rows | 379.8 | 114.7 | 3.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,415.0 | 426.0 | 3.32× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,314.5 | 1,297.5 | 3.33× faster |
| deg2rad | 1,024 elements | 1,808.5 | 543.6 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,117.5 | 3,335.5 | 3.33× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,198.5 | 359.5 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,409.0 | 422.5 | 3.33× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 699.7 | 209.8 | 3.34× faster |
| radians | 1,024 elements | 1,802.6 | 539.1 | 3.34× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,395.0 | 1,313.0 | 3.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,135.5 | 3,617.0 | 3.36× faster |
| Array method: min | 3 elements | 552.7 | 164.4 | 3.36× faster |
| Array method: max | 3 elements | 551.7 | 164.1 | 3.36× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,196.0 | 1,840.0 | 3.37× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 703.1 | 208.5 | 3.37× faster |
| trace | 1 × 3 | 997.3 | 294.5 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,841.0 | 3,494.0 | 3.39× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,101.5 | 3,568.5 | 3.39× faster |
| Output reuse: fmin | 8 × 3, float64 | 702.9 | 207.0 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,260.0 | 3,607.0 | 3.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,105.5 | 1,795.0 | 3.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,447.5 | 1,307.5 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,318.5 | 3,323.5 | 3.41× faster |
| Array method: any | 3 elements | 1,131.5 | 331.3 | 3.42× faster |
| tan | 1,024 elements | 8,483.2 | 2,478.9 | 3.42× faster |
| take | 3 elements | 852.3 | 249.0 | 3.42× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,405.0 | 409.5 | 3.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,079.0 | 3,228.0 | 3.43× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,914.0 | 1,140.0 | 3.43× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,090.0 | 3,518.5 | 3.44× faster |
| full like | 1,024 elements | 1,165.9 | 339.3 | 3.44× faster |
| Output reuse: not equal | 8 × 3, float64 | 671.9 | 194.2 | 3.46× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,247.5 | 1,226.0 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,491.5 | 3,315.0 | 3.47× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,562.0 | 3,908.0 | 3.47× faster |
| intp | scalar 1,024 | 290.1 | 83.5 | 3.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,491.0 | 3,882.5 | 3.47× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,037.5 | 873.9 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,300.5 | 3,241.5 | 3.49× faster |
| where(condition): 2d | 512 × 2 | 5,503.9 | 1,578.0 | 3.49× faster |
| intp | scalar 3 | 289.9 | 82.9 | 3.50× faster |
| nanmin | 1,024 elements, finite/NaN | 2,837.8 | 811.4 | 3.50× faster |
| Arguments: index range | 8 × 3, float64 | 2,172.2 | 620.9 | 3.50× faster |
| Output reuse: equal | 8 × 3, float64 | 663.6 | 189.3 | 3.51× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,072.0 | 5,999.5 | 3.51× faster |
| hstack | 1,024 elements | 1,866.8 | 531.5 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,308.5 | 3,786.0 | 3.52× faster |
| nanmax | 1,024 elements, finite/NaN | 2,854.5 | 811.0 | 3.52× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,071.1 | 872.2 | 3.52× faster |
| outer | 1,024 elements | 12,209.7 | 3,464.2 | 3.52× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,650.0 | 1,603.0 | 3.52× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,265.8 | 926.4 | 3.53× faster |
| rollaxis | 16 × 64 | 615.9 | 174.7 | 3.53× faster |
| rollaxis | 1 × 3 | 616.7 | 174.9 | 3.53× faster |
| Output reuse: greater | 8 × 3, float64 | 670.4 | 189.8 | 3.53× faster |
| eye | 32 × 32 | 1,514.0 | 428.5 | 3.53× faster |
| ix  | 1,024 elements | 1,899.3 | 536.0 | 3.54× faster |
| Array protocol: contains | 1,024 int64 elements | 1,942.0 | 548.0 | 3.54× faster |
| Output reuse: positive | 512 × 3, float64 | 1,058.1 | 297.9 | 3.55× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,247.7 | 1,758.3 | 3.55× faster |
| int64 | scalar 1,024 | 290.1 | 81.6 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,681.0 | 3,281.5 | 3.56× faster |
| ravel multi index | 3 elements | 928.4 | 260.7 | 3.56× faster |
| Output reuse: argmin | 8 × 3, float64 | 930.3 | 260.8 | 3.57× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,836.5 | 1,355.5 | 3.57× faster |
| Array method: sum | 1,024 elements | 813.1 | 227.7 | 3.57× faster |
| Output reuse: less equal | 8 × 3, float64 | 671.3 | 187.8 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,963.5 | 3,066.5 | 3.58× faster |
| Output reuse: greater equal | 8 × 3, float64 | 671.7 | 187.8 | 3.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,685.5 | 1,586.0 | 3.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,672.5 | 3,812.5 | 3.59× faster |
| Output reuse: copysign | 8 × 3, float64 | 675.3 | 188.3 | 3.59× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,541.5 | 5,997.5 | 3.59× faster |
| int64 | scalar 3 | 290.3 | 80.5 | 3.61× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,683.2 | 1,019.4 | 3.61× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,582.2 | 714.5 | 3.61× faster |
| Output reuse: argmax | 8 × 3, float64 | 930.7 | 257.5 | 3.61× faster |
| in-place bitwise or | 1,024 elements | 1,276.0 | 353.0 | 3.61× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,958.5 | 541.4 | 3.62× faster |
| integer operator.positive | 1,024 elements, int64 | 700.4 | 193.5 | 3.62× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,784.2 | 1,042.7 | 3.63× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,397.5 | 1,211.5 | 3.63× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,457.3 | 676.4 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,759.0 | 3,511.0 | 3.63× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,405.0 | 1,210.0 | 3.64× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 809.8 | 222.1 | 3.65× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,066.5 | 566.5 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,001.0 | 3,560.5 | 3.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,707.5 | 1,288.0 | 3.65× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,164.5 | 318.5 | 3.66× faster |
| rad2deg | 1,024 elements | 1,788.3 | 487.9 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,612.5 | 1,258.0 | 3.67× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 841.3 | 229.4 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,561.0 | 1,515.5 | 3.67× faster |
| cross | 1,024 × 3 | 23,723.4 | 6,460.5 | 3.67× faster |
| degrees | 1,024 elements | 1,802.2 | 488.3 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,839.0 | 2,931.0 | 3.70× faster |
| Output reuse: sum | 512 × 3, float64 | 8,831.3 | 2,387.9 | 3.70× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,136.5 | 577.5 | 3.70× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,155.5 | 582.5 | 3.70× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,231.0 | 602.5 | 3.70× faster |
| in-place bitwise xor | 1,024 elements | 1,237.5 | 333.5 | 3.71× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,856.0 | 1,038.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,814.5 | 1,025.5 | 3.72× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,943.0 | 1,058.0 | 3.73× faster |
| ix  | 3 elements | 1,932.8 | 518.5 | 3.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,959.5 | 1,061.5 | 3.73× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,277.5 | 610.5 | 3.73× faster |
| stack | 3 elements | 1,878.2 | 502.2 | 3.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,229.0 | 3,530.5 | 3.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,222.0 | 1,391.5 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,303.0 | 613.5 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.5 | 612.5 | 3.76× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,214.5 | 322.5 | 3.77× faster |
| in-place power | 3 elements | 524.0 | 139.0 | 3.77× faster |
| meshgrid | two 32-element vectors | 11,204.3 | 2,969.4 | 3.77× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,419.4 | 906.0 | 3.77× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 850.2 | 225.0 | 3.78× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,722.5 | 984.3 | 3.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,756.5 | 1,519.5 | 3.79× faster |
| expand dims | 3 elements | 1,230.2 | 324.6 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,822.0 | 1,271.0 | 3.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,021.5 | 3,431.5 | 3.79× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,289.0 | 602.5 | 3.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,515.0 | 6,977.6 | 3.80× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 852.6 | 224.1 | 3.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,678.0 | 1,229.0 | 3.81× faster |
| argwhere | 1,024 elements | 5,212.8 | 1,369.3 | 3.81× faster |
| fabs | 1,024 elements | 1,762.0 | 462.5 | 3.81× faster |
| expand dims | 1,024 elements | 1,235.9 | 324.4 | 3.81× faster |
| 2D vector addition | indexed row, tuple as left operand | 863.4 | 226.3 | 3.82× faster |
| identity | 2 × 2 | 1,362.6 | 357.0 | 3.82× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,509.5 | 1,442.5 | 3.82× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,567.5 | 410.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,159.5 | 1,346.0 | 3.83× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 860.6 | 224.5 | 3.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,345.0 | 611.5 | 3.83× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,302.0 | 599.5 | 3.84× faster |
| 3D vector addition | indexed row, tuple as left operand | 869.6 | 226.1 | 3.85× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,373.5 | 617.0 | 3.85× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,026.5 | 526.5 | 3.85× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,658.0 | 7,185.0 | 3.85× faster |
| Array protocol: iter | 3 int64 elements | 576.0 | 149.6 | 3.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,257.5 | 585.5 | 3.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,304.5 | 597.0 | 3.86× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,375.0 | 1,390.0 | 3.87× faster |
| 2D vector addition | indexed row, tuple as right operand | 860.1 | 222.4 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,377.0 | 614.0 | 3.87× faster |
| cos | 1,024 elements | 7,628.5 | 1,966.9 | 3.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,415.0 | 1,395.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,311.0 | 595.0 | 3.88× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,403.5 | 1,389.5 | 3.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,740.0 | 1,475.5 | 3.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,642.5 | 1,702.0 | 3.90× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 857.8 | 219.7 | 3.90× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 880.5 | 225.5 | 3.90× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,960.0 | 1,270.0 | 3.91× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,164.0 | 553.5 | 3.91× faster |
| 3D vector addition | indexed row, tuple as right operand | 869.8 | 222.3 | 3.91× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,673.0 | 1,447.0 | 3.92× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 844.7 | 215.4 | 3.92× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,312.0 | 7,192.0 | 3.94× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,298.5 | 583.5 | 3.94× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,379.5 | 604.0 | 3.94× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,305.0 | 585.0 | 3.94× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 854.1 | 216.4 | 3.95× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 867.7 | 219.7 | 3.95× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,072.6 | 2,550.3 | 3.95× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,199.0 | 556.5 | 3.95× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 873.4 | 220.9 | 3.95× faster |
| linspace: endpoint=False | 512 samples | 4,956.2 | 1,250.8 | 3.96× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,308.5 | 582.0 | 3.97× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 879.6 | 221.2 | 3.98× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,306.0 | 579.5 | 3.98× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,330.0 | 585.5 | 3.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,310.5 | 580.5 | 3.98× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,098.0 | 525.5 | 3.99× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,825.6 | 957.6 | 3.99× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,242.5 | 560.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,121.5 | 529.0 | 4.01× faster |
| Arguments: searchsorted right | 8 elements | 962.3 | 239.2 | 4.02× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,225.5 | 553.0 | 4.02× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,187.0 | 542.5 | 4.03× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,219.1 | 3,273.4 | 4.04× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,389.5 | 1,334.5 | 4.04× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,437.0 | 602.5 | 4.04× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,218.0 | 301.0 | 4.05× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,204.0 | 544.0 | 4.05× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,658.6 | 409.0 | 4.06× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,356.5 | 580.0 | 4.06× faster |
| identity | 32 × 32 | 1,850.2 | 455.1 | 4.07× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,474.5 | 608.0 | 4.07× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,119.0 | 520.0 | 4.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,207.0 | 540.0 | 4.09× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,393.0 | 585.5 | 4.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,457.5 | 1,335.0 | 4.09× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,146.4 | 280.4 | 4.09× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,131.9 | 276.7 | 4.09× faster |
| broadcast shapes | 3 elements | 1,122.5 | 274.2 | 4.09× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,669.8 | 406.4 | 4.11× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,071.5 | 504.0 | 4.11× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,379.0 | 578.5 | 4.11× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,360.5 | 1,301.0 | 4.12× faster |
| full like | 3 elements | 864.8 | 209.6 | 4.13× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,219.0 | 537.0 | 4.13× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,402.0 | 580.5 | 4.14× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,399.5 | 578.5 | 4.15× faster |
| broadcast shapes | 1,024 elements | 1,144.1 | 275.8 | 4.15× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,147.9 | 276.3 | 4.15× faster |
| repeat | 3 elements | 806.1 | 193.9 | 4.16× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,378.5 | 571.5 | 4.16× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,190.0 | 526.0 | 4.16× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,520.0 | 605.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,170.5 | 521.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,475.0 | 594.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,283.0 | 547.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,385.0 | 571.0 | 4.18× faster |
| positive | 1,024 elements | 856.8 | 204.8 | 4.18× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,364.5 | 565.0 | 4.18× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,262.5 | 540.5 | 4.19× faster |
| Array method: any | 1,024 elements | 1,396.3 | 333.4 | 4.19× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,498.5 | 596.5 | 4.19× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,221.0 | 530.0 | 4.19× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,246.0 | 535.5 | 4.19× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,304.0 | 1,264.5 | 4.19× faster |
| full | 3 elements | 695.4 | 165.6 | 4.20× faster |
| Output reuse: var | 512 × 3, float64 | 28,150.3 | 6,693.5 | 4.21× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,362.5 | 561.0 | 4.21× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,133.0 | 506.5 | 4.21× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,293.5 | 544.5 | 4.21× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,219.3 | 526.6 | 4.21× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,056.0 | 487.5 | 4.22× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,248.5 | 533.0 | 4.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,431.5 | 1,285.0 | 4.23× faster |
| Output reuse: std | 512 × 3, float64 | 29,409.8 | 6,939.8 | 4.24× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,337.0 | 551.0 | 4.24× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,568.0 | 1,310.5 | 4.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,132.5 | 1,206.5 | 4.25× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,889.5 | 9,611.5 | 4.25× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,647.5 | 1,326.5 | 4.26× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,308.0 | 542.0 | 4.26× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,403.5 | 1,268.5 | 4.26× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,106.5 | 494.5 | 4.26× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,229.5 | 523.0 | 4.26× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,376.5 | 1,259.0 | 4.27× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,309.0 | 539.5 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,214.0 | 517.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,259.0 | 527.5 | 4.28× faster |
| ones | 1,024 elements | 1,103.7 | 257.7 | 4.28× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,181.5 | 509.0 | 4.29× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,349.5 | 314.5 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,336.0 | 1,241.5 | 4.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,355.5 | 547.5 | 4.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,434.0 | 1,263.0 | 4.30× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,218.0 | 515.0 | 4.31× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,575.0 | 596.0 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,286.5 | 528.5 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,826.5 | 653.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,257.5 | 521.5 | 4.33× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,431.5 | 1,714.2 | 4.34× faster |
| broadcast to | 3 elements | 2,023.5 | 466.1 | 4.34× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,367.0 | 1,236.0 | 4.34× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,185.5 | 502.5 | 4.35× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,280.0 | 9,480.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,372.5 | 1,232.0 | 4.36× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,141.5 | 491.0 | 4.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,876.0 | 658.5 | 4.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,048.5 | 469.0 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,304.0 | 1,212.5 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,268.5 | 518.5 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,355.5 | 538.0 | 4.38× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,380.0 | 315.0 | 4.38× faster |
| broadcast to | 1,024 elements | 2,029.7 | 463.3 | 4.38× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,812.5 | 1,098.0 | 4.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,996.5 | 1,368.0 | 4.38× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,850.1 | 6,791.7 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,402.5 | 545.0 | 4.41× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,255.0 | 511.5 | 4.41× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,296.0 | 1,200.0 | 4.41× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,846.0 | 6,756.2 | 4.42× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,797.6 | 6,517.6 | 4.42× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,819.2 | 411.3 | 4.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,349.5 | 531.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,355.0 | 531.5 | 4.43× faster |
| Arguments: std correction | 512 × 3, float64 | 29,816.6 | 6,726.9 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,277.5 | 513.5 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,388.5 | 537.5 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,191.5 | 492.5 | 4.45× faster |
| Arguments: var correction | 512 × 3, float64 | 28,890.6 | 6,492.0 | 4.45× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,252.5 | 504.5 | 4.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,515.0 | 1,235.0 | 4.47× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,482.5 | 1,227.5 | 4.47× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,353.0 | 525.0 | 4.48× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,059.7 | 682.2 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,263.0 | 504.0 | 4.49× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,297.0 | 511.5 | 4.49× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,019.4 | 6,460.9 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,105.0 | 468.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,140.5 | 475.5 | 4.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,519.0 | 559.5 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,708.0 | 1,045.5 | 4.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,343.5 | 1,406.5 | 4.51× faster |
| vecdot | 3 elements | 698.4 | 154.6 | 4.52× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,177.5 | 482.0 | 4.52× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,688.5 | 1,037.5 | 4.52× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,462.5 | 544.5 | 4.52× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,281.0 | 503.5 | 4.53× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,858.8 | 410.0 | 4.53× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,280.5 | 503.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,355.5 | 1,181.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,535.5 | 1,219.0 | 4.54× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,462.0 | 542.0 | 4.54× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,340.5 | 1,175.0 | 4.55× faster |
| determinant | 32 × 32 | 9,635.2 | 2,118.6 | 4.55× faster |
| linalg.det | 32 × 32 | 9,682.6 | 2,125.4 | 4.56× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,145.5 | 470.5 | 4.56× faster |
| where | 3 elements | 792.4 | 173.7 | 4.56× faster |
| ones like | 1,024 elements | 1,357.5 | 297.2 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,278.5 | 498.5 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,195.0 | 480.0 | 4.57× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,795.0 | 6,287.5 | 4.58× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,459.5 | 537.0 | 4.58× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,481.0 | 541.5 | 4.58× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,208.5 | 482.0 | 4.58× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,359.5 | 514.0 | 4.59× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,527.0 | 550.0 | 4.59× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,424.0 | 527.5 | 4.60× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,286.0 | 497.0 | 4.60× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,426.0 | 527.0 | 4.60× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,243.5 | 487.0 | 4.61× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,272.5 | 493.0 | 4.61× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,206.5 | 478.5 | 4.61× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,715.5 | 6,220.5 | 4.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,470.0 | 535.0 | 4.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,400.5 | 1,384.5 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,435.5 | 526.5 | 4.63× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,934.5 | 1,065.5 | 4.63× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,686.5 | 579.8 | 4.63× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,828.3 | 392.9 | 4.65× faster |
| Array protocol: repr | 1,024 int64 elements | 29,628.0 | 6,361.9 | 4.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,303.5 | 494.0 | 4.66× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,284.0 | 489.0 | 4.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,810.4 | 601.2 | 4.67× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,471.7 | 741.1 | 4.68× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,111.4 | 2,154.2 | 4.69× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,381.0 | 506.5 | 4.70× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,236.0 | 475.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,439.0 | 518.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,548.0 | 541.0 | 4.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,971.7 | 628.5 | 4.73× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,403.0 | 508.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,342.0 | 495.0 | 4.73× faster |
| ravel multi index | 1,024 elements | 5,993.6 | 1,265.0 | 4.74× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,301.3 | 1,118.7 | 4.74× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,322.0 | 488.5 | 4.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,718.5 | 991.5 | 4.76× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,250.5 | 262.5 | 4.76× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,374.5 | 497.0 | 4.78× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 700.9 | 146.7 | 4.78× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 917.5 | 192.0 | 4.78× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 973.9 | 203.7 | 4.78× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,301.0 | 1,108.2 | 4.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,989.4 | 623.1 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,306.0 | 480.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,378.0 | 495.0 | 4.80× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,655.6 | 760.5 | 4.81× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,936.2 | 818.6 | 4.81× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,178.5 | 452.5 | 4.81× faster |
| Output reuse: mean | 512 × 3, float64 | 11,560.6 | 2,401.0 | 4.81× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,359.5 | 489.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,235.5 | 463.0 | 4.83× faster |
| 2D vector addition | existing row, tuple as right operand | 726.3 | 150.2 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,378.5 | 491.5 | 4.84× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,265.5 | 261.5 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,564.5 | 529.0 | 4.85× faster |
| 2D vector addition | existing row, tuple as left operand | 718.1 | 148.0 | 4.85× faster |
| matmul | 3 elements | 809.8 | 166.8 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,217.0 | 456.5 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,406.5 | 495.0 | 4.86× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 945.0 | 194.0 | 4.87× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,268.0 | 463.5 | 4.89× faster |
| 2D vector subtraction | existing row, tuple as right operand | 711.1 | 145.3 | 4.89× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,610.2 | 532.5 | 4.90× faster |
| unique: return index | 512 elements | 14,772.7 | 3,012.6 | 4.90× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,469.5 | 503.5 | 4.90× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,548.0 | 519.5 | 4.90× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,305.3 | 264.8 | 4.93× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,501.7 | 709.8 | 4.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 732.2 | 148.3 | 4.94× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,388.0 | 483.0 | 4.94× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,151.5 | 232.5 | 4.95× faster |
| outer | 3 elements | 1,747.0 | 352.7 | 4.95× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,914.5 | 991.5 | 4.96× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 735.0 | 148.1 | 4.96× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,636.1 | 530.6 | 4.97× faster |
| 2D vector subtraction | existing row, tuple as left operand | 733.0 | 147.4 | 4.97× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,139.5 | 228.5 | 4.99× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 720.7 | 144.3 | 4.99× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,906.5 | 1,982.1 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,417.5 | 482.5 | 5.01× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,881.7 | 573.1 | 5.03× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,305.5 | 1,054.0 | 5.03× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,440.0 | 484.5 | 5.04× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,169.5 | 232.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,991.5 | 990.0 | 5.04× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 709.3 | 140.1 | 5.06× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,796.5 | 947.0 | 5.06× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,189.0 | 234.5 | 5.07× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 994.5 | 196.0 | 5.07× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,283.5 | 1,829.3 | 5.07× faster |
| searchsorted | 3 elements | 853.1 | 167.8 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,232.0 | 439.0 | 5.08× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 977.5 | 192.0 | 5.09× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,187.0 | 232.5 | 5.11× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,190.5 | 233.0 | 5.11× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,192.0 | 233.0 | 5.12× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,427.5 | 474.5 | 5.12× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,316.0 | 452.5 | 5.12× faster |
| 3D vector addition | existing row, tuple as right operand | 746.2 | 145.5 | 5.13× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 766.9 | 149.4 | 5.13× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,250.0 | 242.5 | 5.15× faster |
| std | 1,024 elements | 10,984.3 | 2,127.9 | 5.16× faster |
| 3D vector addition | existing row, tuple as left operand | 771.7 | 149.4 | 5.17× faster |
| 3D vector subtraction | existing row, tuple as right operand | 741.4 | 143.4 | 5.17× faster |
| 3D vector subtraction | existing row, tuple as left operand | 766.4 | 147.9 | 5.18× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 928.5 | 179.0 | 5.19× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,262.5 | 1,014.5 | 5.19× faster |
| interp.unordered | 1,024 elements | 61,176.9 | 11,780.3 | 5.19× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 737.4 | 141.9 | 5.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,297.5 | 442.0 | 5.20× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,893.0 | 4,788.5 | 5.20× faster |
| meshgrid | two 3-element vectors | 9,848.1 | 1,894.1 | 5.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,170.5 | 225.0 | 5.20× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,618.7 | 695.1 | 5.21× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,240.0 | 238.0 | 5.21× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,174.0 | 225.0 | 5.22× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,325.5 | 445.0 | 5.23× faster |
| Array method: sum | 3 elements | 548.3 | 104.9 | 5.23× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,309.0 | 4,642.0 | 5.24× faster |
| Array method: mean | 1,024 elements | 2,305.0 | 439.8 | 5.24× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 761.7 | 145.3 | 5.24× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,505.1 | 1,044.5 | 5.27× faster |
| nansum | 1,024 elements, finite/NaN | 7,112.6 | 1,340.1 | 5.31× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 947.0 | 178.0 | 5.32× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,960.9 | 1,682.3 | 5.33× faster |
| zeros like: dtype=bool | 8 elements | 1,062.9 | 199.5 | 5.33× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,898.7 | 527.3 | 5.50× faster |
| around | 3 elements | 955.8 | 173.0 | 5.52× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,458.7 | 444.9 | 5.53× faster |
| argsort | 3 elements, non-monotonic | 1,120.8 | 202.6 | 5.53× faster |
| array | 1,024 elements | 30,327.0 | 5,375.0 | 5.64× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,173.6 | 913.3 | 5.66× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,303.0 | 8,823.5 | 5.70× faster |
| interp.periodic | 3 elements | 8,708.8 | 1,527.0 | 5.70× faster |
| argmin | 3 elements | 875.4 | 153.3 | 5.71× faster |
| argmax | 3 elements | 882.5 | 154.2 | 5.72× faster |
| zeros like: dtype=int | 8 elements | 1,061.2 | 184.8 | 5.74× faster |
| operator.matmul | 3 elements | 761.6 | 131.7 | 5.78× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,802.0 | 8,748.5 | 5.81× faster |
| zeros like: dtype=bool | 512 elements | 1,161.5 | 199.4 | 5.82× faster |
| Arguments: interp period | 8 elements | 9,515.6 | 1,633.0 | 5.83× faster |
| zeros like: dtype=float | 8 elements | 1,080.7 | 184.9 | 5.84× faster |
| Array method: all | 3 elements | 1,039.8 | 177.3 | 5.86× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,242.7 | 11,338.9 | 5.93× faster |
| isclose | 1,024 elements | 16,801.7 | 2,803.5 | 5.99× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 67,947.2 | 11,302.8 | 6.01× faster |
| zeros like: dtype=int | 512 elements | 1,324.5 | 220.2 | 6.01× faster |
| zeros like: dtype=float | 512 elements | 1,322.7 | 219.0 | 6.04× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,889.9 | 6,091.3 | 6.06× faster |
| 2D vector cross product | pre-existing rows | 444.9 | 73.3 | 6.07× faster |
| inner | 3 elements | 726.9 | 119.3 | 6.09× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,304.0 | 377.0 | 6.11× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,453.0 | 400.5 | 6.12× faster |
| Array method: mean | 3 elements | 1,884.4 | 307.4 | 6.13× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,268.3 | 693.7 | 6.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,569.5 | 577.0 | 6.19× faster |
| cumsum | 3 elements | 1,241.7 | 200.4 | 6.20× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,170.7 | 994.6 | 6.20× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,014.8 | 3,861.3 | 6.22× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,314.0 | 692.7 | 6.23× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,368.7 | 380.2 | 6.23× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,074.3 | 2,088.7 | 6.26× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,813.4 | 1,387.0 | 6.35× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,444.0 | 384.5 | 6.36× faster |
| tile | 1,024 elements | 2,821.8 | 443.7 | 6.36× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,860.0 | 596.0 | 6.48× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,683.8 | 259.7 | 6.48× faster |
| in-place bitwise and | 3 elements | 902.0 | 139.0 | 6.49× faster |
| ptp | 3 elements | 2,012.6 | 309.9 | 6.49× faster |
| ones like | 3 elements | 1,054.2 | 162.1 | 6.50× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,487.2 | 9,564.1 | 6.53× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,188.0 | 334.5 | 6.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,895.5 | 595.0 | 6.55× faster |
| hstack | 3 elements | 1,260.4 | 192.0 | 6.56× faster |
| in-place bitwise or | 3 elements | 913.5 | 139.0 | 6.57× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,609.3 | 396.9 | 6.57× faster |
| in-place left shift | 3 elements | 928.5 | 141.0 | 6.59× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,342.0 | 355.5 | 6.59× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,684.3 | 254.8 | 6.61× faster |
| in-place right shift | 3 elements | 922.5 | 139.0 | 6.64× faster |
| Output reuse: all | 512 × 3, float64 | 8,287.5 | 1,241.9 | 6.67× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,774.8 | 264.1 | 6.72× faster |
| in-place bitwise xor | 3 elements | 940.0 | 139.0 | 6.76× faster |
| sum | 1,024 elements | 1,593.0 | 234.8 | 6.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,595.5 | 1,700.5 | 6.82× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,523.6 | 660.7 | 6.85× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,375.3 | 635.7 | 6.88× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,289.0 | 331.5 | 6.90× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,081.0 | 4,196.5 | 6.93× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,179.5 | 313.5 | 6.95× faster |
| random.uniform | 3 elements | 1,681.4 | 241.7 | 6.96× faster |
| indices | 2 × 2 | 2,166.4 | 309.5 | 7.00× faster |
| Output reuse: sum | 8 × 3, float64 | 1,877.2 | 266.2 | 7.05× faster |
| Output reuse: amin | 512 × 3, float64 | 18,813.0 | 2,664.3 | 7.06× faster |
| zeros like | 1,024 elements | 1,272.5 | 178.6 | 7.12× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 69,116.1 | 9,683.5 | 7.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,253.0 | 314.5 | 7.16× faster |
| ones | 3 elements | 765.9 | 105.9 | 7.23× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,183.5 | 301.5 | 7.24× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,319.5 | 320.0 | 7.25× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,003.3 | 275.5 | 7.27× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,194.0 | 300.5 | 7.30× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,328.5 | 3,595.0 | 7.32× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,131.5 | 289.5 | 7.36× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,319.6 | 178.9 | 7.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,124.0 | 420.5 | 7.43× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,090.5 | 1,214.1 | 7.49× faster |
| Output reuse: prod | 8 × 3, float64 | 1,810.5 | 240.7 | 7.52× faster |
| isneginf | 3 elements | 1,271.4 | 168.0 | 7.57× faster |
| linspace | 1,024 elements | 5,715.1 | 752.7 | 7.59× faster |
| linspace: dtype=int64 | 8 samples | 5,913.1 | 774.8 | 7.63× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,790.4 | 626.1 | 7.65× faster |
| Output reuse: all | 8 × 3, float64 | 1,849.5 | 241.4 | 7.66× faster |
| Output reuse: amax | 8 × 3, float64 | 2,038.1 | 265.6 | 7.67× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,824.7 | 624.6 | 7.72× faster |
| Output reuse: amin | 8 × 3, float64 | 2,067.1 | 266.2 | 7.77× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,197.0 | 282.5 | 7.78× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,558.7 | 200.1 | 7.79× faster |
| Output reuse: amax | 512 × 3, float64 | 18,745.5 | 2,406.3 | 7.79× faster |
| diagflat | 32 elements | 4,118.4 | 527.4 | 7.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,414.5 | 309.0 | 7.81× faster |
| round | 3 elements | 1,021.4 | 130.7 | 7.81× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,680.2 | 214.4 | 7.84× faster |
| prod | 3 elements | 1,243.9 | 158.4 | 7.85× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,191.5 | 2,553.7 | 7.91× faster |
| 2D vector dot product | pre-existing rows | 547.9 | 69.0 | 7.94× faster |
| 3D vector dot product | pre-existing rows | 554.4 | 69.1 | 8.02× faster |
| dot | 3 elements | 555.5 | 69.2 | 8.03× faster |
| Output reuse: any | 8 × 3, float64 | 1,884.1 | 233.7 | 8.06× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,618.6 | 3,998.0 | 8.16× faster |
| zeros like | 3 elements | 934.0 | 114.3 | 8.17× faster |
| any | 3 elements | 1,755.5 | 214.7 | 8.18× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,334.3 | 7,402.4 | 8.29× faster |
| mean | 1,024 elements | 2,588.8 | 310.2 | 8.35× faster |
| Arguments: unique options | 512 elements | 32,365.6 | 3,873.1 | 8.36× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,197.5 | 1,817.0 | 8.36× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,294.0 | 274.0 | 8.37× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,587.5 | 1,860.0 | 8.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,219.5 | 1,813.0 | 8.39× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,949.5 | 1,779.5 | 8.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,919.0 | 1,767.5 | 8.44× faster |
| integer operator.matmul | 3 elements, int64 | 1,985.9 | 234.2 | 8.48× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,113.9 | 603.0 | 8.48× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,768.2 | 1,028.9 | 8.52× faster |
| clip | 3 elements | 1,894.0 | 221.9 | 8.54× faster |
| diagflat | 3 elements | 3,687.5 | 431.9 | 8.54× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,880.6 | 570.6 | 8.55× faster |
| unique: return index | 8 elements | 4,836.4 | 561.9 | 8.61× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,842.6 | 6,952.5 | 8.90× faster |
| squared length | 3 elements | 598.4 | 67.0 | 8.93× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,809.7 | 6,902.0 | 8.96× faster |
| cumprod | 3 elements | 1,238.7 | 137.3 | 9.02× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,834.2 | 202.6 | 9.05× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,163.1 | 6,865.7 | 9.05× faster |
| 3D vector squared length | pre-existing rows | 606.4 | 66.8 | 9.08× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,007.6 | 6,798.5 | 9.12× faster |
| 2D vector squared length | pre-existing rows | 609.4 | 66.7 | 9.14× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,582.9 | 173.0 | 9.15× faster |
| linalg.det | 3 × 3 | 2,439.7 | 266.1 | 9.17× faster |
| determinant | 3 × 3 | 2,447.1 | 264.8 | 9.24× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,602.0 | 2,225.0 | 9.26× faster |
| linspace: dtype=float64 | 8 samples | 5,109.1 | 549.4 | 9.30× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,532.4 | 2,192.9 | 9.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,460.9 | 2,287.1 | 9.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,218.0 | 1,621.0 | 9.39× faster |
| isposinf | 3 elements | 1,564.3 | 166.5 | 9.40× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,693.6 | 179.8 | 9.42× faster |
| Output reuse: prod | 512 × 3, float64 | 8,641.0 | 893.7 | 9.67× faster |
| linspace: dtype=bool | 8 samples | 5,592.2 | 573.8 | 9.75× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,675.5 | 171.9 | 9.75× faster |
| any | 1,024 elements | 2,098.5 | 215.2 | 9.75× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,577.1 | 6,394.2 | 9.94× faster |
| allclose | 1,024 elements | 18,410.6 | 1,815.7 | 10.14× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,219.1 | 1,968.7 | 10.27× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,827.9 | 5,427.1 | 10.66× faster |
| sum | 3 elements | 1,250.6 | 116.0 | 10.78× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,021.3 | 5,381.4 | 10.78× faster |
| amax | 3 elements | 1,250.9 | 115.7 | 10.81× faster |
| amin | 3 elements | 1,220.8 | 112.1 | 10.89× faster |
| linspace: endpoint=False | 8 samples | 4,151.8 | 381.1 | 10.89× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,947.7 | 177.1 | 11.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,589.1 | 5,498.1 | 11.02× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,822.6 | 5,335.1 | 11.03× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,663.4 | 5,454.5 | 11.12× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,139.1 | 191.8 | 11.15× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,994.1 | 268.3 | 11.16× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,085.8 | 5,283.2 | 11.18× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,042.9 | 269.5 | 11.29× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,440.1 | 5,361.1 | 11.46× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,375.6 | 5,482.1 | 11.56× faster |
| nansum | 3 elements, finite/NaN | 3,467.0 | 299.7 | 11.57× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,958.7 | 341.4 | 11.60× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,998.9 | 342.5 | 11.68× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,817.1 | 5,452.0 | 11.71× faster |
| tile | 3 elements | 2,237.5 | 191.0 | 11.71× faster |
| linspace: retstep=True | 8 samples | 4,839.3 | 409.4 | 11.82× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,017.4 | 253.9 | 11.88× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,095.2 | 5,388.8 | 11.89× faster |
| mean | 3 elements | 2,207.6 | 185.0 | 11.93× faster |
| roll | 1,024 elements | 6,181.6 | 512.2 | 12.07× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,638.3 | 1,342.3 | 12.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,583.5 | 1,013.0 | 12.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,717.5 | 1,015.0 | 12.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,223.5 | 953.5 | 12.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,490.5 | 955.0 | 13.08× faster |
| unique: axis=0, return counts | 512 × 2 | 195,980.7 | 14,936.2 | 13.12× faster |
| Output reuse: any | 512 × 3, float64 | 7,505.3 | 564.3 | 13.30× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,955.5 | 20,445.3 | 13.35× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,371.5 | 994.5 | 13.45× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,951.2 | 218.0 | 13.54× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,537.0 | 997.5 | 13.57× faster |
| argwhere | 3 elements | 1,949.1 | 143.2 | 13.61× faster |
| all | 3 elements | 1,720.1 | 126.1 | 13.64× faster |
| unique: axis=0, return index | 512 × 2 | 207,254.9 | 14,812.2 | 13.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,846.0 | 341.5 | 14.19× faster |
| 2D vector distance | pre-existing rows | 1,748.8 | 122.3 | 14.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,375.0 | 931.5 | 14.36× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,414.5 | 929.0 | 14.44× faster |
| random.randint | 3 elements | 4,250.1 | 290.4 | 14.64× faster |
| unravel index | 1,024 elements | 15,347.4 | 1,047.0 | 14.66× faster |
| linalg.norm | 3 elements | 1,153.1 | 78.6 | 14.67× faster |
| 3D vector squared distance | pre-existing rows | 1,139.1 | 77.0 | 14.79× faster |
| 3D vector length (norm) | pre-existing rows | 1,163.7 | 78.6 | 14.81× faster |
| 3D vector distance | pre-existing rows | 1,774.9 | 119.4 | 14.87× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,672.4 | 15,324.9 | 14.99× faster |
| 2D vector length (norm) | pre-existing rows | 1,168.4 | 77.6 | 15.06× faster |
| distance | 3 elements | 1,798.6 | 119.4 | 15.06× faster |
| squared distance | 3 elements | 1,144.5 | 75.5 | 15.16× faster |
| Output reuse: mean | 8 × 3, float64 | 4,079.7 | 268.0 | 15.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,692.0 | 308.0 | 15.23× faster |
| 2D vector squared distance | pre-existing rows | 1,135.3 | 73.8 | 15.38× faster |
| roll | 3 elements | 5,595.6 | 361.4 | 15.48× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,586.3 | 164.2 | 15.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,910.0 | 751.5 | 15.85× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,728.0 | 736.5 | 15.92× faster |
| normalize | 3 elements | 1,923.2 | 118.3 | 16.26× faster |
| 3D vector normalization | pre-existing rows | 1,958.1 | 118.1 | 16.58× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,769.0 | 703.0 | 16.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,883.0 | 765.5 | 16.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,060.5 | 715.0 | 16.87× faster |
| 2D vector normalization | pre-existing rows | 2,001.5 | 116.9 | 17.12× faster |
| Output reuse: var | 8 × 3, float64 | 9,653.9 | 559.9 | 17.24× faster |
| nanmax | 3 elements, finite/NaN | 2,421.9 | 137.0 | 17.68× faster |
| nanmin | 3 elements, finite/NaN | 2,441.2 | 137.9 | 17.70× faster |
| linspace | 3 elements | 4,471.8 | 252.3 | 17.72× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,842.5 | 724.0 | 17.74× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,290.4 | 184.5 | 17.83× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,849.2 | 266.6 | 18.19× faster |
| unique: return counts | 8 elements | 9,200.5 | 505.2 | 18.21× faster |
| Output reuse: std | 8 × 3, float64 | 10,330.3 | 566.0 | 18.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,561.0 | 687.5 | 18.27× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,765.5 | 693.5 | 18.41× faster |
| Arguments: unique equal nan | 8 elements | 9,053.1 | 491.1 | 18.43× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,215.8 | 818.7 | 18.59× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,070.7 | 473.6 | 21.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,027.5 | 504.5 | 21.86× faster |
| Arguments: var correction | 8 × 3, float64 | 9,993.4 | 443.3 | 22.54× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,584.4 | 461.2 | 22.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,001.5 | 476.5 | 23.09× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,941.7 | 816.1 | 23.21× faster |
| Array protocol: contains | 3 int64 elements | 1,515.3 | 65.1 | 23.28× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,646.0 | 498.5 | 23.36× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,042.4 | 421.1 | 23.85× faster |
| Arguments: std correction | 8 × 3, float64 | 10,442.2 | 430.0 | 24.28× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,560.3 | 425.7 | 24.81× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,463.0 | 462.0 | 24.81× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,066.5 | 522.5 | 25.01× faster |
| Arguments: unique options | 8 elements | 18,933.2 | 748.8 | 25.28× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,252.5 | 519.0 | 25.53× faster |
| isclose | 3 elements | 13,013.5 | 501.4 | 25.95× faster |
| unique | 3 elements | 7,327.0 | 266.3 | 27.51× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,635.0 | 530.5 | 27.59× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,765.5 | 524.5 | 28.15× faster |
| std | 3 elements | 9,273.3 | 280.6 | 33.05× faster |
| allclose | 3 elements | 14,556.6 | 350.4 | 41.54× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,304.1 | 941.8 | 44.92× faster |
| unique: axis=0, return index | 8 × 2 | 32,771.7 | 656.3 | 49.93× faster |
| unique: axis=0, return counts | 8 × 2 | 39,105.7 | 678.1 | 57.67× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,216.9 | 872.7 | 59.83× faster |
| cross | 3 elements | 15,233.2 | 128.2 | 118.82× faster |
| 3D vector cross product | pre-existing rows | 15,153.4 | 125.8 | 120.46× faster |
| Array protocol: repr | 3 int64 elements | 19,600.7 | 103.9 | 188.65× faster |
| coplanar | 4 points | 19,820.3 | 70.6 | 280.74× faster |
| coplanar | 1,024 points | 1,070,201.5 | 1,695.8 | 631.09× faster |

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

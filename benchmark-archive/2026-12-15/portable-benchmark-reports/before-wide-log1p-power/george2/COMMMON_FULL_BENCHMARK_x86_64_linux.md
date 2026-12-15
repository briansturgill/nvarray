# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 12:22 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1863/1997**
Median nvarray vs NumPy: **2.46× faster** · Average nvarray vs NumPy: **4.21× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| fmax **NumPy wins** | 1,024 elements | 798.9 | 2,688.0 | 3.36× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 749.0 | 2,496.1 | 3.33× slower |
| floor **NumPy wins** | 1,024 elements | 616.2 | 1,946.0 | 3.16× slower |
| rint **NumPy wins** | 1,024 elements | 644.0 | 1,964.7 | 3.05× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 762.8 | 2,238.2 | 2.93× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 771.0 | 2,230.2 | 2.89× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 782.8 | 2,048.0 | 2.62× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,377.0 | 3,298.4 | 2.40× slower |
| ceil **NumPy wins** | 1,024 elements | 620.2 | 1,485.1 | 2.39× slower |
| trunc **NumPy wins** | 1,024 elements | 635.4 | 1,448.1 | 2.28× slower |
| right shift **NumPy wins** | 1,024 elements | 811.3 | 1,705.7 | 2.10× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,182.0 | 8,470.0 | 2.03× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,310.0 | 8,618.0 | 2.00× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,192.9 | 12,329.2 | 1.99× slower |
| fmin.different **NumPy wins** | 1,024 elements | 739.9 | 1,461.9 | 1.98× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 866.1 | 1,683.3 | 1.94× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,718.0 | 3,336.0 | 1.94× slower |
| divide **NumPy wins** | 1,024 elements | 962.0 | 1,741.7 | 1.81× slower |
| true divide **NumPy wins** | 1,024 elements | 963.3 | 1,741.9 | 1.81× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,811.5 | 8,553.0 | 1.78× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,897.5 | 8,609.5 | 1.76× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,631.8 | 2,829.7 | 1.73× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,739.6 | 4,749.5 | 1.73× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,414.6 | 2,251.5 | 1.59× slower |
| sign **NumPy wins** | 1,024 elements | 1,187.3 | 1,859.7 | 1.57× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,447.1 | 2,249.7 | 1.55× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 628.9 | 971.1 | 1.54× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,601.0 | 2,454.7 | 1.53× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,909.9 | 5,990.7 | 1.53× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,399.5 | 2,115.1 | 1.51× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,400.6 | 2,114.4 | 1.51× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,156.3 | 4,742.1 | 1.50× slower |
| Array method: min **NumPy wins** | 1,024 elements | 726.0 | 1,086.3 | 1.50× slower |
| Array method: max **NumPy wins** | 1,024 elements | 726.9 | 1,086.0 | 1.49× slower |
| round **NumPy wins** | 1,024 elements | 1,275.3 | 1,875.8 | 1.47× slower |
| random.uniform **NumPy wins** | 1,024 elements | 8,524.3 | 12,436.2 | 1.46× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,251.0 | 6,200.0 | 1.46× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,204.5 | 6,128.5 | 1.46× slower |
| around **NumPy wins** | 1,024 elements | 1,371.0 | 1,956.9 | 1.43× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 1,156.5 | 1,642.0 | 1.42× slower |
| floor divide **NumPy wins** | 3 elements | 402.4 | 569.4 | 1.42× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 834.0 | 1,179.2 | 1.41× slower |
| minimum **NumPy wins** | 1,024 elements | 748.4 | 1,053.5 | 1.41× slower |
| maximum **NumPy wins** | 1,024 elements | 747.6 | 1,051.1 | 1.41× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 663.9 | 931.6 | 1.40× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,066.4 | 2,888.5 | 1.40× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 833.0 | 1,159.0 | 1.39× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,227.9 | 12,605.0 | 1.37× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,166.1 | 1,588.5 | 1.36× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,071.0 | 2,802.0 | 1.35× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 715.2 | 961.0 | 1.34× slower |
| equal **NumPy wins** | 1,024 elements | 568.0 | 741.3 | 1.31× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,196.9 | 8,040.3 | 1.30× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,591.3 | 4,592.5 | 1.28× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,815.7 | 18,908.5 | 1.28× slower |
| not equal **NumPy wins** | 1,024 elements | 586.2 | 748.0 | 1.28× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,853.5 | 6,178.0 | 1.27× slower |
| arctan **NumPy wins** | 1,024 elements | 6,210.4 | 7,840.6 | 1.26× slower |
| isnan **NumPy wins** | 1,024 elements | 565.1 | 713.0 | 1.26× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,914.5 | 6,175.0 | 1.26× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,608.4 | 4,524.0 | 1.25× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,090.0 | 7,574.0 | 1.24× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,090.5 | 7,533.5 | 1.24× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, contiguous | 4,352.0 | 5,282.5 | 1.21× slower |
| greater **NumPy wins** | 1,024 elements | 573.4 | 693.0 | 1.21× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,913.0 | 10,759.5 | 1.21× slower |
| logical or **NumPy wins** | 1,024 elements | 1,635.5 | 1,935.5 | 1.18× slower |
| vecdot **NumPy wins** | 1,024 elements | 802.9 | 943.9 | 1.18× slower |
| less equal **NumPy wins** | 1,024 elements | 571.4 | 665.9 | 1.17× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,496.9 | 1,743.0 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,398.5 | 21,391.5 | 1.16× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 835.0 | 967.2 | 1.16× slower |
| sqrt out **NumPy wins** | 512 elements | 781.0 | 904.0 | 1.16× slower |
| isfinite **NumPy wins** | 1,024 elements | 619.6 | 716.6 | 1.16× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,565.0 | 5,265.5 | 1.15× slower |
| left shift **NumPy wins** | 1,024 elements | 696.8 | 802.2 | 1.15× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,625.0 | 5,295.0 | 1.14× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,699.0 | 5,375.0 | 1.14× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 25,116.0 | 28,704.0 | 1.14× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,875.0 | 20,411.0 | 1.14× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,624.6 | 1,852.9 | 1.14× slower |
| greater equal **NumPy wins** | 1,024 elements | 589.8 | 672.1 | 1.14× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,653.8 | 25,790.5 | 1.14× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,665.5 | 5,310.5 | 1.14× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,235.8 | 1,402.2 | 1.13× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,061.5 | 20,402.0 | 1.13× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,975.5 | 19,088.5 | 1.12× slower |
| isinf **NumPy wins** | 1,024 elements | 607.1 | 681.5 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,101.5 | 21,413.0 | 1.12× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 857.2 | 960.6 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,017.5 | 19,046.0 | 1.12× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 844.1 | 938.6 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,040.5 | 18,775.0 | 1.10× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,020.5 | 18,746.5 | 1.10× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,050.5 | 20,970.5 | 1.10× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,067.5 | 20,971.0 | 1.10× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,542.9 | 2,786.2 | 1.10× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 62,979.3 | 68,973.5 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,619.5 | 21,475.5 | 1.09× slower |
| less **NumPy wins** | 1,024 elements | 630.2 | 689.8 | 1.09× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,635.7 | 14,787.3 | 1.08× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 619.3 | 669.1 | 1.08× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,014.9 | 68,926.1 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,808.5 | 21,313.0 | 1.08× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, reversed | 4,951.0 | 5,323.5 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,900.0 | 19,179.5 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,959.0 | 19,146.0 | 1.07× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,103.0 | 12,846.5 | 1.06× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,582.0 | 10,170.2 | 1.06× slower |
| fmin **NumPy wins** | 1,024 elements | 1,426.3 | 1,510.7 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.2 | 87.7 | 1.05× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,274.0 | 19,220.5 | 1.05× slower |
| logical and **NumPy wins** | 1,024 elements | 1,640.6 | 1,725.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.5 | 87.6 | 1.05× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,591.0 | 19,486.5 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 82.3 | 86.1 | 1.05× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,085.5 | 5,305.5 | 1.04× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,708.5 | 19,498.5 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 83.1 | 86.6 | 1.04× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 962.0 | 1,000.5 | 1.04× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 642.9 | 664.7 | 1.03× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,286.5 | 18,848.5 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,205.0 | 5,339.5 | 1.03× slower |
| 2D logical or with broadcast output **NumPy wins** | 512 × 3, int64/int64, contiguous | 3,766.0 | 3,844.0 | 1.02× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,270.0 | 5,340.0 | 1.01× slower |
| logical not **NumPy wins** | 1,024 elements | 1,083.8 | 1,098.0 | 1.01× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,283.0 | 69,025.1 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 16,985.7 | 17,144.3 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 16,999.9 | 17,139.8 | 1.01× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,259.5 | 5,298.0 | 1.01× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 790.3 | 794.4 | 1.01× slower |
| 2D arcsin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 970.5 | 973.0 | 1.00× slower |
| mean function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,877.8 | 68,987.2 | 1.00× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 22,034.0 | 22,044.5 | 1.00× slower |
| argmin | 1,024 elements | 1,170.9 | 1,169.4 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 46.9 | 46.8 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 47.2 | 47.0 | 1.00× faster |
| argmax | 1,024 elements | 1,177.4 | 1,170.5 | 1.01× faster |
| integer operator.equal | 1,024 elements, int64 | 663.0 | 658.9 | 1.01× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,105.8 | 1,096.7 | 1.01× faster |
| integer greater | 1,024 elements, int64 | 676.5 | 667.7 | 1.01× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,818.5 | 21,442.0 | 1.02× faster |
| integer operator.not equal | 1,024 elements, int64 | 675.3 | 657.8 | 1.03× faster |
| Array method: astype | 1,024 elements | 783.9 | 760.1 | 1.03× faster |
| integer less | 1,024 elements, int64 | 688.2 | 665.9 | 1.03× faster |
| log | 1,024 elements | 6,064.2 | 5,859.3 | 1.03× faster |
| integer remainder | 1,024 elements, int64 | 8,413.0 | 8,107.0 | 1.04× faster |
| integer less equal | 1,024 elements, int64 | 692.2 | 666.0 | 1.04× faster |
| unique | 1,024 elements | 10,091.2 | 9,678.6 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,907.2 | 60,307.2 | 1.04× faster |
| integer greater equal | 1,024 elements, int64 | 696.3 | 667.4 | 1.04× faster |
| Output reuse: log | 512 × 3, float64 | 8,831.8 | 8,464.7 | 1.04× faster |
| integer mod | 1,024 elements, int64 | 8,470.0 | 8,107.9 | 1.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,463.0 | 8,098.9 | 1.04× faster |
| linalg.norm | 1,024 elements | 1,164.2 | 1,107.2 | 1.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,280.0 | 5,009.5 | 1.05× faster |
| divmod | 1,024 elements | 11,559.4 | 10,861.9 | 1.06× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,084.0 | 1,016.0 | 1.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,310.0 | 4,976.5 | 1.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,318.5 | 4,982.0 | 1.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,372.5 | 5,018.5 | 1.07× faster |
| in-place mod | 1,024 elements | 9,044.5 | 8,415.0 | 1.07× faster |
| Output reuse: greater equal | 512 × 3, float64 | 830.8 | 771.3 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 284.9 | 262.8 | 1.08× faster |
| Output reuse: arctan | 8 × 3, float64 | 517.9 | 477.5 | 1.08× faster |
| integer operator.less | 1,024 elements, int64 | 718.0 | 659.6 | 1.09× faster |
| normalize | 1,024 elements | 2,736.7 | 2,508.4 | 1.09× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,365.7 | 2,166.5 | 1.09× faster |
| pow | 3 elements | 410.9 | 375.9 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,588.0 | 64,539.2 | 1.09× faster |
| integer operator.greater | 1,024 elements, int64 | 720.9 | 658.9 | 1.09× faster |
| Array method: tolist | 1,024 elements | 13,915.1 | 12,708.5 | 1.09× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,288.1 | 2,086.7 | 1.10× faster |
| Output reuse: square | 512 × 3, float64 | 762.5 | 695.0 | 1.10× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,573.5 | 3,255.0 | 1.10× faster |
| square | 1,024 elements | 616.3 | 561.3 | 1.10× faster |
| integer operator.greater equal | 1,024 elements, int64 | 724.6 | 659.0 | 1.10× faster |
| power | 3 elements | 414.2 | 376.6 | 1.10× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,607.5 | 3,278.4 | 1.10× faster |
| integer operator.less equal | 1,024 elements, int64 | 726.7 | 658.8 | 1.10× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,609.7 | 15,963.2 | 1.10× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 930.5 | 840.5 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.2 | 127.5 | 1.11× faster |
| Array method: tolist | 3 elements | 124.7 | 111.7 | 1.12× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,247.2 | 1,116.7 | 1.12× faster |
| mod | 1,024 elements | 8,084.7 | 7,237.8 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.4 | 121.8 | 1.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,463.5 | 7,526.0 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 140.3 | 124.7 | 1.13× faster |
| Output reuse: log | 8 × 3, float64 | 510.2 | 452.1 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.7 | 121.1 | 1.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,562.0 | 7,559.0 | 1.13× faster |
| ptp | 1,024 elements | 2,469.4 | 2,173.5 | 1.14× faster |
| Array method: transpose | 3 elements | 233.3 | 204.7 | 1.14× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,129.5 | 991.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 234.8 | 206.0 | 1.14× faster |
| Output reuse: arcsin | 8 × 3, float64 | 530.9 | 465.4 | 1.14× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.9 | 500.4 | 1.14× faster |
| arctan2 | 1,024 elements | 16,695.3 | 14,631.6 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 122.0 | 1.15× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,063.0 | 924.5 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 180.2 | 156.5 | 1.15× faster |
| mod | 3 elements | 389.2 | 337.5 | 1.15× faster |
| log1p | 1,024 elements | 8,377.8 | 7,256.2 | 1.15× faster |
| remainder | 3 elements | 389.4 | 337.2 | 1.15× faster |
| bincount | 1,024 elements | 1,300.1 | 1,125.6 | 1.16× faster |
| Output reuse: degrees | 8 × 3, float64 | 401.9 | 347.1 | 1.16× faster |
| Output reuse: signbit | 512 × 3, float64 | 610.4 | 526.7 | 1.16× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 903.0 | 779.0 | 1.16× faster |
| remainder | 1,024 elements | 8,442.5 | 7,255.6 | 1.16× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 974.0 | 837.0 | 1.16× faster |
| Array method: tobytes | 1,024 elements | 217.2 | 186.6 | 1.16× faster |
| integer minimum | 1,024 elements, int64 | 647.8 | 556.1 | 1.16× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,553.4 | 15,818.6 | 1.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,737.5 | 3,176.5 | 1.18× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 481.0 | 408.7 | 1.18× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,365.7 | 1,159.9 | 1.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,574.5 | 3,876.0 | 1.18× faster |
| trunc | 3 elements | 373.4 | 315.1 | 1.19× faster |
| exp | 1,024 elements | 5,977.7 | 5,034.6 | 1.19× faster |
| Output reuse: trunc | 8 × 3, float64 | 389.4 | 327.6 | 1.19× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,559.4 | 2,145.9 | 1.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,699.5 | 3,094.0 | 1.20× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,930.5 | 14,132.0 | 1.20× faster |
| Output reuse: log10 | 8 × 3, float64 | 592.9 | 492.8 | 1.20× faster |
| integer divmod | 1,024 elements, int64 | 10,068.6 | 8,363.1 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,685.5 | 3,060.0 | 1.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,786.0 | 3,130.0 | 1.21× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,491.5 | 2,885.5 | 1.21× faster |
| square | 3 elements | 370.9 | 305.9 | 1.21× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,170.7 | 1,788.0 | 1.21× faster |
| Output reuse: log2 | 8 × 3, float64 | 538.4 | 443.2 | 1.21× faster |
| operator.divmod | 1,024 elements | 10,210.6 | 8,386.3 | 1.22× faster |
| Output reuse: exp | 8 × 3, float64 | 508.1 | 416.8 | 1.22× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,054.7 | 16,426.7 | 1.22× faster |
| log2 | 1,024 elements | 7,402.7 | 6,050.7 | 1.22× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,243.2 | 1,831.3 | 1.22× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,214.5 | 2,622.5 | 1.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,794.5 | 2,277.0 | 1.23× faster |
| integer maximum | 1,024 elements, int64 | 652.6 | 531.1 | 1.23× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,403.7 | 1,141.8 | 1.23× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,870.7 | 10,459.2 | 1.23× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,044.0 | 845.0 | 1.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,842.0 | 3,101.0 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,330.5 | 5,102.0 | 1.24× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,432.0 | 14,017.5 | 1.24× faster |
| Output reuse: square | 8 × 3, float64 | 387.7 | 311.3 | 1.25× faster |
| Arguments: bincount weights | 512 elements | 1,011.3 | 810.4 | 1.25× faster |
| arccos | 1,024 elements | 6,394.5 | 5,098.3 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,398.5 | 5,086.0 | 1.26× faster |
| Array method: tobytes | 3 elements | 111.8 | 88.8 | 1.26× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,149.3 | 51,720.4 | 1.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,358.5 | 5,044.5 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,616.4 | 9,993.6 | 1.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,350.0 | 5,016.0 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,570.2 | 9,865.2 | 1.27× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,824.5 | 8,483.0 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,741.5 | 2,927.0 | 1.28× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,299.0 | 2,580.5 | 1.28× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,334.4 | 1,041.4 | 1.28× faster |
| count nonzero | 1,024 elements | 780.7 | 609.1 | 1.28× faster |
| bitwise and | 1,024 elements | 705.6 | 550.3 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,152.7 | 45,256.2 | 1.28× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 996.5 | 775.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,673.0 | 2,852.0 | 1.29× faster |
| Arguments: astype dtype | 8 × 3, float64 | 347.8 | 268.1 | 1.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,870.0 | 16,067.0 | 1.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,815.0 | 2,166.5 | 1.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,607.5 | 1,235.0 | 1.30× faster |
| Output reuse: exp | 512 × 3, float64 | 8,716.5 | 6,696.0 | 1.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,772.5 | 2,898.0 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,684.1 | 9,738.8 | 1.30× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,002.6 | 2,303.0 | 1.30× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,322.0 | 1,004.0 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,789.0 | 15,787.0 | 1.32× faster |
| Output reuse: expm1 | 8 × 3, float64 | 553.5 | 416.4 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,273.5 | 6,205.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.0 | 117.6 | 1.34× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,470.0 | 2,596.5 | 1.34× faster |
| signbit | 1,024 elements | 534.8 | 398.9 | 1.34× faster |
| floor divide | 1,024 elements | 10,652.5 | 7,904.4 | 1.35× faster |
| Output reuse: power | 8 × 3, float64 | 1,049.0 | 776.6 | 1.35× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,949.0 | 14,759.0 | 1.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,720.0 | 15,314.0 | 1.35× faster |
| Output reuse: divide | 512 × 3, float64 | 1,461.1 | 1,077.4 | 1.36× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,262.0 | 930.5 | 1.36× faster |
| Array method: reshape | 1,024 elements | 210.0 | 154.6 | 1.36× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,408.3 | 1,036.7 | 1.36× faster |
| integer abs | 1,024 elements, int64 | 609.9 | 448.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,249.0 | 6,059.0 | 1.36× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 505.4 | 370.6 | 1.36× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.2 | 115.7 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,506.5 | 6,211.5 | 1.37× faster |
| integer absolute | 1,024 elements, int64 | 613.6 | 448.0 | 1.37× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,840.5 | 2,803.0 | 1.37× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,593.0 | 15,724.0 | 1.37× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 379.4 | 275.5 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,230.5 | 15,416.0 | 1.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,039.5 | 2,921.0 | 1.38× faster |
| Output reuse: tan | 512 × 3, float64 | 11,134.8 | 8,047.1 | 1.38× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,744.5 | 15,705.0 | 1.38× faster |
| Array method: ravel | 1,024 elements | 138.4 | 99.9 | 1.39× faster |
| subtract | 1,024 elements | 788.6 | 568.6 | 1.39× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,880.1 | 1,353.7 | 1.39× faster |
| Arguments: take clip | 512 × 3, float64 | 2,433.7 | 1,751.7 | 1.39× faster |
| random.randint | 1,024 elements | 11,397.9 | 8,191.9 | 1.39× faster |
| integer floor divide | 1,024 elements, int64 | 8,294.4 | 5,956.1 | 1.39× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,626.5 | 2,602.0 | 1.39× faster |
| Array method: all | 1,024 elements | 1,295.6 | 928.8 | 1.39× faster |
| amax | 1,024 elements | 1,453.5 | 1,037.9 | 1.40× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,735.0 | 14,081.5 | 1.40× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,947.5 | 2,814.5 | 1.40× faster |
| hypot | 1,024 elements | 9,145.4 | 6,517.9 | 1.40× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,475.3 | 1,051.3 | 1.40× faster |
| amin | 1,024 elements | 1,454.4 | 1,035.1 | 1.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,455.0 | 6,009.5 | 1.41× faster |
| integer negative | 1,024 elements, int64 | 520.5 | 369.6 | 1.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,978.0 | 6,345.5 | 1.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,795.0 | 6,213.5 | 1.42× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,376.5 | 971.0 | 1.42× faster |
| operator.floordiv | 1,024 elements | 8,425.3 | 5,939.1 | 1.42× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,078.6 | 759.9 | 1.42× faster |
| Array method: prod | 1,024 elements | 1,708.5 | 1,200.9 | 1.42× faster |
| random.seed | seed value | 1,386.1 | 974.0 | 1.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,037.0 | 2,131.0 | 1.43× faster |
| squeeze | 1 × 3 | 289.0 | 202.6 | 1.43× faster |
| expm1 | 1,024 elements | 7,438.7 | 5,212.2 | 1.43× faster |
| Output reuse: sin | 512 × 3, float64 | 10,388.8 | 7,273.3 | 1.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,098.5 | 2,851.5 | 1.44× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 776.7 | 539.5 | 1.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,163.5 | 11,915.0 | 1.44× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,742.5 | 14,371.5 | 1.44× faster |
| Array method: ravel | 3 elements | 141.9 | 98.2 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,076.5 | 2,125.5 | 1.45× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,016.1 | 700.0 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,443.5 | 994.0 | 1.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,373.5 | 11,960.5 | 1.45× faster |
| frombuffer.writable | 3 elements | 239.1 | 164.1 | 1.46× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,190.5 | 815.9 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,231.5 | 2,898.0 | 1.46× faster |
| float64 | scalar 3 | 132.2 | 90.4 | 1.46× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,634.5 | 2,485.0 | 1.46× faster |
| take | 1,024 elements | 2,278.1 | 1,556.5 | 1.46× faster |
| atleast 1d | 1,024 elements | 246.2 | 168.1 | 1.46× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,875.0 | 2,645.0 | 1.47× faster |
| log10 | 1,024 elements | 9,376.0 | 6,376.4 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,748.0 | 2,545.5 | 1.47× faster |
| float64 | scalar 1,024 | 132.4 | 89.9 | 1.47× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,483.5 | 3,034.5 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,780.5 | 3,235.0 | 1.48× faster |
| integer multiply | 1,024 elements, int64 | 786.7 | 532.3 | 1.48× faster |
| frombuffer.writable | 1,024 elements | 242.9 | 164.3 | 1.48× faster |
| atleast 1d | 3 elements | 245.6 | 166.0 | 1.48× faster |
| Output reuse: floor divide | 8 × 3, float64 | 855.3 | 577.8 | 1.48× faster |
| Output reuse: invert | 512 × 3, int64 | 658.3 | 444.4 | 1.48× faster |
| interp | 1,024 elements | 7,357.4 | 4,960.1 | 1.48× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,211.2 | 813.2 | 1.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,733.5 | 3,175.0 | 1.49× faster |
| concatenate | 3 elements | 579.0 | 387.9 | 1.49× faster |
| Array method: reshape | 3 elements | 206.5 | 138.2 | 1.49× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,795.5 | 2,538.5 | 1.50× faster |
| sin | 1,024 elements | 6,873.4 | 4,596.3 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,773.0 | 4,522.5 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,616.5 | 3,078.0 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,807.5 | 4,522.5 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,647.5 | 3,087.5 | 1.51× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,577.4 | 7,690.9 | 1.51× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,134.0 | 14,031.5 | 1.51× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 824.3 | 547.0 | 1.51× faster |
| integer operator.absolute | 1,024 elements, int64 | 669.2 | 443.6 | 1.51× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,818.0 | 2,529.5 | 1.51× faster |
| integer true divide | 1,024 elements, int64 | 2,339.4 | 1,549.5 | 1.51× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,501.0 | 992.0 | 1.51× faster |
| Arguments: take clip | 8 × 3, float64 | 1,006.4 | 663.8 | 1.52× faster |
| Output reuse: sinh | 8 × 3, float64 | 704.9 | 464.7 | 1.52× faster |
| integer divide | 1,024 elements, int64 | 2,351.6 | 1,549.3 | 1.52× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,475.9 | 16,752.2 | 1.52× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,420.0 | 933.5 | 1.52× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,476.5 | 968.5 | 1.52× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,432.9 | 16,668.3 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,039.0 | 14,440.5 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,863.5 | 3,184.0 | 1.53× faster |
| clip | 1,024 elements | 2,260.0 | 1,477.1 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,322.2 | 3,467.2 | 1.54× faster |
| Arguments: fromiter count | 512 Python integers | 10,343.1 | 6,732.0 | 1.54× faster |
| fromiter | 1,024 elements | 19,972.3 | 12,998.4 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,483.0 | 11,366.0 | 1.54× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,029.7 | 16,908.4 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,913.0 | 4,476.0 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,920.0 | 11,600.5 | 1.54× faster |
| frombuffer | 3 elements | 252.0 | 163.0 | 1.55× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,818.5 | 3,114.5 | 1.55× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,479.5 | 13,859.0 | 1.55× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,458.5 | 941.0 | 1.55× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.5 | 2,580.5 | 1.55× faster |
| divmod | 3 elements | 954.9 | 615.9 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,440.0 | 927.5 | 1.55× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,279.5 | 824.0 | 1.55× faster |
| sin out | 512 elements | 3,986.2 | 2,563.9 | 1.55× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,003.6 | 645.5 | 1.55× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,685.8 | 8,798.6 | 1.56× faster |
| frombuffer | 1,024 elements | 253.6 | 162.6 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,556.5 | 2,918.0 | 1.56× faster |
| concatenate | 1,024 elements | 1,037.7 | 664.1 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,754.5 | 13,921.5 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,414.5 | 904.0 | 1.56× faster |
| Output reuse: negative | 512 × 3, float64 | 694.7 | 443.7 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,320.0 | 12,338.0 | 1.57× faster |
| add | 1,024 elements | 813.1 | 518.7 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,464.0 | 2,847.5 | 1.57× faster |
| multiply | 1,024 elements | 885.8 | 564.9 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,413.5 | 901.0 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,582.0 | 11,812.0 | 1.57× faster |
| integer operator.negative | 1,024 elements, int64 | 577.8 | 366.9 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,400.5 | 2,793.5 | 1.58× faster |
| Output reuse: remainder | 8 × 3, float64 | 831.9 | 528.1 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,110.5 | 12,121.5 | 1.58× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,016.2 | 644.4 | 1.58× faster |
| tan | 1,024 elements | 8,160.0 | 5,173.5 | 1.58× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,064.3 | 674.0 | 1.58× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,047.5 | 13,328.0 | 1.58× faster |
| zeros | 3 elements | 169.6 | 107.3 | 1.58× faster |
| Output reuse: logical not | 8 × 3, float64 | 403.0 | 254.8 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,111.0 | 2,599.0 | 1.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,449.1 | 1,546.8 | 1.58× faster |
| Output reuse: abs | 512 × 3, float64 | 778.6 | 491.5 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,681.5 | 11,752.5 | 1.59× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,536.0 | 965.5 | 1.59× faster |
| flip | 1,024 elements | 413.5 | 259.9 | 1.59× faster |
| bitwise xor | 3 elements | 376.3 | 236.1 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,186.0 | 2,626.0 | 1.59× faster |
| Output reuse: cos | 512 × 3, float64 | 10,701.6 | 6,703.4 | 1.60× faster |
| flip | 3 elements | 415.2 | 260.0 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 391.5 | 245.0 | 1.60× faster |
| iterable | 3 elements | 132.5 | 82.9 | 1.60× faster |
| Output reuse: add | 512 × 3, float64 | 1,014.5 | 630.2 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,575.5 | 2,837.0 | 1.61× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,563.0 | 969.0 | 1.61× faster |
| where(condition): 1d | 8 elements | 374.4 | 232.0 | 1.61× faster |
| Arguments: transpose axes | 8 × 3, float64 | 482.7 | 299.0 | 1.61× faster |
| iterable | 1,024 elements | 135.2 | 83.7 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,503.0 | 928.5 | 1.62× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,002.7 | 3,088.3 | 1.62× faster |
| Arguments: transpose axes | 512 × 3, float64 | 483.6 | 298.0 | 1.62× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,575.5 | 970.0 | 1.62× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,372.3 | 2,073.2 | 1.63× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,465.0 | 2,743.5 | 1.63× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,090.8 | 668.3 | 1.63× faster |
| diag | 32 elements | 1,311.9 | 799.2 | 1.64× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,031.0 | 627.0 | 1.64× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,623.0 | 985.5 | 1.65× faster |
| in-place right shift | 1,024 elements | 1,304.0 | 790.5 | 1.65× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,285.0 | 778.0 | 1.65× faster |
| empty | 3 elements | 167.4 | 101.2 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,824.5 | 4,723.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,959.0 | 4,803.0 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,196.0 | 720.0 | 1.66× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,682.0 | 2,817.5 | 1.66× faster |
| array equal | 1,024 elements | 1,656.0 | 995.9 | 1.66× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,394.5 | 835.5 | 1.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,140.5 | 15,658.0 | 1.67× faster |
| nvarray | 3 elements | 174.2 | 104.2 | 1.67× faster |
| Arguments: fromiter count | 8 Python integers | 716.4 | 428.3 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,512.5 | 904.0 | 1.67× faster |
| array equiv | 1,024 elements | 1,931.3 | 1,153.8 | 1.67× faster |
| integer operator.multiply | 1,024 elements, int64 | 879.3 | 524.9 | 1.68× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,010.3 | 602.9 | 1.68× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 783.6 | 467.1 | 1.68× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,981.5 | 16,050.0 | 1.68× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,222.1 | 1,320.0 | 1.68× faster |
| copysign | 3 elements | 399.4 | 237.1 | 1.68× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,429.5 | 848.5 | 1.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,048.0 | 3,583.5 | 1.69× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,226.5 | 723.0 | 1.70× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,652.4 | 2,152.7 | 1.70× faster |
| fromiter | 3 elements | 534.8 | 314.2 | 1.70× faster |
| integer add | 1,024 elements, int64 | 706.7 | 414.8 | 1.70× faster |
| ndim | 3 elements | 184.2 | 108.1 | 1.70× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,524.5 | 894.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,225.0 | 718.0 | 1.71× faster |
| ndim | 1,024 elements | 183.5 | 107.5 | 1.71× faster |
| indices | 32 × 32 | 3,221.1 | 1,886.1 | 1.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,508.5 | 16,084.5 | 1.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,119.5 | 14,677.5 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 404.0 | 236.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,235.0 | 720.5 | 1.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,388.5 | 14,227.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,189.5 | 2,439.0 | 1.72× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,206.5 | 701.5 | 1.72× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,136.5 | 15,180.0 | 1.72× faster |
| array | 3 elements | 319.3 | 185.3 | 1.72× faster |
| add | 3 elements | 370.0 | 214.7 | 1.72× faster |
| diagonal | 1 × 3 | 614.1 | 355.9 | 1.73× faster |
| in-place floor divide | 1,024 elements | 2,021.5 | 1,171.5 | 1.73× faster |
| interp.periodic | 1,024 elements | 38,107.9 | 22,065.9 | 1.73× faster |
| Output reuse: take | 8 × 3, float64 | 1,484.4 | 856.5 | 1.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,441.0 | 14,096.5 | 1.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,411.0 | 3,696.5 | 1.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,777.0 | 2,176.5 | 1.74× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,025.0 | 590.0 | 1.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,909.5 | 2,823.0 | 1.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,292.5 | 14,540.5 | 1.74× faster |
| diagonal | 32 × 32 | 617.9 | 355.2 | 1.74× faster |
| zeros | 1,024 elements | 320.6 | 183.8 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,175.5 | 1,820.0 | 1.74× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,737.5 | 2,139.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,623.0 | 927.0 | 1.75× faster |
| nvarray | 1,024 elements | 291.7 | 166.6 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 413.5 | 236.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,372.0 | 782.5 | 1.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,084.5 | 13,149.5 | 1.76× faster |
| multiply | 3 elements | 369.7 | 210.3 | 1.76× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 777.9 | 442.5 | 1.76× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,230.5 | 698.5 | 1.76× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,284.5 | 728.5 | 1.76× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,263.5 | 716.5 | 1.76× faster |
| subtract | 3 elements | 368.8 | 209.1 | 1.76× faster |
| cos | 1,024 elements | 7,585.4 | 4,295.6 | 1.77× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,614.0 | 913.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,138.0 | 2,902.0 | 1.77× faster |
| fabs | 3 elements | 361.7 | 204.2 | 1.77× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,246.5 | 703.5 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,677.0 | 12,223.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,047.5 | 2,840.5 | 1.78× faster |
| Output reuse: stack | 512 × 3, float64 | 6,957.2 | 3,912.2 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,602.5 | 901.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,262.5 | 709.5 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,593.0 | 895.0 | 1.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,445.0 | 13,165.5 | 1.78× faster |
| Arguments: tobytes order | 512 × 3, float64 | 955.8 | 536.2 | 1.78× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,110.9 | 1,744.9 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,316.5 | 738.0 | 1.78× faster |
| empty like | 3 elements | 284.9 | 159.7 | 1.78× faster |
| abs | 1,024 elements | 606.9 | 340.1 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,291.5 | 723.0 | 1.79× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,306.0 | 730.5 | 1.79× faster |
| size | 1,024 elements | 220.1 | 122.7 | 1.79× faster |
| var | 1,024 elements | 10,577.7 | 5,895.7 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,658.5 | 10,396.0 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,955.0 | 10,554.0 | 1.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,960.5 | 12,764.5 | 1.80× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 445.0 | 247.3 | 1.80× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 445.8 | 247.7 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,031.5 | 12,235.0 | 1.80× faster |
| Arguments: bincount weights | 8 elements | 501.0 | 278.1 | 1.80× faster |
| in-place power | 1,024 elements | 836.5 | 464.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,273.0 | 705.5 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,323.5 | 732.5 | 1.81× faster |
| fmax | 3 elements | 432.8 | 238.8 | 1.81× faster |
| Output reuse: radians | 8 × 3, float64 | 401.5 | 221.5 | 1.81× faster |
| size | 3 elements | 219.8 | 121.2 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,118.5 | 9,988.0 | 1.81× faster |
| Output reuse: arccos | 8 × 3, float64 | 542.9 | 299.2 | 1.81× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,309.0 | 720.5 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,332.5 | 733.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,797.5 | 4,838.0 | 1.82× faster |
| integer operator.invert | 1,024 elements, int64 | 611.2 | 335.9 | 1.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,908.0 | 9,839.0 | 1.82× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 407.0 | 223.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,401.5 | 4,611.0 | 1.82× faster |
| where | 1,024 elements | 1,687.4 | 925.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,286.5 | 704.5 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,002.0 | 2,739.0 | 1.83× faster |
| negative | 1,024 elements | 601.2 | 329.1 | 1.83× faster |
| empty | 1,024 elements | 216.9 | 118.7 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,563.0 | 11,796.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,330.0 | 727.0 | 1.83× faster |
| expm1 | 3 elements | 376.0 | 205.5 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,737.5 | 2,588.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,314.5 | 718.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,673.5 | 2,552.5 | 1.83× faster |
| bincount | 3 elements | 356.5 | 194.5 | 1.83× faster |
| Arguments: empty like shape | 512 × 3, float64 | 444.3 | 242.0 | 1.84× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,210.0 | 1,747.7 | 1.84× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,528.2 | 2,463.9 | 1.84× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,331.5 | 724.5 | 1.84× faster |
| var | 3 elements | 8,686.2 | 4,721.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,636.0 | 2,516.5 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,004.0 | 2,716.0 | 1.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,976.5 | 2,158.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,312.0 | 1,794.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,717.5 | 2,552.5 | 1.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,663.5 | 4,687.5 | 1.85× faster |
| bitwise or | 1,024 elements | 681.5 | 367.4 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,627.0 | 876.5 | 1.86× faster |
| atleast 2d | 3 elements | 474.1 | 255.4 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,647.0 | 11,659.5 | 1.86× faster |
| Array protocol: unpickle | 3 int64 elements | 2,930.0 | 1,574.8 | 1.86× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,104.3 | 593.1 | 1.86× faster |
| Output reuse: tan | 8 × 3, float64 | 547.4 | 293.8 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,472.5 | 3,473.0 | 1.86× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 417.5 | 224.0 | 1.86× faster |
| atleast 2d | 1,024 elements | 475.1 | 254.8 | 1.86× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,942.5 | 2,641.0 | 1.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,845.5 | 986.0 | 1.87× faster |
| arctan | 3 elements | 374.6 | 200.0 | 1.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,623.0 | 12,605.5 | 1.87× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 418.0 | 223.0 | 1.87× faster |
| array split | 1,024 elements | 5,550.4 | 2,951.1 | 1.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,360.0 | 3,379.0 | 1.88× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,971.5 | 2,640.5 | 1.88× faster |
| sinh | 1,024 elements | 13,912.8 | 7,386.0 | 1.88× faster |
| arcsin | 3 elements | 374.3 | 198.6 | 1.88× faster |
| split | 1,024 elements | 6,147.0 | 3,259.4 | 1.89× faster |
| Output reuse: rint | 8 × 3, float64 | 377.7 | 200.1 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,494.0 | 2,380.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,191.0 | 4,853.5 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,357.0 | 2,300.0 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,487.0 | 2,893.5 | 1.90× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,104.5 | 2,164.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,064.0 | 2,669.5 | 1.90× faster |
| invert | 1,024 elements | 569.4 | 299.5 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,314.5 | 690.5 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,470.0 | 771.5 | 1.91× faster |
| Output reuse: sign | 8 × 3, float64 | 407.1 | 213.1 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,498.5 | 2,354.0 | 1.91× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,220.0 | 638.0 | 1.91× faster |
| arange | 1,024 elements | 672.9 | 351.6 | 1.91× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,120.5 | 2,153.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,060.0 | 2,643.5 | 1.91× faster |
| log | 3 elements | 375.8 | 196.2 | 1.92× faster |
| exp | 3 elements | 375.2 | 195.6 | 1.92× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,080.5 | 563.0 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 287.4 | 149.7 | 1.92× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,022.0 | 2,093.5 | 1.92× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 428.5 | 223.0 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,308.0 | 680.5 | 1.92× faster |
| Array method: copy | 3 elements | 244.5 | 127.2 | 1.92× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,401.0 | 2,289.5 | 1.92× faster |
| squared distance | 1,024 elements | 1,505.2 | 782.4 | 1.92× faster |
| Array method: flatten | 3 elements | 247.9 | 128.8 | 1.92× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,670.0 | 2,945.0 | 1.93× faster |
| rint | 3 elements | 360.9 | 187.4 | 1.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,893.5 | 981.0 | 1.93× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,312.0 | 679.0 | 1.93× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,242.0 | 1,159.0 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,522.5 | 2,853.0 | 1.94× faster |
| Output reuse: cos | 8 × 3, float64 | 530.8 | 274.2 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,566.0 | 2,875.0 | 1.94× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,332.0 | 688.0 | 1.94× faster |
| log1p | 3 elements | 382.4 | 197.5 | 1.94× faster |
| log2 | 3 elements | 377.3 | 194.8 | 1.94× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,858.0 | 959.0 | 1.94× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,808.0 | 21,046.5 | 1.94× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,188.0 | 612.5 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,147.5 | 2,131.5 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,164.5 | 1,625.5 | 1.95× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,915.0 | 2,010.5 | 1.95× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,674.5 | 2,914.0 | 1.95× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,702.0 | 874.0 | 1.95× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,229.0 | 1,144.5 | 1.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,842.5 | 2,999.5 | 1.95× faster |
| integer operator.add | 1,024 elements, int64 | 782.3 | 401.5 | 1.95× faster |
| log10 | 3 elements | 383.5 | 196.8 | 1.95× faster |
| integer subtract | 1,024 elements, int64 | 695.1 | 356.3 | 1.95× faster |
| 2D vector subtraction | pre-existing rows | 395.7 | 202.6 | 1.95× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,185.5 | 606.0 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,363.5 | 696.5 | 1.96× faster |
| where(condition): 2d | 8 × 2 | 663.8 | 339.0 | 1.96× faster |
| Output reuse: sin | 8 × 3, float64 | 546.2 | 278.9 | 1.96× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,310.5 | 669.0 | 1.96× faster |
| Output reuse: floor | 8 × 3, float64 | 387.9 | 197.9 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,943.0 | 3,031.5 | 1.96× faster |
| 3D vector addition | pre-existing rows | 398.9 | 203.4 | 1.96× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,071.0 | 545.5 | 1.96× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,194.5 | 2,135.5 | 1.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,332.0 | 2,205.0 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,621.0 | 2,861.0 | 1.96× faster |
| rad2deg | 3 elements | 327.3 | 166.5 | 1.97× faster |
| 3D vector subtraction | pre-existing rows | 396.2 | 201.5 | 1.97× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.0 | 564.5 | 1.97× faster |
| degrees | 3 elements | 327.1 | 166.0 | 1.97× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,165.0 | 590.0 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,169.5 | 1,605.0 | 1.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,349.5 | 683.0 | 1.98× faster |
| 2D vector addition | pre-existing rows | 398.2 | 201.4 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.2 | 201.9 | 1.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,495.5 | 2,273.0 | 1.98× faster |
| Output reuse: sqrt | 8 × 3, float64 | 377.3 | 190.6 | 1.98× faster |
| Output reuse: ceil | 8 × 3, float64 | 388.3 | 196.1 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,629.0 | 2,332.0 | 1.98× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,231.0 | 20,759.0 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,523.5 | 766.5 | 1.99× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,305.0 | 656.0 | 1.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,193.0 | 2,105.0 | 1.99× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,614.0 | 2,316.0 | 1.99× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,131.5 | 567.0 | 2.00× faster |
| divide | 3 elements | 363.0 | 181.1 | 2.00× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,953.4 | 1,970.6 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,580.5 | 2,281.0 | 2.01× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,208.0 | 3,586.0 | 2.01× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,096.5 | 544.5 | 2.01× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,149.0 | 570.5 | 2.01× faster |
| true divide | 3 elements | 357.7 | 177.4 | 2.02× faster |
| deg2rad | 3 elements | 328.1 | 162.6 | 2.02× faster |
| column stack | 1,024 elements | 2,669.1 | 1,321.9 | 2.02× faster |
| radians | 3 elements | 328.0 | 162.3 | 2.02× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 753.3 | 372.7 | 2.02× faster |
| Output reuse: divide | 8 × 3, float64 | 662.7 | 327.7 | 2.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,475.0 | 3,690.5 | 2.03× faster |
| cumprod | 1,024 elements | 5,169.2 | 2,551.2 | 2.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,059.6 | 10,387.3 | 2.03× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,375.0 | 677.5 | 2.03× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 762.7 | 375.8 | 2.03× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,039.3 | 1,989.8 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 20,572.0 | 10,127.5 | 2.03× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,071.3 | 527.1 | 2.03× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 731.0 | 359.5 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,797.5 | 883.5 | 2.03× faster |
| absolute | 1,024 elements | 607.0 | 298.3 | 2.03× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,988.0 | 1,467.5 | 2.04× faster |
| fmin.different | 3 elements | 408.3 | 200.3 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,237.0 | 2,078.0 | 2.04× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,004.0 | 982.0 | 2.04× faster |
| arcsinh | 3 elements | 403.9 | 197.8 | 2.04× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 717.0 | 351.0 | 2.04× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,129.5 | 552.5 | 2.04× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,923.5 | 1,429.5 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,176.0 | 1,552.5 | 2.05× faster |
| logical xor | 3 elements | 387.1 | 188.9 | 2.05× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,348.5 | 657.0 | 2.05× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 761.3 | 370.9 | 2.05× faster |
| Array method: copy | 1,024 elements | 403.6 | 196.6 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,285.0 | 1,597.5 | 2.06× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,343.2 | 652.4 | 2.06× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,340.5 | 651.0 | 2.06× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,145.0 | 556.0 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,346.5 | 10,846.0 | 2.06× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,140.5 | 553.5 | 2.06× faster |
| 2D vector component-wise multiplication | pre-existing rows | 414.9 | 201.2 | 2.06× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,080.0 | 523.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,486.0 | 2,170.0 | 2.07× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,142.0 | 551.5 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,433.0 | 2,140.5 | 2.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,444.5 | 1,662.5 | 2.07× faster |
| sinh | 3 elements | 423.2 | 204.2 | 2.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,027.5 | 1,460.5 | 2.07× faster |
| Output reuse: add | 8 × 3, float64 | 669.2 | 322.5 | 2.08× faster |
| empty like | 1,024 elements | 328.4 | 157.9 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,450.0 | 10,792.5 | 2.08× faster |
| logical or | 3 elements | 388.8 | 186.9 | 2.08× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 531.5 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,778.0 | 2,774.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,465.0 | 2,143.0 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,164.5 | 558.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,983.5 | 1,429.5 | 2.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,902.5 | 1,389.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,181.5 | 1,521.5 | 2.09× faster |
| signbit | 3 elements | 364.4 | 174.1 | 2.09× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.5 | 528.5 | 2.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,865.5 | 2,801.5 | 2.09× faster |
| prod | 1,024 elements | 2,392.0 | 1,141.7 | 2.10× faster |
| arange | 3 elements | 354.2 | 168.9 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,165.0 | 555.5 | 2.10× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,230.2 | 12,956.5 | 2.10× faster |
| isneginf | 1,024 elements | 1,761.3 | 837.9 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,525.5 | 1,677.0 | 2.10× faster |
| sin out | 8 elements | 440.7 | 209.5 | 2.10× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,504.5 | 2,137.5 | 2.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,380.0 | 5,873.5 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,149.0 | 545.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,428.5 | 1,626.0 | 2.11× faster |
| Output reuse: multiply | 8 × 3, float64 | 667.6 | 316.5 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,641.0 | 10,254.5 | 2.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,593.0 | 2,173.0 | 2.11× faster |
| Output reuse: concatenate | 8 × 3, float64 | 803.2 | 380.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,123.0 | 531.0 | 2.11× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,847.0 | 1,342.5 | 2.12× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,362.0 | 641.0 | 2.12× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,772.0 | 2,245.5 | 2.13× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,382.0 | 650.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,592.5 | 2,159.5 | 2.13× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,945.5 | 2,325.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,060.5 | 498.5 | 2.13× faster |
| nonzero | 1,024 elements | 2,959.1 | 1,389.9 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 385.8 | 180.9 | 2.13× faster |
| Array method: flatten | 1,024 elements | 424.4 | 198.9 | 2.13× faster |
| arctan2 | 3 elements | 403.3 | 189.0 | 2.13× faster |
| integer mod | 3 elements, int64 | 385.0 | 180.2 | 2.14× faster |
| integer remainder | 3 elements, int64 | 385.4 | 180.3 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,349.0 | 631.0 | 2.14× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,995.0 | 933.0 | 2.14× faster |
| Output reuse: signbit | 8 × 3, float64 | 381.6 | 178.4 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,206.0 | 1,498.0 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 751.0 | 350.5 | 2.14× faster |
| isinf | 3 elements | 379.2 | 176.9 | 2.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,213.5 | 1,499.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.5 | 521.5 | 2.14× faster |
| Output reuse: subtract | 8 × 3, float64 | 677.8 | 315.6 | 2.15× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,132.5 | 527.0 | 2.15× faster |
| operator.xor | 1,024 elements | 775.6 | 360.8 | 2.15× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,126.5 | 524.0 | 2.15× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,222.5 | 567.5 | 2.15× faster |
| bitwise xor | 1,024 elements | 878.2 | 406.4 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,729.0 | 1,725.5 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,794.5 | 830.0 | 2.16× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,087.0 | 502.0 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,733.5 | 2,185.0 | 2.17× faster |
| bitwise or | 3 elements | 368.3 | 169.9 | 2.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,365.0 | 629.5 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,122.0 | 515.5 | 2.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,379.0 | 632.5 | 2.18× faster |
| isnan | 3 elements | 379.2 | 173.8 | 2.18× faster |
| Output reuse: isinf | 8 × 3, float64 | 396.9 | 181.9 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,713.5 | 785.0 | 2.18× faster |
| Array method: astype | 3 elements | 309.3 | 141.6 | 2.18× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,397.8 | 2,470.8 | 2.18× faster |
| copy | 1,024 elements | 639.7 | 292.2 | 2.19× faster |
| where(condition): 1d | 512 elements | 1,452.0 | 663.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,934.0 | 2,250.0 | 2.19× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,130.5 | 515.5 | 2.19× faster |
| Output reuse: isfinite | 8 × 3, float64 | 396.7 | 180.8 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,863.0 | 8,139.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,737.0 | 1,702.5 | 2.20× faster |
| array split | 3 elements | 5,031.9 | 2,290.7 | 2.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,825.5 | 2,194.5 | 2.20× faster |
| copy | 3 elements | 436.1 | 198.3 | 2.20× faster |
| Output reuse: minimum | 8 × 3, float64 | 679.6 | 308.2 | 2.21× faster |
| Output reuse: invert | 8 × 3, int64 | 378.5 | 171.6 | 2.21× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,233.0 | 559.0 | 2.21× faster |
| integer operator.subtract | 1,024 elements, int64 | 760.0 | 344.3 | 2.21× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,366.7 | 11,940.1 | 2.21× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,247.0 | 564.5 | 2.21× faster |
| Output reuse: maximum | 8 × 3, float64 | 674.9 | 305.4 | 2.21× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,746.7 | 5,312.8 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,193.5 | 539.5 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,860.0 | 1,744.5 | 2.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,820.0 | 1,726.0 | 2.21× faster |
| integer pow | 3 elements, int64 | 365.4 | 165.0 | 2.21× faster |
| right shift | 3 elements | 366.4 | 165.4 | 2.22× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,184.2 | 1,436.3 | 2.22× faster |
| sqrt out | 8 elements | 374.2 | 168.7 | 2.22× faster |
| Arguments: interp period | 512 elements | 16,515.8 | 7,439.8 | 2.22× faster |
| operator.divmod | 3 elements | 1,036.8 | 467.0 | 2.22× faster |
| integer greater equal | 3 elements, int64 | 369.8 | 166.4 | 2.22× faster |
| searchsorted | 1,024 elements | 13,668.5 | 6,149.6 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,665.0 | 1,199.0 | 2.22× faster |
| integer divmod | 3 elements, int64 | 991.0 | 445.8 | 2.22× faster |
| Output reuse: isnan | 8 × 3, float64 | 402.0 | 180.5 | 2.23× faster |
| bitwise and | 3 elements | 364.2 | 163.4 | 2.23× faster |
| isfinite | 3 elements | 386.5 | 173.4 | 2.23× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,965.3 | 2,222.2 | 2.23× faster |
| arcsinh | 1,024 elements | 17,033.9 | 7,610.8 | 2.24× faster |
| integer power | 3 elements, int64 | 365.7 | 163.1 | 2.24× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,291.5 | 575.0 | 2.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.5 | 497.5 | 2.25× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,235.0 | 549.5 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,880.5 | 2,171.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,894.0 | 2,175.5 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,248.5 | 1,440.5 | 2.26× faster |
| split | 3 elements | 5,309.4 | 2,352.4 | 2.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,242.0 | 1,436.0 | 2.26× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,732.5 | 1,652.0 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,737.0 | 10,946.5 | 2.26× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,080.5 | 920.0 | 2.26× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.0 | 485.5 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,731.0 | 1,207.5 | 2.26× faster |
| hypot | 3 elements | 377.4 | 166.8 | 2.26× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,952.0 | 2,188.5 | 2.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,776.0 | 1,668.5 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,432.0 | 7,700.5 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,215.5 | 1,420.0 | 2.26× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,026.9 | 1,335.8 | 2.27× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,547.3 | 5,536.9 | 2.27× faster |
| left shift | 3 elements | 372.8 | 164.5 | 2.27× faster |
| Output reuse: abs | 8 × 3, float64 | 391.0 | 172.5 | 2.27× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,402.5 | 618.5 | 2.27× faster |
| Array protocol: pickle | 3 int64 elements | 4,116.6 | 1,811.7 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,863.5 | 2,140.0 | 2.27× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,254.0 | 551.5 | 2.27× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 825.5 | 363.0 | 2.27× faster |
| sin | 3 elements | 349.5 | 153.6 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 672.5 | 295.5 | 2.28× faster |
| flatnonzero | 1,024 elements | 3,396.4 | 1,490.1 | 2.28× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,236.0 | 1,419.0 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 789.5 | 346.0 | 2.28× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,224.0 | 974.0 | 2.28× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,246.5 | 1,421.5 | 2.28× faster |
| floor | 3 elements | 338.8 | 148.2 | 2.29× faster |
| integer greater | 3 elements, int64 | 387.6 | 169.3 | 2.29× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,394.5 | 609.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,269.0 | 554.0 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 906.0 | 395.5 | 2.29× faster |
| integer equal | 3 elements, int64 | 383.3 | 167.3 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,553.0 | 8,097.5 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,143.0 | 498.5 | 2.29× faster |
| all | 1,024 elements | 2,018.8 | 880.4 | 2.29× faster |
| integer less equal | 3 elements, int64 | 383.5 | 167.1 | 2.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.5 | 484.5 | 2.30× faster |
| integer less | 3 elements, int64 | 384.2 | 167.2 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,776.5 | 1,208.0 | 2.30× faster |
| less equal | 3 elements | 378.0 | 164.4 | 2.30× faster |
| ceil | 3 elements | 339.4 | 147.6 | 2.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,316.5 | 572.5 | 2.30× faster |
| not equal | 3 elements | 376.9 | 163.9 | 2.30× faster |
| Output reuse: positive | 8 × 3, float64 | 392.2 | 170.5 | 2.30× faster |
| Output reuse: right shift | 8 × 3, int64 | 754.6 | 328.0 | 2.30× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,258.5 | 546.5 | 2.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,305.5 | 566.5 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 815.0 | 353.5 | 2.31× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,325.0 | 574.5 | 2.31× faster |
| arccos | 3 elements | 337.4 | 146.2 | 2.31× faster |
| Output reuse: negative | 8 × 3, float64 | 397.0 | 171.9 | 2.31× faster |
| integer not equal | 3 elements, int64 | 384.6 | 166.3 | 2.31× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,149.5 | 497.0 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,232.0 | 532.5 | 2.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,740.5 | 1,184.5 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,951.5 | 1,274.5 | 2.32× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,292.0 | 557.5 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 882.5 | 380.0 | 2.32× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,177.0 | 506.5 | 2.32× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,675.9 | 2,441.1 | 2.33× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,183.5 | 7,386.5 | 2.33× faster |
| 3D vector component-wise division | pre-existing rows | 386.1 | 165.8 | 2.33× faster |
| Output reuse: left shift | 8 × 3, int64 | 759.9 | 326.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,156.0 | 495.0 | 2.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 975.5 | 417.5 | 2.34× faster |
| tan | 3 elements | 372.0 | 159.1 | 2.34× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,226.0 | 524.0 | 2.34× faster |
| minimum | 3 elements | 381.8 | 163.0 | 2.34× faster |
| cos | 3 elements | 358.6 | 152.9 | 2.35× faster |
| equal | 3 elements | 400.7 | 170.7 | 2.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,994.5 | 2,979.0 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 883.5 | 376.0 | 2.35× faster |
| 2D vector component-wise division | pre-existing rows | 385.7 | 164.1 | 2.35× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,232.5 | 524.0 | 2.35× faster |
| maximum | 3 elements | 381.3 | 162.1 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,865.0 | 10,984.0 | 2.35× faster |
| linspace: dtype=int64 | 512 samples | 7,146.0 | 3,030.5 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,198.0 | 10,683.5 | 2.36× faster |
| nonzero | 3 elements | 504.6 | 213.8 | 2.36× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,153.0 | 488.5 | 2.36× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,287.0 | 545.0 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,965.5 | 1,679.0 | 2.36× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,114.0 | 471.5 | 2.36× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,938.5 | 10,544.0 | 2.37× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,019.0 | 2,121.0 | 2.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,664.5 | 1,547.0 | 2.37× faster |
| Output reuse: fabs | 8 × 3, float64 | 402.4 | 169.8 | 2.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,981.5 | 2,101.5 | 2.37× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,779.5 | 2,016.0 | 2.37× faster |
| integer operator.remainder | 3 elements, int64 | 406.6 | 171.4 | 2.37× faster |
| copysign | 1,024 elements | 1,291.8 | 544.3 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,973.0 | 1,669.5 | 2.38× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,243.5 | 522.0 | 2.38× faster |
| integer subtract | 3 elements, int64 | 366.8 | 153.9 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,942.0 | 10,464.5 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,927.5 | 1,227.5 | 2.38× faster |
| integer multiply | 3 elements, int64 | 366.6 | 153.7 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,009.0 | 7,544.0 | 2.39× faster |
| operator.floordiv | 3 elements | 414.5 | 173.6 | 2.39× faster |
| shape | 1,024 elements | 203.2 | 85.1 | 2.39× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,666.5 | 7,396.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 881.0 | 368.5 | 2.39× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,378.5 | 994.2 | 2.39× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,305.0 | 10,567.5 | 2.39× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,325.0 | 552.5 | 2.40× faster |
| shape | 3 elements | 204.6 | 85.3 | 2.40× faster |
| result type | 3 elements | 183.4 | 76.4 | 2.40× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,498.9 | 11,032.8 | 2.40× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 776.5 | 323.0 | 2.40× faster |
| Output reuse: take | 512 × 3, float64 | 3,431.3 | 1,426.7 | 2.41× faster |
| greater | 3 elements | 463.5 | 192.7 | 2.41× faster |
| less | 3 elements | 395.9 | 164.1 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,114.5 | 3,363.0 | 2.41× faster |
| Output reuse: round | 8 × 3, float64 | 950.9 | 393.2 | 2.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,428.5 | 589.5 | 2.42× faster |
| greater equal | 3 elements | 397.2 | 163.9 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 820.5 | 338.5 | 2.42× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 668.0 | 275.5 | 2.42× faster |
| result type | 1,024 elements | 184.1 | 75.9 | 2.43× faster |
| isscalar | 3 elements | 678.8 | 279.8 | 2.43× faster |
| Output reuse: vecdot | 8 × 3, float64 | 891.2 | 367.3 | 2.43× faster |
| Array protocol: iter | 1,024 int64 elements | 28,637.3 | 11,789.5 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,926.5 | 1,202.0 | 2.43× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,788.0 | 1,555.5 | 2.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,856.0 | 1,582.5 | 2.44× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,257.5 | 516.0 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 874.5 | 358.5 | 2.44× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,314.0 | 2,177.0 | 2.44× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,295.0 | 1,348.5 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,219.0 | 9,500.0 | 2.44× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,325.5 | 542.0 | 2.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,864.0 | 1,171.0 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 657.0 | 268.5 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,370.5 | 2,194.5 | 2.45× faster |
| integer power | 1,024 elements, int64 | 2,403.3 | 981.9 | 2.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,774.5 | 1,133.5 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,789.5 | 731.0 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 868.0 | 354.5 | 2.45× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,202.5 | 491.0 | 2.45× faster |
| transpose | 16 × 64 | 368.9 | 150.6 | 2.45× faster |
| transpose | 1 × 3 | 367.8 | 150.1 | 2.45× faster |
| integer pow | 1,024 elements, int64 | 2,407.3 | 981.6 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,035.5 | 3,275.0 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 829.5 | 338.0 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 825.0 | 336.0 | 2.46× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,353.0 | 551.0 | 2.46× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,277.0 | 519.5 | 2.46× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,317.0 | 535.5 | 2.46× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,906.0 | 1,178.5 | 2.47× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 672.5 | 272.5 | 2.47× faster |
| repeat | 1,024 elements | 2,841.5 | 1,150.3 | 2.47× faster |
| integer operator.power | 3 elements, int64 | 385.9 | 156.1 | 2.47× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,097.4 | 847.7 | 2.47× faster |
| isscalar | 1,024 elements | 692.6 | 279.8 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 760.0 | 307.0 | 2.48× faster |
| unique: return counts | 512 elements | 12,570.4 | 5,070.8 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 750.5 | 302.5 | 2.48× faster |
| integer add | 3 elements, int64 | 384.2 | 154.8 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 813.0 | 327.5 | 2.48× faster |
| integer operator.equal | 3 elements, int64 | 393.9 | 158.5 | 2.49× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,503.5 | 1,812.0 | 2.49× faster |
| integer operator.less | 3 elements, int64 | 394.8 | 158.8 | 2.49× faster |
| logical and | 3 elements | 389.0 | 156.4 | 2.49× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,339.5 | 537.5 | 2.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,298.0 | 520.5 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,497.5 | 2,200.0 | 2.50× faster |
| integer operator.bitwise or | 3 elements, int64 | 393.6 | 157.4 | 2.50× faster |
| integer operator.power | 1,024 elements, int64 | 2,458.5 | 982.3 | 2.50× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 398.9 | 159.2 | 2.51× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.6 | 157.4 | 2.51× faster |
| vstack | 1,024 elements | 2,340.1 | 933.1 | 2.51× faster |
| random.rand | 3 elements | 511.2 | 203.8 | 2.51× faster |
| invert | 3 elements | 330.1 | 131.6 | 2.51× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,373.0 | 1,743.0 | 2.51× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,357.5 | 540.5 | 2.51× faster |
| Output reuse: hypot | 8 × 3, float64 | 835.0 | 332.1 | 2.51× faster |
| integer operator.less equal | 3 elements, int64 | 393.8 | 156.6 | 2.51× faster |
| bitwise not | 3 elements | 330.1 | 131.2 | 2.52× faster |
| bitwise invert | 3 elements | 331.4 | 131.7 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,475.0 | 1,777.5 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,512.5 | 1,792.0 | 2.52× faster |
| integer operator.not equal | 3 elements, int64 | 394.1 | 156.4 | 2.52× faster |
| sign | 3 elements | 342.1 | 135.7 | 2.52× faster |
| integer operator.greater equal | 3 elements, int64 | 395.3 | 156.8 | 2.52× faster |
| integer operator.greater | 3 elements, int64 | 395.1 | 156.7 | 2.52× faster |
| Arguments: tobytes order | 8 × 3, float64 | 378.0 | 149.9 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,484.5 | 2,174.0 | 2.52× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,151.5 | 1,248.5 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 688.0 | 272.5 | 2.52× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,872.9 | 741.1 | 2.53× faster |
| operator.xor | 3 elements | 399.3 | 157.7 | 2.53× faster |
| reshape | 1,024 elements | 633.6 | 249.8 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,876.0 | 8,997.5 | 2.54× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 789.5 | 310.5 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,205.5 | 9,121.5 | 2.54× faster |
| unravel index | 3 elements | 803.9 | 314.7 | 2.55× faster |
| integer abs | 3 elements, int64 | 330.3 | 129.2 | 2.56× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 581.7 | 227.5 | 2.56× faster |
| positive | 3 elements | 335.0 | 131.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,153.0 | 9,442.0 | 2.56× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 715.4 | 279.5 | 2.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 768.0 | 300.0 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,253.5 | 1,270.5 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,115.5 | 1,213.5 | 2.57× faster |
| diff | 1,024 elements | 2,324.9 | 905.2 | 2.57× faster |
| integer absolute | 3 elements, int64 | 332.0 | 129.1 | 2.57× faster |
| interp.unordered | 3 elements | 813.2 | 316.2 | 2.57× faster |
| logical not | 3 elements | 336.6 | 130.7 | 2.58× faster |
| integer negative | 3 elements, int64 | 333.8 | 129.6 | 2.58× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,357.0 | 526.5 | 2.58× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 929.7 | 360.7 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,239.0 | 480.5 | 2.58× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,760.5 | 2,621.5 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,908.0 | 1,511.0 | 2.59× faster |
| integer minimum | 3 elements, int64 | 373.3 | 144.3 | 2.59× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,882.5 | 2,660.0 | 2.59× faster |
| integer positive | 3 elements, int64 | 340.0 | 131.3 | 2.59× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,040.5 | 1,174.0 | 2.59× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,422.0 | 1,706.5 | 2.59× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 706.0 | 271.5 | 2.60× faster |
| integer maximum | 3 elements, int64 | 371.6 | 142.8 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,355.0 | 519.0 | 2.61× faster |
| round.decimals | 3 elements | 2,295.5 | 879.0 | 2.61× faster |
| in-place mod | 3 elements | 921.0 | 351.0 | 2.62× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,108.5 | 19,093.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,337.5 | 509.5 | 2.63× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,618.0 | 1,377.0 | 2.63× faster |
| operator.right shift | 3 elements | 415.8 | 157.8 | 2.63× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,389.5 | 526.5 | 2.64× faster |
| around.decimals | 3 elements | 2,272.9 | 860.2 | 2.64× faster |
| interp | 3 elements | 816.7 | 308.9 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,773.5 | 2,180.5 | 2.65× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,380.5 | 520.5 | 2.65× faster |
| Arguments: unique equal nan | 512 elements | 10,776.0 | 4,051.8 | 2.66× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,647.0 | 2,122.5 | 2.66× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,349.0 | 1,256.5 | 2.67× faster |
| frombuffer.offset | 1,024 elements | 480.5 | 179.5 | 2.68× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,248.0 | 1,211.5 | 2.68× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,218.0 | 1,199.5 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,406.0 | 524.0 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 26,937.8 | 10,024.2 | 2.69× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,734.0 | 2,131.5 | 2.69× faster |
| integer operator.subtract | 3 elements, int64 | 393.1 | 146.0 | 2.69× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,405.0 | 521.5 | 2.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,706.5 | 1,375.0 | 2.70× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,432.5 | 531.4 | 2.70× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,416.0 | 525.0 | 2.70× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,368.5 | 507.0 | 2.70× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,324.0 | 18,996.0 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,374.0 | 507.5 | 2.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,433.0 | 529.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,384.5 | 511.0 | 2.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,894.5 | 2,913.5 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,350.0 | 498.0 | 2.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,888.5 | 2,169.5 | 2.71× faster |
| count nonzero | 3 elements | 272.1 | 100.2 | 2.72× faster |
| integer operator.multiply | 3 elements, int64 | 396.6 | 146.0 | 2.72× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,681.5 | 1,354.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,349.5 | 496.0 | 2.72× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,755.5 | 1,379.0 | 2.72× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,541.0 | 932.9 | 2.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,712.0 | 1,360.5 | 2.73× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,320.0 | 483.5 | 2.73× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,255.5 | 9,968.5 | 2.73× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,167.1 | 1,158.1 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,407.0 | 514.0 | 2.74× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,399.0 | 510.0 | 2.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,146.5 | 4,790.5 | 2.74× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,737.5 | 1,361.0 | 2.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,452.0 | 528.0 | 2.75× faster |
| operator.left shift | 3 elements | 431.5 | 156.9 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,747.0 | 1,361.5 | 2.75× faster |
| sqrt | 3 elements | 328.0 | 118.8 | 2.76× faster |
| diag | 3 elements | 971.0 | 351.6 | 2.76× faster |
| matmul | 1,024 elements | 922.6 | 333.7 | 2.76× faster |
| argwhere | 1,024 elements | 5,196.8 | 1,877.7 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,330.5 | 1,202.0 | 2.77× faster |
| linspace: dtype=float64 | 512 samples | 5,461.4 | 1,970.5 | 2.77× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 713.0 | 257.0 | 2.77× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,430.0 | 515.0 | 2.78× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,479.0 | 532.5 | 2.78× faster |
| reshape | 3 elements | 644.8 | 232.1 | 2.78× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,446.3 | 520.2 | 2.78× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,404.5 | 505.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,315.5 | 1,192.0 | 2.78× faster |
| frombuffer.offset | 3 elements | 488.5 | 175.6 | 2.78× faster |
| integer divide | 3 elements, int64 | 809.0 | 290.6 | 2.78× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,475.5 | 530.0 | 2.78× faster |
| dot | 1,024 elements | 647.3 | 232.4 | 2.79× faster |
| integer true divide | 3 elements, int64 | 810.0 | 290.8 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,415.0 | 507.5 | 2.79× faster |
| abs | 3 elements | 343.4 | 123.1 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,342.0 | 1,198.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,433.5 | 1,226.5 | 2.80× faster |
| column stack | 3 elements | 1,620.6 | 578.4 | 2.80× faster |
| integer operator.positive | 3 elements, int64 | 348.3 | 124.2 | 2.80× faster |
| absolute | 3 elements | 344.0 | 122.4 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,832.5 | 5,273.0 | 2.81× faster |
| 3D vector absolute value | pre-existing rows | 343.6 | 122.1 | 2.81× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 706.5 | 251.0 | 2.81× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,426.5 | 506.5 | 2.82× faster |
| integer operator.invert | 3 elements, int64 | 349.6 | 124.1 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 343.1 | 121.6 | 2.82× faster |
| fliplr | 1,024 elements | 351.3 | 124.4 | 2.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,222.5 | 2,201.0 | 2.83× faster |
| sort | 3 elements, non-monotonic | 792.3 | 280.2 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,418.0 | 501.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,387.0 | 490.0 | 2.83× faster |
| negative | 3 elements | 344.1 | 121.5 | 2.83× faster |
| 2D vector unary plus | pre-existing rows | 353.7 | 124.8 | 2.83× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,519.1 | 3,356.5 | 2.84× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,556.5 | 5,477.5 | 2.84× faster |
| in-place bitwise or | 1,024 elements | 1,197.5 | 421.5 | 2.84× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 705.5 | 248.0 | 2.84× faster |
| fliplr | 3 elements | 352.5 | 123.8 | 2.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,830.5 | 1,345.0 | 2.85× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,186.3 | 416.5 | 2.85× faster |
| ones | 1,024 elements | 1,086.1 | 381.1 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,349.5 | 473.5 | 2.85× faster |
| 3D vector unary plus | pre-existing rows | 354.7 | 123.9 | 2.86× faster |
| integer operator.negative | 3 elements, int64 | 354.5 | 123.4 | 2.87× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,466.5 | 1,553.5 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,472.5 | 1,203.5 | 2.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,742.5 | 2,682.5 | 2.89× faster |
| integer operator.absolute | 3 elements, int64 | 354.2 | 122.4 | 2.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,749.0 | 2,674.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,479.0 | 2,234.5 | 2.90× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,708.7 | 4,374.6 | 2.91× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,263.5 | 7,318.0 | 2.91× faster |
| inner | 1,024 elements | 852.3 | 292.9 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,334.5 | 1,487.5 | 2.91× faster |
| in-place floor divide | 3 elements | 979.5 | 336.0 | 2.92× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,385.0 | 1,161.0 | 2.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,346.0 | 461.5 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,301.5 | 446.0 | 2.92× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,574.5 | 10,129.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,406.0 | 479.0 | 2.94× faster |
| broadcast arrays | 1,024 elements | 1,060.9 | 361.1 | 2.94× faster |
| integer operator.add | 3 elements, int64 | 429.5 | 146.1 | 2.94× faster |
| broadcast arrays | 3 elements | 1,065.8 | 362.2 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,780.0 | 1,282.0 | 2.95× faster |
| Output reuse: clip | 8 × 3, float64 | 1,861.1 | 630.9 | 2.95× faster |
| array equiv | 3 elements | 1,531.9 | 518.0 | 2.96× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,627.5 | 7,306.0 | 2.96× faster |
| flatnonzero | 3 elements | 886.3 | 299.3 | 2.96× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,852.5 | 1,300.0 | 2.96× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,919.2 | 647.4 | 2.96× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,391.5 | 468.5 | 2.97× faster |
| integer operator.true divide | 3 elements, int64 | 831.6 | 279.8 | 2.97× faster |
| integer positive | 1,024 elements, int64 | 587.2 | 197.4 | 2.97× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,365.0 | 458.5 | 2.98× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,377.0 | 462.5 | 2.98× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,296.5 | 435.0 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,749.0 | 1,257.5 | 2.98× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,093.8 | 366.7 | 2.98× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,803.5 | 604.3 | 2.98× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 597.0 | 200.0 | 2.98× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,364.0 | 456.5 | 2.99× faster |
| distance | 1,024 elements | 2,437.9 | 815.9 | 2.99× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,403.0 | 468.5 | 2.99× faster |
| bool | scalar 1,024 | 256.1 | 85.4 | 3.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,026.0 | 1,008.9 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,361.5 | 1,450.5 | 3.01× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,378.5 | 457.5 | 3.01× faster |
| vstack | 3 elements | 1,833.9 | 607.6 | 3.02× faster |
| linspace: endpoint=False | 512 samples | 4,675.0 | 1,548.6 | 3.02× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,838.5 | 1,271.5 | 3.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,911.5 | 633.1 | 3.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,031.5 | 4,315.0 | 3.02× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,336.5 | 1,434.5 | 3.02× faster |
| operator.matmul | 1,024 elements | 898.6 | 297.0 | 3.03× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,406.0 | 464.5 | 3.03× faster |
| bool | scalar 3 | 256.4 | 84.7 | 3.03× faster |
| diff | 3 elements | 1,679.8 | 554.6 | 3.03× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,359.0 | 1,438.0 | 3.03× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,087.0 | 1,348.0 | 3.03× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,900.5 | 4,909.0 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,871.0 | 1,274.5 | 3.04× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,521.5 | 1,158.5 | 3.04× faster |
| isposinf | 1,024 elements | 2,213.7 | 726.8 | 3.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,380.5 | 453.0 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,631.0 | 1,519.5 | 3.05× faster |
| stack | 1,024 elements | 2,542.8 | 832.1 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,775.0 | 5,147.5 | 3.06× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,448.5 | 471.5 | 3.07× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,223.0 | 721.8 | 3.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,426.5 | 1,435.5 | 3.08× faster |
| Output reuse: argmin | 8 × 3, float64 | 915.8 | 296.4 | 3.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,905.5 | 1,257.5 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,942.5 | 1,591.0 | 3.11× faster |
| full | 1,024 elements | 935.2 | 300.7 | 3.11× faster |
| squared length | 1,024 elements | 722.9 | 232.4 | 3.11× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,395.0 | 447.0 | 3.12× faster |
| Output reuse: argmax | 8 × 3, float64 | 921.3 | 294.9 | 3.12× faster |
| Array method: sum | 1,024 elements | 772.7 | 247.1 | 3.13× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,847.0 | 1,547.5 | 3.13× faster |
| eye | 2 × 2 | 1,038.0 | 331.4 | 3.13× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,536.2 | 1,765.4 | 3.14× faster |
| nanmax | 1,024 elements, finite/NaN | 2,826.6 | 895.0 | 3.16× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,928.0 | 1,242.5 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,372.0 | 433.5 | 3.16× faster |
| Output reuse: stack | 8 × 3, float64 | 2,242.2 | 707.6 | 3.17× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 677.6 | 213.6 | 3.17× faster |
| 3D vector negation | pre-existing rows | 365.9 | 115.3 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,474.0 | 3,608.0 | 3.18× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,104.5 | 1,290.0 | 3.18× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 684.1 | 214.9 | 3.18× faster |
| Array protocol: contains | 1,024 int64 elements | 1,814.8 | 569.9 | 3.18× faster |
| 2D vector negation | pre-existing rows | 365.5 | 114.7 | 3.19× faster |
| linspace: dtype=bool | 512 samples | 6,279.6 | 1,969.6 | 3.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,670.0 | 1,464.0 | 3.19× faster |
| Output reuse: fmax | 8 × 3, float64 | 675.7 | 211.5 | 3.19× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,870.9 | 898.4 | 3.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,450.0 | 1,388.0 | 3.21× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 777.5 | 242.5 | 3.21× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,486.2 | 462.6 | 3.21× faster |
| fmin | 3 elements | 1,219.6 | 379.6 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,619.5 | 1,436.0 | 3.22× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 367.7 | 114.2 | 3.22× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,918.0 | 905.3 | 3.22× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,095.0 | 1,270.0 | 3.22× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,477.0 | 458.0 | 3.22× faster |
| array equal | 3 elements | 1,296.1 | 401.9 | 3.22× faster |
| Arguments: searchsorted right | 512 elements | 971.3 | 301.1 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,190.5 | 3,776.5 | 3.23× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,179.0 | 365.0 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,615.0 | 3,903.5 | 3.23× faster |
| ones like | 1,024 elements | 1,354.7 | 418.6 | 3.24× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,256.0 | 695.9 | 3.24× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,320.0 | 1,330.0 | 3.25× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,267.1 | 696.8 | 3.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,542.5 | 1,394.0 | 3.26× faster |
| trace | 32 × 32 | 1,020.7 | 313.0 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,542.5 | 3,539.5 | 3.26× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,567.0 | 1,399.0 | 3.26× faster |
| full like | 1,024 elements | 1,138.6 | 348.7 | 3.27× faster |
| trace | 1 × 3 | 1,007.7 | 308.4 | 3.27× faster |
| Output reuse: fmin | 8 × 3, float64 | 691.4 | 211.5 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,484.0 | 3,816.0 | 3.27× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,541.5 | 1,388.0 | 3.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,511.5 | 1,375.0 | 3.28× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,342.0 | 1,321.5 | 3.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,520.0 | 1,374.5 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,950.5 | 3,631.0 | 3.29× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,030.2 | 2,135.1 | 3.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,477.2 | 447.8 | 3.30× faster |
| moveaxis | 1 × 3 | 2,099.2 | 636.1 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,880.5 | 3,294.0 | 3.30× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,406.0 | 425.5 | 3.30× faster |
| Array method: prod | 3 elements | 688.6 | 207.7 | 3.32× faster |
| bitwise not | 1,024 elements | 992.7 | 299.4 | 3.32× faster |
| moveaxis | 16 × 64 | 2,110.1 | 635.9 | 3.32× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,566.5 | 1,376.0 | 3.32× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,504.0 | 3,464.0 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,388.5 | 417.5 | 3.33× faster |
| Array method: min | 3 elements | 547.0 | 164.4 | 3.33× faster |
| cumsum | 1,024 elements | 3,901.1 | 1,172.3 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,675.5 | 3,508.0 | 3.33× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,941.1 | 583.1 | 3.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,431.0 | 1,328.5 | 3.34× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,993.9 | 597.6 | 3.34× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,587.0 | 3,766.0 | 3.34× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,379.5 | 411.5 | 3.35× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,433.5 | 427.5 | 3.35× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,626.9 | 1,080.2 | 3.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,051.0 | 1,204.5 | 3.36× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,346.0 | 1,292.0 | 3.36× faster |
| hstack | 1,024 elements | 1,890.5 | 559.8 | 3.38× faster |
| Array method: max | 3 elements | 547.2 | 161.9 | 3.38× faster |
| Output reuse: not equal | 8 × 3, float64 | 655.5 | 193.4 | 3.39× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,532.6 | 452.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,171.0 | 3,291.5 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,413.5 | 3,362.5 | 3.39× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,125.0 | 3,572.0 | 3.39× faster |
| nanmin | 1,024 elements, finite/NaN | 2,728.6 | 803.7 | 3.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,416.5 | 1,298.0 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,897.0 | 3,494.5 | 3.40× faster |
| in-place bitwise and | 1,024 elements | 1,172.5 | 344.0 | 3.41× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,773.0 | 1,106.7 | 3.41× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,825.5 | 3,461.5 | 3.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,485.5 | 1,311.0 | 3.42× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,409.5 | 411.5 | 3.43× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,372.0 | 1,276.0 | 3.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,023.5 | 3,217.0 | 3.43× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,557.0 | 1,037.9 | 3.43× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,301.0 | 379.5 | 3.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,992.0 | 3,204.5 | 3.43× faster |
| Output reuse: equal | 8 × 3, float64 | 661.9 | 192.8 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,342.0 | 3,299.0 | 3.44× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,486.0 | 1,303.0 | 3.44× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,367.5 | 3,879.0 | 3.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,337.5 | 3,868.0 | 3.45× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,121.5 | 324.5 | 3.46× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,431.0 | 414.0 | 3.46× faster |
| Output reuse: copysign | 8 × 3, float64 | 654.6 | 189.3 | 3.46× faster |
| Output reuse: less equal | 8 × 3, float64 | 664.0 | 192.0 | 3.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,179.5 | 1,786.5 | 3.46× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,883.9 | 543.8 | 3.46× faster |
| integer operator.positive | 1,024 elements, int64 | 647.3 | 186.8 | 3.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,244.5 | 1,801.5 | 3.47× faster |
| Array method: any | 3 elements | 1,131.9 | 326.3 | 3.47× faster |
| Output reuse: positive | 512 × 3, float64 | 1,023.9 | 294.9 | 3.47× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,214.5 | 349.0 | 3.48× faster |
| Output reuse: greater | 8 × 3, float64 | 658.7 | 189.0 | 3.49× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,488.0 | 713.8 | 3.49× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,458.0 | 1,278.5 | 3.49× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,238.8 | 7,524.8 | 3.49× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,428.0 | 409.0 | 3.49× faster |
| eye | 32 × 32 | 1,466.4 | 419.9 | 3.49× faster |
| rollaxis | 1 × 3 | 611.4 | 175.0 | 3.49× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,754.0 | 3,075.5 | 3.50× faster |
| take | 3 elements | 870.5 | 248.9 | 3.50× faster |
| Arguments: index range | 8 × 3, float64 | 2,137.9 | 609.3 | 3.51× faster |
| Output reuse: greater equal | 8 × 3, float64 | 657.4 | 187.1 | 3.51× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,260.6 | 926.4 | 3.52× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,521.0 | 3,553.5 | 3.52× faster |
| rollaxis | 16 × 64 | 613.6 | 174.0 | 3.53× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,207.0 | 1,192.0 | 3.53× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,417.1 | 684.0 | 3.53× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,145.0 | 323.0 | 3.54× faster |
| cross | 1,024 × 3 | 22,941.3 | 6,470.2 | 3.55× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,633.0 | 3,838.5 | 3.55× faster |
| int64 | scalar 1,024 | 290.2 | 81.6 | 3.56× faster |
| intp | scalar 1,024 | 290.2 | 81.6 | 3.56× faster |
| in-place bitwise xor | 1,024 elements | 1,191.5 | 333.5 | 3.57× faster |
| Output reuse: less | 8 × 3, float64 | 675.9 | 189.1 | 3.57× faster |
| int64 | scalar 3 | 290.9 | 81.3 | 3.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,442.5 | 3,755.5 | 3.58× faster |
| ix  | 1,024 elements | 1,913.6 | 534.5 | 3.58× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,168.5 | 603.5 | 3.59× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,730.0 | 3,541.0 | 3.60× faster |
| outer | 1,024 elements | 11,357.1 | 3,152.3 | 3.60× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,783.5 | 2,991.5 | 3.60× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,299.5 | 1,192.5 | 3.61× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,227.2 | 1,721.9 | 3.62× faster |
| in-place power | 3 elements | 501.5 | 138.5 | 3.62× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,715.0 | 1,848.0 | 3.63× faster |
| where(condition): 2d | 512 × 2 | 5,490.7 | 1,510.8 | 3.63× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,331.5 | 1,190.5 | 3.64× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,712.6 | 1,018.0 | 3.65× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,862.5 | 1,056.5 | 3.66× faster |
| ravel multi index | 3 elements | 959.6 | 262.3 | 3.66× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,637.0 | 3,450.0 | 3.66× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,771.5 | 1,029.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,783.5 | 1,032.0 | 3.67× faster |
| ix  | 3 elements | 1,907.4 | 519.2 | 3.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,727.5 | 3,459.5 | 3.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,567.5 | 1,241.0 | 3.68× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,866.0 | 1,321.5 | 3.68× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,358.5 | 1,454.5 | 3.68× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,073.5 | 562.5 | 3.69× faster |
| bitwise invert | 1,024 elements | 1,104.5 | 299.5 | 3.69× faster |
| linspace: retstep=True | 512 samples | 5,339.9 | 1,444.7 | 3.70× faster |
| stack | 3 elements | 1,789.3 | 484.0 | 3.70× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 806.4 | 216.9 | 3.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,508.0 | 1,209.5 | 3.73× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,361.0 | 1,427.5 | 3.76× faster |
| 2D vector addition | indexed row, tuple as right operand | 831.7 | 221.2 | 3.76× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 825.2 | 219.4 | 3.76× faster |
| 2D vector addition | indexed row, tuple as left operand | 833.2 | 221.4 | 3.76× faster |
| Output reuse: sum | 512 × 3, float64 | 8,852.5 | 2,350.2 | 3.77× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,367.5 | 362.0 | 3.78× faster |
| unique: return index | 512 elements | 14,430.6 | 3,820.0 | 3.78× faster |
| expand dims | 3 elements | 1,242.2 | 328.3 | 3.78× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,755.5 | 7,327.0 | 3.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,988.5 | 1,048.5 | 3.80× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 821.9 | 215.9 | 3.81× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,622.0 | 1,476.0 | 3.81× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,290.5 | 601.0 | 3.81× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 830.4 | 217.4 | 3.82× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,551.5 | 1,452.0 | 3.82× faster |
| degrees | 1,024 elements | 1,757.5 | 457.4 | 3.84× faster |
| Array protocol: iter | 3 int64 elements | 580.6 | 151.1 | 3.84× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,965.0 | 1,291.5 | 3.84× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,935.5 | 1,282.0 | 3.85× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 841.0 | 218.4 | 3.85× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,158.0 | 300.0 | 3.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,676.5 | 1,466.5 | 3.87× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 845.9 | 218.2 | 3.88× faster |
| identity | 2 × 2 | 1,390.3 | 358.1 | 3.88× faster |
| expand dims | 1,024 elements | 1,266.8 | 326.1 | 3.88× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,273.0 | 585.0 | 3.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,091.0 | 7,229.5 | 3.89× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,222.0 | 571.0 | 3.89× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 858.9 | 220.4 | 3.90× faster |
| 3D vector addition | indexed row, tuple as right operand | 866.4 | 222.3 | 3.90× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,194.5 | 563.0 | 3.90× faster |
| full like | 3 elements | 844.3 | 216.5 | 3.90× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,361.5 | 1,372.5 | 3.91× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,319.5 | 591.5 | 3.92× faster |
| rad2deg | 1,024 elements | 1,764.3 | 449.5 | 3.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,586.5 | 1,422.5 | 3.93× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,177.0 | 554.0 | 3.93× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,785.0 | 1,470.5 | 3.93× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,496.5 | 634.5 | 3.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,424.0 | 615.0 | 3.94× faster |
| intp | scalar 3 | 320.1 | 81.2 | 3.94× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,943.1 | 2,521.5 | 3.94× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,616.6 | 409.5 | 3.95× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,232.7 | 565.0 | 3.95× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,735.0 | 1,451.0 | 3.95× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 864.7 | 218.4 | 3.96× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 857.9 | 216.4 | 3.96× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 877.7 | 221.1 | 3.97× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,622.4 | 408.4 | 3.97× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,400.0 | 603.5 | 3.98× faster |
| Arguments: searchsorted right | 8 elements | 950.0 | 238.8 | 3.98× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,087.4 | 2,530.0 | 3.99× faster |
| broadcast shapes | 3 elements | 1,108.9 | 278.1 | 3.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,368.0 | 593.5 | 3.99× faster |
| 3D vector addition | indexed row, tuple as left operand | 890.6 | 223.2 | 3.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,742.0 | 1,437.5 | 3.99× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 876.6 | 219.4 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,400.0 | 600.5 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,485.0 | 621.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,238.0 | 559.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,352.0 | 586.0 | 4.01× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,470.0 | 614.5 | 4.02× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,467.5 | 1,604.5 | 4.03× faster |
| nansum | 1,024 elements, finite/NaN | 7,390.6 | 1,831.2 | 4.04× faster |
| full | 3 elements | 686.1 | 169.9 | 4.04× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,311.0 | 324.5 | 4.04× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,246.5 | 555.5 | 4.04× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 887.4 | 219.3 | 4.05× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,356.0 | 580.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,056.0 | 1,243.0 | 4.07× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,934.6 | 718.9 | 4.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,433.5 | 596.0 | 4.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,367.5 | 579.0 | 4.09× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,289.5 | 559.5 | 4.09× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,138.5 | 522.0 | 4.10× faster |
| broadcast shapes | 1,024 elements | 1,157.9 | 282.3 | 4.10× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,150.1 | 280.3 | 4.10× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,561.5 | 380.5 | 4.10× faster |
| determinant | 32 × 32 | 9,571.8 | 2,330.3 | 4.11× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,547.0 | 619.0 | 4.11× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,418.5 | 587.5 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,134.5 | 518.5 | 4.12× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,264.5 | 1,278.5 | 4.12× faster |
| diagflat | 3 elements | 3,699.3 | 897.6 | 4.12× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,598.0 | 630.0 | 4.12× faster |
| linalg.det | 32 × 32 | 9,693.9 | 2,348.7 | 4.13× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,471.5 | 598.5 | 4.13× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,410.5 | 583.0 | 4.13× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,257.5 | 304.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,408.0 | 582.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,191.5 | 527.5 | 4.15× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,345.5 | 323.5 | 4.16× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,434.0 | 585.0 | 4.16× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,303.0 | 553.0 | 4.16× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,275.5 | 546.0 | 4.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,596.5 | 621.0 | 4.18× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,127.5 | 508.5 | 4.18× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,162.8 | 277.8 | 4.19× faster |
| identity | 32 × 32 | 1,872.3 | 447.3 | 4.19× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,246.0 | 536.0 | 4.19× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,422.5 | 578.0 | 4.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,169.5 | 1,232.0 | 4.20× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,356.5 | 560.5 | 4.20× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,422.0 | 576.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,307.0 | 548.5 | 4.21× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,290.0 | 3,148.6 | 4.22× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,778.5 | 654.9 | 4.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,437.5 | 574.0 | 4.25× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,182.1 | 278.1 | 4.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,433.5 | 1,278.0 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,111.5 | 496.5 | 4.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,354.0 | 553.5 | 4.25× faster |
| Array method: any | 1,024 elements | 1,409.1 | 331.3 | 4.25× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,614.0 | 1,318.5 | 4.26× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,345.5 | 550.5 | 4.26× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,206.0 | 517.5 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,286.0 | 535.0 | 4.27× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,180.0 | 510.0 | 4.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,625.0 | 1,313.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,361.5 | 550.5 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,183.5 | 509.0 | 4.29× faster |
| positive | 1,024 elements | 828.7 | 193.1 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,406.5 | 560.5 | 4.29× faster |
| meshgrid | two 32-element vectors | 11,539.9 | 2,687.2 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,457.0 | 572.0 | 4.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,233.0 | 1,215.0 | 4.31× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,235.5 | 519.0 | 4.31× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,371.5 | 550.5 | 4.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,254.0 | 523.0 | 4.31× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,422.5 | 560.5 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,315.5 | 535.5 | 4.32× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,365.5 | 547.0 | 4.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,569.0 | 1,055.5 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,199.0 | 507.5 | 4.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,479.0 | 1,264.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,601.0 | 1,291.5 | 4.34× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,466.0 | 1,029.0 | 4.34× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,282.5 | 525.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,319.5 | 1,223.5 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,353.0 | 1,231.0 | 4.35× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,578.0 | 592.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,340.0 | 1,225.5 | 4.36× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,375.5 | 544.5 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,282.5 | 1,209.5 | 4.37× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,351.0 | 538.0 | 4.37× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 889.5 | 203.5 | 4.37× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,224.0 | 1,195.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,316.0 | 529.5 | 4.37× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,385.3 | 773.8 | 4.37× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,155.0 | 264.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,480.5 | 565.0 | 4.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,320.0 | 1,211.5 | 4.39× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,303.5 | 524.5 | 4.39× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,511.5 | 571.5 | 4.39× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,210.0 | 502.5 | 4.40× faster |
| broadcast to | 1,024 elements | 2,070.0 | 470.5 | 4.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,094.5 | 475.5 | 4.40× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,374.5 | 537.5 | 4.42× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,890.0 | 653.7 | 4.42× faster |
| where | 3 elements | 775.4 | 175.3 | 4.42× faster |
| broadcast to | 3 elements | 2,089.9 | 472.1 | 4.43× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,267.5 | 286.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,441.0 | 549.5 | 4.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,343.5 | 527.5 | 4.44× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,554.9 | 799.4 | 4.45× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,151.0 | 1,157.5 | 4.45× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,134.0 | 479.0 | 4.46× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,277.5 | 511.0 | 4.46× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,739.8 | 390.0 | 4.46× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,286.5 | 512.5 | 4.46× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,553.0 | 572.0 | 4.46× faster |
| std | 1,024 elements | 11,208.0 | 2,510.8 | 4.46× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,426.0 | 543.0 | 4.47× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,132.0 | 253.0 | 4.47× faster |
| Output reuse: radians | 512 × 3, float64 | 2,433.1 | 543.3 | 4.48× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,189.5 | 1,158.0 | 4.48× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,104.0 | 246.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,333.0 | 1,188.0 | 4.49× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,503.5 | 557.5 | 4.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,798.5 | 1,067.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,373.0 | 527.0 | 4.50× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,743.0 | 6,375.5 | 4.51× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,358.0 | 522.5 | 4.51× faster |
| repeat | 3 elements | 887.8 | 196.6 | 4.52× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,812.7 | 1,951.3 | 4.52× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,387.0 | 528.0 | 4.52× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,464.0 | 1,208.5 | 4.52× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,232.5 | 1,155.0 | 4.53× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,680.0 | 6,325.0 | 4.53× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,385.5 | 525.0 | 4.54× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,415.6 | 2,068.7 | 4.55× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,422.0 | 532.0 | 4.55× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,237.5 | 490.5 | 4.56× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,404.5 | 745.7 | 4.57× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,901.3 | 416.4 | 4.57× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,009.8 | 1,973.2 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,486.5 | 544.5 | 4.57× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,194.4 | 1,134.9 | 4.58× faster |
| Output reuse: std | 512 × 3, float64 | 29,133.0 | 6,360.4 | 4.58× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,528.5 | 552.0 | 4.58× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,279.0 | 497.0 | 4.59× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,408.0 | 524.5 | 4.59× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,912.2 | 416.1 | 4.60× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,286.5 | 497.5 | 4.60× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,549.0 | 554.5 | 4.60× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,540.5 | 1,204.0 | 4.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,197.5 | 477.5 | 4.60× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,353.0 | 511.0 | 4.60× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,449.5 | 531.5 | 4.61× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,332.0 | 506.0 | 4.61× faster |
| fabs | 1,024 elements | 1,765.5 | 382.9 | 4.61× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,365.0 | 512.5 | 4.61× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,292.4 | 1,146.1 | 4.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,597.5 | 562.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,434.0 | 526.5 | 4.62× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,261.5 | 489.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,322.0 | 502.0 | 4.63× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,449.5 | 529.5 | 4.63× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,410.5 | 521.0 | 4.63× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,864.5 | 617.5 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,478.0 | 534.0 | 4.64× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 921.5 | 198.5 | 4.64× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,326.5 | 501.0 | 4.64× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,401.0 | 516.5 | 4.65× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 944.8 | 203.1 | 4.65× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,139.0 | 244.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,327.5 | 498.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,444.5 | 523.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,455.0 | 524.5 | 4.68× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,368.5 | 506.0 | 4.68× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,263.5 | 483.0 | 4.69× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,386.0 | 509.0 | 4.69× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,400.5 | 511.5 | 4.69× faster |
| matmul | 3 elements | 787.5 | 167.8 | 4.69× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,431.0 | 517.5 | 4.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,804.6 | 596.5 | 4.70× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 924.0 | 196.5 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,432.5 | 517.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,516.0 | 534.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,488.5 | 528.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,917.5 | 619.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,989.5 | 1,057.5 | 4.72× faster |
| interp.unordered | 1,024 elements | 61,436.0 | 13,017.3 | 4.72× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,374.5 | 503.0 | 4.72× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,465.0 | 522.0 | 4.72× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,133.5 | 240.0 | 4.72× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,654.6 | 561.7 | 4.73× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,408.0 | 509.5 | 4.73× faster |
| Output reuse: mean | 512 × 3, float64 | 11,314.2 | 2,393.8 | 4.73× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,507.0 | 530.0 | 4.73× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,418.0 | 511.0 | 4.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,842.0 | 1,023.0 | 4.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,921.5 | 1,249.0 | 4.74× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,281.5 | 481.0 | 4.74× faster |
| vecdot | 3 elements | 738.1 | 155.6 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,219.5 | 257.0 | 4.75× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,902.5 | 822.0 | 4.75× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,946.0 | 5,248.5 | 4.75× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 689.8 | 145.1 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,509.5 | 527.5 | 4.76× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,133.0 | 238.0 | 4.76× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,450.7 | 724.6 | 4.76× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,349.8 | 6,142.2 | 4.78× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,517.0 | 525.5 | 4.79× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,395.5 | 499.0 | 4.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,708.0 | 980.5 | 4.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,396.5 | 499.0 | 4.80× faster |
| 2D vector addition | existing row, tuple as left operand | 712.1 | 148.1 | 4.81× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,403.5 | 499.5 | 4.81× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,152.5 | 239.0 | 4.82× faster |
| 2D vector subtraction | existing row, tuple as left operand | 708.7 | 146.9 | 4.82× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 864.0 | 179.0 | 4.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,152.0 | 238.5 | 4.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,112.0 | 1,057.0 | 4.84× faster |
| 2D vector subtraction | existing row, tuple as right operand | 696.6 | 144.0 | 4.84× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,224.5 | 253.0 | 4.84× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 867.5 | 179.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,246.0 | 463.0 | 4.85× faster |
| array | 1,024 elements | 30,219.7 | 6,228.7 | 4.85× faster |
| 2D vector addition | existing row, tuple as right operand | 709.9 | 146.3 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,515.0 | 517.0 | 4.86× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,911.4 | 6,147.1 | 4.87× faster |
| outer | 3 elements | 1,722.6 | 353.5 | 4.87× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,309.6 | 268.3 | 4.88× faster |
| Output reuse: var | 512 × 3, float64 | 28,404.9 | 5,817.6 | 4.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,548.0 | 520.5 | 4.90× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,402.0 | 490.0 | 4.90× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,380.0 | 484.0 | 4.92× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 718.9 | 146.1 | 4.92× faster |
| Arguments: std correction | 512 × 3, float64 | 29,938.1 | 6,071.4 | 4.93× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 942.0 | 191.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,916.0 | 995.0 | 4.94× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 696.6 | 140.8 | 4.95× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 723.3 | 146.1 | 4.95× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 720.0 | 145.1 | 4.96× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,351.0 | 473.5 | 4.97× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,297.0 | 462.5 | 4.97× faster |
| 3D vector addition | existing row, tuple as right operand | 732.6 | 147.3 | 4.97× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,393.0 | 480.0 | 4.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,858.5 | 974.0 | 4.99× faster |
| 3D vector addition | existing row, tuple as left operand | 748.0 | 149.3 | 5.01× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,692.8 | 536.6 | 5.02× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,313.5 | 460.5 | 5.02× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,475.5 | 492.5 | 5.03× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,702.2 | 536.7 | 5.03× faster |
| 3D vector subtraction | existing row, tuple as right operand | 730.7 | 145.1 | 5.04× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,524.5 | 501.0 | 5.04× faster |
| 3D vector subtraction | existing row, tuple as left operand | 744.0 | 147.1 | 5.06× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,392.5 | 472.5 | 5.06× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,142.0 | 225.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,721.5 | 929.5 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,416.5 | 473.5 | 5.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,406.0 | 1,254.0 | 5.11× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,481.5 | 1,464.5 | 5.11× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,363.2 | 5,545.0 | 5.12× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 749.6 | 146.4 | 5.12× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 755.4 | 147.4 | 5.12× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,007.8 | 5,655.3 | 5.13× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 730.5 | 142.1 | 5.14× faster |
| Arguments: var correction | 512 × 3, float64 | 28,799.3 | 5,597.2 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,516.0 | 487.5 | 5.16× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,884.7 | 558.7 | 5.16× faster |
| deg2rad | 1,024 elements | 1,749.8 | 338.8 | 5.16× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,473.5 | 478.0 | 5.17× faster |
| Array method: sum | 3 elements | 542.4 | 104.5 | 5.19× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,831.6 | 545.5 | 5.19× faster |
| radians | 1,024 elements | 1,749.6 | 336.3 | 5.20× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,399.1 | 458.6 | 5.23× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,460.1 | 1,041.2 | 5.24× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,301.0 | 4,631.5 | 5.25× faster |
| zeros like: dtype=bool | 8 elements | 1,062.5 | 202.4 | 5.25× faster |
| Array method: mean | 1,024 elements | 2,411.3 | 457.3 | 5.27× faster |
| searchsorted | 3 elements | 885.1 | 167.7 | 5.28× faster |
| meshgrid | two 3-element vectors | 10,329.8 | 1,954.7 | 5.28× faster |
| linspace | 1,024 elements | 5,384.7 | 997.4 | 5.40× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,991.4 | 1,846.6 | 5.41× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,072.1 | 936.4 | 5.42× faster |
| integer operator.matmul | 3 elements, int64 | 805.1 | 142.8 | 5.64× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,867.3 | 1,569.7 | 5.65× faster |
| Arguments: interp period | 8 elements | 9,277.6 | 1,640.4 | 5.66× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,602.4 | 11,937.0 | 5.66× faster |
| argsort | 3 elements, non-monotonic | 1,143.2 | 201.6 | 5.67× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,175.0 | 383.1 | 5.68× faster |
| around | 3 elements | 996.8 | 175.5 | 5.68× faster |
| Array method: all | 3 elements | 1,020.0 | 177.7 | 5.74× faster |
| zeros like: dtype=bool | 512 elements | 1,145.9 | 199.5 | 5.74× faster |
| zeros like: dtype=int | 8 elements | 1,070.6 | 186.0 | 5.76× faster |
| zeros like: dtype=float | 8 elements | 1,079.9 | 187.3 | 5.77× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,111.9 | 11,746.5 | 5.80× faster |
| inner | 3 elements | 731.7 | 125.5 | 5.83× faster |
| interp.periodic | 3 elements | 9,000.9 | 1,536.0 | 5.86× faster |
| isclose | 1,024 elements | 16,609.3 | 2,820.8 | 5.89× faster |
| argmax | 3 elements | 923.9 | 153.9 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,504.5 | 415.0 | 6.03× faster |
| zeros like: dtype=float | 512 elements | 1,315.1 | 217.7 | 6.04× faster |
| argmin | 3 elements | 928.3 | 153.3 | 6.06× faster |
| zeros like: dtype=int | 512 elements | 1,327.8 | 219.0 | 6.06× faster |
| sum | 1,024 elements | 1,574.3 | 259.5 | 6.07× faster |
| 2D vector cross product | pre-existing rows | 452.5 | 74.3 | 6.09× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,067.0 | 983.5 | 6.17× faster |
| Output reuse: sum | 8 × 3, float64 | 1,870.7 | 303.1 | 6.17× faster |
| operator.matmul | 3 elements | 818.1 | 131.5 | 6.22× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,829.5 | 2,055.8 | 6.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,792.0 | 607.5 | 6.24× faster |
| Array protocol: repr | 1,024 int64 elements | 29,664.5 | 4,750.1 | 6.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,875.0 | 617.0 | 6.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,334.0 | 371.5 | 6.28× faster |
| ones like | 3 elements | 1,032.8 | 164.3 | 6.29× faster |
| in-place left shift | 3 elements | 937.5 | 149.0 | 6.29× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,583.4 | 9,937.4 | 6.30× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,510.0 | 397.5 | 6.31× faster |
| Array method: mean | 3 elements | 1,979.4 | 312.1 | 6.34× faster |
| in-place bitwise xor | 3 elements | 914.0 | 143.5 | 6.37× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,468.5 | 383.0 | 6.45× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,236.0 | 657.1 | 6.45× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,579.4 | 395.8 | 6.52× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,184.8 | 641.4 | 6.52× faster |
| random.uniform | 3 elements | 1,641.8 | 251.3 | 6.53× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,252.2 | 649.9 | 6.54× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,697.8 | 259.1 | 6.55× faster |
| hstack | 3 elements | 1,240.0 | 189.1 | 6.56× faster |
| ptp | 3 elements | 2,045.6 | 311.4 | 6.57× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,798.9 | 272.9 | 6.59× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,436.0 | 368.5 | 6.61× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,351.3 | 3,524.5 | 6.63× faster |
| in-place bitwise and | 3 elements | 925.0 | 139.5 | 6.63× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,625.0 | 5,521.1 | 6.63× faster |
| tile | 1,024 elements | 2,900.6 | 437.2 | 6.63× faster |
| in-place bitwise or | 3 elements | 924.5 | 139.0 | 6.65× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,667.6 | 249.8 | 6.68× faster |
| round | 3 elements | 879.1 | 131.6 | 6.68× faster |
| in-place right shift | 3 elements | 930.0 | 139.0 | 6.69× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,640.5 | 543.0 | 6.70× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,180.5 | 324.5 | 6.72× faster |
| allclose | 1,024 elements | 18,741.8 | 2,767.5 | 6.77× faster |
| ravel multi index | 1,024 elements | 5,750.0 | 848.2 | 6.78× faster |
| Output reuse: all | 512 × 3, float64 | 8,496.6 | 1,251.6 | 6.79× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,849.4 | 272.1 | 6.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,297.0 | 337.0 | 6.82× faster |
| zeros like | 1,024 elements | 1,254.6 | 180.4 | 6.95× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,242.8 | 178.5 | 6.96× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 70,282.1 | 10,035.1 | 7.00× faster |
| isneginf | 3 elements | 1,206.8 | 172.0 | 7.02× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,357.5 | 334.0 | 7.06× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,431.4 | 4,583.0 | 7.08× faster |
| Arguments: unique options | 512 elements | 31,657.7 | 4,460.8 | 7.10× faster |
| Output reuse: all | 8 × 3, float64 | 1,822.5 | 255.5 | 7.13× faster |
| Output reuse: prod | 8 × 3, float64 | 1,827.9 | 256.0 | 7.14× faster |
| cumsum | 3 elements | 1,310.1 | 182.9 | 7.16× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,055.5 | 2,786.3 | 7.20× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,463.4 | 203.1 | 7.21× faster |
| indices | 2 × 2 | 2,245.1 | 311.3 | 7.21× faster |
| ones | 3 elements | 779.1 | 107.8 | 7.23× faster |
| linspace: dtype=int64 | 8 samples | 5,651.9 | 781.9 | 7.23× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,330.5 | 322.0 | 7.24× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,439.5 | 610.8 | 7.27× faster |
| Output reuse: amin | 8 × 3, float64 | 2,072.5 | 283.7 | 7.31× faster |
| Output reuse: amax | 8 × 3, float64 | 2,071.3 | 279.1 | 7.42× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,347.0 | 316.0 | 7.43× faster |
| Output reuse: any | 8 × 3, float64 | 1,843.6 | 248.0 | 7.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,683.5 | 493.0 | 7.47× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,518.0 | 2,066.5 | 7.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,675.0 | 1,547.5 | 7.54× faster |
| diagflat | 32 elements | 4,254.2 | 561.0 | 7.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,215.0 | 289.5 | 7.65× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,303.0 | 300.0 | 7.68× faster |
| clip | 3 elements | 1,713.2 | 222.2 | 7.71× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,736.2 | 610.9 | 7.75× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,653.4 | 212.0 | 7.80× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,808.0 | 614.0 | 7.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,235.0 | 285.0 | 7.84× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,083.5 | 390.5 | 7.90× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,266.5 | 1,924.5 | 7.93× faster |
| 3D vector dot product | pre-existing rows | 546.5 | 68.8 | 7.94× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,275.0 | 3,430.5 | 7.95× faster |
| Output reuse: amin | 512 × 3, float64 | 18,810.7 | 2,352.5 | 8.00× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,590.0 | 7,671.8 | 8.03× faster |
| zeros like | 3 elements | 935.6 | 116.5 | 8.03× faster |
| dot | 3 elements | 544.5 | 67.8 | 8.03× faster |
| mean | 1,024 elements | 2,629.0 | 327.2 | 8.03× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,575.5 | 320.5 | 8.04× faster |
| 2D vector dot product | pre-existing rows | 541.0 | 67.2 | 8.05× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,340.0 | 289.5 | 8.08× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,169.2 | 7,652.5 | 8.12× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,529.3 | 7,680.8 | 8.14× faster |
| Output reuse: amax | 512 × 3, float64 | 18,828.4 | 2,305.0 | 8.17× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,129.0 | 7,570.3 | 8.21× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,580.1 | 7,573.4 | 8.26× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,788.5 | 576.9 | 8.30× faster |
| any | 3 elements | 1,809.9 | 217.7 | 8.31× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,458.9 | 174.0 | 8.38× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,108.5 | 2,397.0 | 8.39× faster |
| determinant | 3 × 3 | 2,249.3 | 265.5 | 8.47× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,870.8 | 573.1 | 8.50× faster |
| unique: return index | 8 elements | 4,700.7 | 552.9 | 8.50× faster |
| prod | 3 elements | 1,298.5 | 151.7 | 8.56× faster |
| linalg.det | 3 × 3 | 2,274.8 | 263.3 | 8.64× faster |
| 3D vector squared length | pre-existing rows | 584.3 | 66.8 | 8.75× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,600.5 | 181.8 | 8.80× faster |
| 2D vector squared length | pre-existing rows | 591.0 | 66.8 | 8.85× faster |
| squared length | 3 elements | 596.8 | 67.0 | 8.91× faster |
| cumprod | 3 elements | 1,229.4 | 137.0 | 8.97× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,000.1 | 2,216.7 | 9.02× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,709.0 | 2,290.4 | 9.04× faster |
| isposinf | 3 elements | 1,550.6 | 170.0 | 9.12× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,355.3 | 2,227.0 | 9.14× faster |
| linspace: dtype=float64 | 8 samples | 4,813.6 | 522.7 | 9.21× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,735.5 | 3,163.5 | 9.40× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,827.0 | 6,131.9 | 9.43× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,950.8 | 308.8 | 9.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,187.5 | 1,587.5 | 9.57× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,624.7 | 169.2 | 9.60× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,836.1 | 191.0 | 9.61× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,809.7 | 188.1 | 9.62× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,995.2 | 311.3 | 9.62× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,389.2 | 6,062.9 | 9.63× faster |
| Output reuse: prod | 512 × 3, float64 | 8,664.0 | 892.0 | 9.71× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,716.5 | 6,044.6 | 9.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,271.0 | 1,563.5 | 9.77× faster |
| linspace: endpoint=False | 8 samples | 3,848.0 | 392.6 | 9.80× faster |
| linspace: dtype=bool | 8 samples | 5,349.8 | 543.7 | 9.84× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,384.2 | 6,011.0 | 9.88× faster |
| Output reuse: any | 512 × 3, float64 | 7,571.5 | 748.3 | 10.12× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,198.5 | 901.6 | 10.20× faster |
| any | 1,024 elements | 2,208.9 | 216.3 | 10.21× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,018.1 | 191.3 | 10.55× faster |
| linspace: retstep=True | 8 samples | 4,462.4 | 417.7 | 10.68× faster |
| amax | 3 elements | 1,220.0 | 114.0 | 10.70× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,707.9 | 343.9 | 10.78× faster |
| sum | 3 elements | 1,255.8 | 116.2 | 10.81× faster |
| amin | 3 elements | 1,230.7 | 113.7 | 10.82× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,752.5 | 340.0 | 11.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,685.8 | 5,488.1 | 11.06× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,716.3 | 5,440.5 | 11.16× faster |
| unravel index | 1,024 elements | 15,435.1 | 1,369.0 | 11.27× faster |
| nansum | 3 elements, finite/NaN | 3,480.0 | 308.3 | 11.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,860.5 | 5,599.6 | 11.40× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,682.6 | 5,380.4 | 11.46× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,489.0 | 1,083.0 | 11.53× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,908.3 | 252.1 | 11.54× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,757.0 | 5,512.4 | 11.57× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,158.9 | 5,499.1 | 11.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,938.5 | 1,270.5 | 11.76× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,871.6 | 5,427.3 | 11.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,320.5 | 1,046.5 | 11.77× faster |
| mean | 3 elements | 2,198.6 | 185.2 | 11.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,625.5 | 387.5 | 11.94× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,244.5 | 1,274.0 | 11.97× faster |
| tile | 3 elements | 2,295.0 | 191.2 | 12.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,001.9 | 1,331.1 | 12.02× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,390.0 | 1,023.5 | 12.11× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,312.0 | 1,009.5 | 12.20× faster |
| Output reuse: mean | 8 × 3, float64 | 3,922.2 | 319.4 | 12.28× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,671.3 | 21,557.7 | 12.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,341.5 | 1,056.5 | 12.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,546.5 | 357.0 | 12.74× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,400.0 | 1,035.0 | 12.95× faster |
| all | 3 elements | 1,663.5 | 128.3 | 12.97× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,359.5 | 1,026.5 | 13.01× faster |
| roll | 1,024 elements | 6,271.6 | 481.1 | 13.04× faster |
| 2D vector distance | pre-existing rows | 1,578.7 | 120.7 | 13.08× faster |
| distance | 3 elements | 1,574.5 | 120.3 | 13.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,281.0 | 1,012.0 | 13.12× faster |
| argwhere | 3 elements | 1,924.8 | 146.5 | 13.14× faster |
| 3D vector squared distance | pre-existing rows | 1,014.6 | 76.7 | 13.23× faster |
| linalg.norm | 3 elements | 1,070.8 | 79.3 | 13.50× faster |
| 2D vector squared distance | pre-existing rows | 1,033.0 | 76.4 | 13.52× faster |
| unique: axis=0, return counts | 512 × 2 | 196,112.7 | 14,497.9 | 13.53× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,945.8 | 217.3 | 13.56× faster |
| 3D vector distance | pre-existing rows | 1,639.4 | 120.6 | 13.59× faster |
| squared distance | 3 elements | 1,041.8 | 76.1 | 13.69× faster |
| 3D vector length (norm) | pre-existing rows | 1,098.3 | 78.8 | 13.94× faster |
| random.randint | 3 elements | 4,080.5 | 285.5 | 14.29× faster |
| 2D vector length (norm) | pre-existing rows | 1,109.6 | 77.6 | 14.30× faster |
| unique: axis=0, return index | 512 × 2 | 207,242.3 | 14,328.9 | 14.46× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,542.5 | 778.5 | 14.83× faster |
| normalize | 3 elements | 1,761.4 | 118.5 | 14.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,730.5 | 784.0 | 14.96× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,528.2 | 165.9 | 15.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,727.0 | 766.0 | 15.31× faster |
| roll | 3 elements | 5,614.6 | 366.4 | 15.32× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,166.3 | 14,933.1 | 15.35× faster |
| 3D vector normalization | pre-existing rows | 1,840.3 | 118.6 | 15.52× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,687.0 | 300.4 | 15.60× faster |
| 2D vector normalization | pre-existing rows | 1,837.4 | 117.6 | 15.62× faster |
| Output reuse: var | 8 × 3, float64 | 9,717.0 | 621.5 | 15.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,614.0 | 740.0 | 15.69× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,087.9 | 191.1 | 16.16× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,585.5 | 764.5 | 16.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,873.0 | 780.5 | 16.49× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,515.0 | 757.0 | 16.53× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,434.5 | 746.5 | 16.66× faster |
| Output reuse: std | 8 × 3, float64 | 10,189.2 | 603.4 | 16.89× faster |
| linspace | 3 elements | 4,195.2 | 248.3 | 16.90× faster |
| nanmin | 3 elements, finite/NaN | 2,415.5 | 139.1 | 17.37× faster |
| nanmax | 3 elements, finite/NaN | 2,415.7 | 137.3 | 17.59× faster |
| unique: return counts | 8 elements | 8,807.7 | 485.9 | 18.13× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,676.4 | 807.2 | 18.18× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,048.2 | 542.0 | 18.54× faster |
| Arguments: unique equal nan | 8 elements | 8,584.3 | 457.1 | 18.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,660.5 | 561.0 | 19.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,673.5 | 545.0 | 19.58× faster |
| Arguments: var correction | 8 × 3, float64 | 9,772.3 | 493.8 | 19.79× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,981.6 | 477.5 | 20.90× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,561.9 | 505.0 | 20.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,286.0 | 524.5 | 21.52× faster |
| Array protocol: contains | 3 int64 elements | 1,460.7 | 67.6 | 21.61× faster |
| Arguments: std correction | 8 × 3, float64 | 10,467.7 | 456.4 | 22.94× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,348.0 | 494.5 | 22.95× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,358.8 | 451.3 | 22.95× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,916.7 | 800.8 | 23.62× faster |
| Arguments: unique options | 8 elements | 18,521.5 | 754.2 | 24.56× faster |
| isclose | 3 elements | 12,984.4 | 511.6 | 25.38× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,904.0 | 492.0 | 26.23× faster |
| unique | 3 elements | 7,266.0 | 265.9 | 27.33× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,264.0 | 484.5 | 27.38× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,661.0 | 507.0 | 28.92× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,442.0 | 494.5 | 29.21× faster |
| std | 3 elements | 9,116.2 | 278.2 | 32.77× faster |
| allclose | 3 elements | 14,858.2 | 351.8 | 42.23× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,896.2 | 873.0 | 49.14× faster |
| unique: axis=0, return index | 8 × 2 | 31,816.6 | 640.6 | 49.67× faster |
| unique: axis=0, return counts | 8 × 2 | 38,917.9 | 657.0 | 59.24× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,031.8 | 875.9 | 59.40× faster |
| cross | 3 elements | 14,758.5 | 127.5 | 115.75× faster |
| 3D vector cross product | pre-existing rows | 14,991.4 | 127.5 | 117.58× faster |
| Array protocol: repr | 3 int64 elements | 19,306.3 | 104.6 | 184.57× faster |
| coplanar | 4 points | 20,118.5 | 70.6 | 284.96× faster |
| coplanar | 1,024 points | 1,107,880.7 | 2,325.7 | 476.36× faster |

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

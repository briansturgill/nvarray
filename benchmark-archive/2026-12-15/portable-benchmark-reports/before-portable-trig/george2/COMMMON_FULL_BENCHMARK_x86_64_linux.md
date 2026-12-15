# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 12:42 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1864/1997**
Median nvarray vs NumPy: **2.51× faster** · Average nvarray vs NumPy: **4.31× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 735.1 | 2,484.5 | 3.38× slower |
| rint **NumPy wins** | 1,024 elements | 623.9 | 1,971.0 | 3.16× slower |
| floor **NumPy wins** | 1,024 elements | 611.5 | 1,910.4 | 3.12× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 745.9 | 2,225.3 | 2.98× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 758.0 | 2,232.3 | 2.94× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 754.4 | 2,042.9 | 2.71× slower |
| ceil **NumPy wins** | 1,024 elements | 611.4 | 1,486.4 | 2.43× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,369.6 | 3,321.2 | 2.42× slower |
| right shift **NumPy wins** | 1,024 elements | 762.5 | 1,706.9 | 2.24× slower |
| trunc **NumPy wins** | 1,024 elements | 645.3 | 1,437.9 | 2.23× slower |
| fmin.different **NumPy wins** | 1,024 elements | 671.4 | 1,458.3 | 2.17× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 799.9 | 1,679.1 | 2.10× slower |
| fmin **NumPy wins** | 1,024 elements | 735.9 | 1,502.5 | 2.04× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,254.0 | 8,456.5 | 1.99× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,249.5 | 12,367.6 | 1.98× slower |
| fmax **NumPy wins** | 1,024 elements | 764.4 | 1,494.9 | 1.96× slower |
| equal **NumPy wins** | 1,024 elements | 620.0 | 1,175.6 | 1.90× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,774.5 | 3,344.5 | 1.88× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,609.0 | 8,550.0 | 1.86× slower |
| floor divide **NumPy wins** | 1,024 elements | 9,335.4 | 17,120.0 | 1.83× slower |
| divide **NumPy wins** | 1,024 elements | 951.6 | 1,743.8 | 1.83× slower |
| true divide **NumPy wins** | 1,024 elements | 962.9 | 1,744.8 | 1.81× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,619.6 | 2,823.0 | 1.74× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,740.3 | 4,757.9 | 1.74× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,927.5 | 8,469.5 | 1.72× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,043.5 | 8,528.0 | 1.69× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,395.9 | 2,253.4 | 1.61× slower |
| less **NumPy wins** | 1,024 elements | 595.2 | 954.8 | 1.60× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,446.0 | 2,255.5 | 1.56× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 627.7 | 978.9 | 1.56× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,578.7 | 2,451.1 | 1.55× slower |
| sign **NumPy wins** | 1,024 elements | 1,200.4 | 1,856.8 | 1.55× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,371.4 | 2,115.0 | 1.54× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,999.2 | 6,050.6 | 1.51× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,402.1 | 2,113.4 | 1.51× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,180.8 | 4,758.4 | 1.50× slower |
| minimum **NumPy wins** | 1,024 elements | 704.9 | 1,053.1 | 1.49× slower |
| Array method: max **NumPy wins** | 1,024 elements | 731.0 | 1,087.3 | 1.49× slower |
| Array method: min **NumPy wins** | 1,024 elements | 732.8 | 1,086.1 | 1.48× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 799.1 | 1,176.7 | 1.47× slower |
| round **NumPy wins** | 1,024 elements | 1,283.6 | 1,889.3 | 1.47× slower |
| maximum **NumPy wins** | 1,024 elements | 719.9 | 1,051.5 | 1.46× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,302.5 | 6,178.0 | 1.44× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,309.5 | 6,134.5 | 1.42× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,035.5 | 2,880.0 | 1.41× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 834.6 | 1,176.9 | 1.41× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,046.6 | 2,885.6 | 1.41× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 661.0 | 927.1 | 1.40× slower |
| around **NumPy wins** | 1,024 elements | 1,399.9 | 1,959.0 | 1.40× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 687.9 | 960.3 | 1.40× slower |
| random.uniform **NumPy wins** | 1,024 elements | 8,973.7 | 12,494.3 | 1.39× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,162.9 | 1,588.4 | 1.37× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,213.9 | 12,533.0 | 1.36× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,490.9 | 18,889.6 | 1.30× slower |
| not equal **NumPy wins** | 1,024 elements | 575.0 | 748.6 | 1.30× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,607.9 | 4,672.5 | 1.30× slower |
| greater equal **NumPy wins** | 1,024 elements | 737.1 | 945.2 | 1.28× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,211.1 | 7,910.1 | 1.27× slower |
| isnan **NumPy wins** | 1,024 elements | 565.7 | 716.8 | 1.27× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,655.1 | 4,603.5 | 1.26× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,920.5 | 6,170.5 | 1.25× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,048.5 | 7,571.0 | 1.25× slower |
| arctan **NumPy wins** | 1,024 elements | 6,203.7 | 7,702.2 | 1.24× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,070.0 | 7,524.5 | 1.24× slower |
| less equal **NumPy wins** | 1,024 elements | 544.5 | 665.5 | 1.22× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,071.5 | 6,178.5 | 1.22× slower |
| logical or **NumPy wins** | 1,024 elements | 1,606.2 | 1,936.3 | 1.21× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,907.7 | 10,725.2 | 1.20× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 795.6 | 956.2 | 1.20× slower |
| greater **NumPy wins** | 1,024 elements | 580.6 | 691.4 | 1.19× slower |
| isfinite **NumPy wins** | 1,024 elements | 600.8 | 713.6 | 1.19× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,187.7 | 1,407.4 | 1.18× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 795.8 | 938.9 | 1.18× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,481.8 | 1,739.5 | 1.17× slower |
| sqrt out **NumPy wins** | 512 elements | 775.8 | 904.3 | 1.17× slower |
| left shift **NumPy wins** | 1,024 elements | 688.8 | 801.0 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,353.0 | 21,329.5 | 1.16× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, contiguous | 4,557.0 | 5,282.0 | 1.16× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,603.4 | 1,855.1 | 1.16× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 840.2 | 962.9 | 1.15× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,908.5 | 20,472.5 | 1.14× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 1,232.5 | 1,407.0 | 1.14× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,679.3 | 25,760.4 | 1.14× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,003.0 | 20,393.0 | 1.13× slower |
| vecdot **NumPy wins** | 1,024 elements | 833.7 | 943.5 | 1.13× slower |
| isinf **NumPy wins** | 1,024 elements | 599.1 | 672.9 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,967.0 | 19,047.0 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,086.5 | 21,348.5 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,047.5 | 19,055.0 | 1.12× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,502.4 | 2,794.6 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,916.0 | 18,875.5 | 1.12× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,731.0 | 5,260.0 | 1.11× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 599.9 | 666.7 | 1.11× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,981.5 | 20,976.5 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,010.5 | 18,762.5 | 1.10× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,060.0 | 21,007.0 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,498.0 | 21,477.5 | 1.10× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 62,886.2 | 69,025.3 | 1.10× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,815.0 | 5,278.5 | 1.10× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,878.0 | 5,323.5 | 1.09× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 922.0 | 1,001.0 | 1.09× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,656.7 | 14,798.5 | 1.08× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,935.5 | 5,335.0 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,761.0 | 21,310.0 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,847.0 | 19,150.5 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,850.5 | 19,145.5 | 1.07× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 738.2 | 791.7 | 1.07× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 621.0 | 665.6 | 1.07× slower |
| 2D arcsin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 913.0 | 976.5 | 1.07× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,734.2 | 68,999.0 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.7 | 88.1 | 1.07× slower |
| logical and **NumPy wins** | 1,024 elements | 1,625.1 | 1,722.5 | 1.06× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,138.4 | 12,852.7 | 1.06× slower |
| argmin **NumPy wins** | 1,024 elements | 1,112.1 | 1,173.3 | 1.06× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,548.0 | 19,534.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.7 | 87.0 | 1.05× slower |
| argmax **NumPy wins** | 1,024 elements | 1,114.5 | 1,171.0 | 1.05× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,750.5 | 19,559.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 82.6 | 85.9 | 1.04× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 632.9 | 658.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 83.4 | 86.3 | 1.03× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,236.0 | 18,856.0 | 1.03× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,232.5 | 18,824.0 | 1.03× slower |
| 2D logical or with broadcast output **NumPy wins** | 512 × 3, int64/int64, contiguous | 3,742.0 | 3,850.5 | 1.03× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, reversed | 5,211.5 | 5,335.5 | 1.02× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,548.0 | 9,760.4 | 1.02× slower |
| logical not **NumPy wins** | 1,024 elements | 1,077.0 | 1,099.1 | 1.02× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 659.6 | 665.8 | 1.01× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,521.3 | 69,054.3 | 1.01× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 21,926.5 | 22,079.0 | 1.01× slower |
| divmod **NumPy wins** | 1,024 elements | 10,306.9 | 10,366.9 | 1.01× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 663.3 | 667.0 | 1.01× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 666.8 | 668.3 | 1.00× slower |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,345.5 | 5,327.5 | 1.00× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,616.0 | 21,511.0 | 1.00× faster |
| integer greater equal | 1,024 elements, int64 | 669.5 | 665.0 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 47.5 | 46.9 | 1.01× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,407.5 | 5,335.0 | 1.01× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,171.0 | 69,008.7 | 1.02× faster |
| log | 1,024 elements | 6,064.4 | 5,917.9 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 25,271.4 | 24,642.9 | 1.03× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,121.5 | 1,091.5 | 1.03× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,520.0 | 5,334.0 | 1.03× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,142.5 | 1,101.4 | 1.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,415.4 | 8,098.2 | 1.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,508.0 | 5,292.5 | 1.04× faster |
| Array protocol: len | 3 int64 elements | 49.1 | 47.1 | 1.04× faster |
| integer remainder | 1,024 elements, int64 | 8,463.8 | 8,106.4 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,385.6 | 59,741.6 | 1.04× faster |
| integer mod | 1,024 elements, int64 | 8,489.8 | 8,104.5 | 1.05× faster |
| Array method: astype | 1,024 elements | 801.7 | 761.2 | 1.05× faster |
| Output reuse: log | 512 × 3, float64 | 8,803.4 | 8,336.0 | 1.06× faster |
| integer operator.less | 1,024 elements, int64 | 696.8 | 658.1 | 1.06× faster |
| integer operator.greater equal | 1,024 elements, int64 | 698.8 | 659.9 | 1.06× faster |
| Output reuse: square | 512 × 3, float64 | 745.5 | 691.7 | 1.08× faster |
| in-place mod | 1,024 elements | 9,095.0 | 8,426.5 | 1.08× faster |
| unique | 1,024 elements | 10,554.9 | 9,755.7 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 285.5 | 263.1 | 1.09× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,100.9 | 1,013.5 | 1.09× faster |
| Array method: tobytes | 1,024 elements | 215.8 | 198.1 | 1.09× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,386.5 | 4,930.5 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,473.8 | 64,426.3 | 1.09× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,593.6 | 3,280.6 | 1.10× faster |
| integer operator.less equal | 1,024 elements, int64 | 722.3 | 658.6 | 1.10× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,290.1 | 2,086.8 | 1.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,404.0 | 4,922.5 | 1.10× faster |
| Output reuse: arctan | 8 × 3, float64 | 511.8 | 465.8 | 1.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,489.5 | 4,987.5 | 1.10× faster |
| Output reuse: greater equal | 512 × 3, float64 | 849.7 | 770.0 | 1.10× faster |
| pow | 1,024 elements | 17,068.2 | 15,460.2 | 1.10× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.5 | 815.5 | 1.10× faster |
| power | 1,024 elements | 17,097.9 | 15,452.2 | 1.11× faster |
| pow | 3 elements | 412.8 | 372.5 | 1.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,468.0 | 4,933.5 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 898.5 | 809.5 | 1.11× faster |
| Array method: tolist | 1,024 elements | 14,156.5 | 12,706.0 | 1.11× faster |
| Output reuse: log | 8 × 3, float64 | 501.8 | 450.1 | 1.11× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,481.2 | 2,220.1 | 1.12× faster |
| Array method: tolist | 3 elements | 125.2 | 112.0 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.6 | 126.5 | 1.12× faster |
| ptp | 1,024 elements | 2,434.3 | 2,171.2 | 1.12× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,256.9 | 1,120.1 | 1.12× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,625.0 | 3,230.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 944.0 | 840.5 | 1.12× faster |
| log1p | 1,024 elements | 8,370.9 | 7,446.0 | 1.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,488.0 | 7,550.0 | 1.12× faster |
| normalize | 1,024 elements | 2,760.2 | 2,450.4 | 1.13× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,064.5 | 944.0 | 1.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,584.0 | 7,610.5 | 1.13× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,041.9 | 15,982.1 | 1.13× faster |
| power | 3 elements | 421.4 | 372.7 | 1.13× faster |
| bincount | 1,024 elements | 1,300.3 | 1,149.9 | 1.13× faster |
| linalg.norm | 1,024 elements | 1,190.7 | 1,050.7 | 1.13× faster |
| square | 1,024 elements | 630.8 | 556.5 | 1.13× faster |
| Output reuse: signbit | 512 × 3, float64 | 595.8 | 524.9 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 139.7 | 122.4 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 138.5 | 121.3 | 1.14× faster |
| Array method: transpose | 1,024 elements | 236.1 | 206.5 | 1.14× faster |
| mod | 1,024 elements | 8,289.5 | 7,242.6 | 1.14× faster |
| arctan2 | 1,024 elements | 16,652.4 | 14,526.3 | 1.15× faster |
| remainder | 1,024 elements | 8,292.9 | 7,224.8 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.5 | 118.9 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 135.6 | 118.1 | 1.15× faster |
| Output reuse: log1p | 8 × 3, float64 | 563.6 | 482.6 | 1.17× faster |
| Output reuse: degrees | 8 × 3, float64 | 399.9 | 341.7 | 1.17× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,365.7 | 15,680.3 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 178.5 | 152.1 | 1.17× faster |
| Array method: transpose | 3 elements | 237.8 | 202.3 | 1.18× faster |
| Output reuse: arcsin | 8 × 3, float64 | 545.3 | 463.4 | 1.18× faster |
| Output reuse: trunc | 8 × 3, float64 | 386.7 | 327.7 | 1.18× faster |
| remainder | 3 elements | 403.1 | 341.0 | 1.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,567.5 | 3,856.0 | 1.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,798.7 | 10,763.0 | 1.19× faster |
| exp | 1,024 elements | 5,983.6 | 5,019.1 | 1.19× faster |
| integer operator.greater | 1,024 elements, int64 | 784.5 | 657.4 | 1.19× faster |
| mod | 3 elements | 404.4 | 338.7 | 1.19× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,950.5 | 14,139.0 | 1.20× faster |
| square | 3 elements | 370.9 | 308.0 | 1.20× faster |
| Array method: tobytes | 3 elements | 107.6 | 89.3 | 1.20× faster |
| operator.divmod | 1,024 elements | 10,186.0 | 8,420.0 | 1.21× faster |
| trunc | 3 elements | 375.6 | 310.3 | 1.21× faster |
| integer divmod | 1,024 elements, int64 | 10,129.8 | 8,368.4 | 1.21× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,406.2 | 1,155.8 | 1.22× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,224.5 | 2,648.0 | 1.22× faster |
| Output reuse: exp | 8 × 3, float64 | 502.6 | 412.1 | 1.22× faster |
| Output reuse: log2 | 8 × 3, float64 | 532.5 | 436.0 | 1.22× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,142.6 | 16,444.3 | 1.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,568.0 | 2,911.0 | 1.23× faster |
| log2 | 1,024 elements | 7,415.1 | 6,043.0 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 3,015.0 | 1.23× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 971.0 | 791.0 | 1.23× faster |
| Output reuse: square | 8 × 3, float64 | 385.2 | 312.5 | 1.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,824.0 | 3,096.5 | 1.23× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,407.0 | 1,138.8 | 1.24× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,658.0 | 2,147.4 | 1.24× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,833.0 | 3,096.5 | 1.24× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,439.0 | 14,056.5 | 1.24× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,228.3 | 1,795.3 | 1.24× faster |
| arccos | 1,024 elements | 6,340.2 | 5,100.2 | 1.24× faster |
| Arguments: bincount weights | 512 elements | 1,017.1 | 815.7 | 1.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,823.5 | 2,253.5 | 1.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,838.5 | 3,063.0 | 1.25× faster |
| bitwise and | 1,024 elements | 681.7 | 543.8 | 1.25× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,379.8 | 51,787.4 | 1.26× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,929.5 | 3,110.0 | 1.26× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 512.3 | 403.3 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,546.5 | 9,862.8 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,709.3 | 9,990.5 | 1.27× faster |
| Output reuse: log10 | 8 × 3, float64 | 591.0 | 464.2 | 1.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,397.5 | 5,006.5 | 1.28× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,801.0 | 8,441.3 | 1.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,438.0 | 5,022.0 | 1.28× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,088.0 | 846.5 | 1.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,696.0 | 2,866.5 | 1.29× faster |
| Output reuse: exp | 512 × 3, float64 | 8,633.6 | 6,678.5 | 1.29× faster |
| count nonzero | 1,024 elements | 789.6 | 608.8 | 1.30× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,658.4 | 45,208.1 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,561.0 | 5,056.5 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,657.2 | 9,748.8 | 1.30× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,319.0 | 1,786.0 | 1.30× faster |
| subtract | 1,024 elements | 777.0 | 598.3 | 1.30× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,364.3 | 1,049.2 | 1.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,592.0 | 5,034.5 | 1.31× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,222.5 | 931.5 | 1.31× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 706.2 | 536.9 | 1.32× faster |
| Arguments: astype dtype | 8 × 3, float64 | 354.2 | 269.2 | 1.32× faster |
| Output reuse: expm1 | 8 × 3, float64 | 547.3 | 415.1 | 1.32× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,047.4 | 2,300.2 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,846.0 | 2,897.5 | 1.33× faster |
| Output reuse: divide | 512 × 3, float64 | 1,424.8 | 1,073.1 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.0 | 117.4 | 1.33× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,920.0 | 14,888.0 | 1.34× faster |
| Array method: reshape | 1,024 elements | 207.5 | 154.9 | 1.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,936.0 | 2,180.5 | 1.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,779.5 | 15,427.0 | 1.35× faster |
| signbit | 1,024 elements | 535.5 | 395.9 | 1.35× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,962.5 | 2,911.5 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,980.0 | 2,912.0 | 1.37× faster |
| squeeze | 1 × 3 | 283.2 | 207.2 | 1.37× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,473.5 | 15,706.0 | 1.37× faster |
| Arguments: astype copy | 512 × 3, float64 | 158.9 | 116.1 | 1.37× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,415.4 | 1,033.7 | 1.37× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,627.0 | 15,770.5 | 1.37× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 378.7 | 275.7 | 1.37× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,951.0 | 2,872.0 | 1.38× faster |
| integer abs | 1,024 elements, int64 | 616.2 | 447.9 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,525.5 | 6,195.0 | 1.38× faster |
| integer absolute | 1,024 elements, int64 | 616.9 | 447.9 | 1.38× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,572.5 | 14,210.5 | 1.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,918.5 | 15,892.5 | 1.38× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,862.5 | 1,349.9 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,401.5 | 1,013.0 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,527.5 | 2,547.5 | 1.38× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,186.8 | 854.2 | 1.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,384.0 | 6,028.5 | 1.39× faster |
| random.randint | 1,024 elements | 11,426.4 | 8,210.5 | 1.39× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,586.5 | 2,574.5 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,704.5 | 1,221.5 | 1.40× faster |
| floor divide | 3 elements | 450.6 | 322.9 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,617.5 | 6,164.0 | 1.40× faster |
| Array method: ravel | 1,024 elements | 138.1 | 98.7 | 1.40× faster |
| operator.floordiv | 1,024 elements | 8,306.6 | 5,933.1 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,074.0 | 15,764.5 | 1.40× faster |
| integer floor divide | 1,024 elements, int64 | 8,328.9 | 5,947.8 | 1.40× faster |
| amax | 1,024 elements | 1,452.2 | 1,036.3 | 1.40× faster |
| Array method: ravel | 3 elements | 138.1 | 98.5 | 1.40× faster |
| multiply | 1,024 elements | 800.2 | 570.5 | 1.40× faster |
| Array method: all | 1,024 elements | 1,304.9 | 929.6 | 1.40× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,532.5 | 1,091.5 | 1.40× faster |
| amin | 1,024 elements | 1,452.4 | 1,034.2 | 1.40× faster |
| Output reuse: tan | 512 × 3, float64 | 11,196.0 | 7,971.2 | 1.40× faster |
| Arguments: take clip | 512 × 3, float64 | 2,532.5 | 1,802.6 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,685.0 | 6,173.5 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,468.0 | 15,244.5 | 1.41× faster |
| Output reuse: power | 8 × 3, float64 | 1,012.5 | 718.9 | 1.41× faster |
| random.seed | seed value | 1,376.2 | 976.9 | 1.41× faster |
| expm1 | 1,024 elements | 7,463.6 | 5,293.8 | 1.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,851.5 | 6,274.0 | 1.41× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,370.0 | 970.5 | 1.41× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,194.4 | 845.7 | 1.41× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 973.5 | 688.5 | 1.41× faster |
| Output reuse: sin | 512 × 3, float64 | 10,317.4 | 7,265.0 | 1.42× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,108.4 | 777.1 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,414.5 | 987.5 | 1.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,699.5 | 2,576.5 | 1.44× faster |
| hypot | 1,024 elements | 9,447.3 | 6,572.1 | 1.44× faster |
| Array method: prod | 1,024 elements | 1,718.2 | 1,190.8 | 1.44× faster |
| frombuffer.writable | 3 elements | 240.4 | 166.4 | 1.44× faster |
| integer operator.absolute | 1,024 elements, int64 | 637.5 | 441.2 | 1.44× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,091.0 | 6,289.0 | 1.45× faster |
| interp | 1,024 elements | 7,281.9 | 5,032.3 | 1.45× faster |
| Output reuse: floor divide | 8 × 3, float64 | 846.0 | 582.2 | 1.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,204.0 | 2,889.5 | 1.45× faster |
| integer multiply | 1,024 elements, int64 | 777.4 | 533.2 | 1.46× faster |
| float64 | scalar 1,024 | 132.0 | 90.4 | 1.46× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,016.0 | 695.1 | 1.46× faster |
| sin | 1,024 elements | 6,792.4 | 4,643.9 | 1.46× faster |
| float64 | scalar 3 | 132.3 | 90.4 | 1.46× faster |
| integer minimum | 1,024 elements, int64 | 812.0 | 554.4 | 1.46× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 539.8 | 368.0 | 1.47× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,387.5 | 945.5 | 1.47× faster |
| take | 1,024 elements | 2,294.6 | 1,562.8 | 1.47× faster |
| Output reuse: invert | 512 × 3, int64 | 645.3 | 439.4 | 1.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,095.0 | 11,632.5 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,541.7 | 1,047.4 | 1.47× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,616.5 | 2,454.0 | 1.47× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,629.0 | 13,971.5 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,805.0 | 3,251.5 | 1.48× faster |
| log10 | 1,024 elements | 9,377.6 | 6,320.9 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,151.5 | 2,119.0 | 1.49× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,342.5 | 902.5 | 1.49× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,219.0 | 2,830.5 | 1.49× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,797.5 | 13,950.5 | 1.49× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,805.0 | 2,548.5 | 1.49× faster |
| Array method: reshape | 3 elements | 207.0 | 138.5 | 1.49× faster |
| atleast 1d | 3 elements | 244.0 | 163.0 | 1.50× faster |
| atleast 1d | 1,024 elements | 244.7 | 163.2 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,125.5 | 2,749.5 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,161.5 | 2,770.5 | 1.50× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,574.3 | 7,705.1 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,144.0 | 2,091.0 | 1.50× faster |
| add | 1,024 elements | 793.2 | 526.5 | 1.51× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,785.5 | 4,501.0 | 1.51× faster |
| integer divide | 1,024 elements, int64 | 2,337.0 | 1,549.3 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,707.5 | 3,120.5 | 1.51× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,795.5 | 4,504.0 | 1.51× faster |
| sin out | 512 elements | 3,997.3 | 2,648.6 | 1.51× faster |
| Output reuse: remainder | 8 × 3, float64 | 797.7 | 528.3 | 1.51× faster |
| frombuffer.writable | 1,024 elements | 252.2 | 167.0 | 1.51× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,365.5 | 903.0 | 1.51× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,362.5 | 900.5 | 1.51× faster |
| Output reuse: sinh | 8 × 3, float64 | 702.6 | 463.8 | 1.51× faster |
| fromiter | 1,024 elements | 19,924.9 | 13,138.7 | 1.52× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,855.5 | 2,538.5 | 1.52× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,045.1 | 687.5 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,021.0 | 14,475.5 | 1.52× faster |
| integer true divide | 1,024 elements, int64 | 2,361.3 | 1,550.7 | 1.52× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,006.5 | 13,769.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,643.5 | 3,039.0 | 1.53× faster |
| frombuffer | 1,024 elements | 252.4 | 165.1 | 1.53× faster |
| concatenate | 1,024 elements | 1,041.3 | 680.3 | 1.53× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,805.0 | 16,834.1 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,328.0 | 11,303.5 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,770.0 | 3,110.5 | 1.53× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,768.8 | 16,794.5 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,951.5 | 2,573.5 | 1.54× faster |
| concatenate | 3 elements | 580.3 | 377.1 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,902.0 | 4,485.0 | 1.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,489.5 | 2,915.0 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,482.0 | 962.0 | 1.54× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,513.0 | 13,946.5 | 1.54× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 982.3 | 636.1 | 1.54× faster |
| Arguments: fromiter count | 512 Python integers | 10,441.6 | 6,755.9 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,381.0 | 893.0 | 1.55× faster |
| frombuffer | 3 elements | 253.1 | 163.6 | 1.55× faster |
| integer operator.negative | 1,024 elements, int64 | 560.5 | 362.0 | 1.55× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,351.7 | 17,014.3 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,941.0 | 3,187.5 | 1.55× faster |
| clip | 1,024 elements | 2,292.1 | 1,477.3 | 1.55× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,137.5 | 732.0 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,087.5 | 14,208.0 | 1.55× faster |
| integer maximum | 1,024 elements, int64 | 792.5 | 509.6 | 1.56× faster |
| tan | 1,024 elements | 8,107.9 | 5,202.9 | 1.56× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,498.0 | 961.0 | 1.56× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,611.8 | 8,731.9 | 1.56× faster |
| iterable | 3 elements | 129.7 | 83.1 | 1.56× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,394.1 | 2,171.8 | 1.56× faster |
| iterable | 1,024 elements | 129.1 | 82.6 | 1.56× faster |
| Output reuse: abs | 512 × 3, float64 | 764.8 | 489.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,140.0 | 726.5 | 1.57× faster |
| Output reuse: logical not | 8 × 3, float64 | 400.8 | 255.3 | 1.57× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,357.8 | 3,410.6 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,559.5 | 11,809.0 | 1.57× faster |
| integer operator.multiply | 1,024 elements, int64 | 826.7 | 525.7 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,006.5 | 640.0 | 1.57× faster |
| integer negative | 1,024 elements, int64 | 582.4 | 370.0 | 1.57× faster |
| flip | 3 elements | 412.6 | 262.0 | 1.57× faster |
| flip | 1,024 elements | 413.2 | 262.1 | 1.58× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,081.0 | 2,585.5 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,492.5 | 944.5 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,093.5 | 2,589.5 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,428.0 | 903.0 | 1.58× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,310.5 | 827.5 | 1.58× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,604.5 | 1,012.5 | 1.58× faster |
| Arguments: take clip | 8 × 3, float64 | 1,032.8 | 651.2 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,565.0 | 11,692.0 | 1.59× faster |
| integer add | 1,024 elements, int64 | 692.1 | 435.5 | 1.59× faster |
| integer subtract | 1,024 elements, int64 | 688.7 | 433.2 | 1.59× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,169.5 | 734.0 | 1.59× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,153.0 | 722.0 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,438.5 | 900.0 | 1.60× faster |
| Output reuse: cos | 512 × 3, float64 | 10,662.3 | 6,668.8 | 1.60× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,457.5 | 911.5 | 1.60× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,010.8 | 631.8 | 1.60× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,108.9 | 690.1 | 1.61× faster |
| Arguments: transpose axes | 512 × 3, float64 | 482.6 | 300.2 | 1.61× faster |
| Arguments: transpose axes | 8 × 3, float64 | 479.8 | 298.3 | 1.61× faster |
| Output reuse: add | 512 × 3, float64 | 995.5 | 618.4 | 1.61× faster |
| zeros | 3 elements | 169.2 | 104.7 | 1.62× faster |
| nvarray | 3 elements | 168.9 | 104.5 | 1.62× faster |
| Arguments: fromiter count | 8 Python integers | 695.4 | 429.8 | 1.62× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,374.0 | 849.0 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,181.0 | 729.5 | 1.62× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,171.0 | 723.0 | 1.62× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,180.8 | 1,346.4 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,134.0 | 699.0 | 1.62× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,309.5 | 807.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,126.0 | 11,786.0 | 1.62× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,506.9 | 1,543.3 | 1.62× faster |
| Output reuse: subtract | 512 × 3, float64 | 975.8 | 600.2 | 1.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,610.0 | 2,835.5 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,678.0 | 12,085.5 | 1.63× faster |
| array equal | 1,024 elements | 1,632.1 | 1,002.3 | 1.63× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,456.5 | 893.5 | 1.63× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,158.0 | 710.0 | 1.63× faster |
| integer operator.add | 1,024 elements, int64 | 689.8 | 422.9 | 1.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,717.0 | 2,884.5 | 1.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,976.5 | 3,043.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,076.5 | 3,097.5 | 1.64× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,032.0 | 16,470.5 | 1.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,286.5 | 2,611.0 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,223.0 | 11,700.0 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,890.0 | 12,094.5 | 1.64× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,154.5 | 702.0 | 1.64× faster |
| Arguments: empty like shape | 8 × 3, float64 | 392.5 | 238.4 | 1.65× faster |
| empty | 3 elements | 166.9 | 101.1 | 1.65× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,506.5 | 912.0 | 1.65× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,435.0 | 865.0 | 1.66× faster |
| in-place power | 1,024 elements | 817.5 | 491.5 | 1.66× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 871.2 | 523.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,197.5 | 718.5 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,690.5 | 2,807.5 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,260.5 | 2,545.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,218.0 | 725.5 | 1.68× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,187.4 | 3,087.3 | 1.68× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,731.8 | 2,809.3 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,648.0 | 2,755.5 | 1.69× faster |
| var | 1,024 elements | 10,317.0 | 6,099.2 | 1.69× faster |
| copysign | 3 elements | 397.9 | 234.4 | 1.70× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 781.5 | 460.3 | 1.70× faster |
| in-place right shift | 1,024 elements | 1,359.5 | 800.0 | 1.70× faster |
| diagonal | 1 × 3 | 618.0 | 363.6 | 1.70× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,633.0 | 958.5 | 1.70× faster |
| ndim | 1,024 elements | 179.6 | 105.4 | 1.70× faster |
| array | 3 elements | 318.8 | 187.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,251.5 | 734.0 | 1.71× faster |
| where(condition): 1d | 8 elements | 377.4 | 221.3 | 1.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,942.0 | 14,625.5 | 1.71× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,190.5 | 15,289.5 | 1.71× faster |
| fromiter | 3 elements | 533.6 | 311.5 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,246.5 | 726.5 | 1.72× faster |
| in-place floor divide | 1,024 elements | 2,073.5 | 1,208.5 | 1.72× faster |
| diagonal | 32 × 32 | 618.4 | 360.4 | 1.72× faster |
| interp.periodic | 1,024 elements | 37,965.2 | 22,096.7 | 1.72× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,220.0 | 710.0 | 1.72× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,417.5 | 824.5 | 1.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,252.0 | 727.5 | 1.72× faster |
| zeros | 1,024 elements | 322.3 | 187.2 | 1.72× faster |
| array equiv | 1,024 elements | 1,923.0 | 1,116.9 | 1.72× faster |
| Output reuse: sin | 8 × 3, float64 | 542.8 | 315.1 | 1.72× faster |
| ndim | 3 elements | 181.0 | 105.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,035.5 | 4,658.0 | 1.73× faster |
| negative | 1,024 elements | 573.0 | 331.6 | 1.73× faster |
| add | 3 elements | 369.1 | 213.5 | 1.73× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,263.0 | 730.0 | 1.73× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,097.5 | 15,067.5 | 1.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,410.5 | 15,811.0 | 1.73× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,284.5 | 740.5 | 1.73× faster |
| indices | 32 × 32 | 3,280.6 | 1,890.7 | 1.74× faster |
| empty | 1,024 elements | 206.8 | 119.1 | 1.74× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,296.5 | 4,778.0 | 1.74× faster |
| nvarray | 1,024 elements | 292.0 | 167.9 | 1.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,707.5 | 14,185.5 | 1.74× faster |
| var | 3 elements | 8,694.5 | 4,983.3 | 1.74× faster |
| Output reuse: negative | 512 × 3, float64 | 772.6 | 442.2 | 1.75× faster |
| Output reuse: tan | 8 × 3, float64 | 545.2 | 311.8 | 1.75× faster |
| empty like | 3 elements | 281.6 | 160.7 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,246.5 | 711.0 | 1.75× faster |
| Output reuse: take | 8 × 3, float64 | 1,499.0 | 854.0 | 1.76× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,210.5 | 689.5 | 1.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,898.0 | 14,161.0 | 1.76× faster |
| Arguments: tobytes order | 512 × 3, float64 | 909.8 | 516.6 | 1.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,604.5 | 14,527.0 | 1.76× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,794.5 | 2,149.0 | 1.77× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,244.0 | 704.5 | 1.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,200.5 | 13,123.0 | 1.77× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 396.5 | 224.0 | 1.77× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 418.0 | 236.0 | 1.77× faster |
| atleast 2d | 3 elements | 470.1 | 265.4 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,244.0 | 1,830.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,189.5 | 2,362.0 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,548.0 | 872.0 | 1.78× faster |
| multiply | 3 elements | 371.8 | 209.4 | 1.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,332.0 | 2,439.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,081.0 | 608.0 | 1.78× faster |
| atleast 2d | 1,024 elements | 472.1 | 264.8 | 1.78× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 402.5 | 225.5 | 1.78× faster |
| cos | 1,024 elements | 7,596.0 | 4,244.8 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,024.0 | 2,805.5 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,227.0 | 685.0 | 1.79× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,039.0 | 580.0 | 1.79× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 423.0 | 236.0 | 1.79× faster |
| fmin | 3 elements | 426.7 | 238.0 | 1.79× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,829.9 | 2,135.6 | 1.79× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,015.5 | 566.0 | 1.79× faster |
| fmax | 3 elements | 427.9 | 238.3 | 1.80× faster |
| fabs | 3 elements | 362.7 | 201.9 | 1.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,393.5 | 3,558.0 | 1.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,859.0 | 2,142.5 | 1.80× faster |
| Array protocol: unpickle | 3 int64 elements | 2,836.3 | 1,574.2 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,022.0 | 567.0 | 1.80× faster |
| Output reuse: cos | 8 × 3, float64 | 522.3 | 289.7 | 1.80× faster |
| sin out | 8 elements | 429.5 | 237.8 | 1.81× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,663.0 | 917.5 | 1.81× faster |
| subtract | 3 elements | 380.2 | 209.2 | 1.82× faster |
| Arguments: bincount weights | 8 elements | 508.1 | 279.5 | 1.82× faster |
| Arguments: empty like shape | 512 × 3, float64 | 439.3 | 241.5 | 1.82× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,119.0 | 2,813.5 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,214.5 | 667.5 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,256.5 | 690.5 | 1.82× faster |
| expm1 | 3 elements | 375.4 | 205.4 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,121.5 | 613.5 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,265.0 | 689.5 | 1.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,182.0 | 12,625.5 | 1.84× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,231.0 | 1,759.1 | 1.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,118.5 | 9,861.0 | 1.84× faster |
| Output reuse: stack | 512 × 3, float64 | 7,160.3 | 3,896.1 | 1.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,933.0 | 2,139.5 | 1.84× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,279.5 | 2,870.0 | 1.84× faster |
| Output reuse: radians | 8 × 3, float64 | 399.7 | 217.2 | 1.84× faster |
| size | 1,024 elements | 219.3 | 119.1 | 1.84× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 457.0 | 248.0 | 1.84× faster |
| size | 3 elements | 220.2 | 119.4 | 1.84× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,176.8 | 1,721.9 | 1.84× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 742.9 | 402.5 | 1.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,781.5 | 3,674.0 | 1.85× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,014.5 | 549.5 | 1.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,436.0 | 12,689.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,298.0 | 1,785.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,103.5 | 2,755.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,006.5 | 4,847.5 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,060.0 | 2,184.0 | 1.86× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,912.5 | 2,103.5 | 1.86× faster |
| bitwise not | 1,024 elements | 564.3 | 303.2 | 1.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,757.0 | 2,553.0 | 1.86× faster |
| where | 1,024 elements | 1,716.3 | 920.2 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,802.5 | 2,036.5 | 1.87× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 454.0 | 242.8 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,708.0 | 11,605.0 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,333.5 | 9,800.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,774.0 | 4,685.5 | 1.87× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,549.5 | 4,563.5 | 1.87× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 420.0 | 224.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,173.5 | 10,223.0 | 1.88× faster |
| invert | 1,024 elements | 564.4 | 300.9 | 1.88× faster |
| bitwise invert | 1,024 elements | 564.0 | 300.4 | 1.88× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 421.0 | 224.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,054.5 | 560.0 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.5 | 557.5 | 1.88× faster |
| Output reuse: rint | 8 × 3, float64 | 375.5 | 199.2 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,069.5 | 567.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,686.5 | 12,019.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,718.5 | 12,034.0 | 1.89× faster |
| log | 3 elements | 375.5 | 198.9 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,105.5 | 10,119.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,807.5 | 2,546.0 | 1.89× faster |
| log1p | 3 elements | 381.7 | 202.1 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,272.0 | 673.0 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 552.6 | 292.1 | 1.89× faster |
| bitwise or | 1,024 elements | 692.3 | 365.8 | 1.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,497.0 | 12,941.5 | 1.89× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 711.4 | 375.7 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,372.0 | 2,307.5 | 1.89× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,092.0 | 2,159.5 | 1.89× faster |
| Array method: copy | 3 elements | 241.6 | 127.5 | 1.89× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,849.5 | 973.5 | 1.90× faster |
| sinh | 1,024 elements | 13,926.8 | 7,323.2 | 1.90× faster |
| bincount | 3 elements | 371.8 | 195.5 | 1.90× faster |
| arctan | 3 elements | 374.7 | 197.0 | 1.90× faster |
| Array method: flatten | 3 elements | 246.7 | 129.7 | 1.90× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,000.6 | 525.8 | 1.90× faster |
| arange | 1,024 elements | 670.0 | 352.0 | 1.90× faster |
| squeeze | 1 × 16 × 64 | 284.6 | 149.5 | 1.90× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,135.2 | 595.6 | 1.91× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,060.5 | 556.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,380.5 | 2,294.0 | 1.91× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,633.1 | 2,425.1 | 1.91× faster |
| log2 | 3 elements | 377.2 | 197.4 | 1.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,413.5 | 2,308.0 | 1.91× faster |
| bitwise xor | 1,024 elements | 698.4 | 365.2 | 1.91× faster |
| arcsin | 3 elements | 374.7 | 195.9 | 1.91× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,063.0 | 555.5 | 1.91× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,599.5 | 835.5 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,296.5 | 4,854.5 | 1.92× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,624.0 | 848.0 | 1.92× faster |
| Output reuse: sign | 8 × 3, float64 | 406.7 | 211.6 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,091.5 | 2,128.0 | 1.92× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,310.0 | 680.5 | 1.93× faster |
| exp | 3 elements | 378.9 | 196.8 | 1.93× faster |
| rint | 3 elements | 358.4 | 186.1 | 1.93× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,078.5 | 560.0 | 1.93× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,610.0 | 2,909.5 | 1.93× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,067.5 | 553.5 | 1.93× faster |
| Output reuse: add | 8 × 3, float64 | 624.0 | 323.3 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,970.5 | 2,572.5 | 1.93× faster |
| fmin.different | 3 elements | 388.5 | 200.7 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 387.6 | 200.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,530.5 | 2,337.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,891.0 | 2,520.5 | 1.94× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,037.5 | 534.5 | 1.94× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,366.5 | 703.0 | 1.94× faster |
| sinh | 3 elements | 395.5 | 203.1 | 1.95× faster |
| column stack | 1,024 elements | 2,602.6 | 1,334.7 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,578.0 | 3,372.5 | 1.95× faster |
| abs | 1,024 elements | 591.8 | 303.4 | 1.95× faster |
| array split | 1,024 elements | 5,753.6 | 2,949.5 | 1.95× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,745.0 | 20,878.0 | 1.95× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,667.5 | 2,903.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,076.0 | 2,597.5 | 1.95× faster |
| operator.xor | 1,024 elements | 698.5 | 357.1 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,229.0 | 1,649.5 | 1.96× faster |
| empty like | 1,024 elements | 312.7 | 159.6 | 1.96× faster |
| Output reuse: divide | 8 × 3, float64 | 644.1 | 328.2 | 1.96× faster |
| logical xor | 3 elements | 369.6 | 188.3 | 1.96× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,328.0 | 1,186.0 | 1.96× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,298.5 | 661.5 | 1.96× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,315.0 | 1,178.5 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,570.5 | 2,326.5 | 1.96× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,211.5 | 20,967.0 | 1.97× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,066.0 | 541.5 | 1.97× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 744.9 | 378.3 | 1.97× faster |
| log10 | 3 elements | 386.0 | 196.0 | 1.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,931.5 | 979.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,355.0 | 2,206.5 | 1.97× faster |
| Output reuse: ceil | 8 × 3, float64 | 386.9 | 195.7 | 1.98× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,205.0 | 2,632.0 | 1.98× faster |
| 3D vector addition | pre-existing rows | 398.8 | 201.6 | 1.98× faster |
| 2D vector addition | pre-existing rows | 398.4 | 201.2 | 1.98× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.5 | 201.2 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 398.9 | 201.4 | 1.98× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,792.0 | 3,427.0 | 1.98× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,279.5 | 642.5 | 1.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,197.5 | 2,107.0 | 1.99× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,162.0 | 2,590.0 | 1.99× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 756.3 | 379.2 | 1.99× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,293.0 | 648.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,686.0 | 2,849.5 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,040.0 | 520.5 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 719.5 | 360.0 | 2.00× faster |
| rad2deg | 3 elements | 328.9 | 164.5 | 2.00× faster |
| integer operator.invert | 1,024 elements, int64 | 585.3 | 292.7 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,042.0 | 1,021.0 | 2.00× faster |
| logical or | 3 elements | 373.6 | 186.5 | 2.00× faster |
| Output reuse: subtract | 8 × 3, float64 | 629.7 | 314.3 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,948.5 | 1,471.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,264.0 | 2,625.5 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,691.5 | 2,339.5 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,205.5 | 1,596.0 | 2.01× faster |
| 3D vector subtraction | pre-existing rows | 405.4 | 201.8 | 2.01× faster |
| greater equal | 3 elements | 385.7 | 191.9 | 2.01× faster |
| 2D vector subtraction | pre-existing rows | 405.0 | 201.2 | 2.01× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,966.3 | 1,969.9 | 2.01× faster |
| divide | 3 elements | 356.4 | 176.9 | 2.01× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,357.0 | 673.5 | 2.01× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 712.5 | 353.5 | 2.02× faster |
| true divide | 3 elements | 356.6 | 176.9 | 2.02× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,884.0 | 1,429.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,323.5 | 2,637.5 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,627.5 | 2,290.5 | 2.02× faster |
| degrees | 3 elements | 328.2 | 162.4 | 2.02× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,079.0 | 533.5 | 2.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,046.4 | 10,387.7 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,326.5 | 1,640.0 | 2.03× faster |
| deg2rad | 3 elements | 328.2 | 161.8 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,761.0 | 867.5 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,795.5 | 2,851.0 | 2.03× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,973.5 | 2,934.5 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,056.5 | 2,974.5 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,075.5 | 2,983.5 | 2.04× faster |
| radians | 3 elements | 328.7 | 161.4 | 2.04× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,669.8 | 13,095.2 | 2.04× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,344.0 | 659.5 | 2.04× faster |
| absolute | 1,024 elements | 611.3 | 299.4 | 2.04× faster |
| squared distance | 1,024 elements | 1,559.0 | 763.4 | 2.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,396.5 | 683.5 | 2.04× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,045.5 | 509.5 | 2.05× faster |
| cumprod | 1,024 elements | 5,223.6 | 2,542.4 | 2.05× faster |
| prod | 1,024 elements | 2,353.2 | 1,143.5 | 2.06× faster |
| arcsinh | 3 elements | 402.6 | 195.4 | 2.06× faster |
| isneginf | 1,024 elements | 1,730.5 | 839.1 | 2.06× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.0 | 508.5 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,728.5 | 2,288.0 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,045.0 | 989.5 | 2.07× faster |
| Output reuse: sqrt | 8 × 3, float64 | 390.9 | 189.0 | 2.07× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,068.0 | 516.0 | 2.07× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,069.0 | 516.0 | 2.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,479.0 | 1,678.0 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,658.0 | 1,763.0 | 2.07× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,352.9 | 652.0 | 2.08× faster |
| split | 1,024 elements | 6,310.9 | 3,040.5 | 2.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,819.5 | 2,803.5 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,641.5 | 2,232.5 | 2.08× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,068.0 | 1,956.0 | 2.08× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,302.5 | 626.0 | 2.08× faster |
| Output reuse: multiply | 8 × 3, float64 | 657.5 | 315.9 | 2.08× faster |
| arange | 3 elements | 354.1 | 170.1 | 2.08× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.5 | 514.0 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,199.0 | 10,171.5 | 2.08× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,195.5 | 573.5 | 2.08× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,057.5 | 506.0 | 2.09× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,159.5 | 554.5 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,616.5 | 773.0 | 2.09× faster |
| Output reuse: minimum | 8 × 3, float64 | 639.6 | 305.6 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,551.0 | 2,171.0 | 2.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,392.5 | 664.0 | 2.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.5 | 520.5 | 2.10× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,029.0 | 1,442.5 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,617.0 | 770.0 | 2.10× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,168.0 | 556.0 | 2.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,082.0 | 515.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,503.5 | 1,664.5 | 2.10× faster |
| integer operator.subtract | 1,024 elements, int64 | 727.3 | 345.3 | 2.11× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,059.0 | 1,451.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,805.0 | 3,695.5 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,248.0 | 1,537.0 | 2.11× faster |
| Output reuse: concatenate | 8 × 3, float64 | 804.5 | 380.4 | 2.11× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 736.0 | 347.5 | 2.12× faster |
| array split | 3 elements | 4,978.7 | 2,345.7 | 2.12× faster |
| arctan2 | 3 elements | 401.6 | 189.2 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,716.0 | 10,209.5 | 2.13× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,167.5 | 548.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,675.5 | 3,602.5 | 2.13× faster |
| signbit | 3 elements | 363.4 | 170.5 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,618.0 | 10,607.5 | 2.13× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,988.5 | 932.3 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,572.0 | 2,142.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,093.5 | 512.0 | 2.14× faster |
| where(condition): 2d | 8 × 2 | 697.2 | 326.4 | 2.14× faster |
| integer operator.not equal | 3 elements, int64 | 434.1 | 203.2 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,593.5 | 2,150.0 | 2.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,290.5 | 5,751.5 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,363.5 | 1,573.5 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 385.0 | 180.1 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,645.5 | 10,583.5 | 2.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,997.0 | 1,400.5 | 2.14× faster |
| nonzero | 1,024 elements | 2,992.2 | 1,391.4 | 2.15× faster |
| isnan | 3 elements | 377.8 | 175.6 | 2.15× faster |
| integer mod | 3 elements, int64 | 385.8 | 179.2 | 2.15× faster |
| copy | 3 elements | 429.4 | 199.4 | 2.15× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,715.0 | 2,187.5 | 2.16× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,420.5 | 658.0 | 2.16× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,379.5 | 638.5 | 2.16× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,223.5 | 1,491.0 | 2.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,769.5 | 2,205.0 | 2.16× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.5 | 554.0 | 2.17× faster |
| tan | 3 elements | 342.4 | 158.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,244.5 | 1,496.0 | 2.17× faster |
| integer divmod | 3 elements, int64 | 967.7 | 446.1 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,048.0 | 483.0 | 2.17× faster |
| Output reuse: isinf | 8 × 3, float64 | 393.8 | 181.3 | 2.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,959.0 | 2,743.0 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 25,256.0 | 11,623.5 | 2.17× faster |
| Output reuse: signbit | 8 × 3, float64 | 380.4 | 175.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,758.5 | 2,188.5 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,218.0 | 559.5 | 2.18× faster |
| operator.divmod | 3 elements | 1,018.0 | 467.6 | 2.18× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.5 | 491.5 | 2.18× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,066.0 | 2,777.0 | 2.18× faster |
| integer operator.greater | 3 elements, int64 | 413.5 | 189.2 | 2.19× faster |
| hypot | 3 elements | 382.6 | 175.0 | 2.19× faster |
| Output reuse: left shift | 8 × 3, int64 | 727.0 | 332.1 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,040.5 | 2,301.0 | 2.19× faster |
| isinf | 3 elements | 378.8 | 172.5 | 2.20× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,333.0 | 11,529.5 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,322.0 | 601.5 | 2.20× faster |
| Output reuse: maximum | 8 × 3, float64 | 664.7 | 302.3 | 2.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,881.0 | 2,215.5 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,186.0 | 538.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,274.5 | 1,485.0 | 2.21× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,406.8 | 2,450.9 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 397.7 | 180.2 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,620.0 | 2,092.5 | 2.21× faster |
| Array method: astype | 3 elements | 312.9 | 141.6 | 2.21× faster |
| isfinite | 3 elements | 377.7 | 170.9 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,775.0 | 1,706.0 | 2.21× faster |
| integer operator.not equal | 1,024 elements, int64 | 1,453.6 | 656.9 | 2.21× faster |
| searchsorted | 1,024 elements | 13,646.7 | 6,167.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,692.5 | 2,120.5 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 395.4 | 178.5 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,706.0 | 1,672.5 | 2.22× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,794.1 | 5,320.7 | 2.22× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,270.5 | 572.5 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,878.0 | 1,745.0 | 2.22× faster |
| integer remainder | 3 elements, int64 | 399.0 | 179.5 | 2.22× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,171.0 | 526.0 | 2.23× faster |
| sin | 3 elements | 341.2 | 153.2 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,274.0 | 571.5 | 2.23× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,091.0 | 936.5 | 2.23× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,030.0 | 11,198.5 | 2.24× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,196.0 | 535.0 | 2.24× faster |
| Output reuse: invert | 8 × 3, int64 | 374.0 | 167.2 | 2.24× faster |
| right shift | 3 elements | 370.8 | 165.5 | 2.24× faster |
| bitwise or | 3 elements | 366.8 | 163.6 | 2.24× faster |
| where(condition): 1d | 512 elements | 1,465.7 | 653.2 | 2.24× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,255.0 | 559.0 | 2.25× faster |
| Arguments: interp period | 512 elements | 16,693.2 | 7,427.5 | 2.25× faster |
| bitwise and | 3 elements | 366.9 | 163.2 | 2.25× faster |
| cos | 3 elements | 342.3 | 152.1 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,739.0 | 1,661.0 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,217.5 | 540.5 | 2.25× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,186.0 | 526.5 | 2.25× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,708.1 | 11,843.7 | 2.26× faster |
| arcsinh | 1,024 elements | 17,017.9 | 7,544.4 | 2.26× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,204.0 | 533.5 | 2.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,846.0 | 1,700.5 | 2.26× faster |
| bitwise xor | 3 elements | 370.9 | 163.7 | 2.27× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,824.5 | 2,128.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,905.0 | 2,161.0 | 2.27× faster |
| floor | 3 elements | 337.9 | 148.8 | 2.27× faster |
| Output reuse: negative | 8 × 3, float64 | 390.5 | 171.9 | 2.27× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,174.2 | 1,396.8 | 2.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,245.0 | 987.5 | 2.27× faster |
| Output reuse: abs | 8 × 3, float64 | 389.7 | 171.4 | 2.27× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,973.2 | 2,186.8 | 2.27× faster |
| arccos | 3 elements | 337.0 | 148.0 | 2.28× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,224.5 | 537.5 | 2.28× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,017.6 | 1,322.8 | 2.28× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,561.5 | 2,437.7 | 2.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,887.0 | 1,703.5 | 2.28× faster |
| Array method: flatten | 1,024 elements | 443.6 | 194.3 | 2.28× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,248.0 | 546.5 | 2.28× faster |
| integer not equal | 3 elements, int64 | 377.0 | 165.0 | 2.28× faster |
| Output reuse: positive | 8 × 3, float64 | 386.8 | 169.2 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,590.5 | 7,689.5 | 2.29× faster |
| split | 3 elements | 5,533.0 | 2,418.2 | 2.29× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,423.6 | 5,428.6 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,357.5 | 1,467.0 | 2.29× faster |
| left shift | 3 elements | 384.2 | 167.8 | 2.29× faster |
| ceil | 3 elements | 338.2 | 147.7 | 2.29× faster |
| equal | 3 elements | 382.3 | 166.8 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,282.5 | 558.0 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,904.5 | 828.5 | 2.30× faster |
| Array protocol: pickle | 3 int64 elements | 4,241.7 | 1,844.7 | 2.30× faster |
| Output reuse: right shift | 8 × 3, int64 | 755.8 | 328.4 | 2.30× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,312.5 | 1,437.5 | 2.30× faster |
| not equal | 3 elements | 376.6 | 163.4 | 2.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,482.0 | 643.0 | 2.30× faster |
| Array method: copy | 1,024 elements | 431.4 | 187.1 | 2.31× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,203.0 | 521.5 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,000.5 | 2,161.5 | 2.31× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,298.0 | 561.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,993.5 | 1,293.5 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,972.0 | 2,148.0 | 2.31× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,137.5 | 491.0 | 2.32× faster |
| sqrt out | 8 elements | 390.2 | 168.4 | 2.32× faster |
| integer less equal | 3 elements, int64 | 377.9 | 163.0 | 2.32× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,908.0 | 1,685.5 | 2.32× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,970.5 | 1,709.5 | 2.32× faster |
| integer power | 3 elements, int64 | 381.9 | 164.4 | 2.32× faster |
| 3D vector component-wise division | pre-existing rows | 386.1 | 166.2 | 2.32× faster |
| transpose | 16 × 64 | 360.1 | 155.0 | 2.32× faster |
| flatnonzero | 1,024 elements | 3,446.4 | 1,482.8 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,984.5 | 2,142.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,277.5 | 548.5 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,269.5 | 545.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,117.0 | 1,337.5 | 2.33× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 849.4 | 364.2 | 2.33× faster |
| minimum | 3 elements | 380.6 | 163.1 | 2.33× faster |
| integer less | 3 elements, int64 | 380.7 | 162.9 | 2.34× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,243.0 | 531.5 | 2.34× faster |
| integer equal | 3 elements, int64 | 381.6 | 163.0 | 2.34× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,347.0 | 1,429.5 | 2.34× faster |
| 2D vector component-wise division | pre-existing rows | 385.0 | 164.3 | 2.34× faster |
| Output reuse: fabs | 8 × 3, float64 | 400.0 | 170.6 | 2.34× faster |
| maximum | 3 elements | 380.8 | 162.0 | 2.35× faster |
| integer add | 3 elements, int64 | 363.1 | 154.3 | 2.35× faster |
| integer subtract | 3 elements, int64 | 362.0 | 153.6 | 2.36× faster |
| vstack | 1,024 elements | 2,289.9 | 970.3 | 2.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,466.0 | 620.5 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,796.5 | 2,027.5 | 2.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,248.0 | 527.5 | 2.37× faster |
| integer multiply | 3 elements, int64 | 363.7 | 153.7 | 2.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,805.0 | 762.5 | 2.37× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,497.5 | 11,189.7 | 2.37× faster |
| integer greater | 3 elements, int64 | 388.6 | 164.1 | 2.37× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,013.5 | 2,115.0 | 2.37× faster |
| integer pow | 3 elements, int64 | 384.9 | 162.2 | 2.37× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,291.5 | 544.0 | 2.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,061.0 | 2,130.5 | 2.38× faster |
| integer operator.remainder | 3 elements, int64 | 406.0 | 170.9 | 2.38× faster |
| all | 1,024 elements | 2,092.7 | 880.7 | 2.38× faster |
| operator.floordiv | 3 elements | 412.6 | 173.6 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,666.0 | 10,798.0 | 2.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,263.5 | 531.0 | 2.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,289.5 | 541.5 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,423.5 | 1,437.5 | 2.38× faster |
| linspace: dtype=int64 | 512 samples | 7,114.7 | 2,986.1 | 2.38× faster |
| integer greater equal | 3 elements, int64 | 385.2 | 161.5 | 2.39× faster |
| logical and | 3 elements | 373.0 | 156.1 | 2.39× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,785.0 | 1,165.5 | 2.39× faster |
| Output reuse: round | 8 × 3, float64 | 943.7 | 394.9 | 2.39× faster |
| Output reuse: vecdot | 8 × 3, float64 | 881.5 | 368.8 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,098.5 | 10,918.0 | 2.39× faster |
| isscalar | 3 elements | 680.9 | 284.5 | 2.39× faster |
| result type | 1,024 elements | 183.7 | 76.7 | 2.40× faster |
| unique: return counts | 512 elements | 12,183.9 | 5,080.3 | 2.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,481.5 | 617.5 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,156.0 | 7,977.0 | 2.40× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,176.0 | 7,141.5 | 2.41× faster |
| result type | 3 elements | 183.8 | 76.4 | 2.41× faster |
| isscalar | 1,024 elements | 684.0 | 284.0 | 2.41× faster |
| copysign | 1,024 elements | 1,286.6 | 533.7 | 2.41× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,276.5 | 529.0 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,271.5 | 526.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,290.5 | 2,187.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,279.5 | 7,954.0 | 2.42× faster |
| less | 3 elements | 396.5 | 163.5 | 2.43× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,245.5 | 1,338.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,901.5 | 1,196.0 | 2.43× faster |
| integer power | 1,024 elements, int64 | 2,385.3 | 982.2 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 750.0 | 308.5 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,943.5 | 1,210.5 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,075.5 | 7,410.5 | 2.44× faster |
| integer pow | 1,024 elements, int64 | 2,400.5 | 983.0 | 2.44× faster |
| shape | 3 elements | 205.6 | 84.0 | 2.45× faster |
| shape | 1,024 elements | 206.1 | 84.1 | 2.45× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,272.5 | 519.0 | 2.45× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,264.0 | 515.5 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,681.0 | 10,467.0 | 2.45× faster |
| Array protocol: iter | 1,024 int64 elements | 28,862.1 | 11,758.9 | 2.45× faster |
| copy | 1,024 elements | 659.1 | 268.5 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 666.5 | 271.5 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,346.5 | 2,173.5 | 2.46× faster |
| integer operator.power | 1,024 elements, int64 | 2,403.5 | 976.7 | 2.46× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,287.0 | 521.5 | 2.47× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,716.0 | 7,174.5 | 2.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,859.5 | 1,562.0 | 2.47× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 662.5 | 268.0 | 2.47× faster |
| Output reuse: hypot | 8 × 3, float64 | 822.7 | 332.7 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,834.5 | 10,445.0 | 2.47× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,303.5 | 527.0 | 2.47× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 655.5 | 265.0 | 2.47× faster |
| random.rand | 3 elements | 507.6 | 205.2 | 2.47× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 667.0 | 269.5 | 2.47× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,480.0 | 1,001.7 | 2.48× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,328.0 | 535.5 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 747.0 | 301.0 | 2.48× faster |
| interp.unordered | 3 elements | 786.5 | 316.3 | 2.49× faster |
| integer operator.power | 3 elements, int64 | 388.1 | 155.6 | 2.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,124.5 | 1,252.5 | 2.49× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,216.0 | 3,293.0 | 2.49× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,884.5 | 1,554.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,905.0 | 1,161.0 | 2.50× faster |
| bitwise invert | 3 elements | 330.3 | 132.0 | 2.50× faster |
| repeat | 1,024 elements | 2,884.6 | 1,151.6 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,564.0 | 1,821.5 | 2.51× faster |
| Output reuse: take | 512 × 3, float64 | 3,534.1 | 1,410.4 | 2.51× faster |
| transpose | 1 × 3 | 374.2 | 149.3 | 2.51× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 577.7 | 230.4 | 2.51× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 664.5 | 265.0 | 2.51× faster |
| bitwise not | 3 elements | 329.4 | 131.3 | 2.51× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,255.5 | 1,297.5 | 2.51× faster |
| nonzero | 3 elements | 534.0 | 212.6 | 2.51× faster |
| invert | 3 elements | 329.9 | 131.3 | 2.51× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 685.0 | 272.5 | 2.51× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,966.5 | 1,576.0 | 2.52× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,512.0 | 600.5 | 2.52× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,239.0 | 491.5 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,306.0 | 517.5 | 2.52× faster |
| unravel index | 3 elements | 796.8 | 315.6 | 2.52× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,258.0 | 498.0 | 2.53× faster |
| integer operator.bitwise or | 3 elements, int64 | 397.0 | 157.0 | 2.53× faster |
| Arguments: tobytes order | 8 × 3, float64 | 385.6 | 152.3 | 2.53× faster |
| operator.right shift | 3 elements | 399.8 | 157.8 | 2.53× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,333.5 | 526.0 | 2.54× faster |
| integer operator.bitwise and | 3 elements, int64 | 398.3 | 157.0 | 2.54× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,970.0 | 1,170.5 | 2.54× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,958.0 | 1,162.5 | 2.54× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,885.0 | 740.8 | 2.54× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 922.2 | 362.2 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,374.0 | 3,280.0 | 2.55× faster |
| positive | 3 elements | 334.2 | 130.9 | 2.55× faster |
| operator.xor | 3 elements | 402.6 | 157.6 | 2.55× faster |
| diff | 1,024 elements | 2,372.5 | 927.7 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 956.0 | 373.5 | 2.56× faster |
| interp | 3 elements | 794.1 | 310.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,806.0 | 9,281.0 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,175.5 | 9,032.0 | 2.57× faster |
| integer operator.less equal | 3 elements, int64 | 399.1 | 155.5 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,381.0 | 538.0 | 2.57× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 712.0 | 277.0 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,077.0 | 1,197.0 | 2.57× faster |
| integer positive | 3 elements, int64 | 336.1 | 130.7 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,314.5 | 510.5 | 2.57× faster |
| integer operator.less | 3 elements, int64 | 401.2 | 155.8 | 2.58× faster |
| logical not | 3 elements | 335.7 | 130.3 | 2.58× faster |
| operator.left shift | 3 elements | 405.5 | 157.2 | 2.58× faster |
| column stack | 3 elements | 1,575.0 | 610.2 | 2.58× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 863.0 | 334.0 | 2.58× faster |
| integer operator.greater equal | 3 elements, int64 | 401.3 | 155.3 | 2.58× faster |
| sign | 3 elements | 349.2 | 135.1 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,887.5 | 1,503.5 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 940.0 | 363.0 | 2.59× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,442.5 | 1,709.5 | 2.60× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,949.5 | 1,134.0 | 2.60× faster |
| divmod | 3 elements | 1,008.1 | 387.2 | 2.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,684.5 | 1,414.5 | 2.60× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 727.3 | 279.0 | 2.61× faster |
| integer maximum | 3 elements, int64 | 371.4 | 142.4 | 2.61× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 780.5 | 299.0 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 893.5 | 342.0 | 2.61× faster |
| integer abs | 3 elements, int64 | 338.2 | 129.3 | 2.62× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,165.0 | 826.7 | 2.62× faster |
| round.decimals | 3 elements | 2,240.8 | 854.9 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,683.0 | 2,166.5 | 2.62× faster |
| greater | 3 elements | 447.0 | 170.3 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 963.5 | 367.0 | 2.63× faster |
| integer absolute | 3 elements, int64 | 339.0 | 129.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,153.5 | 1,200.0 | 2.63× faster |
| less equal | 3 elements | 430.5 | 163.7 | 2.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,358.5 | 516.5 | 2.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,335.0 | 507.0 | 2.63× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,108.0 | 19,023.0 | 2.63× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 709.5 | 269.0 | 2.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,585.0 | 2,117.0 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,719.0 | 2,163.0 | 2.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,979.0 | 4,908.5 | 2.64× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 905.5 | 342.0 | 2.65× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,561.0 | 1,722.5 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,029.5 | 9,070.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,931.0 | 9,407.0 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,749.5 | 2,169.0 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,690.5 | 1,391.5 | 2.65× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 969.5 | 365.5 | 2.65× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,605.0 | 1,736.0 | 2.65× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,506.5 | 1,697.0 | 2.66× faster |
| around.decimals | 3 elements | 2,262.4 | 851.9 | 2.66× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,379.0 | 518.5 | 2.66× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,980.5 | 2,624.5 | 2.66× faster |
| Arguments: unique equal nan | 512 elements | 10,820.1 | 4,063.1 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 885.5 | 332.5 | 2.66× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,069.0 | 2,654.0 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 907.0 | 340.5 | 2.66× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,376.0 | 516.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,736.5 | 1,399.0 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 971.0 | 363.5 | 2.67× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 402.4 | 150.6 | 2.67× faster |
| matmul | 1,024 elements | 889.5 | 332.8 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,358.5 | 508.0 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 904.0 | 338.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,372.5 | 513.0 | 2.68× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,696.5 | 2,128.5 | 2.68× faster |
| integer minimum | 3 elements, int64 | 384.4 | 143.6 | 2.68× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,321.0 | 493.0 | 2.68× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,415.0 | 528.0 | 2.68× faster |
| integer operator.multiply | 3 elements, int64 | 392.4 | 146.2 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,391.0 | 517.5 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 26,783.4 | 9,959.7 | 2.69× faster |
| count nonzero | 3 elements | 273.4 | 101.5 | 2.69× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,861.5 | 2,918.5 | 2.69× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,271.0 | 19,013.0 | 2.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,864.0 | 2,174.5 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,410.0 | 522.5 | 2.70× faster |
| integer operator.subtract | 3 elements, int64 | 392.8 | 145.3 | 2.70× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,357.5 | 502.0 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,759.0 | 1,389.5 | 2.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,937.5 | 715.5 | 2.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,744.0 | 1,381.5 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,296.5 | 1,216.0 | 2.71× faster |
| integer operator.add | 3 elements, int64 | 396.1 | 146.0 | 2.71× faster |
| reshape | 1,024 elements | 675.5 | 248.9 | 2.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 973.5 | 358.5 | 2.72× faster |
| in-place mod | 3 elements | 967.5 | 356.0 | 2.72× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,401.5 | 515.0 | 2.72× faster |
| frombuffer.offset | 3 elements | 481.6 | 176.9 | 2.72× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,409.0 | 516.5 | 2.73× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,540.7 | 931.3 | 2.73× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,376.5 | 504.5 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,318.0 | 1,215.5 | 2.73× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,449.9 | 530.7 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,338.0 | 1,220.0 | 2.74× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,334.0 | 487.0 | 2.74× faster |
| integer operator.equal | 3 elements, int64 | 428.6 | 156.3 | 2.74× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,811.0 | 1,387.0 | 2.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,419.0 | 516.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 886.5 | 322.0 | 2.75× faster |
| fliplr | 3 elements | 343.3 | 124.6 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,307.0 | 474.0 | 2.76× faster |
| sqrt | 3 elements | 326.5 | 118.4 | 2.76× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,443.0 | 522.5 | 2.76× faster |
| frombuffer.offset | 1,024 elements | 488.9 | 176.9 | 2.76× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,224.5 | 1,166.0 | 2.77× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,404.0 | 507.5 | 2.77× faster |
| abs | 3 elements | 346.2 | 125.1 | 2.77× faster |
| argwhere | 1,024 elements | 5,179.2 | 1,870.8 | 2.77× faster |
| fliplr | 1,024 elements | 343.9 | 124.1 | 2.77× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,507.5 | 9,885.5 | 2.78× faster |
| in-place floor divide | 3 elements | 1,011.5 | 363.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,335.5 | 1,197.0 | 2.79× faster |
| vstack | 3 elements | 1,748.5 | 625.5 | 2.80× faster |
| sort | 3 elements, non-monotonic | 776.7 | 277.5 | 2.80× faster |
| absolute | 3 elements | 345.9 | 123.4 | 2.80× faster |
| integer divide | 3 elements, int64 | 815.1 | 290.6 | 2.80× faster |
| integer true divide | 3 elements, int64 | 817.1 | 291.2 | 2.81× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,794.5 | 1,350.0 | 2.81× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 721.0 | 256.5 | 2.81× faster |
| integer operator.invert | 3 elements, int64 | 350.1 | 124.1 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 346.8 | 122.9 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,873.5 | 1,367.0 | 2.83× faster |
| integer negative | 3 elements, int64 | 366.4 | 129.2 | 2.84× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,498.0 | 1,232.5 | 2.84× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,422.5 | 501.0 | 2.84× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,733.0 | 5,522.0 | 2.85× faster |
| 2D vector absolute value | pre-existing rows | 346.5 | 121.6 | 2.85× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,028.5 | 5,274.0 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,343.0 | 1,170.5 | 2.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 571.2 | 199.6 | 2.86× faster |
| integer operator.positive | 3 elements, int64 | 356.6 | 124.1 | 2.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 943.5 | 327.5 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,398.0 | 1,178.0 | 2.88× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,173.0 | 7,335.5 | 2.89× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,326.3 | 1,152.4 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,211.5 | 419.5 | 2.89× faster |
| distance | 1,024 elements | 2,340.6 | 810.2 | 2.89× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,230.3 | 3,192.5 | 2.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,782.0 | 2,688.5 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,320.0 | 1,492.0 | 2.90× faster |
| diag | 3 elements | 1,016.6 | 351.1 | 2.90× faster |
| negative | 3 elements | 351.7 | 121.4 | 2.90× faster |
| inner | 1,024 elements | 833.5 | 287.5 | 2.90× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,944.5 | 9,974.5 | 2.90× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,764.0 | 2,673.0 | 2.90× faster |
| ones | 1,024 elements | 1,114.2 | 383.2 | 2.91× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,560.5 | 1,223.0 | 2.91× faster |
| 2D vector unary plus | pre-existing rows | 361.9 | 124.1 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,344.5 | 460.0 | 2.92× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,700.9 | 4,345.3 | 2.92× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,206.4 | 754.7 | 2.92× faster |
| 3D vector unary plus | pre-existing rows | 362.4 | 123.9 | 2.92× faster |
| integer operator.absolute | 3 elements, int64 | 358.7 | 122.6 | 2.93× faster |
| integer operator.negative | 3 elements, int64 | 361.6 | 123.3 | 2.93× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,549.0 | 7,329.5 | 2.94× faster |
| dot | 1,024 elements | 685.5 | 232.6 | 2.95× faster |
| array equiv | 3 elements | 1,512.1 | 513.0 | 2.95× faster |
| linspace: dtype=float64 | 512 samples | 5,882.3 | 1,990.5 | 2.96× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,392.5 | 468.0 | 2.98× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,245.4 | 418.5 | 2.98× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,486.5 | 2,179.0 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,491.0 | 1,507.0 | 2.98× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,438.5 | 482.5 | 2.98× faster |
| isposinf | 1,024 elements | 2,173.5 | 728.7 | 2.98× faster |
| reshape | 3 elements | 692.5 | 232.0 | 2.98× faster |
| integer operator.true divide | 3 elements, int64 | 836.6 | 280.0 | 2.99× faster |
| Output reuse: clip | 8 × 3, float64 | 1,866.0 | 623.9 | 2.99× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,794.3 | 599.1 | 2.99× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,291.0 | 1,432.0 | 3.00× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,601.0 | 5,202.5 | 3.00× faster |
| integer positive | 1,024 elements, int64 | 589.5 | 196.4 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,650.0 | 1,546.5 | 3.01× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,386.5 | 459.0 | 3.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,993.5 | 4,299.0 | 3.02× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,211.0 | 729.2 | 3.03× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,411.0 | 1,454.0 | 3.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,866.3 | 614.9 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,922.5 | 1,291.5 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,794.5 | 2,237.0 | 3.04× faster |
| diag | 32 elements | 1,386.2 | 456.1 | 3.04× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,058.5 | 4,946.5 | 3.04× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,447.0 | 475.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,826.5 | 1,256.0 | 3.05× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,417.0 | 465.0 | 3.05× faster |
| broadcast arrays | 3 elements | 1,091.6 | 357.6 | 3.05× faster |
| flatnonzero | 3 elements | 926.0 | 302.2 | 3.06× faster |
| bool | scalar 3 | 255.0 | 83.2 | 3.06× faster |
| broadcast arrays | 1,024 elements | 1,094.3 | 356.8 | 3.07× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,231.5 | 1,379.0 | 3.07× faster |
| bool | scalar 1,024 | 254.9 | 83.0 | 3.07× faster |
| eye | 2 × 2 | 1,072.8 | 349.2 | 3.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,423.0 | 1,439.0 | 3.07× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,957.5 | 1,285.0 | 3.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,441.0 | 1,441.0 | 3.08× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,241.4 | 726.9 | 3.08× faster |
| linspace: endpoint=False | 512 samples | 4,770.2 | 1,546.0 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,361.0 | 441.0 | 3.09× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,500.0 | 486.0 | 3.09× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,255.5 | 1,375.5 | 3.09× faster |
| in-place bitwise or | 1,024 elements | 1,228.0 | 396.5 | 3.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,480.0 | 477.5 | 3.10× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,676.0 | 1,185.5 | 3.10× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,975.5 | 636.0 | 3.11× faster |
| nanmax | 1,024 elements, finite/NaN | 2,781.8 | 893.9 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,974.5 | 1,276.5 | 3.11× faster |
| squared length | 1,024 elements | 724.1 | 232.5 | 3.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,441.0 | 462.5 | 3.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,043.5 | 1,295.5 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,988.0 | 1,275.5 | 3.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,378.0 | 440.5 | 3.13× faster |
| Output reuse: stack | 8 × 3, float64 | 2,220.9 | 709.5 | 3.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,405.0 | 448.5 | 3.13× faster |
| trace | 32 × 32 | 1,022.2 | 325.8 | 3.14× faster |
| Output reuse: fmax | 8 × 3, float64 | 662.1 | 211.0 | 3.14× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,447.5 | 461.0 | 3.14× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 669.8 | 213.1 | 3.14× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,087.5 | 345.5 | 3.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,481.0 | 470.5 | 3.15× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,180.7 | 1,010.3 | 3.15× faster |
| Array method: sum | 1,024 elements | 778.3 | 247.2 | 3.15× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 673.9 | 213.9 | 3.15× faster |
| operator.matmul | 1,024 elements | 936.4 | 296.8 | 3.15× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,641.6 | 1,786.9 | 3.16× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,062.0 | 1,286.0 | 3.16× faster |
| moveaxis | 16 × 64 | 2,102.5 | 665.4 | 3.16× faster |
| array equal | 3 elements | 1,266.3 | 400.7 | 3.16× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,366.5 | 431.5 | 3.17× faster |
| Array method: prod | 3 elements | 672.0 | 212.1 | 3.17× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,409.0 | 444.5 | 3.17× faster |
| 3D vector negation | pre-existing rows | 366.1 | 115.2 | 3.18× faster |
| Output reuse: fmin | 8 × 3, float64 | 671.1 | 211.0 | 3.18× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 362.7 | 114.0 | 3.18× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,558.3 | 488.0 | 3.19× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,069.5 | 1,587.0 | 3.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,987.0 | 1,247.0 | 3.20× faster |
| in-place power | 3 elements | 499.0 | 156.0 | 3.20× faster |
| moveaxis | 1 × 3 | 2,133.0 | 666.6 | 3.20× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,032.5 | 1,256.5 | 3.21× faster |
| linspace: dtype=bool | 512 samples | 6,335.7 | 1,972.6 | 3.21× faster |
| ones like | 1,024 elements | 1,348.8 | 419.7 | 3.21× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,590.0 | 1,425.5 | 3.22× faster |
| Output reuse: less equal | 8 × 3, float64 | 623.2 | 192.7 | 3.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,548.0 | 1,398.5 | 3.25× faster |
| Output reuse: equal | 8 × 3, float64 | 626.8 | 192.7 | 3.25× faster |
| trace | 1 × 3 | 1,001.9 | 307.9 | 3.25× faster |
| diff | 3 elements | 1,760.0 | 539.4 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,037.0 | 1,543.5 | 3.26× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,566.5 | 1,399.0 | 3.26× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,591.0 | 1,406.0 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,478.0 | 452.5 | 3.27× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,955.0 | 1,210.0 | 3.27× faster |
| 2D vector negation | pre-existing rows | 377.1 | 115.3 | 3.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,490.5 | 455.5 | 3.27× faster |
| full like | 1,024 elements | 1,125.6 | 343.6 | 3.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,557.0 | 1,389.5 | 3.28× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,756.5 | 1,145.0 | 3.28× faster |
| stack | 1,024 elements | 2,740.9 | 834.7 | 3.28× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,491.5 | 454.0 | 3.29× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,484.2 | 451.5 | 3.29× faster |
| Output reuse: less | 8 × 3, float64 | 625.1 | 190.1 | 3.29× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,941.8 | 589.9 | 3.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,492.7 | 453.4 | 3.29× faster |
| eye | 32 × 32 | 1,510.7 | 457.7 | 3.30× faster |
| Arguments: searchsorted right | 512 elements | 999.5 | 302.8 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,758.5 | 3,559.5 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,765.0 | 3,549.5 | 3.31× faster |
| cumsum | 1,024 elements | 3,885.3 | 1,171.9 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,009.5 | 3,610.5 | 3.33× faster |
| Array protocol: contains | 1,024 int64 elements | 1,900.6 | 571.2 | 3.33× faster |
| full | 1,024 elements | 1,000.1 | 300.2 | 3.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,419.5 | 1,325.0 | 3.34× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,060.0 | 1,217.0 | 3.34× faster |
| Array method: min | 3 elements | 553.5 | 165.9 | 3.34× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,675.0 | 3,796.5 | 3.34× faster |
| Output reuse: positive | 512 × 3, float64 | 1,002.5 | 299.5 | 3.35× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,987.3 | 592.4 | 3.35× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,581.0 | 1,064.7 | 3.36× faster |
| Output reuse: greater equal | 8 × 3, float64 | 626.5 | 186.2 | 3.36× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,642.5 | 1,379.5 | 3.37× faster |
| Output reuse: not equal | 8 × 3, float64 | 656.6 | 195.0 | 3.37× faster |
| Array method: any | 3 elements | 1,100.4 | 326.8 | 3.37× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 854.0 | 253.5 | 3.37× faster |
| take | 3 elements | 845.1 | 250.7 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,176.5 | 3,609.5 | 3.37× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,951.9 | 874.7 | 3.37× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,938.4 | 870.5 | 3.38× faster |
| integer operator.positive | 1,024 elements, int64 | 624.6 | 184.9 | 3.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,420.5 | 420.5 | 3.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,354.0 | 1,288.5 | 3.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,923.0 | 3,814.5 | 3.39× faster |
| Array method: max | 3 elements | 555.5 | 163.9 | 3.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,079.0 | 1,203.0 | 3.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,509.0 | 445.0 | 3.39× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,158.5 | 2,109.2 | 3.39× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,865.2 | 548.3 | 3.40× faster |
| Output reuse: copysign | 8 × 3, float64 | 648.5 | 189.9 | 3.41× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,029.5 | 3,801.0 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,031.0 | 3,792.0 | 3.44× faster |
| Output reuse: greater | 8 × 3, float64 | 654.0 | 189.3 | 3.45× faster |
| hstack | 1,024 elements | 1,866.4 | 539.1 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,075.5 | 1,464.5 | 3.47× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,194.5 | 1,209.0 | 3.47× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,755.4 | 1,082.1 | 3.47× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,201.0 | 916.8 | 3.49× faster |
| nanmin | 1,024 elements, finite/NaN | 2,812.4 | 803.8 | 3.50× faster |
| rollaxis | 1 × 3 | 613.7 | 175.0 | 3.51× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,521.9 | 7,561.9 | 3.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,418.0 | 402.5 | 3.52× faster |
| ix  | 1,024 elements | 1,891.4 | 536.6 | 3.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,472.0 | 417.5 | 3.53× faster |
| rollaxis | 16 × 64 | 613.4 | 173.9 | 3.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,065.0 | 1,434.5 | 3.53× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,246.5 | 352.0 | 3.54× faster |
| Output reuse: argmin | 8 × 3, float64 | 931.0 | 262.7 | 3.54× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,611.3 | 1,017.4 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,542.0 | 1,278.5 | 3.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,397.0 | 1,793.5 | 3.57× faster |
| intp | scalar 1,024 | 290.0 | 81.3 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,614.5 | 3,249.0 | 3.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,298.5 | 1,201.5 | 3.58× faster |
| cross | 1,024 × 3 | 22,995.3 | 6,427.0 | 3.58× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,679.0 | 1,306.5 | 3.58× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,566.6 | 715.3 | 3.59× faster |
| int64 | scalar 3 | 290.4 | 80.9 | 3.59× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,478.5 | 1,804.5 | 3.59× faster |
| in-place bitwise xor | 1,024 elements | 1,222.5 | 340.5 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,388.5 | 3,169.0 | 3.59× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,401.4 | 667.9 | 3.60× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,317.8 | 1,755.3 | 3.60× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,293.0 | 359.0 | 3.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,314.5 | 3,413.5 | 3.61× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,795.0 | 1,329.0 | 3.61× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,290.5 | 3,405.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,396.0 | 3,155.0 | 3.61× faster |
| Output reuse: argmax | 8 × 3, float64 | 946.2 | 261.6 | 3.62× faster |
| Arguments: index range | 8 × 3, float64 | 2,199.5 | 607.6 | 3.62× faster |
| linspace: retstep=True | 512 samples | 5,331.1 | 1,472.5 | 3.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,989.5 | 1,378.0 | 3.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,861.0 | 3,827.0 | 3.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,703.5 | 3,771.0 | 3.63× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,670.0 | 3,208.5 | 3.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,027.5 | 3,856.5 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,436.0 | 3,415.5 | 3.64× faster |
| where(condition): 2d | 512 × 2 | 5,494.9 | 1,506.2 | 3.65× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,858.0 | 1,331.5 | 3.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,436.0 | 1,215.0 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,469.0 | 3,139.0 | 3.65× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,177.0 | 322.0 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,879.0 | 3,789.0 | 3.66× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 798.0 | 217.8 | 3.66× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,519.5 | 414.0 | 3.67× faster |
| 2D vector addition | indexed row, tuple as left operand | 819.6 | 222.6 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,533.5 | 3,404.0 | 3.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 813.9 | 220.5 | 3.69× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 809.3 | 218.2 | 3.71× faster |
| in-place bitwise and | 1,024 elements | 1,236.5 | 333.0 | 3.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,831.0 | 1,300.5 | 3.71× faster |
| 2D vector addition | indexed row, tuple as right operand | 822.2 | 221.3 | 3.72× faster |
| ix  | 3 elements | 1,932.1 | 518.7 | 3.72× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 817.9 | 219.5 | 3.73× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,219.5 | 326.5 | 3.74× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,821.0 | 3,157.0 | 3.74× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,673.0 | 1,247.5 | 3.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,865.0 | 1,298.0 | 3.75× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,738.3 | 996.0 | 3.75× faster |
| Array protocol: iter | 3 int64 elements | 573.7 | 152.6 | 3.76× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,567.5 | 7,323.5 | 3.76× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,742.0 | 1,788.0 | 3.77× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 829.5 | 219.6 | 3.78× faster |
| Output reuse: sum | 512 × 3, float64 | 8,766.0 | 2,316.5 | 3.78× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,621.5 | 1,484.5 | 3.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,498.5 | 1,452.0 | 3.79× faster |
| intp | scalar 3 | 307.3 | 81.0 | 3.79× faster |
| int64 | scalar 1,024 | 307.8 | 80.9 | 3.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,904.0 | 1,025.5 | 3.81× faster |
| 3D vector addition | indexed row, tuple as left operand | 852.4 | 223.7 | 3.81× faster |
| nansum | 1,024 elements, finite/NaN | 6,951.1 | 1,823.7 | 3.81× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,291.0 | 7,413.5 | 3.82× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,360.5 | 1,402.5 | 3.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,961.0 | 1,031.0 | 3.84× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,659.6 | 431.8 | 3.84× faster |
| 3D vector addition | indexed row, tuple as right operand | 855.8 | 222.5 | 3.85× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 845.6 | 219.8 | 3.85× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,214.0 | 3,434.0 | 3.85× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 843.5 | 218.7 | 3.86× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 851.6 | 220.4 | 3.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,560.0 | 403.5 | 3.87× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,736.3 | 2,516.0 | 3.87× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,618.0 | 1,450.0 | 3.87× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 840.5 | 216.7 | 3.88× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 835.4 | 215.3 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,089.5 | 1,053.5 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,683.5 | 1,206.0 | 3.88× faster |
| outer | 1,024 elements | 12,127.0 | 3,122.1 | 3.88× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 850.6 | 218.7 | 3.89× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,738.9 | 2,503.7 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,062.5 | 1,043.0 | 3.90× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,448.0 | 371.0 | 3.90× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,391.0 | 3,423.5 | 3.91× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,318.5 | 3,400.5 | 3.92× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,744.5 | 1,466.5 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,157.0 | 2,845.5 | 3.92× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,583.5 | 403.0 | 3.93× faster |
| degrees | 1,024 elements | 1,743.9 | 443.2 | 3.93× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,103.0 | 2,816.0 | 3.94× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,178.5 | 552.5 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,465.5 | 3,411.5 | 3.95× faster |
| stack | 3 elements | 1,927.7 | 488.2 | 3.95× faster |
| Arguments: searchsorted right | 8 elements | 963.3 | 243.8 | 3.95× faster |
| unique: return index | 512 elements | 14,517.2 | 3,661.3 | 3.97× faster |
| expand dims | 1,024 elements | 1,294.7 | 326.2 | 3.97× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,389.0 | 1,356.0 | 3.97× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,682.5 | 1,429.5 | 3.98× faster |
| expand dims | 3 elements | 1,298.0 | 326.0 | 3.98× faster |
| full like | 3 elements | 852.3 | 213.8 | 3.99× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,202.0 | 301.5 | 3.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,916.0 | 1,477.5 | 4.00× faster |
| rad2deg | 1,024 elements | 1,746.4 | 436.1 | 4.00× faster |
| determinant | 32 × 32 | 9,590.2 | 2,390.2 | 4.01× faster |
| linalg.det | 32 × 32 | 9,547.1 | 2,375.0 | 4.02× faster |
| broadcast shapes | 1,024 elements | 1,109.8 | 275.2 | 4.03× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,447.0 | 1,349.5 | 4.04× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,395.0 | 345.5 | 4.04× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,340.5 | 1,567.5 | 4.04× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,625.0 | 401.0 | 4.05× faster |
| full | 3 elements | 692.4 | 170.8 | 4.05× faster |
| ravel multi index | 3 elements | 1,057.6 | 260.7 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,141.0 | 1,260.0 | 4.08× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,053.0 | 1,231.0 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,877.0 | 1,424.0 | 4.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,170.5 | 1,252.5 | 4.13× faster |
| identity | 2 × 2 | 1,545.8 | 374.2 | 4.13× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,698.2 | 411.0 | 4.13× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 914.4 | 221.3 | 4.13× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,200.5 | 531.7 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,326.5 | 562.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,619.0 | 627.0 | 4.18× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,473.0 | 592.0 | 4.18× faster |
| meshgrid | two 32-element vectors | 11,163.0 | 2,670.3 | 4.18× faster |
| broadcast shapes | 3 elements | 1,153.4 | 275.7 | 4.18× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,959.3 | 3,096.9 | 4.18× faster |
| identity | 32 × 32 | 1,987.6 | 474.6 | 4.19× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,355.5 | 562.0 | 4.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,889.0 | 687.4 | 4.20× faster |
| repeat | 3 elements | 819.3 | 194.7 | 4.21× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,563.0 | 1,315.0 | 4.23× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,588.5 | 611.0 | 4.24× faster |
| positive | 1,024 elements | 813.7 | 191.5 | 4.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,583.0 | 1,310.5 | 4.26× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,705.3 | 6,958.3 | 4.27× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,519.5 | 589.0 | 4.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,560.5 | 1,297.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,275.0 | 530.5 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,266.5 | 528.5 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,508.0 | 584.5 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,304.0 | 536.5 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,560.0 | 596.0 | 4.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,250.5 | 1,218.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,558.5 | 1,286.5 | 4.32× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,202.7 | 278.3 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,520.5 | 581.0 | 4.34× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,211.6 | 278.9 | 4.34× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,420.5 | 556.5 | 4.35× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,497.5 | 574.0 | 4.35× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,654.0 | 609.0 | 4.36× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,221.2 | 279.8 | 4.36× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,505.5 | 574.0 | 4.36× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,534.5 | 580.0 | 4.37× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,589.4 | 6,770.1 | 4.37× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,644.5 | 1,291.0 | 4.37× faster |
| std | 1,024 elements | 10,942.0 | 2,499.4 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,580.0 | 588.0 | 4.39× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,594.0 | 589.0 | 4.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,323.0 | 300.0 | 4.41× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,708.0 | 613.5 | 4.41× faster |
| Arguments: std correction | 512 × 3, float64 | 29,644.9 | 6,709.8 | 4.42× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,850.0 | 418.1 | 4.42× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,549.0 | 576.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,519.0 | 569.0 | 4.43× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,550.9 | 1,931.3 | 4.43× faster |
| broadcast to | 1,024 elements | 2,071.6 | 467.3 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,604.5 | 587.5 | 4.43× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,852.2 | 417.7 | 4.43× faster |
| Array method: any | 1,024 elements | 1,443.7 | 325.5 | 4.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,151.0 | 259.5 | 4.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,417.5 | 545.0 | 4.44× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,564.5 | 578.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,434.0 | 546.0 | 4.46× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,608.5 | 585.0 | 4.46× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,469.0 | 553.0 | 4.46× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,593.5 | 580.0 | 4.47× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,461.0 | 550.0 | 4.47× faster |
| broadcast to | 3 elements | 2,098.4 | 468.7 | 4.48× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,510.0 | 560.5 | 4.48× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,443.5 | 545.5 | 4.48× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,577.0 | 575.0 | 4.48× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,373.3 | 751.8 | 4.49× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,788.2 | 1,951.2 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,474.0 | 549.0 | 4.51× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,366.0 | 303.0 | 4.51× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,588.5 | 574.0 | 4.51× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,824.0 | 626.0 | 4.51× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,288.5 | 507.0 | 4.51× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,438.0 | 1,204.5 | 4.51× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,477.5 | 548.5 | 4.52× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,493.0 | 551.5 | 4.52× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,572.5 | 569.0 | 4.52× faster |
| matmul | 3 elements | 759.6 | 168.0 | 4.52× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,477.0 | 547.0 | 4.53× faster |
| Output reuse: radians | 512 × 3, float64 | 2,389.0 | 527.5 | 4.53× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,291.0 | 285.0 | 4.53× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,570.5 | 567.0 | 4.53× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,597.0 | 572.5 | 4.54× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,850.5 | 628.2 | 4.54× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,489.0 | 548.5 | 4.54× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,513.0 | 553.5 | 4.54× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,502.9 | 771.2 | 4.54× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,710.0 | 1,257.0 | 4.54× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,120.5 | 1,124.8 | 4.55× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,354.0 | 517.0 | 4.55× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,264.0 | 277.5 | 4.55× faster |
| interp.unordered | 1,024 elements | 61,598.1 | 13,494.1 | 4.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,451.0 | 1,194.0 | 4.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,597.5 | 1,225.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,571.0 | 562.5 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,539.0 | 1,210.5 | 4.58× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,697.5 | 589.5 | 4.58× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,780.5 | 389.1 | 4.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,709.0 | 1,029.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,354.5 | 514.0 | 4.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,491.0 | 1,198.5 | 4.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,761.5 | 1,038.0 | 4.59× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,499.0 | 544.5 | 4.59× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 669.1 | 145.5 | 4.60× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,693.0 | 585.5 | 4.60× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 927.0 | 201.4 | 4.60× faster |
| Output reuse: std | 512 × 3, float64 | 29,022.3 | 6,302.1 | 4.61× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,641.5 | 573.5 | 4.61× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,539.0 | 551.0 | 4.61× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,157.5 | 251.0 | 4.61× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,378.0 | 515.5 | 4.61× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,362.2 | 2,028.3 | 4.62× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,516.0 | 544.5 | 4.62× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,160.0 | 251.0 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,504.0 | 539.5 | 4.64× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,929.0 | 6,230.5 | 4.64× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,505.0 | 539.5 | 4.64× faster |
| 2D vector addition | existing row, tuple as left operand | 691.4 | 148.9 | 4.64× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,392.0 | 515.0 | 4.64× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,532.0 | 545.0 | 4.65× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,933.5 | 6,212.5 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,328.5 | 499.5 | 4.66× faster |
| fabs | 1,024 elements | 1,770.5 | 379.0 | 4.67× faster |
| 2D vector addition | existing row, tuple as right operand | 684.9 | 146.5 | 4.68× faster |
| vecdot | 3 elements | 728.7 | 155.6 | 4.68× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,635.5 | 562.5 | 4.69× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,593.5 | 553.5 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,421.5 | 1,157.0 | 4.69× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,557.5 | 544.5 | 4.70× faster |
| integer operator.matmul | 3 elements, int64 | 783.6 | 166.8 | 4.70× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,254.0 | 477.5 | 4.72× faster |
| 2D vector subtraction | existing row, tuple as right operand | 678.4 | 143.7 | 4.72× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,001.5 | 635.5 | 4.72× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,510.0 | 530.5 | 4.73× faster |
| 2D vector subtraction | existing row, tuple as left operand | 696.2 | 147.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,687.5 | 1,199.0 | 4.74× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,674.8 | 563.6 | 4.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,304.5 | 485.5 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,724.5 | 1,205.5 | 4.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,159.0 | 244.0 | 4.75× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,306.1 | 1,115.8 | 4.76× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,608.5 | 548.0 | 4.76× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,413.7 | 716.9 | 4.76× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,679.5 | 562.5 | 4.76× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,790.5 | 585.0 | 4.77× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 701.3 | 146.9 | 4.77× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,578.5 | 539.5 | 4.78× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 672.0 | 140.5 | 4.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,677.0 | 1,186.5 | 4.78× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,512.5 | 524.5 | 4.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,046.0 | 1,262.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,461.0 | 1,137.0 | 4.80× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 696.6 | 145.0 | 4.80× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,029.5 | 5,209.0 | 4.81× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,288.0 | 476.0 | 4.81× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 702.8 | 146.2 | 4.81× faster |
| 3D vector addition | existing row, tuple as left operand | 721.8 | 150.0 | 4.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,114.0 | 1,062.0 | 4.82× faster |
| where | 3 elements | 812.4 | 168.5 | 4.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,483.0 | 1,136.5 | 4.82× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,598.7 | 538.4 | 4.83× faster |
| Output reuse: mean | 512 × 3, float64 | 11,376.4 | 2,356.2 | 4.83× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,591.3 | 536.5 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,669.0 | 552.5 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,674.0 | 552.5 | 4.84× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,837.4 | 792.3 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,666.5 | 550.5 | 4.84× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,529.5 | 522.0 | 4.85× faster |
| outer | 3 elements | 1,685.1 | 347.3 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,545.0 | 524.5 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,486.0 | 511.5 | 4.86× faster |
| 3D vector subtraction | existing row, tuple as left operand | 717.0 | 147.5 | 4.86× faster |
| 3D vector addition | existing row, tuple as right operand | 719.3 | 147.7 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,634.0 | 540.0 | 4.88× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,476.0 | 507.5 | 4.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,534.0 | 519.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,098.5 | 1,044.0 | 4.88× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,797.1 | 572.3 | 4.89× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,665.0 | 545.0 | 4.89× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,027.0 | 618.0 | 4.90× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,540.5 | 518.5 | 4.90× faster |
| Output reuse: var | 512 × 3, float64 | 28,107.9 | 5,736.6 | 4.90× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,526.0 | 515.5 | 4.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,614.5 | 533.0 | 4.91× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 701.7 | 142.8 | 4.91× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,518.0 | 511.0 | 4.93× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,507.5 | 507.5 | 4.94× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,819.0 | 570.5 | 4.94× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,634.5 | 533.0 | 4.94× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,535.5 | 1,119.5 | 4.94× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,458.0 | 497.0 | 4.95× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,458.5 | 497.0 | 4.95× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,767.0 | 1,165.5 | 4.95× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 965.5 | 195.0 | 4.95× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,459.0 | 698.3 | 4.95× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,532.5 | 511.0 | 4.96× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,449.0 | 493.5 | 4.96× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,655.0 | 535.0 | 4.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 734.7 | 147.8 | 4.97× faster |
| 3D vector subtraction | existing row, tuple as right operand | 731.8 | 147.2 | 4.97× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,439.0 | 490.0 | 4.98× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,642.0 | 530.5 | 4.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 729.3 | 146.3 | 4.98× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,314.4 | 263.6 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,466.0 | 494.5 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,470.5 | 495.0 | 4.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,165.5 | 233.5 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.5 | 525.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,459.5 | 491.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,683.0 | 535.5 | 5.01× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,335.0 | 466.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,583.5 | 515.0 | 5.02× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,593.5 | 515.5 | 5.03× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,176.0 | 1,028.5 | 5.03× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,445.5 | 485.5 | 5.04× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,483.0 | 492.5 | 5.04× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,527.0 | 501.0 | 5.04× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,503.5 | 495.5 | 5.05× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,573.0 | 509.0 | 5.06× faster |
| Array method: mean | 1,024 elements | 2,290.9 | 452.4 | 5.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,128.5 | 1,011.5 | 5.07× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,487.5 | 490.0 | 5.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,617.0 | 514.5 | 5.09× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,487.0 | 1,471.4 | 5.09× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,592.5 | 508.0 | 5.10× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,534.0 | 495.5 | 5.11× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,287.0 | 251.5 | 5.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,662.0 | 519.5 | 5.12× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,501.0 | 487.5 | 5.13× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,021.0 | 199.0 | 5.13× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,533.5 | 493.5 | 5.13× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,412.0 | 469.5 | 5.14× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,720.9 | 5,590.2 | 5.14× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,165.0 | 226.5 | 5.14× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,235.5 | 240.0 | 5.15× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 921.5 | 179.0 | 5.15× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 932.0 | 181.0 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,356.0 | 457.5 | 5.15× faster |
| Arguments: var correction | 512 × 3, float64 | 28,523.0 | 5,536.1 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,601.5 | 504.0 | 5.16× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,503.5 | 485.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,738.0 | 530.0 | 5.17× faster |
| array | 1,024 elements | 30,467.9 | 5,897.5 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,527.0 | 489.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,695.5 | 520.0 | 5.18× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,605.0 | 502.5 | 5.18× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,177.0 | 227.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,931.5 | 950.5 | 5.19× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,201.5 | 231.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,526.0 | 484.5 | 5.21× faster |
| searchsorted | 3 elements | 882.7 | 169.2 | 5.22× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,922.6 | 5,540.3 | 5.22× faster |
| meshgrid | two 3-element vectors | 10,181.4 | 1,945.0 | 5.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,573.5 | 1,254.5 | 5.24× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,608.5 | 497.0 | 5.25× faster |
| Array method: sum | 3 elements | 549.0 | 104.6 | 5.25× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,397.0 | 4,641.0 | 5.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 946.5 | 180.0 | 5.26× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,529.5 | 480.5 | 5.26× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,434.0 | 462.0 | 5.27× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,213.0 | 230.0 | 5.27× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,873.0 | 544.4 | 5.28× faster |
| radians | 1,024 elements | 1,736.6 | 328.5 | 5.29× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,026.0 | 950.0 | 5.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,524.5 | 475.0 | 5.31× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,680.0 | 502.5 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,612.0 | 489.5 | 5.34× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,047.5 | 944.5 | 5.34× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,458.2 | 1,019.3 | 5.35× faster |
| deg2rad | 1,024 elements | 1,741.4 | 325.0 | 5.36× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,378.0 | 443.5 | 5.36× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,062.0 | 198.0 | 5.36× faster |
| zeros like: dtype=bool | 8 elements | 1,089.4 | 202.2 | 5.39× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,783.5 | 516.5 | 5.39× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,392.8 | 443.6 | 5.39× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,778.0 | 515.0 | 5.39× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,889.0 | 534.3 | 5.41× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,698.0 | 498.5 | 5.41× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,612.5 | 478.0 | 5.47× faster |
| around | 3 elements | 963.7 | 175.5 | 5.49× faster |
| linspace | 1,024 elements | 5,487.8 | 998.5 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,997.0 | 909.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,571.0 | 467.0 | 5.51× faster |
| interp.periodic | 3 elements | 8,765.2 | 1,582.2 | 5.54× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,654.5 | 479.0 | 5.54× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,259.1 | 1,845.6 | 5.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,637.5 | 471.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,572.0 | 458.5 | 5.61× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,568.0 | 455.5 | 5.64× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,698.0 | 478.0 | 5.64× faster |
| argsort | 3 elements, non-monotonic | 1,136.7 | 201.3 | 5.65× faster |
| Arguments: interp period | 8 elements | 9,307.9 | 1,648.3 | 5.65× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,901.8 | 1,565.0 | 5.69× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,238.7 | 11,765.8 | 5.71× faster |
| zeros like: dtype=bool | 512 elements | 1,143.9 | 198.9 | 5.75× faster |
| argmin | 3 elements | 887.5 | 154.2 | 5.76× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,330.1 | 11,707.5 | 5.84× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,090.7 | 871.4 | 5.84× faster |
| argmax | 3 elements | 898.8 | 153.5 | 5.86× faster |
| zeros like: dtype=float | 8 elements | 1,101.8 | 186.8 | 5.90× faster |
| inner | 3 elements | 719.3 | 121.8 | 5.91× faster |
| zeros like: dtype=int | 8 elements | 1,107.7 | 187.0 | 5.92× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,252.7 | 379.9 | 5.93× faster |
| zeros like: dtype=float | 512 elements | 1,296.5 | 218.5 | 5.93× faster |
| Array method: mean | 3 elements | 1,856.7 | 311.2 | 5.97× faster |
| sum | 1,024 elements | 1,551.6 | 259.8 | 5.97× faster |
| Array method: all | 3 elements | 1,066.9 | 177.9 | 6.00× faster |
| 2D vector cross product | pre-existing rows | 443.9 | 74.0 | 6.00× faster |
| isclose | 1,024 elements | 16,907.2 | 2,813.6 | 6.01× faster |
| zeros like: dtype=int | 512 elements | 1,310.5 | 218.0 | 6.01× faster |
| operator.matmul | 3 elements | 812.8 | 131.1 | 6.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,625.0 | 574.0 | 6.32× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,715.0 | 2,010.1 | 6.33× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,649.0 | 259.8 | 6.35× faster |
| ptp | 3 elements | 1,984.7 | 311.3 | 6.38× faster |
| ones like | 3 elements | 1,054.7 | 165.1 | 6.39× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,344.2 | 9,907.9 | 6.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,864.5 | 603.0 | 6.41× faster |
| Array protocol: repr | 1,024 int64 elements | 30,387.2 | 4,736.3 | 6.42× faster |
| hstack | 3 elements | 1,232.7 | 189.6 | 6.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,662.5 | 409.0 | 6.51× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,423.0 | 676.8 | 6.54× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,593.2 | 396.3 | 6.54× faster |
| in-place left shift | 3 elements | 978.5 | 149.5 | 6.55× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,206.1 | 946.6 | 6.56× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,826.5 | 275.8 | 6.62× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,702.6 | 5,521.7 | 6.65× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,616.0 | 392.0 | 6.67× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,671.6 | 248.9 | 6.72× faster |
| in-place bitwise xor | 3 elements | 947.0 | 141.0 | 6.72× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,765.4 | 3,536.1 | 6.72× faster |
| in-place bitwise and | 3 elements | 936.5 | 139.0 | 6.74× faster |
| allclose | 1,024 elements | 18,698.4 | 2,774.0 | 6.74× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,832.2 | 271.8 | 6.74× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,351.7 | 644.4 | 6.75× faster |
| random.uniform | 3 elements | 1,692.6 | 249.9 | 6.77× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,004.0 | 590.5 | 6.78× faster |
| ravel multi index | 1,024 elements | 5,753.5 | 848.4 | 6.78× faster |
| Output reuse: all | 512 × 3, float64 | 8,419.0 | 1,235.2 | 6.82× faster |
| zeros like | 1,024 elements | 1,253.2 | 182.9 | 6.85× faster |
| Output reuse: sum | 8 × 3, float64 | 1,856.6 | 267.8 | 6.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,546.0 | 367.0 | 6.94× faster |
| in-place right shift | 3 elements | 973.5 | 140.0 | 6.95× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,552.5 | 365.5 | 6.98× faster |
| round | 3 elements | 919.1 | 131.2 | 7.01× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,277.2 | 182.2 | 7.01× faster |
| Arguments: unique options | 512 elements | 31,516.8 | 4,485.2 | 7.03× faster |
| in-place bitwise or | 3 elements | 973.0 | 138.0 | 7.05× faster |
| cumsum | 3 elements | 1,318.2 | 185.2 | 7.12× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,550.8 | 4,573.2 | 7.12× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 71,158.6 | 9,957.4 | 7.15× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,434.1 | 619.8 | 7.15× faster |
| tile | 1,024 elements | 3,098.2 | 432.6 | 7.16× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,398.0 | 1,579.0 | 7.22× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,378.0 | 327.0 | 7.27× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,948.9 | 2,741.1 | 7.28× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,475.3 | 202.6 | 7.28× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,473.2 | 611.4 | 7.32× faster |
| linspace: dtype=int64 | 8 samples | 5,658.2 | 770.0 | 7.35× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,523.0 | 338.0 | 7.46× faster |
| indices | 2 × 2 | 2,344.8 | 314.0 | 7.47× faster |
| Output reuse: amin | 8 × 3, float64 | 2,048.5 | 274.1 | 7.47× faster |
| ones | 3 elements | 813.1 | 107.8 | 7.54× faster |
| isneginf | 3 elements | 1,276.9 | 169.1 | 7.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,501.5 | 2,047.0 | 7.57× faster |
| Output reuse: prod | 8 × 3, float64 | 1,838.1 | 241.9 | 7.60× faster |
| Output reuse: all | 8 × 3, float64 | 1,843.0 | 242.4 | 7.60× faster |
| Output reuse: amax | 8 × 3, float64 | 2,042.3 | 267.1 | 7.65× faster |
| mean | 1,024 elements | 2,565.3 | 334.9 | 7.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,046.5 | 395.0 | 7.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,518.5 | 325.5 | 7.74× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,651.5 | 211.5 | 7.81× faster |
| Output reuse: any | 8 × 3, float64 | 1,838.6 | 234.1 | 7.85× faster |
| clip | 3 elements | 1,758.3 | 222.6 | 7.90× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,461.5 | 311.5 | 7.90× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,914.5 | 620.5 | 7.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,439.5 | 308.0 | 7.92× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,493.5 | 313.0 | 7.97× faster |
| any | 3 elements | 1,704.2 | 213.8 | 7.97× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,191.5 | 1,898.0 | 8.00× faster |
| diagflat | 32 elements | 4,285.6 | 531.5 | 8.06× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,944.0 | 612.4 | 8.07× faster |
| Output reuse: amin | 512 × 3, float64 | 18,839.3 | 2,332.1 | 8.08× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,875.0 | 7,646.7 | 8.09× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,384.0 | 7,669.8 | 8.13× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,019.5 | 7,583.9 | 8.18× faster |
| 3D vector dot product | pre-existing rows | 553.4 | 67.6 | 8.19× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,644.8 | 7,629.6 | 8.21× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,661.0 | 324.0 | 8.21× faster |
| 2D vector dot product | pre-existing rows | 553.1 | 67.3 | 8.22× faster |
| dot | 3 elements | 553.1 | 67.1 | 8.24× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,341.0 | 3,308.0 | 8.27× faster |
| prod | 3 elements | 1,256.3 | 152.0 | 8.27× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,695.1 | 7,582.4 | 8.27× faster |
| Output reuse: amax | 512 × 3, float64 | 18,776.1 | 2,268.0 | 8.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,439.0 | 294.5 | 8.28× faster |
| zeros like | 3 elements | 977.2 | 117.5 | 8.32× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,963.3 | 2,372.5 | 8.41× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,470.9 | 174.6 | 8.42× faster |
| unique: return index | 8 elements | 4,701.3 | 556.0 | 8.46× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,998.4 | 579.1 | 8.63× faster |
| diagflat | 3 elements | 3,763.8 | 436.0 | 8.63× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,416.5 | 277.5 | 8.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,461.5 | 281.0 | 8.76× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,573.0 | 293.5 | 8.77× faster |
| linalg.det | 3 × 3 | 2,342.9 | 263.1 | 8.90× faster |
| determinant | 3 × 3 | 2,345.7 | 263.3 | 8.91× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,079.6 | 569.0 | 8.93× faster |
| 3D vector squared length | pre-existing rows | 602.2 | 67.1 | 8.97× faster |
| squared length | 3 elements | 604.3 | 67.1 | 9.01× faster |
| 2D vector squared length | pre-existing rows | 604.2 | 66.9 | 9.03× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,625.1 | 178.8 | 9.09× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,060.4 | 2,303.1 | 9.14× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,243.6 | 2,207.8 | 9.17× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,360.0 | 2,199.0 | 9.26× faster |
| isposinf | 3 elements | 1,574.7 | 169.1 | 9.31× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,827.9 | 6,128.6 | 9.44× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,762.0 | 186.1 | 9.47× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,573.1 | 6,181.4 | 9.48× faster |
| cumprod | 3 elements | 1,302.8 | 137.1 | 9.50× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,829.3 | 190.3 | 9.61× faster |
| Output reuse: prod | 512 × 3, float64 | 8,554.1 | 879.7 | 9.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,251.0 | 1,567.5 | 9.73× faster |
| linspace: dtype=float64 | 8 samples | 5,099.8 | 520.0 | 9.81× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,667.9 | 169.3 | 9.85× faster |
| any | 1,024 elements | 2,109.5 | 213.6 | 9.88× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,177.5 | 3,049.5 | 9.90× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,806.7 | 6,032.4 | 9.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,228.5 | 1,532.0 | 9.94× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,896.8 | 894.1 | 9.95× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 60,252.5 | 6,045.4 | 9.97× faster |
| linspace: dtype=bool | 8 samples | 5,400.3 | 538.4 | 10.03× faster |
| Output reuse: any | 512 × 3, float64 | 7,496.8 | 735.0 | 10.20× faster |
| linspace: endpoint=False | 8 samples | 4,080.5 | 392.0 | 10.41× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,914.4 | 273.5 | 10.66× faster |
| amax | 3 elements | 1,239.0 | 115.6 | 10.72× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,940.3 | 273.4 | 10.75× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,122.5 | 193.0 | 11.00× faster |
| sum | 3 elements | 1,283.4 | 116.4 | 11.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,674.8 | 5,489.7 | 11.05× faster |
| amin | 3 elements | 1,263.6 | 113.8 | 11.10× faster |
| unravel index | 1,024 elements | 15,419.9 | 1,383.7 | 11.14× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,849.8 | 344.3 | 11.18× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,798.9 | 5,431.4 | 11.19× faster |
| linspace: retstep=True | 8 samples | 4,673.0 | 413.5 | 11.30× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,921.7 | 342.9 | 11.44× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,892.1 | 251.9 | 11.48× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,392.6 | 5,510.9 | 11.50× faster |
| mean | 3 elements | 2,175.3 | 188.2 | 11.56× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 62,582.2 | 5,362.5 | 11.67× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,083.9 | 5,479.5 | 11.70× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,685.3 | 5,428.1 | 11.73× faster |
| nansum | 3 elements, finite/NaN | 3,493.8 | 296.1 | 11.80× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,240.8 | 5,416.7 | 11.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,939.5 | 1,258.0 | 11.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,239.5 | 1,252.5 | 12.17× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,424.2 | 1,334.2 | 12.31× faster |
| roll | 1,024 elements | 6,278.2 | 507.6 | 12.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,901.0 | 1,020.5 | 12.64× faster |
| tile | 3 elements | 2,478.2 | 194.5 | 12.74× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 274,028.5 | 21,494.4 | 12.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,798.5 | 982.5 | 13.03× faster |
| argwhere | 3 elements | 1,921.8 | 146.4 | 13.13× faster |
| all | 3 elements | 1,701.2 | 128.8 | 13.21× faster |
| 3D vector distance | pre-existing rows | 1,600.5 | 120.7 | 13.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,966.0 | 977.0 | 13.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,792.0 | 959.5 | 13.33× faster |
| distance | 3 elements | 1,611.9 | 120.6 | 13.37× faster |
| squared distance | 3 elements | 1,026.0 | 76.3 | 13.45× faster |
| linalg.norm | 3 elements | 1,061.4 | 78.8 | 13.47× faster |
| 2D vector distance | pre-existing rows | 1,605.2 | 119.0 | 13.49× faster |
| 3D vector length (norm) | pre-existing rows | 1,067.7 | 78.8 | 13.55× faster |
| 2D vector length (norm) | pre-existing rows | 1,068.8 | 78.8 | 13.56× faster |
| 3D vector squared distance | pre-existing rows | 1,043.9 | 76.3 | 13.68× faster |
| unique: axis=0, return counts | 512 × 2 | 198,681.1 | 14,496.6 | 13.71× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,967.4 | 215.9 | 13.74× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,634.0 | 987.0 | 13.81× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,942.0 | 995.0 | 14.01× faster |
| 2D vector squared distance | pre-existing rows | 1,051.6 | 74.7 | 14.08× faster |
| random.randint | 3 elements | 4,015.9 | 285.1 | 14.09× faster |
| unique: axis=0, return index | 512 × 2 | 205,595.8 | 14,290.8 | 14.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,881.0 | 961.0 | 14.44× faster |
| Output reuse: mean | 8 × 3, float64 | 3,959.1 | 271.9 | 14.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,920.0 | 932.0 | 14.94× faster |
| roll | 3 elements | 5,613.5 | 371.5 | 15.11× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 230,049.1 | 14,918.7 | 15.42× faster |
| normalize | 3 elements | 1,834.3 | 118.9 | 15.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,116.0 | 330.5 | 15.48× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,634.0 | 167.0 | 15.77× faster |
| 3D vector normalization | pre-existing rows | 1,888.8 | 119.1 | 15.86× faster |
| 2D vector normalization | pre-existing rows | 1,881.2 | 117.9 | 15.96× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,022.5 | 749.5 | 16.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,349.0 | 755.0 | 16.36× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,133.7 | 190.4 | 16.46× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,180.5 | 723.0 | 16.85× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,104.0 | 712.0 | 17.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,022.5 | 293.0 | 17.14× faster |
| linspace | 3 elements | 4,340.1 | 250.3 | 17.34× faster |
| nanmax | 3 elements, finite/NaN | 2,405.1 | 137.3 | 17.52× faster |
| Output reuse: var | 8 × 3, float64 | 9,836.0 | 558.2 | 17.62× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,691.3 | 265.3 | 17.68× faster |
| nanmin | 3 elements, finite/NaN | 2,447.4 | 138.2 | 17.71× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,051.5 | 725.0 | 18.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,916.5 | 816.7 | 18.26× faster |
| unique: return counts | 8 elements | 8,932.0 | 488.3 | 18.29× faster |
| Output reuse: std | 8 × 3, float64 | 10,456.4 | 559.6 | 18.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,072.0 | 697.5 | 18.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,106.5 | 687.0 | 19.08× faster |
| Arguments: unique equal nan | 8 elements | 8,758.3 | 455.5 | 19.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,091.0 | 663.0 | 19.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,048.0 | 539.0 | 20.50× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,157.5 | 467.4 | 21.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,720.0 | 528.5 | 22.18× faster |
| Array protocol: contains | 3 int64 elements | 1,505.7 | 67.8 | 22.21× faster |
| Arguments: var correction | 8 × 3, float64 | 9,965.9 | 436.2 | 22.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,656.0 | 499.5 | 23.34× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,429.0 | 784.4 | 23.49× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,969.4 | 463.6 | 23.66× faster |
| Arguments: unique options | 8 elements | 17,778.7 | 744.4 | 23.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,213.5 | 461.5 | 24.30× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,122.9 | 410.8 | 24.64× faster |
| Arguments: std correction | 8 × 3, float64 | 10,620.0 | 429.0 | 24.76× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,548.7 | 425.6 | 24.79× faster |
| isclose | 3 elements | 13,002.6 | 512.4 | 25.38× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,799.5 | 485.5 | 26.36× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,973.5 | 486.5 | 26.67× faster |
| unique | 3 elements | 7,529.0 | 273.8 | 27.50× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,143.5 | 493.0 | 28.69× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,478.5 | 492.0 | 29.43× faster |
| std | 3 elements | 9,295.0 | 276.5 | 33.62× faster |
| allclose | 3 elements | 14,667.4 | 349.1 | 42.01× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,619.6 | 862.5 | 49.41× faster |
| unique: axis=0, return index | 8 × 2 | 32,712.6 | 640.3 | 51.09× faster |
| unique: axis=0, return counts | 8 × 2 | 38,630.6 | 658.8 | 58.64× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,052.8 | 861.5 | 60.42× faster |
| 3D vector cross product | pre-existing rows | 14,774.3 | 127.1 | 116.24× faster |
| cross | 3 elements | 15,114.6 | 127.8 | 118.27× faster |
| Array protocol: repr | 3 int64 elements | 19,511.7 | 105.9 | 184.25× faster |
| coplanar | 4 points | 20,181.2 | 70.3 | 287.07× faster |
| coplanar | 1,024 points | 1,105,505.4 | 2,329.0 | 474.67× faster |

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

# nvarray common-path full benchmark (x86_64, linux)

**2026-12-14 18:40 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1825/1997**
Median nvarray vs NumPy: **2.53× faster** · Average nvarray vs NumPy: **4.77× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 769.9 | 2,831.5 | 3.68× slower |
| Arguments: meshgrid sparse **NumPy wins** | 8-element and 2-element vectors | 1,313.6 | 4,812.7 | 3.66× slower |
| rint **NumPy wins** | 1,024 elements | 827.3 | 2,788.7 | 3.37× slower |
| Arguments: fromiter count **NumPy wins** | 8 Python integers | 706.1 | 2,375.9 | 3.36× slower |
| Arguments: asarray copy **NumPy wins** | 8 × 3, float64 | 139.9 | 457.3 | 3.27× slower |
| floor **NumPy wins** | 1,024 elements | 597.9 | 1,911.3 | 3.20× slower |
| Arguments: divmod partial out **NumPy wins** | 8 × 3, float64 | 1,572.7 | 4,583.9 | 2.91× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 783.1 | 2,235.7 | 2.85× slower |
| Arguments: astype copy **NumPy wins** | 8 × 3, float64 | 188.4 | 526.5 | 2.79× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 807.5 | 2,148.2 | 2.66× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 26,340.1 | 67,801.9 | 2.57× slower |
| ceil **NumPy wins** | 1,024 elements | 602.6 | 1,486.0 | 2.47× slower |
| Arguments: array copy **NumPy wins** | 8 × 3, float64 | 203.2 | 461.8 | 2.27× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,477.4 | 3,349.3 | 2.27× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 1,053.2 | 2,337.3 | 2.22× slower |
| trunc **NumPy wins** | 1,024 elements | 1,798.1 | 3,952.0 | 2.20× slower |
| fmin **NumPy wins** | 1,024 elements | 2,026.0 | 4,291.9 | 2.12× slower |
| Arguments: bincount weights **NumPy wins** | 8 elements | 524.8 | 1,099.0 | 2.09× slower |
| fmin.different **NumPy wins** | 1,024 elements | 1,980.6 | 4,071.6 | 2.06× slower |
| Arguments: vecdot axes keepdims **NumPy wins** | 8 × 3, float64 | 1,160.2 | 2,372.1 | 2.04× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,210.0 | 12,545.4 | 2.02× slower |
| Arguments: astype dtype **NumPy wins** | 8 × 3, float64 | 382.5 | 770.7 | 2.01× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 1,034.5 | 2,082.7 | 2.01× slower |
| fmax **NumPy wins** | 1,024 elements | 2,109.6 | 4,241.3 | 2.01× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 721.7 | 1,433.2 | 1.99× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,701.5 | 3,376.5 | 1.98× slower |
| Arguments: stack dtype **NumPy wins** | 8 × 3, float64 | 2,219.4 | 4,371.0 | 1.97× slower |
| Arguments: ascontiguousarray dtype **NumPy wins** | 8 × 3, float64 | 530.8 | 1,018.7 | 1.92× slower |
| maximum **NumPy wins** | 1,024 elements | 678.3 | 1,292.7 | 1.91× slower |
| Arguments: transpose axes **NumPy wins** | 8 × 3, float64 | 475.3 | 894.7 | 1.88× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 664.2 | 1,246.0 | 1.88× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,522.0 | 8,477.0 | 1.87× slower |
| divide **NumPy wins** | 1,024 elements | 935.4 | 1,742.3 | 1.86× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,760.9 | 3,213.2 | 1.82× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,688.0 | 8,532.0 | 1.82× slower |
| Array method: all **NumPy wins** | 1,024 elements | 1,414.9 | 2,551.7 | 1.80× slower |
| Arguments: concatenate axis **NumPy wins** | 8 × 3, float64 | 842.7 | 1,504.5 | 1.79× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,578.8 | 2,788.2 | 1.77× slower |
| Arguments: concatenate dtype **NumPy wins** | 8 × 3, float64 | 841.9 | 1,486.7 | 1.77× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,480.4 | 16,620.8 | 1.75× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,747.7 | 4,764.1 | 1.73× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,224.2 | 3,806.7 | 1.71× slower |
| right shift **NumPy wins** | 1,024 elements | 1,133.8 | 1,891.7 | 1.67× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 1,304.5 | 2,146.0 | 1.65× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,215.5 | 8,517.0 | 1.63× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,768.4 | 12,474.1 | 1.61× slower |
| sign **NumPy wins** | 1,024 elements | 1,172.4 | 1,855.7 | 1.58× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,407.0 | 8,533.5 | 1.58× slower |
| Arguments: empty like shape **NumPy wins** | 512 × 3, float64 | 522.3 | 822.9 | 1.58× slower |
| Arguments: round decimals **NumPy wins** | 8 × 3, float64 | 2,218.4 | 3,431.6 | 1.55× slower |
| minimum **NumPy wins** | 1,024 elements | 682.0 | 1,053.9 | 1.55× slower |
| Arguments: stack axis **NumPy wins** | 8 × 3, float64 | 2,175.6 | 3,361.1 | 1.54× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,097.1 | 4,747.5 | 1.53× slower |
| pow **NumPy wins** | 1,024 elements | 16,712.1 | 25,496.7 | 1.53× slower |
| power **NumPy wins** | 1,024 elements | 17,074.5 | 25,802.0 | 1.51× slower |
| Array method: max **NumPy wins** | 1,024 elements | 721.4 | 1,087.6 | 1.51× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,936.5 | 28,525.5 | 1.51× slower |
| round **NumPy wins** | 1,024 elements | 1,256.2 | 1,889.9 | 1.50× slower |
| Array method: min **NumPy wins** | 1,024 elements | 726.8 | 1,084.5 | 1.49× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,015.5 | 28,292.5 | 1.49× slower |
| arcsin **NumPy wins** | 1,024 elements | 16,491.4 | 24,282.5 | 1.47× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 681.2 | 999.2 | 1.47× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 11,962.1 | 17,159.3 | 1.43× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 801.9 | 1,149.5 | 1.43× slower |
| Arguments: method reshape copy **NumPy wins** | 8 × 3, float64 | 660.4 | 944.3 | 1.43× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 824.0 | 1,166.6 | 1.42× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 673.4 | 951.0 | 1.41× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 713.9 | 1,005.1 | 1.41× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 23,998.2 | 33,652.6 | 1.40× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,502.5 | 25,824.0 | 1.40× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,519.1 | 2,112.4 | 1.39× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,144.5 | 1,588.3 | 1.39× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,672.0 | 25,834.0 | 1.38× slower |
| arccos **NumPy wins** | 1,024 elements | 6,319.4 | 8,737.4 | 1.38× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,067.0 | 2,854.5 | 1.38× slower |
| equal **NumPy wins** | 1,024 elements | 530.0 | 730.7 | 1.38× slower |
| Arguments: fmin zero out **NumPy wins** | 8 × 3, float64 | 663.5 | 914.6 | 1.38× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,830.0 | 24,502.0 | 1.37× slower |
| logical or **NumPy wins** | 1,024 elements | 1,589.9 | 2,178.2 | 1.37× slower |
| less **NumPy wins** | 1,024 elements | 554.4 | 759.0 | 1.37× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,492.5 | 6,140.0 | 1.37× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,549.7 | 2,113.1 | 1.36× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,972.0 | 24,447.0 | 1.36× slower |
| around **NumPy wins** | 1,024 elements | 2,027.4 | 2,741.0 | 1.35× slower |
| Output reuse: logical and **NumPy wins** | 512 × 3, float64 | 3,684.9 | 4,974.4 | 1.35× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 9,850.9 | 13,264.7 | 1.35× slower |
| not equal **NumPy wins** | 1,024 elements | 551.4 | 741.4 | 1.34× slower |
| Arguments: tobytes order **NumPy wins** | 8 × 3, float64 | 427.8 | 573.9 | 1.34× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,649.0 | 6,175.0 | 1.33× slower |
| 2D arcsin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 900.0 | 1,186.5 | 1.32× slower |
| greater **NumPy wins** | 1,024 elements | 530.8 | 689.7 | 1.30× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,614.7 | 2,091.7 | 1.30× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/int64, reversed inputs, strided output | 4,891.5 | 6,316.0 | 1.29× slower |
| Arguments: fmax zero out **NumPy wins** | 8 × 3, float64 | 741.7 | 953.3 | 1.29× slower |
| true divide **NumPy wins** | 1,024 elements | 1,716.9 | 2,183.6 | 1.27× slower |
| around.decimals **NumPy wins** | 1,024 elements | 5,157.1 | 6,544.2 | 1.27× slower |
| 2D arccos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 959.0 | 1,210.0 | 1.26× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 907.0 | 1,133.5 | 1.25× slower |
| Output reuse: radians **NumPy wins** | 8 × 3, float64 | 453.0 | 564.4 | 1.25× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,083.0 | 7,566.5 | 1.24× slower |
| less equal **NumPy wins** | 1,024 elements | 595.1 | 737.2 | 1.24× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 822.0 | 1,012.6 | 1.23× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 10,667.2 | 13,117.5 | 1.23× slower |
| left shift **NumPy wins** | 1,024 elements | 653.5 | 801.4 | 1.23× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 15,431.5 | 18,914.1 | 1.23× slower |
| round.decimals **NumPy wins** | 1,024 elements | 5,315.3 | 6,495.6 | 1.22× slower |
| Arguments: frombuffer count offset **NumPy wins** | count=8, offset=8, float64 bytes | 446.9 | 544.2 | 1.22× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,260.8 | 1,530.2 | 1.21× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 853.3 | 1,034.6 | 1.21× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 222.0 | 268.3 | 1.21× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,271.0 | 7,548.0 | 1.20× slower |
| arctan **NumPy wins** | 1,024 elements | 16,519.3 | 19,861.7 | 1.20× slower |
| Arguments: index tuple **NumPy wins** | 8 × 3, float64 | 1,836.9 | 2,205.8 | 1.20× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,651.9 | 1,979.8 | 1.20× slower |
| greater equal **NumPy wins** | 1,024 elements | 561.0 | 672.3 | 1.20× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,161.5 | 6,119.5 | 1.19× slower |
| asarray **NumPy wins** | 3 elements | 163.2 | 191.5 | 1.17× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 823.4 | 956.0 | 1.16× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,344.5 | 6,197.0 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,579.0 | 21,402.0 | 1.15× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,642.9 | 15,613.0 | 1.14× slower |
| isinf **NumPy wins** | 1,024 elements | 1,701.6 | 1,942.9 | 1.14× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 604.4 | 688.6 | 1.14× slower |
| sqrt out **NumPy wins** | 512 elements | 797.8 | 903.7 | 1.13× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,220.5 | 21,415.5 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,086.5 | 19,011.5 | 1.11× slower |
| Arguments: reshape copy **NumPy wins** | 8 × 3, float64 | 1,272.8 | 1,413.8 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,146.5 | 19,043.0 | 1.11× slower |
| isfinite **NumPy wins** | 1,024 elements | 1,686.0 | 1,865.6 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,098.5 | 18,873.0 | 1.10× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,169.5 | 18,886.0 | 1.10× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 605.2 | 664.1 | 1.10× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, contiguous | 4,802.5 | 5,265.0 | 1.10× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,108.7 | 69,074.0 | 1.09× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,125.4 | 13,242.3 | 1.09× slower |
| logical and **NumPy wins** | 1,024 elements | 1,586.9 | 1,726.6 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,872.0 | 21,431.0 | 1.08× slower |
| isnan **NumPy wins** | 1,024 elements | 1,709.0 | 1,842.3 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,888.0 | 19,153.0 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 187.7 | 200.7 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,930.0 | 21,276.5 | 1.07× slower |
| Arguments: index range **NumPy wins** | 8 × 3, float64 | 2,609.4 | 2,783.3 | 1.07× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,679.2 | 68,964.4 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,966.0 | 19,143.5 | 1.07× slower |
| arctan2 **NumPy wins** | 1,024 elements | 16,647.9 | 17,615.4 | 1.06× slower |
| normalize **NumPy wins** | 1,024 elements | 2,798.7 | 2,959.8 | 1.06× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,649.1 | 2,788.7 | 1.05× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 15,181.6 | 15,837.3 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 194.1 | 202.3 | 1.04× slower |
| vecdot **NumPy wins** | 1,024 elements | 2,438.9 | 2,538.4 | 1.04× slower |
| linalg.norm **NumPy wins** | 1,024 elements | 1,150.2 | 1,196.3 | 1.04× slower |
| argmax **NumPy wins** | 1,024 elements | 2,751.1 | 2,852.7 | 1.04× slower |
| divmod **NumPy wins** | 1,024 elements | 10,110.1 | 10,453.1 | 1.03× slower |
| logical not **NumPy wins** | 1,024 elements | 1,065.3 | 1,100.2 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,130.5 | 5,282.0 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,156.0 | 5,307.0 | 1.03× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 646.4 | 664.4 | 1.03× slower |
| unique **NumPy wins** | 1,024 elements | 12,545.6 | 12,876.8 | 1.03× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 650.0 | 666.8 | 1.03× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,394.5 | 18,852.5 | 1.02× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,199.5 | 5,328.5 | 1.02× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,466.5 | 18,853.5 | 1.02× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 654.1 | 665.2 | 1.02× slower |
| integer operator.not equal **NumPy wins** | 1,024 elements, int64 | 700.0 | 710.8 | 1.02× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 998.5 | 1,010.6 | 1.01× slower |
| 2D log1p finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,078.0 | 1,091.0 | 1.01× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 658.6 | 665.0 | 1.01× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 728.0 | 733.7 | 1.01× slower |
| Output reuse: power **NumPy wins** | 8 × 3, float64 | 3,109.6 | 3,132.8 | 1.01× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 22,018.0 | 22,081.5 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.0 | 47.1 | 1.00× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,935.5 | 69,080.3 | 1.00× slower |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,899.5 | 3,883.0 | 1.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,306.5 | 5,280.5 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 47.4 | 47.1 | 1.01× faster |
| integer operator.greater equal | 1,024 elements, int64 | 766.8 | 759.8 | 1.01× faster |
| Arguments: searchsorted right | 8 elements | 1,002.8 | 993.0 | 1.01× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,674.5 | 21,415.0 | 1.01× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,373.0 | 5,306.5 | 1.01× faster |
| bincount | 1,024 elements | 2,866.9 | 2,830.6 | 1.01× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,258.1 | 1,235.4 | 1.02× faster |
| in-place mod | 1,024 elements | 10,004.5 | 9,823.0 | 1.02× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,383.4 | 68,996.2 | 1.02× faster |
| integer operator.greater | 1,024 elements, int64 | 733.9 | 709.8 | 1.03× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,536.2 | 8,255.6 | 1.03× faster |
| pow | 3 elements | 410.7 | 396.8 | 1.04× faster |
| power | 3 elements | 414.7 | 400.1 | 1.04× faster |
| integer remainder | 1,024 elements, int64 | 8,440.7 | 8,105.5 | 1.04× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,277.5 | 5,049.7 | 1.05× faster |
| integer mod | 1,024 elements, int64 | 8,470.2 | 8,103.5 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 11,160.9 | 10,580.5 | 1.05× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,454.8 | 1,373.5 | 1.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,683.5 | 5,288.0 | 1.07× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,790.0 | 5,350.5 | 1.08× faster |
| Output reuse: greater equal | 512 × 3, float64 | 854.4 | 787.6 | 1.08× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 872.0 | 802.5 | 1.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,790.5 | 5,328.0 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 284.0 | 260.6 | 1.09× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,567.5 | 3,272.5 | 1.09× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,281.6 | 2,092.6 | 1.09× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 991.0 | 908.5 | 1.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,799.0 | 5,312.5 | 1.09× faster |
| asarray | 1,024 elements | 206.7 | 188.9 | 1.09× faster |
| Array method: transpose | 3 elements | 330.8 | 301.8 | 1.10× faster |
| remainder | 1,024 elements | 8,360.4 | 7,606.0 | 1.10× faster |
| in-place power | 3 elements | 443.0 | 403.0 | 1.10× faster |
| Output reuse: square | 512 × 3, float64 | 783.2 | 710.8 | 1.10× faster |
| Array method: tolist | 1,024 elements | 13,737.8 | 12,467.0 | 1.10× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 875.0 | 792.0 | 1.10× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,094.3 | 16,370.6 | 1.11× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,274.8 | 1,151.6 | 1.11× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,017.5 | 914.5 | 1.11× faster |
| mod | 1,024 elements | 8,043.4 | 7,225.6 | 1.11× faster |
| Array method: tolist | 3 elements | 125.0 | 112.2 | 1.11× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,062.4 | 948.7 | 1.12× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,389.3 | 1,238.2 | 1.12× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,900.5 | 22,138.0 | 1.12× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,197.0 | 15,270.0 | 1.13× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 191.3 | 169.4 | 1.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,664.5 | 4,983.5 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 85,603.3 | 75,288.5 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 103,736.8 | 91,098.0 | 1.14× faster |
| multiply | 1,024 elements | 645.6 | 566.5 | 1.14× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,382.4 | 2,088.1 | 1.14× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 26,225.1 | 22,863.4 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,365.0 | 1,188.0 | 1.15× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,377.5 | 1,198.0 | 1.15× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,703.5 | 15,385.5 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,647.0 | 4,905.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 319.9 | 277.3 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,695.5 | 4,934.0 | 1.15× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,309.5 | 1,130.0 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 242.7 | 209.4 | 1.16× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,578.8 | 2,223.4 | 1.16× faster |
| remainder | 3 elements | 414.4 | 355.9 | 1.16× faster |
| Output reuse: signbit | 512 × 3, float64 | 625.0 | 535.8 | 1.17× faster |
| log | 1,024 elements | 17,530.4 | 15,023.9 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,849.5 | 5,009.5 | 1.17× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,254.0 | 21,591.0 | 1.17× faster |
| floor divide | 1,024 elements | 8,987.8 | 7,683.8 | 1.17× faster |
| log1p | 1,024 elements | 22,592.5 | 19,244.2 | 1.17× faster |
| argmin | 1,024 elements | 2,755.1 | 2,345.6 | 1.17× faster |
| exp | 1,024 elements | 13,825.6 | 11,679.0 | 1.18× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,951.0 | 14,278.0 | 1.19× faster |
| Arguments: asarray copy | 512 × 3, float64 | 147.1 | 123.4 | 1.19× faster |
| integer divmod | 1,024 elements, int64 | 10,019.4 | 8,403.9 | 1.19× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 944.5 | 790.5 | 1.19× faster |
| iterable | 3 elements | 243.1 | 203.2 | 1.20× faster |
| integer operator.positive | 1,024 elements, int64 | 616.3 | 514.6 | 1.20× faster |
| Array method: tobytes | 3 elements | 106.9 | 89.0 | 1.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,674.0 | 3,874.5 | 1.21× faster |
| bitwise and | 1,024 elements | 656.7 | 542.1 | 1.21× faster |
| Output reuse: stack | 512 × 3, float64 | 7,201.2 | 5,944.4 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,928.5 | 7,308.0 | 1.22× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,270.5 | 2,666.0 | 1.23× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.4 | 307.5 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,819.0 | 7,185.5 | 1.23× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,430.0 | 14,198.5 | 1.23× faster |
| sort | 1,024 elements, non-monotonic, repeated | 29,618.4 | 24,075.6 | 1.23× faster |
| operator.divmod | 1,024 elements | 13,655.1 | 11,079.6 | 1.23× faster |
| Output reuse: hypot | 512 × 3, float64 | 13,178.0 | 10,677.0 | 1.23× faster |
| mod | 3 elements | 420.9 | 340.3 | 1.24× faster |
| floor divide | 3 elements | 390.7 | 315.7 | 1.24× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 705.2 | 569.6 | 1.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,890.0 | 3,130.0 | 1.24× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,103.8 | 883.4 | 1.25× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,193.1 | 9,744.9 | 1.25× faster |
| count nonzero | 1,024 elements | 2,201.9 | 1,758.8 | 1.25× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 64,298.4 | 51,347.5 | 1.25× faster |
| Output reuse: sin | 512 × 3, float64 | 10,410.2 | 8,312.4 | 1.25× faster |
| square | 1,024 elements | 1,825.2 | 1,447.4 | 1.26× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,566.5 | 1,241.0 | 1.26× faster |
| Arguments: take clip | 8 × 3, float64 | 1,082.0 | 853.4 | 1.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,061.0 | 3,189.0 | 1.27× faster |
| Output reuse: fmax | 8 × 3, float64 | 880.4 | 690.5 | 1.28× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,228.5 | 16,644.5 | 1.28× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,308.3 | 1,808.7 | 1.28× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,486.0 | 16,759.5 | 1.28× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,205.0 | 938.5 | 1.28× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 954.4 | 740.9 | 1.29× faster |
| Output reuse: add | 512 × 3, float64 | 935.0 | 724.4 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,284.1 | 9,500.3 | 1.29× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,981.6 | 1,531.4 | 1.29× faster |
| frombuffer.writable | 3 elements | 312.7 | 241.6 | 1.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,941.0 | 2,268.0 | 1.30× faster |
| trunc | 3 elements | 951.8 | 733.7 | 1.30× faster |
| squeeze | 1 × 3 | 530.0 | 406.3 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,098.5 | 3,134.0 | 1.31× faster |
| Output reuse: divide | 512 × 3, float64 | 1,486.8 | 1,132.0 | 1.31× faster |
| ptp | 1,024 elements | 6,655.5 | 5,036.2 | 1.32× faster |
| integer abs | 1,024 elements, int64 | 595.5 | 448.1 | 1.33× faster |
| Output reuse: log | 512 × 3, float64 | 10,978.4 | 8,252.9 | 1.33× faster |
| Array method: reshape | 1,024 elements | 206.7 | 155.1 | 1.33× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 3,541.6 | 2,650.9 | 1.34× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,360.1 | 1,764.0 | 1.34× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,678.0 | 4,982.5 | 1.34× faster |
| amax | 1,024 elements | 1,464.4 | 1,091.5 | 1.34× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,178.5 | 3,114.0 | 1.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,955.5 | 2,197.0 | 1.35× faster |
| log2 | 1,024 elements | 22,231.3 | 16,474.6 | 1.35× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,921.0 | 14,761.0 | 1.35× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,804.5 | 5,040.5 | 1.35× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,387.0 | 15,826.0 | 1.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,877.5 | 2,868.5 | 1.35× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,582.5 | 15,963.5 | 1.35× faster |
| square | 3 elements | 1,002.7 | 741.3 | 1.35× faster |
| Output reuse: exp | 512 × 3, float64 | 9,297.6 | 6,872.6 | 1.35× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,854.5 | 5,022.5 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,109.0 | 3,006.0 | 1.37× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,851.0 | 5,007.0 | 1.37× faster |
| Output reuse: expm1 | 512 × 3, float64 | 13,040.9 | 9,527.1 | 1.37× faster |
| random.randint | 1,024 elements | 11,297.9 | 8,247.2 | 1.37× faster |
| integer multiply | 1,024 elements, int64 | 731.2 | 533.7 | 1.37× faster |
| Output reuse: log1p | 512 × 3, float64 | 14,585.5 | 10,570.5 | 1.38× faster |
| hypot | 1,024 elements | 9,092.6 | 6,586.1 | 1.38× faster |
| Arguments: array copy | 512 × 3, float64 | 171.9 | 124.4 | 1.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,029.5 | 2,912.5 | 1.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,720.0 | 1,241.5 | 1.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,608.5 | 15,580.5 | 1.39× faster |
| float64 | scalar 1,024 | 411.0 | 294.8 | 1.39× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,574.5 | 14,034.5 | 1.39× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,884.8 | 1,351.1 | 1.40× faster |
| Array method: ravel | 3 elements | 137.7 | 98.7 | 1.40× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 81,241.8 | 58,103.1 | 1.40× faster |
| Array method: ravel | 1,024 elements | 138.3 | 98.7 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,523.0 | 15,338.5 | 1.40× faster |
| integer floor divide | 1,024 elements, int64 | 8,349.2 | 5,949.4 | 1.40× faster |
| amin | 1,024 elements | 1,531.0 | 1,090.8 | 1.40× faster |
| take | 1,024 elements | 3,094.5 | 2,199.3 | 1.41× faster |
| add | 1,024 elements | 741.2 | 526.0 | 1.41× faster |
| random.seed | seed value | 1,372.1 | 973.5 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,680.5 | 15,324.5 | 1.41× faster |
| operator.floordiv | 1,024 elements | 11,849.5 | 8,366.7 | 1.42× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,037.6 | 731.6 | 1.42× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,051.8 | 1,445.7 | 1.42× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,080.7 | 761.1 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,417.5 | 15,770.0 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,715.0 | 6,110.5 | 1.43× faster |
| integer absolute | 1,024 elements, int64 | 681.3 | 474.9 | 1.43× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,632.7 | 15,076.2 | 1.43× faster |
| stack | 3 elements | 2,312.2 | 1,610.8 | 1.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,184.5 | 2,912.5 | 1.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,137.0 | 2,876.0 | 1.44× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,094.8 | 759.7 | 1.44× faster |
| frombuffer | 3 elements | 330.4 | 228.3 | 1.45× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,928.5 | 6,160.0 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,619.5 | 2,493.5 | 1.45× faster |
| integer negative | 1,024 elements, int64 | 537.4 | 369.3 | 1.46× faster |
| interp | 1,024 elements | 10,702.4 | 7,314.7 | 1.46× faster |
| integer add | 1,024 elements, int64 | 638.6 | 436.4 | 1.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,193.0 | 2,861.5 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,069.0 | 2,776.5 | 1.47× faster |
| Output reuse: abs | 512 × 3, float64 | 775.2 | 528.9 | 1.47× faster |
| integer operator.invert | 1,024 elements, int64 | 704.6 | 480.6 | 1.47× faster |
| integer subtract | 1,024 elements, int64 | 636.6 | 434.2 | 1.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,632.5 | 12,011.5 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,313.5 | 2,930.0 | 1.47× faster |
| sin | 1,024 elements | 6,773.6 | 4,600.3 | 1.47× faster |
| nvarray | 3 elements | 325.0 | 220.4 | 1.47× faster |
| iterable | 1,024 elements | 249.2 | 168.9 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,158.0 | 2,140.0 | 1.48× faster |
| integer minimum | 1,024 elements, int64 | 823.0 | 555.4 | 1.48× faster |
| transpose | 16 × 64 | 761.5 | 513.6 | 1.48× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,508.5 | 1,015.5 | 1.49× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,483.0 | 14,441.5 | 1.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,148.5 | 2,116.5 | 1.49× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,751.0 | 2,516.5 | 1.49× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 984.5 | 660.0 | 1.49× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,384.5 | 927.5 | 1.49× faster |
| Array method: reshape | 3 elements | 206.5 | 138.3 | 1.49× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,605.2 | 1,074.1 | 1.49× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,777.0 | 4,531.0 | 1.50× faster |
| Array method: prod | 1,024 elements | 2,524.7 | 1,683.9 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,808.5 | 4,541.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,869.5 | 2,580.5 | 1.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,741.5 | 18,470.5 | 1.50× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,770.0 | 27,076.0 | 1.51× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 696.6 | 462.2 | 1.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,932.0 | 3,268.0 | 1.51× faster |
| integer maximum | 1,024 elements, int64 | 812.5 | 538.2 | 1.51× faster |
| atleast 1d | 3 elements | 489.8 | 323.7 | 1.51× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,466.5 | 6,249.5 | 1.51× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,640.5 | 6,363.5 | 1.51× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,097.5 | 18,520.5 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,903.0 | 5,858.0 | 1.52× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,249.5 | 27,135.5 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,307.0 | 14,638.0 | 1.52× faster |
| integer true divide | 1,024 elements, int64 | 2,369.0 | 1,549.1 | 1.53× faster |
| Output reuse: invert | 512 × 3, int64 | 720.3 | 470.9 | 1.53× faster |
| fromiter | 1,024 elements | 20,307.0 | 13,268.0 | 1.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,910.5 | 4,514.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,851.5 | 5,780.0 | 1.53× faster |
| integer operator.multiply | 1,024 elements, int64 | 845.4 | 551.5 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,808.0 | 14,220.0 | 1.53× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,141.9 | 3,994.8 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,925.5 | 3,201.5 | 1.54× faster |
| float64 | scalar 3 | 397.0 | 258.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,430.0 | 2,867.0 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,831.0 | 1,184.5 | 1.55× faster |
| integer divide | 1,024 elements, int64 | 2,398.6 | 1,549.1 | 1.55× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,381.5 | 2,828.0 | 1.55× faster |
| exp | 3 elements | 761.5 | 491.2 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,529.5 | 985.5 | 1.55× faster |
| sin out | 512 elements | 4,007.6 | 2,579.8 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,793.5 | 14,029.0 | 1.55× faster |
| expm1 | 1,024 elements | 20,034.0 | 12,894.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,023.0 | 2,587.5 | 1.55× faster |
| log2 | 3 elements | 993.9 | 639.2 | 1.55× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,516.5 | 13,829.0 | 1.56× faster |
| arcsinh | 3 elements | 1,019.2 | 654.3 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,702.0 | 11,992.5 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,120.0 | 11,599.0 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,066.5 | 11,564.0 | 1.56× faster |
| tan | 1,024 elements | 8,083.0 | 5,173.1 | 1.56× faster |
| Output reuse: square | 8 × 3, float64 | 1,249.4 | 795.5 | 1.57× faster |
| Output reuse: subtract | 512 × 3, float64 | 964.9 | 614.3 | 1.57× faster |
| atleast 1d | 1,024 elements | 514.5 | 327.2 | 1.57× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,030.5 | 13,343.0 | 1.58× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,255.5 | 795.5 | 1.58× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,253.5 | 793.5 | 1.58× faster |
| concatenate | 3 elements | 1,374.1 | 868.6 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,854.5 | 3,066.5 | 1.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,522.4 | 1,592.5 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,506.0 | 950.0 | 1.59× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,480.3 | 16,690.1 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,397.0 | 2,771.0 | 1.59× faster |
| Output reuse: arccos | 8 × 3, float64 | 1,760.8 | 1,108.8 | 1.59× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,979.5 | 1,245.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,001.5 | 3,145.5 | 1.59× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 401.5 | 252.5 | 1.59× faster |
| ndim | 1,024 elements | 361.5 | 227.3 | 1.59× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,638.5 | 16,726.5 | 1.59× faster |
| log10 | 1,024 elements | 26,846.8 | 16,791.2 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,420.0 | 887.5 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,098.0 | 2,560.0 | 1.60× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,606.0 | 1,000.0 | 1.61× faster |
| in-place right shift | 1,024 elements | 1,282.5 | 798.0 | 1.61× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 977.5 | 607.5 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,553.5 | 12,127.0 | 1.61× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,126.9 | 16,820.4 | 1.61× faster |
| arcsinh | 1,024 elements | 32,241.3 | 19,985.6 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,635.0 | 12,171.0 | 1.61× faster |
| Output reuse: negative | 512 × 3, float64 | 753.3 | 465.9 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,589.5 | 983.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,564.5 | 967.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,503.0 | 928.5 | 1.62× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 410.0 | 252.5 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,193.0 | 2,581.0 | 1.62× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,343.5 | 826.5 | 1.63× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 921.5 | 1.63× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,513.5 | 928.0 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,183.0 | 11,733.5 | 1.63× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,110.5 | 16,569.5 | 1.64× faster |
| frombuffer.writable | 1,024 elements | 346.7 | 211.7 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,586.5 | 967.5 | 1.64× faster |
| copysign | 3 elements | 1,118.6 | 681.9 | 1.64× faster |
| zeros | 3 elements | 187.0 | 113.8 | 1.64× faster |
| empty | 3 elements | 166.9 | 101.3 | 1.65× faster |
| integer operator.subtract | 1,024 elements, int64 | 744.5 | 451.0 | 1.65× faster |
| Output reuse: take | 512 × 3, float64 | 3,643.6 | 2,200.6 | 1.66× faster |
| integer operator.add | 1,024 elements, int64 | 749.1 | 451.8 | 1.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,412.5 | 11,683.5 | 1.66× faster |
| array equal | 1,024 elements | 4,539.6 | 2,730.9 | 1.66× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,171.0 | 2,507.5 | 1.66× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,609.5 | 965.0 | 1.67× faster |
| Arguments: astype copy | 512 × 3, float64 | 194.9 | 116.6 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,315.5 | 2,580.5 | 1.67× faster |
| subtract | 1,024 elements | 1,525.3 | 912.0 | 1.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,641.0 | 2,769.0 | 1.68× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,466.0 | 16,365.5 | 1.68× faster |
| right shift | 3 elements | 417.9 | 247.6 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,566.5 | 928.0 | 1.69× faster |
| diagonal | 1 × 3 | 1,666.2 | 986.8 | 1.69× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 410.0 | 242.5 | 1.69× faster |
| where(condition): 1d | 8 elements | 379.6 | 224.4 | 1.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,059.5 | 14,772.5 | 1.70× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,297.0 | 15,499.5 | 1.70× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,556.0 | 916.5 | 1.70× faster |
| interp.periodic | 1,024 elements | 55,311.2 | 32,569.9 | 1.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,182.0 | 2,461.5 | 1.70× faster |
| signbit | 1,024 elements | 1,553.7 | 912.2 | 1.70× faster |
| array equiv | 1,024 elements | 5,270.8 | 3,086.4 | 1.71× faster |
| Output reuse: fabs | 8 × 3, float64 | 885.5 | 517.8 | 1.71× faster |
| concatenate | 1,024 elements | 2,415.7 | 1,409.7 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,598.0 | 931.0 | 1.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,605.0 | 14,319.0 | 1.72× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 435.5 | 253.0 | 1.72× faster |
| bitwise or | 1,024 elements | 652.2 | 378.6 | 1.72× faster |
| add | 3 elements | 368.5 | 213.7 | 1.72× faster |
| sinh | 1,024 elements | 33,863.9 | 19,588.6 | 1.73× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,552.3 | 2,053.0 | 1.73× faster |
| fmax | 3 elements | 1,196.6 | 690.5 | 1.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,333.0 | 3,075.5 | 1.73× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 447.5 | 258.0 | 1.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,457.0 | 14,659.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,236.5 | 3,012.5 | 1.74× faster |
| flip | 3 elements | 886.4 | 509.7 | 1.74× faster |
| Output reuse: log10 | 512 × 3, float64 | 16,912.4 | 9,723.9 | 1.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,810.0 | 14,263.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,893.0 | 2,811.0 | 1.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,843.0 | 2,781.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,993.5 | 2,864.5 | 1.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,109.5 | 13,227.5 | 1.75× faster |
| clip | 1,024 elements | 2,584.2 | 1,477.3 | 1.75× faster |
| flip | 1,024 elements | 875.7 | 500.3 | 1.75× faster |
| abs | 1,024 elements | 597.3 | 341.1 | 1.75× faster |
| negative | 1,024 elements | 576.1 | 328.9 | 1.75× faster |
| integer operator.matmul | 1,024 elements, int64 | 2,012.3 | 1,146.4 | 1.76× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,594.0 | 908.0 | 1.76× faster |
| var | 1,024 elements | 15,379.0 | 8,742.2 | 1.76× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,309.0 | 744.0 | 1.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,459.5 | 12,758.5 | 1.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,309.0 | 4,719.5 | 1.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,537.5 | 12,799.5 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,470.5 | 2,537.0 | 1.76× faster |
| frombuffer | 1,024 elements | 377.6 | 214.1 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,991.5 | 2,829.5 | 1.76× faster |
| multiply | 3 elements | 370.8 | 209.9 | 1.77× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,169.2 | 1,790.9 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,557.0 | 2,574.5 | 1.77× faster |
| atleast 2d | 3 elements | 1,008.4 | 569.6 | 1.77× faster |
| fmin | 3 elements | 1,205.0 | 680.5 | 1.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,327.0 | 13,154.5 | 1.77× faster |
| empty like | 3 elements | 662.5 | 372.6 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,281.5 | 2,406.5 | 1.78× faster |
| array | 3 elements | 355.1 | 199.5 | 1.78× faster |
| zeros | 1,024 elements | 445.7 | 250.3 | 1.78× faster |
| var | 3 elements | 12,919.7 | 7,249.2 | 1.78× faster |
| cos | 1,024 elements | 7,571.7 | 4,248.2 | 1.78× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,876.5 | 2,172.5 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,343.0 | 1,872.5 | 1.79× faster |
| log1p | 3 elements | 1,109.0 | 620.1 | 1.79× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 435.0 | 243.0 | 1.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,914.5 | 2,185.5 | 1.79× faster |
| bitwise xor | 1,024 elements | 658.8 | 367.7 | 1.79× faster |
| size | 3 elements | 419.2 | 233.7 | 1.79× faster |
| Output reuse: take | 8 × 3, float64 | 1,585.2 | 883.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,455.5 | 3,593.0 | 1.80× faster |
| fabs | 3 elements | 1,043.2 | 580.4 | 1.80× faster |
| ndim | 3 elements | 368.6 | 205.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,306.5 | 725.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,338.5 | 742.5 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,470.5 | 2,478.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,785.5 | 989.5 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,054.0 | 10,547.0 | 1.81× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,218.9 | 2,334.1 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,636.5 | 4,777.0 | 1.81× faster |
| Arguments: interp period | 8 elements | 9,694.2 | 5,350.0 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,046.5 | 10,504.0 | 1.81× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,144.5 | 14,959.8 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,148.0 | 2,836.5 | 1.81× faster |
| expm1 | 3 elements | 818.9 | 449.6 | 1.82× faster |
| Output reuse: vecdot | 512 × 3, float64 | 5,121.7 | 2,810.7 | 1.82× faster |
| atleast 2d | 1,024 elements | 1,021.0 | 559.5 | 1.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,380.5 | 10,065.5 | 1.83× faster |
| empty | 1,024 elements | 217.7 | 118.5 | 1.84× faster |
| indices | 32 × 32 | 9,010.0 | 4,899.2 | 1.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,439.5 | 9,997.5 | 1.84× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,277.0 | 692.0 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,620.0 | 876.5 | 1.85× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,312.0 | 709.0 | 1.85× faster |
| operator.xor | 1,024 elements | 944.9 | 510.6 | 1.85× faster |
| empty like | 1,024 elements | 660.5 | 356.2 | 1.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,895.5 | 3,718.5 | 1.85× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,353.0 | 728.5 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,388.5 | 747.0 | 1.86× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,324.5 | 712.5 | 1.86× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,192.0 | 1,178.0 | 1.86× faster |
| Output reuse: signbit | 8 × 3, float64 | 1,032.1 | 554.5 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,291.0 | 2,305.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,345.5 | 1,790.5 | 1.87× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,252.5 | 1,204.5 | 1.87× faster |
| invert | 1,024 elements | 562.9 | 300.9 | 1.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,903.5 | 1,017.5 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,481.0 | 1,860.5 | 1.87× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,356.5 | 725.0 | 1.87× faster |
| arcsin | 3 elements | 764.8 | 408.4 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,379.5 | 1,803.0 | 1.87× faster |
| arctan | 3 elements | 868.9 | 463.2 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,346.5 | 715.5 | 1.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,017.5 | 2,132.5 | 1.88× faster |
| Array method: copy | 3 elements | 268.6 | 142.5 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,333.5 | 706.0 | 1.89× faster |
| arange | 1,024 elements | 715.8 | 378.9 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,371.0 | 2,313.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,381.5 | 2,317.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,385.0 | 731.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,226.5 | 2,756.5 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,995.5 | 11,595.5 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,616.0 | 11,915.5 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,313.5 | 692.0 | 1.90× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,124.0 | 592.0 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,422.0 | 11,784.5 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,179.0 | 11,633.0 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,359.5 | 713.0 | 1.91× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,019.0 | 2,105.0 | 1.91× faster |
| Array protocol: unpickle | 3 int64 elements | 3,048.9 | 1,596.5 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,836.0 | 4,626.0 | 1.91× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,307.5 | 684.5 | 1.91× faster |
| Output reuse: sin | 8 × 3, float64 | 1,458.0 | 762.5 | 1.91× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,104.0 | 577.0 | 1.91× faster |
| bitwise not | 1,024 elements | 640.2 | 334.5 | 1.91× faster |
| result type | 3 elements | 216.0 | 112.5 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,661.5 | 2,425.0 | 1.92× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,262.5 | 2,217.0 | 1.92× faster |
| operator.divmod | 3 elements | 1,290.8 | 670.0 | 1.93× faster |
| bitwise invert | 1,024 elements | 1,011.6 | 524.4 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,871.0 | 3,043.0 | 1.93× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,417.5 | 734.5 | 1.93× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,260.0 | 1,170.5 | 1.93× faster |
| subtract | 3 elements | 798.7 | 413.4 | 1.93× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,118.0 | 578.5 | 1.93× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,405.5 | 727.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,595.0 | 4,961.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,339.0 | 2,241.5 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,210.0 | 2,172.0 | 1.94× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,345.0 | 693.0 | 1.94× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,373.0 | 706.5 | 1.94× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,917.5 | 2,015.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,543.5 | 1,822.5 | 1.94× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,391.5 | 715.5 | 1.94× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,409.0 | 724.0 | 1.95× faster |
| array split | 1,024 elements | 15,477.0 | 7,936.2 | 1.95× faster |
| diagonal | 32 × 32 | 1,812.2 | 927.8 | 1.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,130.5 | 4,673.5 | 1.95× faster |
| integer divmod | 3 elements, int64 | 908.0 | 464.7 | 1.95× faster |
| logical xor | 3 elements | 369.7 | 189.0 | 1.96× faster |
| Output reuse: isinf | 8 × 3, float64 | 1,134.3 | 579.3 | 1.96× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,751.5 | 2,934.5 | 1.96× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,059.2 | 1,560.1 | 1.96× faster |
| nvarray | 1,024 elements | 400.3 | 204.1 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,488.0 | 4,837.0 | 1.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,535.5 | 780.0 | 1.97× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,393.0 | 706.5 | 1.97× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,778.5 | 2,930.5 | 1.97× faster |
| Array method: flatten | 3 elements | 253.4 | 128.5 | 1.97× faster |
| 2D vector subtraction | pre-existing rows | 396.3 | 200.6 | 1.98× faster |
| 3D vector subtraction | pre-existing rows | 397.1 | 201.0 | 1.98× faster |
| integer mod | 3 elements, int64 | 384.9 | 194.6 | 1.98× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,373.0 | 694.0 | 1.98× faster |
| absolute | 1,024 elements | 594.1 | 300.0 | 1.98× faster |
| 3D vector addition | pre-existing rows | 399.1 | 201.5 | 1.98× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,765.5 | 3,415.5 | 1.98× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,357.5 | 685.0 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,595.0 | 2,822.5 | 1.98× faster |
| rad2deg | 3 elements | 328.4 | 165.6 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 594.5 | 299.7 | 1.98× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.1 | 201.1 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.7 | 201.4 | 1.98× faster |
| 2D vector addition | pre-existing rows | 399.1 | 201.0 | 1.99× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,912.3 | 1,970.3 | 1.99× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,122.0 | 564.5 | 1.99× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,856.4 | 2,441.2 | 1.99× faster |
| squared distance | 1,024 elements | 1,877.6 | 943.4 | 1.99× faster |
| log | 3 elements | 1,141.6 | 573.3 | 1.99× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,469.0 | 737.5 | 1.99× faster |
| logical or | 3 elements | 373.3 | 187.3 | 1.99× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,076.0 | 25,118.5 | 1.99× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,359.0 | 681.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,742.5 | 2,876.0 | 2.00× faster |
| deg2rad | 3 elements | 329.6 | 165.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,904.0 | 3,453.5 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 760.0 | 380.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,709.5 | 2,354.0 | 2.00× faster |
| divide | 3 elements | 356.4 | 178.1 | 2.00× faster |
| radians | 3 elements | 328.0 | 163.9 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,842.5 | 2,918.5 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,236.0 | 2,115.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,529.5 | 763.5 | 2.00× faster |
| arctan2 | 3 elements | 402.3 | 200.8 | 2.00× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 29,824.0 | 14,880.5 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,694.0 | 844.5 | 2.01× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.5 | 623.0 | 2.01× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,182.5 | 589.0 | 2.01× faster |
| degrees | 3 elements | 328.9 | 163.7 | 2.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,420.5 | 25,074.0 | 2.01× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,071.6 | 532.8 | 2.01× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,231.5 | 2,103.5 | 2.01× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,998.5 | 2,483.0 | 2.01× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,514.6 | 1,745.3 | 2.01× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,717.0 | 850.0 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,369.0 | 1,666.0 | 2.02× faster |
| in-place floor divide | 1,024 elements | 4,041.5 | 1,994.5 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,178.5 | 10,451.0 | 2.03× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 742.5 | 366.0 | 2.03× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,235.5 | 609.0 | 2.03× faster |
| size | 1,024 elements | 452.5 | 222.9 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,345.0 | 2,621.0 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,157.5 | 10,856.5 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,041.5 | 2,469.0 | 2.04× faster |
| fromiter | 3 elements | 636.8 | 311.3 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,843.5 | 2,366.5 | 2.05× faster |
| arange | 3 elements | 377.7 | 184.3 | 2.05× faster |
| Arguments: clip aliases | 512 × 3, float64 | 12,419.1 | 6,057.1 | 2.05× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,448.5 | 2,657.0 | 2.05× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,279.5 | 2,572.0 | 2.05× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,385.0 | 674.5 | 2.05× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,166.0 | 2,511.5 | 2.06× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,327.0 | 645.0 | 2.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,457.0 | 707.0 | 2.06× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,402.5 | 680.5 | 2.06× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,182.0 | 572.5 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,808.0 | 2,327.5 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,681.5 | 2,264.5 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,340.5 | 2,583.0 | 2.07× faster |
| nonzero | 1,024 elements | 8,014.2 | 3,875.1 | 2.07× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,071.3 | 1,966.1 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,373.5 | 10,315.5 | 2.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,803.0 | 2,318.0 | 2.07× faster |
| sinh | 3 elements | 881.7 | 425.2 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,643.0 | 10,917.5 | 2.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 4,779.9 | 2,301.7 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,275.5 | 3,018.0 | 2.08× faster |
| sin out | 8 elements | 432.1 | 207.7 | 2.08× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,466.0 | 704.0 | 2.08× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 861.4 | 413.5 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,249.0 | 2,998.5 | 2.08× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,440.5 | 691.0 | 2.08× faster |
| Output reuse: hypot | 8 × 3, float64 | 2,136.2 | 1,024.4 | 2.09× faster |
| split | 1,024 elements | 16,653.1 | 7,985.6 | 2.09× faster |
| rint | 3 elements | 514.5 | 246.5 | 2.09× faster |
| isneginf | 1,024 elements | 4,906.0 | 2,348.4 | 2.09× faster |
| isinf | 3 elements | 1,009.4 | 483.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,577.5 | 2,665.5 | 2.09× faster |
| Output reuse: floor divide | 8 × 3, float64 | 3,295.2 | 1,574.4 | 2.09× faster |
| Arguments: prod dtype | 8 × 3, float64 | 3,180.7 | 1,519.0 | 2.09× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,124.5 | 537.0 | 2.09× faster |
| true divide | 3 elements | 875.9 | 417.7 | 2.10× faster |
| nonzero | 3 elements | 1,316.8 | 627.4 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,871.0 | 891.0 | 2.10× faster |
| unravel index | 3 elements | 1,021.1 | 486.1 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,436.5 | 1,634.0 | 2.10× faster |
| Output reuse: sqrt | 8 × 3, float64 | 1,083.6 | 515.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,574.0 | 1,697.0 | 2.11× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,045.0 | 971.0 | 2.11× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,579.5 | 2,172.5 | 2.11× faster |
| isnan | 3 elements | 1,031.8 | 489.2 | 2.11× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,041.5 | 1,440.0 | 2.11× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,568.5 | 2,624.5 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,214.5 | 572.0 | 2.12× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,189.5 | 560.0 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,433.5 | 673.5 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,027.5 | 2,829.5 | 2.13× faster |
| flatnonzero | 1,024 elements | 9,187.3 | 4,312.2 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 384.9 | 180.6 | 2.13× faster |
| arccos | 3 elements | 343.4 | 161.1 | 2.13× faster |
| Arguments: empty like shape | 8 × 3, float64 | 551.3 | 258.4 | 2.13× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,366.5 | 5,795.0 | 2.13× faster |
| fmin.different | 3 elements | 1,141.4 | 534.8 | 2.13× faster |
| Output reuse: remainder | 8 × 3, float64 | 3,228.8 | 1,509.3 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,152.0 | 2,871.5 | 2.14× faster |
| integer remainder | 3 elements, int64 | 385.2 | 179.3 | 2.15× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,172.0 | 544.5 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,659.5 | 2,163.5 | 2.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,792.5 | 3,614.0 | 2.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,405.0 | 1,579.0 | 2.16× faster |
| tan | 3 elements | 340.7 | 157.9 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 776.0 | 359.5 | 2.16× faster |
| Output reuse: positive | 8 × 3, float64 | 1,069.5 | 495.4 | 2.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,182.5 | 547.5 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 879.5 | 406.5 | 2.16× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,157.5 | 534.5 | 2.17× faster |
| bincount | 3 elements | 891.9 | 411.7 | 2.17× faster |
| copy | 1,024 elements | 1,672.5 | 771.1 | 2.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,412.5 | 651.0 | 2.17× faster |
| sqrt out | 8 elements | 368.2 | 169.4 | 2.17× faster |
| shape | 1,024 elements | 387.2 | 178.1 | 2.17× faster |
| shape | 3 elements | 367.3 | 168.8 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,652.0 | 2.18× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,214.0 | 557.0 | 2.18× faster |
| cumprod | 1,024 elements | 6,971.3 | 3,197.8 | 2.18× faster |
| column stack | 1,024 elements | 6,461.3 | 2,963.7 | 2.18× faster |
| bitwise not | 3 elements | 335.4 | 153.7 | 2.18× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,175.5 | 538.5 | 2.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,101.0 | 3,701.0 | 2.19× faster |
| where(condition): 2d | 8 × 2 | 720.0 | 328.9 | 2.19× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,373.5 | 626.0 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 822.0 | 373.5 | 2.20× faster |
| log10 | 3 elements | 1,218.0 | 552.6 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,482.5 | 672.5 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,196.5 | 542.5 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,369.0 | 1,527.0 | 2.21× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,292.5 | 11,917.0 | 2.21× faster |
| Output reuse: floor | 8 × 3, float64 | 496.6 | 225.0 | 2.21× faster |
| array split | 3 elements | 13,585.2 | 6,149.0 | 2.21× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,507.0 | 680.5 | 2.21× faster |
| where | 1,024 elements | 3,001.5 | 1,354.1 | 2.22× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,192.5 | 537.0 | 2.22× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 917.5 | 412.7 | 2.22× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,391.8 | 625.3 | 2.23× faster |
| bitwise or | 3 elements | 363.7 | 163.3 | 2.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,304.0 | 1,483.0 | 2.23× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,155.0 | 2,312.5 | 2.23× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,251.0 | 560.0 | 2.23× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,375.0 | 2,853.7 | 2.23× faster |
| integer greater | 3 elements, int64 | 368.0 | 164.7 | 2.23× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 5,280.1 | 2,362.6 | 2.23× faster |
| bitwise xor | 3 elements | 365.5 | 163.5 | 2.24× faster |
| Array method: flatten | 1,024 elements | 433.0 | 193.6 | 2.24× faster |
| integer less | 3 elements, int64 | 366.4 | 163.7 | 2.24× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,438.5 | 642.5 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 672.0 | 300.0 | 2.24× faster |
| copy | 3 elements | 922.9 | 412.0 | 2.24× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,161.0 | 1,410.0 | 2.24× faster |
| integer not equal | 3 elements, int64 | 365.9 | 163.2 | 2.24× faster |
| integer equal | 3 elements, int64 | 366.6 | 163.5 | 2.24× faster |
| sin | 3 elements | 341.3 | 152.2 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 798.5 | 356.0 | 2.24× faster |
| integer less equal | 3 elements, int64 | 366.8 | 163.5 | 2.24× faster |
| left shift | 3 elements | 370.9 | 165.2 | 2.25× faster |
| cos | 3 elements | 341.9 | 152.1 | 2.25× faster |
| Output reuse: rint | 8 × 3, float64 | 1,596.6 | 709.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 880.5 | 391.0 | 2.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,263.5 | 560.5 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,329.5 | 2,806.0 | 2.26× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,199.0 | 531.5 | 2.26× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,184.5 | 525.0 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 825.5 | 365.5 | 2.26× faster |
| hypot | 3 elements | 375.6 | 166.3 | 2.26× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,193.0 | 528.0 | 2.26× faster |
| where(condition): 1d | 512 elements | 1,484.4 | 656.3 | 2.26× faster |
| integer greater equal | 3 elements, int64 | 367.4 | 162.4 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 797.5 | 352.5 | 2.26× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,214.5 | 2,746.5 | 2.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,841.5 | 811.0 | 2.27× faster |
| linspace: dtype=int64 | 512 samples | 6,851.7 | 3,014.6 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 966.0 | 425.0 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 680.5 | 299.0 | 2.28× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 797.5 | 350.0 | 2.28× faster |
| floor | 3 elements | 338.2 | 148.3 | 2.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,885.5 | 2,141.5 | 2.28× faster |
| Output reuse: argmax | 512 × 3, float64 | 5,004.3 | 2,193.4 | 2.28× faster |
| Output reuse: negative | 8 × 3, float64 | 1,194.6 | 523.3 | 2.28× faster |
| Output reuse: tan | 8 × 3, float64 | 1,735.9 | 760.4 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,028.0 | 2,202.0 | 2.28× faster |
| bitwise and | 3 elements | 372.1 | 162.9 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,354.5 | 11,095.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,156.5 | 506.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,068.5 | 2,217.5 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,342.5 | 1,459.0 | 2.29× faster |
| diff | 1,024 elements | 5,762.5 | 2,509.1 | 2.30× faster |
| greater | 3 elements | 378.0 | 164.4 | 2.30× faster |
| not equal | 3 elements | 377.5 | 164.1 | 2.30× faster |
| minimum | 3 elements | 375.7 | 163.3 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 880.5 | 382.0 | 2.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,214.0 | 526.5 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,028.0 | 1,312.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,441.5 | 1,489.0 | 2.31× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 665.0 | 287.5 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,529.0 | 11,030.5 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,504.5 | 1,514.0 | 2.31× faster |
| Output reuse: abs | 8 × 3, float64 | 1,208.0 | 521.4 | 2.32× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,470.0 | 1,497.5 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,779.5 | 8,096.0 | 2.32× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,207.5 | 520.5 | 2.32× faster |
| greater equal | 3 elements | 377.5 | 162.7 | 2.32× faster |
| less | 3 elements | 379.0 | 163.3 | 2.32× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 666.5 | 287.0 | 2.32× faster |
| isscalar | 3 elements | 1,540.7 | 663.2 | 2.32× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,184.0 | 509.5 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,774.5 | 8,064.5 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,194.5 | 513.0 | 2.33× faster |
| ceil | 3 elements | 344.0 | 147.6 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,027.5 | 2,157.0 | 2.33× faster |
| integer pow | 3 elements, int64 | 378.9 | 162.5 | 2.33× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,269.5 | 1,401.6 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 888.0 | 380.5 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,932.0 | 2,113.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,966.0 | 2,127.5 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,948.0 | 1,691.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,283.0 | 549.5 | 2.33× faster |
| 3D vector component-wise division | pre-existing rows | 386.2 | 165.4 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,125.0 | 910.0 | 2.34× faster |
| Arguments: round decimals | 512 × 3, float64 | 14,698.7 | 6,291.7 | 2.34× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,860.0 | 2,079.5 | 2.34× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,392.5 | 595.0 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 825.0 | 352.5 | 2.34× faster |
| integer power | 3 elements, int64 | 380.4 | 162.5 | 2.34× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,938.0 | 1,681.5 | 2.34× faster |
| operator.floordiv | 3 elements | 553.3 | 236.1 | 2.34× faster |
| maximum | 3 elements | 380.6 | 162.4 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,341.0 | 7,808.0 | 2.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,962.5 | 835.0 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,058.0 | 2,152.0 | 2.35× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,225.0 | 521.0 | 2.35× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,433.5 | 1,457.5 | 2.36× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,227.5 | 521.0 | 2.36× faster |
| 2D vector component-wise division | pre-existing rows | 385.7 | 163.6 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 772.5 | 327.5 | 2.36× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,319.0 | 558.5 | 2.36× faster |
| Array protocol: pickle | 3 int64 elements | 4,386.1 | 1,855.5 | 2.36× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,351.5 | 571.5 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,945.5 | 10,548.5 | 2.36× faster |
| integer add | 3 elements, int64 | 364.3 | 154.0 | 2.37× faster |
| interp.unordered | 3 elements | 1,147.2 | 484.9 | 2.37× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,295.0 | 547.0 | 2.37× faster |
| signbit | 3 elements | 1,013.0 | 427.7 | 2.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,104.0 | 1,731.0 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,034.5 | 1,701.5 | 2.37× faster |
| integer multiply | 3 elements, int64 | 363.9 | 153.3 | 2.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,455.5 | 1,453.5 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,047.5 | 1,702.0 | 2.38× faster |
| repeat | 1,024 elements | 6,534.0 | 2,747.2 | 2.38× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,357.0 | 570.5 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,446.0 | 1,446.5 | 2.38× faster |
| isfinite | 3 elements | 1,106.2 | 464.3 | 2.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,275.0 | 2,212.0 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 879.5 | 368.5 | 2.39× faster |
| integer subtract | 3 elements, int64 | 388.3 | 162.5 | 2.39× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 674.0 | 282.0 | 2.39× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,364.0 | 1,406.5 | 2.39× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,047.0 | 2,107.0 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,352.5 | 564.5 | 2.40× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 468.9 | 195.7 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,387.5 | 579.0 | 2.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,360.0 | 566.0 | 2.40× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,305.0 | 542.5 | 2.41× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 780.0 | 324.0 | 2.41× faster |
| integer operator.remainder | 3 elements, int64 | 436.0 | 181.1 | 2.41× faster |
| divmod | 3 elements | 926.1 | 384.6 | 2.41× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,285.5 | 533.5 | 2.41× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 539.5 | 2.41× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,192.0 | 494.5 | 2.41× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,415.0 | 587.0 | 2.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,602.0 | 664.5 | 2.41× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,347.0 | 558.5 | 2.41× faster |
| in-place floor divide | 3 elements | 2,355.5 | 975.5 | 2.41× faster |
| integer pow | 1,024 elements, int64 | 2,368.7 | 980.7 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,461.0 | 1,432.5 | 2.42× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,438.0 | 595.0 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,377.0 | 569.0 | 2.42× faster |
| split | 3 elements | 14,814.5 | 6,118.9 | 2.42× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,972.0 | 1,640.5 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,767.0 | 7,744.5 | 2.42× faster |
| integer power | 1,024 elements, int64 | 2,378.4 | 980.8 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 828.5 | 341.5 | 2.43× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 677.1 | 279.0 | 2.43× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,014.6 | 417.8 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,666.0 | 10,565.5 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,398.5 | 575.5 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,412.5 | 581.0 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 685.0 | 281.5 | 2.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,333.5 | 548.0 | 2.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,147.5 | 2,115.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,956.5 | 2,034.5 | 2.44× faster |
| bitwise invert | 3 elements | 329.9 | 135.4 | 2.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,180.5 | 2,121.5 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,249.0 | 1,330.5 | 2.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,205.0 | 2,129.0 | 2.44× faster |
| bool | scalar 3 | 656.7 | 268.5 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 883.5 | 361.0 | 2.45× faster |
| integer operator.power | 3 elements, int64 | 408.4 | 166.8 | 2.45× faster |
| integer operator.power | 1,024 elements, int64 | 2,509.5 | 1,023.6 | 2.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,548.5 | 631.0 | 2.45× faster |
| Array protocol: iter | 1,024 int64 elements | 28,933.2 | 11,768.4 | 2.46× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,552.2 | 1,035.9 | 2.46× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,206.5 | 1,706.5 | 2.46× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 688.5 | 279.0 | 2.47× faster |
| equal | 3 elements | 407.4 | 165.0 | 2.47× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,624.7 | 657.6 | 2.47× faster |
| frombuffer.offset | 3 elements | 661.5 | 267.7 | 2.47× faster |
| interp | 3 elements | 1,112.4 | 449.5 | 2.47× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,403.5 | 567.0 | 2.48× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,363.0 | 550.0 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,510.0 | 2,218.0 | 2.48× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,357.5 | 2,156.5 | 2.48× faster |
| logical and | 3 elements | 398.4 | 159.9 | 2.49× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,351.0 | 541.5 | 2.49× faster |
| matmul | 1,024 elements | 895.0 | 358.7 | 2.50× faster |
| round.decimals | 3 elements | 3,228.1 | 1,293.2 | 2.50× faster |
| count nonzero | 3 elements | 808.0 | 323.6 | 2.50× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,244.8 | 1,298.6 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 696.0 | 278.5 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,437.5 | 574.5 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,454.5 | 581.0 | 2.50× faster |
| fliplr | 1,024 elements | 674.0 | 269.1 | 2.50× faster |
| integer operator.bitwise or | 3 elements, int64 | 421.4 | 168.1 | 2.51× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,406.5 | 561.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,769.0 | 9,480.0 | 2.51× faster |
| invert | 3 elements | 329.4 | 131.3 | 2.51× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,530.0 | 609.5 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,918.0 | 9,527.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,105.0 | 9,201.5 | 2.51× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,322.0 | 525.5 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,374.5 | 1,340.5 | 2.52× faster |
| Output reuse: log1p | 8 × 3, float64 | 1,640.2 | 651.3 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,513.0 | 2,189.0 | 2.52× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,385.5 | 550.0 | 2.52× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,066.0 | 1,216.5 | 2.52× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,468.5 | 582.5 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,556.5 | 2,204.0 | 2.52× faster |
| Array method: astype | 3 elements | 1,586.2 | 629.0 | 2.52× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,403.5 | 556.5 | 2.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,164.0 | 1,254.5 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,515.5 | 2,186.0 | 2.52× faster |
| sign | 3 elements | 341.2 | 135.2 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,529.5 | 2,190.5 | 2.52× faster |
| unique: return counts | 512 elements | 12,788.9 | 5,061.3 | 2.53× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 844.0 | 334.0 | 2.53× faster |
| integer operator.bitwise and | 3 elements, int64 | 425.8 | 168.5 | 2.53× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,381.0 | 543.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,202.5 | 1,650.0 | 2.55× faster |
| integer operator.equal | 3 elements, int64 | 430.0 | 168.8 | 2.55× faster |
| integer operator.greater | 3 elements, int64 | 423.6 | 166.1 | 2.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,966.0 | 1,162.5 | 2.55× faster |
| integer positive | 3 elements, int64 | 334.9 | 131.2 | 2.55× faster |
| positive | 3 elements | 334.2 | 130.8 | 2.56× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,382.0 | 539.0 | 2.56× faster |
| operator.xor | 3 elements | 546.4 | 213.1 | 2.56× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1,734.7 | 675.6 | 2.57× faster |
| integer operator.less | 3 elements, int64 | 421.7 | 164.2 | 2.57× faster |
| logical not | 3 elements | 335.7 | 130.7 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,649.0 | 2,198.5 | 2.57× faster |
| integer absolute | 3 elements, int64 | 331.5 | 129.0 | 2.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,431.0 | 556.5 | 2.57× faster |
| integer operator.not equal | 3 elements, int64 | 453.4 | 176.2 | 2.57× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,002.6 | 389.5 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,699.0 | 9,161.5 | 2.59× faster |
| operator.left shift | 3 elements | 557.3 | 215.2 | 2.59× faster |
| integer negative | 3 elements, int64 | 334.2 | 129.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,475.0 | 3,270.0 | 2.59× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,382.0 | 533.0 | 2.59× faster |
| Array method: copy | 1,024 elements | 499.2 | 192.5 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,529.5 | 3,287.5 | 2.59× faster |
| integer abs | 3 elements, int64 | 334.8 | 129.0 | 2.60× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,910.3 | 733.9 | 2.60× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,385.5 | 529.5 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,452.5 | 555.0 | 2.62× faster |
| result type | 1,024 elements | 376.9 | 143.5 | 2.63× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,828.5 | 695.1 | 2.63× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,149.0 | 1,195.0 | 2.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,038.0 | 1,152.5 | 2.64× faster |
| integer maximum | 3 elements, int64 | 375.4 | 142.4 | 2.64× faster |
| inner | 1,024 elements | 1,179.8 | 447.0 | 2.64× faster |
| vstack | 1,024 elements | 6,028.5 | 2,282.7 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,468.0 | 555.0 | 2.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,927.5 | 728.0 | 2.65× faster |
| random.rand | 3 elements | 539.5 | 203.6 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,760.0 | 1,796.0 | 2.65× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 785.0 | 296.0 | 2.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,393.0 | 525.0 | 2.65× faster |
| transpose | 1 × 3 | 777.4 | 292.9 | 2.65× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,435.0 | 540.5 | 2.65× faster |
| operator.right shift | 3 elements | 553.0 | 207.9 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,414.5 | 529.0 | 2.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,306.5 | 4,971.0 | 2.68× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,139.0 | 1,171.5 | 2.68× faster |
| integer operator.subtract | 3 elements, int64 | 417.9 | 155.9 | 2.68× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,411.5 | 526.5 | 2.68× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,158.5 | 1,549.0 | 2.68× faster |
| squared length | 1,024 elements | 756.0 | 281.5 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,730.0 | 1,760.0 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,699.5 | 1,748.5 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,518.0 | 1,308.5 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,746.0 | 1,392.5 | 2.69× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 730.0 | 271.0 | 2.69× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,929.0 | 2,937.5 | 2.70× faster |
| array equiv | 3 elements | 4,207.8 | 1,558.8 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,288.0 | 1,588.0 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,401.0 | 1,258.0 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,828.5 | 1,414.5 | 2.71× faster |
| Output reuse: divide | 8 × 3, float64 | 2,391.9 | 882.1 | 2.71× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,241.5 | 1,194.5 | 2.71× faster |
| around.decimals | 3 elements | 3,235.2 | 1,191.6 | 2.72× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,728.0 | 1,741.0 | 2.72× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,124.0 | 1,518.0 | 2.72× faster |
| Arguments: sort descending | 512 × 3, float64 | 16,434.1 | 6,044.7 | 2.72× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,632.5 | 1,703.0 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,877.0 | 2,158.0 | 2.72× faster |
| integer operator.add | 3 elements, int64 | 421.7 | 154.7 | 2.73× faster |
| frombuffer.offset | 1,024 elements | 598.4 | 219.5 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,481.0 | 542.5 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,829.0 | 1,402.0 | 2.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,307.5 | 2,672.5 | 2.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,814.0 | 2,125.5 | 2.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 1,151.0 | 2.74× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,497.5 | 547.0 | 2.74× faster |
| dot | 1,024 elements | 637.0 | 232.6 | 2.74× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,396.0 | 1,240.0 | 2.74× faster |
| linspace: dtype=float64 | 512 samples | 5,457.7 | 1,989.3 | 2.74× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,481.0 | 539.5 | 2.75× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,393.0 | 9,968.0 | 2.75× faster |
| Output reuse: right shift | 8 × 3, int64 | 975.6 | 355.0 | 2.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,381.0 | 502.5 | 2.75× faster |
| distance | 1,024 elements | 2,240.0 | 813.9 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,810.5 | 1,384.0 | 2.75× faster |
| sqrt | 3 elements | 326.5 | 118.4 | 2.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.5 | 1,381.5 | 2.76× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,221.0 | 1,166.0 | 2.76× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,477.0 | 534.0 | 2.77× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,404.0 | 507.5 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,806.0 | 1,375.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,303.5 | 2,638.5 | 2.77× faster |
| integer operator.multiply | 3 elements, int64 | 429.7 | 154.3 | 2.78× faster |
| Array method: prod | 3 elements | 809.4 | 290.3 | 2.79× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,738.2 | 981.8 | 2.79× faster |
| integer operator.invert | 3 elements, int64 | 807.3 | 289.2 | 2.79× faster |
| abs | 3 elements | 342.8 | 122.8 | 2.79× faster |
| diag | 3 elements | 2,841.1 | 1,017.5 | 2.79× faster |
| integer divide | 3 elements, int64 | 816.6 | 291.9 | 2.80× faster |
| integer true divide | 3 elements, int64 | 817.9 | 292.3 | 2.80× faster |
| fliplr | 3 elements | 748.7 | 267.1 | 2.80× faster |
| absolute | 3 elements | 343.1 | 122.4 | 2.80× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,429.5 | 5,492.5 | 2.81× faster |
| integer operator.greater equal | 3 elements, int64 | 477.3 | 169.9 | 2.81× faster |
| column stack | 3 elements | 4,318.2 | 1,537.1 | 2.81× faster |
| 3D vector absolute value | pre-existing rows | 343.1 | 122.1 | 2.81× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,528.0 | 543.5 | 2.81× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,517.0 | 539.5 | 2.81× faster |
| flatnonzero | 3 elements | 2,482.5 | 882.7 | 2.81× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,392.5 | 1,561.0 | 2.81× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,484.0 | 527.0 | 2.82× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 752.0 | 266.5 | 2.82× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,412.0 | 500.0 | 2.82× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,432.0 | 507.0 | 2.82× faster |
| argwhere | 1,024 elements | 5,581.1 | 1,973.6 | 2.83× faster |
| integer positive | 1,024 elements, int64 | 569.5 | 201.3 | 2.83× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,325.5 | 468.5 | 2.83× faster |
| negative | 3 elements | 343.6 | 121.3 | 2.83× faster |
| integer operator.negative | 3 elements, int64 | 380.0 | 133.9 | 2.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,501.0 | 1,233.5 | 2.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,407.5 | 1,200.0 | 2.84× faster |
| 2D vector unary plus | pre-existing rows | 354.0 | 124.0 | 2.85× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,740.0 | 2,710.0 | 2.86× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,983.0 | 5,239.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,403.0 | 1,189.0 | 2.86× faster |
| linspace: endpoint=False | 512 samples | 4,482.5 | 1,565.3 | 2.86× faster |
| isscalar | 1,024 elements | 1,910.0 | 666.2 | 2.87× faster |
| reshape | 1,024 elements | 1,493.5 | 520.8 | 2.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,727.0 | 2,694.0 | 2.87× faster |
| 3D vector unary plus | pre-existing rows | 354.8 | 123.7 | 2.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,462.5 | 509.5 | 2.87× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,308.8 | 1,151.6 | 2.87× faster |
| Output reuse: isfinite | 8 × 3, float64 | 1,546.9 | 537.8 | 2.88× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,460.0 | 507.5 | 2.88× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,917.5 | 1,361.0 | 2.88× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,528.0 | 530.5 | 2.88× faster |
| prod | 1,024 elements | 5,164.3 | 1,789.3 | 2.89× faster |
| Arguments: unique equal nan | 512 elements | 11,690.8 | 4,043.2 | 2.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,524.8 | 527.3 | 2.89× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,513.0 | 521.0 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,406.0 | 484.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,556.0 | 2,256.0 | 2.91× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,503.5 | 1,205.0 | 2.91× faster |
| in-place bitwise or | 1,024 elements | 1,218.0 | 418.5 | 2.91× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,530.0 | 1,212.5 | 2.91× faster |
| Output reuse: cos | 8 × 3, float64 | 2,152.8 | 738.0 | 2.92× faster |
| integer operator.positive | 3 elements, int64 | 383.3 | 130.7 | 2.93× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,466.5 | 500.0 | 2.93× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,493.0 | 509.0 | 2.93× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,581.0 | 539.0 | 2.93× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,427.5 | 486.5 | 2.93× faster |
| Array method: max | 3 elements | 614.3 | 209.3 | 2.94× faster |
| moveaxis | 16 × 64 | 5,689.7 | 1,938.0 | 2.94× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,514.0 | 515.0 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,991.0 | 1,355.0 | 2.95× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,317.5 | 5,194.0 | 2.95× faster |
| rollaxis | 16 × 64 | 1,541.4 | 521.5 | 2.96× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,332.5 | 9,924.0 | 2.96× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,563.0 | 528.0 | 2.96× faster |
| Output reuse: subtract | 8 × 3, float64 | 2,390.2 | 806.1 | 2.97× faster |
| Output reuse: round | 8 × 3, float64 | 1,243.4 | 419.3 | 2.97× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,444.0 | 1,489.5 | 2.98× faster |
| array equal | 3 elements | 3,609.7 | 1,208.1 | 2.99× faster |
| copysign | 1,024 elements | 3,448.0 | 1,150.1 | 3.00× faster |
| Arguments: take clip | 512 × 3, float64 | 8,456.8 | 2,815.9 | 3.00× faster |
| Array protocol: contains | 1,024 int64 elements | 1,713.4 | 570.1 | 3.01× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,426.5 | 474.5 | 3.01× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,871.5 | 4,936.0 | 3.01× faster |
| 2D vector absolute value | pre-existing rows | 374.0 | 124.0 | 3.02× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,588.0 | 1,187.5 | 3.02× faster |
| Output reuse: sign | 8 × 3, float64 | 1,549.3 | 512.2 | 3.02× faster |
| integer operator.true divide | 3 elements, int64 | 881.0 | 290.6 | 3.03× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,446.0 | 476.5 | 3.03× faster |
| sort | 3 elements, non-monotonic | 1,188.1 | 390.6 | 3.04× faster |
| integer minimum | 3 elements, int64 | 437.7 | 143.7 | 3.05× faster |
| searchsorted | 1,024 elements | 40,048.5 | 13,135.3 | 3.05× faster |
| trace | 1 × 3 | 2,882.3 | 944.7 | 3.05× faster |
| diff | 3 elements | 4,764.1 | 1,560.8 | 3.05× faster |
| Output reuse: logical not | 8 × 3, float64 | 2,624.0 | 859.3 | 3.05× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,746.0 | 1,225.0 | 3.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,530.0 | 499.5 | 3.06× faster |
| linspace: dtype=bool | 512 samples | 6,158.1 | 2,008.0 | 3.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.5 | 1,450.5 | 3.07× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,496.0 | 487.0 | 3.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,242.5 | 4,305.0 | 3.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,684.5 | 1,197.0 | 3.08× faster |
| vstack | 3 elements | 4,362.2 | 1,416.1 | 3.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,473.0 | 1,447.5 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,772.5 | 1,540.5 | 3.10× faster |
| int64 | scalar 3 | 768.6 | 247.9 | 3.10× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,894.5 | 1,252.0 | 3.11× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,512.0 | 485.5 | 3.11× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,943.0 | 2,225.0 | 3.12× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,828.0 | 1,225.5 | 3.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,554.5 | 497.5 | 3.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,560.5 | 1,459.0 | 3.13× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,930.0 | 616.1 | 3.13× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,459.0 | 465.5 | 3.13× faster |
| Output reuse: copysign | 8 × 3, float64 | 2,420.8 | 772.0 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,578.5 | 1,456.0 | 3.14× faster |
| in-place left shift | 3 elements | 853.0 | 271.0 | 3.15× faster |
| diag | 32 elements | 3,768.7 | 1,194.9 | 3.15× faster |
| Array method: sum | 1,024 elements | 780.1 | 246.8 | 3.16× faster |
| integer operator.negative | 1,024 elements, int64 | 1,242.9 | 393.0 | 3.16× faster |
| Output reuse: less | 8 × 3, float64 | 2,080.8 | 657.8 | 3.16× faster |
| 2D vector negation | pre-existing rows | 363.5 | 114.9 | 3.16× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,440.0 | 1,402.0 | 3.17× faster |
| 3D vector negation | pre-existing rows | 363.9 | 114.9 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,585.5 | 500.0 | 3.17× faster |
| int64 | scalar 1,024 | 816.8 | 257.4 | 3.17× faster |
| bool | scalar 1,024 | 766.7 | 241.4 | 3.18× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 366.2 | 115.0 | 3.18× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,366.0 | 1,370.0 | 3.19× faster |
| isposinf | 1,024 elements | 6,338.0 | 1,986.9 | 3.19× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,368.3 | 428.9 | 3.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,466.5 | 459.5 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,741.5 | 3,665.0 | 3.20× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,810.7 | 1,806.1 | 3.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,539.5 | 478.0 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,919.0 | 3,689.5 | 3.23× faster |
| reshape | 3 elements | 1,561.1 | 482.1 | 3.24× faster |
| Output reuse: positive | 512 × 3, float64 | 1,005.6 | 310.3 | 3.24× faster |
| rollaxis | 1 × 3 | 1,432.0 | 441.4 | 3.24× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,455.0 | 448.0 | 3.25× faster |
| ones like | 1,024 elements | 3,556.3 | 1,090.8 | 3.26× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,245.0 | 1,302.0 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,243.5 | 1,301.5 | 3.26× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,210.0 | 370.0 | 3.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,006.0 | 611.8 | 3.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,555.0 | 472.5 | 3.29× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,564.5 | 779.0 | 3.29× faster |
| Array method: any | 3 elements | 1,562.3 | 474.2 | 3.29× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,345.0 | 407.5 | 3.30× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,270.0 | 1,290.5 | 3.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,659.0 | 1,405.0 | 3.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,913.5 | 3,890.0 | 3.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,508.5 | 452.5 | 3.33× faster |
| Output reuse: arctan | 8 × 3, float64 | 1,962.6 | 588.7 | 3.33× faster |
| Array method: astype | 1,024 elements | 3,137.5 | 940.2 | 3.34× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.5 | 1,284.5 | 3.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,726.5 | 1,411.5 | 3.35× faster |
| Output reuse: minimum | 8 × 3, float64 | 2,527.5 | 754.7 | 3.35× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,587.5 | 3,754.0 | 3.35× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,776.5 | 3,805.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,250.0 | 1,559.5 | 3.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,453.5 | 431.0 | 3.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,054.5 | 1,498.5 | 3.37× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,725.0 | 1,400.5 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,383.0 | 1,595.5 | 3.37× faster |
| Array method: min | 3 elements | 553.8 | 164.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,125.0 | 3,294.5 | 3.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,433.5 | 1,312.5 | 3.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,171.0 | 3,896.5 | 3.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,684.5 | 1,385.0 | 3.38× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,010.1 | 592.9 | 3.39× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,257.5 | 1,253.5 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,885.0 | 3,496.0 | 3.40× faster |
| trace | 32 × 32 | 2,722.2 | 800.6 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,397.5 | 1,291.5 | 3.40× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,709.0 | 1,382.5 | 3.41× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,672.5 | 1,077.6 | 3.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,816.5 | 1,412.5 | 3.41× faster |
| Output reuse: maximum | 8 × 3, float64 | 2,736.8 | 802.6 | 3.41× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,426.5 | 1,297.0 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,380.5 | 3,330.5 | 3.42× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,271.0 | 1,249.5 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,923.5 | 1,440.0 | 3.42× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,021.4 | 883.4 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,281.0 | 1,541.5 | 3.43× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,745.7 | 1,089.2 | 3.44× faster |
| in-place power | 1,024 elements | 1,630.5 | 473.5 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,486.0 | 1,302.5 | 3.44× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,634.2 | 473.3 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,089.5 | 3,497.0 | 3.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,632.5 | 472.0 | 3.46× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,330.0 | 384.5 | 3.46× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,117.5 | 3,501.5 | 3.46× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,028.9 | 875.0 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,110.0 | 3,494.5 | 3.47× faster |
| Output reuse: trunc | 8 × 3, float64 | 1,459.5 | 421.0 | 3.47× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,522.5 | 439.0 | 3.47× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 1,251.5 | 3.48× faster |
| Output reuse: radians | 512 × 3, float64 | 2,406.1 | 691.9 | 3.48× faster |
| Output reuse: ceil | 8 × 3, float64 | 1,664.6 | 478.6 | 3.48× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,460.0 | 419.5 | 3.48× faster |
| nanmax | 1,024 elements, finite/NaN | 4,329.2 | 1,243.9 | 3.48× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,461.3 | 7,602.7 | 3.48× faster |
| Output reuse: stack | 8 × 3, float64 | 2,799.9 | 804.3 | 3.48× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,532.0 | 1,299.5 | 3.49× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,372.0 | 3,256.5 | 3.49× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,297.5 | 1,230.5 | 3.49× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,504.0 | 3,287.0 | 3.50× faster |
| ix  | 1,024 elements | 1,867.6 | 533.4 | 3.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,255.5 | 358.0 | 3.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,222.5 | 3,481.5 | 3.51× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,843.5 | 1,379.0 | 3.51× faster |
| hstack | 1,024 elements | 1,872.3 | 533.0 | 3.51× faster |
| full | 1,024 elements | 2,608.7 | 742.5 | 3.51× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,731.8 | 492.9 | 3.51× faster |
| take | 3 elements | 1,150.3 | 327.3 | 3.51× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,367.5 | 1,242.0 | 3.52× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,821.0 | 3,905.0 | 3.54× faster |
| all | 1,024 elements | 3,992.8 | 1,126.4 | 3.54× faster |
| linspace: retstep=True | 512 samples | 5,117.7 | 1,443.3 | 3.55× faster |
| full like | 1,024 elements | 2,789.6 | 786.7 | 3.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,581.0 | 3,547.5 | 3.55× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,540.0 | 1,276.5 | 3.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,757.0 | 1,337.0 | 3.56× faster |
| cross | 1,024 × 3 | 22,915.4 | 6,434.6 | 3.56× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,055.5 | 576.4 | 3.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,298.5 | 362.5 | 3.58× faster |
| in-place bitwise xor | 1,024 elements | 1,177.0 | 328.5 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,935.5 | 3,330.0 | 3.58× faster |
| intp | scalar 1,024 | 880.8 | 245.7 | 3.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,485.5 | 414.0 | 3.59× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,350.0 | 1,212.0 | 3.59× faster |
| broadcast arrays | 1,024 elements | 2,557.4 | 712.4 | 3.59× faster |
| intp | scalar 3 | 845.9 | 235.6 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,715.5 | 3,260.5 | 3.59× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,104.5 | 3,921.5 | 3.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,491.0 | 414.5 | 3.60× faster |
| broadcast arrays | 3 elements | 2,644.8 | 735.1 | 3.60× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,715.8 | 1,027.7 | 3.62× faster |
| Arguments: astype dtype | 512 × 3, float64 | 3,951.2 | 1,092.1 | 3.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,739.5 | 3,796.5 | 3.62× faster |
| ones | 3 elements | 1,109.2 | 305.8 | 3.63× faster |
| Output reuse: exp | 8 × 3, float64 | 1,681.1 | 462.2 | 3.64× faster |
| Output reuse: equal | 8 × 3, float64 | 2,043.9 | 561.6 | 3.64× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 6,271.5 | 1,721.3 | 3.64× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,218.5 | 608.5 | 3.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,508.5 | 413.0 | 3.65× faster |
| Output reuse: sum | 512 × 3, float64 | 9,903.2 | 2,706.6 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,783.5 | 3,762.5 | 3.66× faster |
| outer | 1,024 elements | 30,645.4 | 8,352.9 | 3.67× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,493.0 | 406.5 | 3.67× faster |
| where(condition): 2d | 512 × 2 | 5,539.4 | 1,502.5 | 3.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,242.0 | 3,590.5 | 3.69× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 811.8 | 220.1 | 3.69× faster |
| Arguments: ones like shape | 512 × 3, float64 | 6,475.7 | 1,753.1 | 3.69× faster |
| Output reuse: clip | 8 × 3, float64 | 2,307.2 | 624.4 | 3.70× faster |
| eye | 32 × 32 | 3,400.5 | 919.3 | 3.70× faster |
| 2D vector addition | indexed row, tuple as left operand | 827.0 | 223.4 | 3.70× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,222.5 | 3,554.5 | 3.72× faster |
| 2D vector addition | indexed row, tuple as right operand | 823.2 | 221.2 | 3.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,544.5 | 415.0 | 3.72× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,148.5 | 2,993.5 | 3.72× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,167.0 | 2,996.0 | 3.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 821.3 | 220.3 | 3.73× faster |
| eye | 2 × 2 | 2,493.8 | 667.7 | 3.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,523.5 | 1,210.0 | 3.74× faster |
| operator.matmul | 1,024 elements | 2,706.1 | 718.9 | 3.76× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,678.2 | 1,769.3 | 3.77× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 825.2 | 218.1 | 3.78× faster |
| degrees | 1,024 elements | 1,727.9 | 456.6 | 3.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,787.8 | 1,000.9 | 3.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,864.5 | 1,282.5 | 3.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,421.5 | 3,534.5 | 3.80× faster |
| moveaxis | 1 × 3 | 5,944.2 | 1,563.3 | 3.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,752.5 | 1,774.5 | 3.81× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,670.0 | 1,488.0 | 3.81× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,878.5 | 1,280.0 | 3.81× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,051.0 | 1,325.0 | 3.81× faster |
| Array protocol: iter | 3 int64 elements | 578.1 | 151.1 | 3.83× faster |
| Arguments: full like shape | 512 × 3, float64 | 7,595.1 | 1,983.6 | 3.83× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,438.0 | 3,507.5 | 3.83× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,368.0 | 356.0 | 3.84× faster |
| integer operator.absolute | 3 elements, int64 | 1,072.2 | 278.9 | 3.84× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,547.7 | 922.0 | 3.85× faster |
| 3D vector addition | indexed row, tuple as right operand | 855.9 | 222.3 | 3.85× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,592.5 | 672.5 | 3.86× faster |
| ravel multi index | 3 elements | 1,349.5 | 349.9 | 3.86× faster |
| rad2deg | 1,024 elements | 1,731.3 | 448.7 | 3.86× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,564.4 | 662.8 | 3.87× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 844.7 | 218.0 | 3.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,947.0 | 1,276.5 | 3.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,964.0 | 1,795.5 | 3.88× faster |
| Output reuse: multiply | 8 × 3, float64 | 3,129.7 | 806.7 | 3.88× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,758.0 | 709.9 | 3.89× faster |
| Output reuse: expm1 | 8 × 3, float64 | 2,020.8 | 519.6 | 3.89× faster |
| stack | 1,024 elements | 3,816.6 | 981.3 | 3.89× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 851.4 | 218.8 | 3.89× faster |
| ix  | 3 elements | 2,014.8 | 517.5 | 3.89× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 8,333.7 | 2,139.9 | 3.89× faster |
| meshgrid | two 32-element vectors | 29,766.1 | 7,624.2 | 3.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 853.3 | 218.5 | 3.91× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 855.6 | 218.7 | 3.91× faster |
| determinant | 32 × 32 | 9,380.2 | 2,394.7 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,057.0 | 1,291.0 | 3.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,792.5 | 1,478.0 | 3.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,695.5 | 1,453.0 | 3.92× faster |
| 3D vector addition | indexed row, tuple as left operand | 880.2 | 224.5 | 3.92× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 880.8 | 224.5 | 3.92× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 844.9 | 215.3 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,888.0 | 1,753.5 | 3.93× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 872.5 | 221.0 | 3.95× faster |
| linalg.det | 32 × 32 | 9,361.0 | 2,356.7 | 3.97× faster |
| vecdot | 3 elements | 2,042.6 | 511.5 | 3.99× faster |
| Output reuse: fmin | 8 × 3, float64 | 2,698.4 | 674.2 | 4.00× faster |
| unique: return index | 512 elements | 14,762.2 | 3,688.0 | 4.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 2,173.4 | 542.7 | 4.00× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 883.7 | 219.8 | 4.02× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,667.5 | 1,408.5 | 4.02× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,985.0 | 1,235.5 | 4.03× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 875.1 | 216.6 | 4.04× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,555.0 | 631.5 | 4.05× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,970.5 | 1,473.5 | 4.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,607.0 | 1,383.0 | 4.05× faster |
| cumsum | 1,024 elements | 7,789.2 | 1,915.0 | 4.07× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,240.5 | 1,042.5 | 4.07× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,431.0 | 597.5 | 4.07× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,246.0 | 1,041.5 | 4.08× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,357.5 | 332.5 | 4.08× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,456.5 | 1,577.5 | 4.09× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 2,767.2 | 674.2 | 4.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,198.0 | 1,019.5 | 4.12× faster |
| in-place bitwise and | 1,024 elements | 2,624.5 | 636.5 | 4.12× faster |
| positive | 1,024 elements | 806.0 | 195.4 | 4.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,888.0 | 1,427.0 | 4.13× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,420.5 | 343.5 | 4.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,038.5 | 4.14× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,607.0 | 629.5 | 4.14× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,102.5 | 1,471.5 | 4.15× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,253.5 | 1,506.5 | 4.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.5 | 1,347.0 | 4.16× faster |
| Output reuse: not equal | 8 × 3, float64 | 2,597.4 | 623.2 | 4.17× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,256.9 | 1,014.7 | 4.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,529.0 | 1,298.5 | 4.26× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,983.5 | 698.0 | 4.27× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,513.0 | 351.0 | 4.31× faster |
| Array method: any | 1,024 elements | 2,070.8 | 479.9 | 4.32× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 4,960.0 | 1,149.2 | 4.32× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,403.5 | 1,244.0 | 4.34× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,723.0 | 1,316.5 | 4.35× faster |
| Output reuse: log10 | 8 × 3, float64 | 2,030.1 | 465.8 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,645.5 | 1,291.0 | 4.37× faster |
| nansum | 1,024 elements, finite/NaN | 18,490.7 | 4,226.9 | 4.37× faster |
| Arguments: bincount weights | 512 elements | 3,605.7 | 821.4 | 4.39× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,558.5 | 582.5 | 4.39× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,076.5 | 698.3 | 4.41× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,823.5 | 1,321.0 | 4.41× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.5 | 317.5 | 4.41× faster |
| integer operator.matmul | 3 elements, int64 | 1,372.9 | 311.1 | 4.41× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,454.0 | 1,235.5 | 4.41× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,729.0 | 1,296.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,831.5 | 1,317.0 | 4.43× faster |
| Output reuse: sinh | 8 × 3, float64 | 2,681.3 | 604.5 | 4.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,738.5 | 1,291.0 | 4.45× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,346.0 | 527.5 | 4.45× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,644.0 | 1,269.0 | 4.45× faster |
| std | 1,024 elements | 16,085.6 | 3,613.6 | 4.45× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 4,951.8 | 1,111.5 | 4.46× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,729.0 | 612.5 | 4.46× faster |
| Output reuse: mean | 512 × 3, float64 | 12,255.3 | 2,746.5 | 4.46× faster |
| Arguments: fromiter count | 512 Python integers | 31,183.1 | 6,973.1 | 4.47× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,865.5 | 638.0 | 4.49× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 3,777.5 | 840.5 | 4.49× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,740.0 | 609.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,050.5 | 677.5 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,412.0 | 535.5 | 4.50× faster |
| matmul | 3 elements | 809.9 | 179.7 | 4.51× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,762.5 | 611.5 | 4.52× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 656.2 | 145.1 | 4.52× faster |
| 2D vector addition | existing row, tuple as left operand | 671.8 | 148.5 | 4.52× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,514.5 | 554.5 | 4.53× faster |
| zeros like | 3 elements | 1,372.9 | 302.6 | 4.54× faster |
| 2D vector addition | existing row, tuple as right operand | 670.3 | 147.6 | 4.54× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,677.0 | 589.0 | 4.54× faster |
| Array method: mean | 1,024 elements | 3,208.6 | 704.6 | 4.55× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,431.9 | 752.5 | 4.56× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 210,490.2 | 46,115.4 | 4.56× faster |
| 2D vector subtraction | existing row, tuple as left operand | 669.3 | 146.6 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,768.5 | 606.0 | 4.57× faster |
| where | 3 elements | 928.1 | 203.1 | 4.57× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 671.5 | 146.9 | 4.57× faster |
| less equal | 3 elements | 810.0 | 177.1 | 4.57× faster |
| full like | 3 elements | 2,238.4 | 487.6 | 4.59× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,546.7 | 771.3 | 4.60× faster |
| interp.unordered | 1,024 elements | 88,301.5 | 19,188.5 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,588.5 | 1,214.0 | 4.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,728.0 | 592.5 | 4.60× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,734.0 | 593.0 | 4.61× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 669.9 | 145.2 | 4.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,707.5 | 586.5 | 4.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,912.0 | 630.0 | 4.62× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,776.0 | 600.5 | 4.62× faster |
| 2D vector subtraction | existing row, tuple as right operand | 665.5 | 143.9 | 4.62× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,452.0 | 313.5 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,890.5 | 624.0 | 4.63× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,739.0 | 1,238.5 | 4.63× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,750.5 | 593.0 | 4.64× faster |
| Output reuse: argmax | 8 × 3, float64 | 2,629.6 | 566.1 | 4.65× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,925.5 | 1,274.0 | 4.65× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,717.5 | 1,228.0 | 4.66× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,786.5 | 6,178.0 | 4.66× faster |
| broadcast shapes | 1,024 elements | 2,728.1 | 584.9 | 4.66× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 656.4 | 140.7 | 4.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,033.8 | 650.1 | 4.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,840.0 | 6,174.5 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,619.5 | 560.0 | 4.68× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,767.0 | 591.5 | 4.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,669.0 | 1,211.5 | 4.68× faster |
| Output reuse: degrees | 8 × 3, float64 | 1,833.3 | 391.4 | 4.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,963.0 | 1,271.5 | 4.69× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,797.5 | 596.5 | 4.69× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 685.2 | 146.1 | 4.69× faster |
| argsort | 3 elements, non-monotonic | 1,694.2 | 361.0 | 4.69× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,783.5 | 593.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,757.5 | 586.0 | 4.71× faster |
| searchsorted | 3 elements | 2,215.6 | 469.7 | 4.72× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,826.5 | 599.0 | 4.72× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,647.0 | 560.5 | 4.72× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,678.0 | 567.0 | 4.72× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,986.8 | 632.3 | 4.72× faster |
| 3D vector addition | existing row, tuple as left operand | 706.6 | 149.5 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,761.5 | 583.5 | 4.73× faster |
| 3D vector subtraction | existing row, tuple as left operand | 702.0 | 148.2 | 4.74× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,684.0 | 1,199.0 | 4.74× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,560.5 | 538.5 | 4.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,894.0 | 608.5 | 4.76× faster |
| Output reuse: ptp | 8 × 3, float64 | 10,404.2 | 2,183.0 | 4.77× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,341.3 | 1,959.3 | 4.77× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,697.5 | 565.5 | 4.77× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,012.0 | 1,050.5 | 4.77× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,495.5 | 523.0 | 4.77× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,814.5 | 588.5 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,732.0 | 1,198.5 | 4.78× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,963.0 | 5,219.0 | 4.78× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,731.5 | 571.0 | 4.78× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,955.0 | 617.5 | 4.79× faster |
| 3D vector addition | existing row, tuple as right operand | 704.6 | 147.2 | 4.79× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 706.7 | 147.4 | 4.79× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,848.0 | 593.5 | 4.80× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,735.0 | 569.5 | 4.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,630.0 | 547.5 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,798.5 | 1,207.0 | 4.80× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,297.5 | 270.0 | 4.81× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,469.0 | 721.8 | 4.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,630.5 | 546.5 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,594.0 | 1,161.5 | 4.82× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 703.7 | 146.1 | 4.82× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,513.0 | 521.5 | 4.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,566.5 | 1,155.0 | 4.82× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,684.5 | 557.0 | 4.82× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,537.5 | 526.0 | 4.82× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,882.5 | 597.0 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,459.0 | 508.5 | 4.84× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 689.3 | 142.5 | 4.84× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,609.8 | 1,986.2 | 4.84× faster |
| 3D vector subtraction | existing row, tuple as right operand | 699.1 | 144.4 | 4.84× faster |
| Arguments: std dtype | 512 × 3, float64 | 35,930.0 | 7,415.5 | 4.85× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,286.0 | 265.0 | 4.85× faster |
| full | 3 elements | 1,730.2 | 356.4 | 4.85× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,940.0 | 1,221.5 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,915.5 | 599.5 | 4.86× faster |
| identity | 32 × 32 | 4,541.6 | 932.6 | 4.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,703.0 | 555.0 | 4.87× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,530.5 | 519.5 | 4.87× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,497.0 | 512.5 | 4.87× faster |
| Output reuse: std | 512 × 3, float64 | 32,668.6 | 6,682.4 | 4.89× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,736.0 | 559.0 | 4.89× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,673.5 | 544.0 | 4.91× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,791.0 | 567.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,744.5 | 1,166.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,873.0 | 1,191.0 | 4.93× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,315.0 | 266.5 | 4.93× faster |
| expand dims | 1,024 elements | 3,321.7 | 673.0 | 4.94× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,804.5 | 566.0 | 4.95× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,065.0 | 1,021.0 | 4.96× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,480.5 | 500.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,041.5 | 1,016.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,228.5 | 1,053.0 | 4.97× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,808.5 | 565.5 | 4.97× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 543.5 | 4.97× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,768.0 | 557.0 | 4.97× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,701.0 | 543.5 | 4.97× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,268.0 | 255.0 | 4.97× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,460.5 | 494.0 | 4.98× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,921.5 | 586.0 | 4.99× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 980.5 | 196.5 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,686.0 | 538.0 | 4.99× faster |
| Output reuse: log2 | 8 × 3, float64 | 2,237.2 | 447.7 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,079.5 | 1,014.0 | 5.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,357.5 | 1,268.0 | 5.01× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,422.5 | 482.5 | 5.02× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,703.0 | 538.0 | 5.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,337.0 | 266.0 | 5.03× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,044.0 | 605.5 | 5.03× faster |
| repeat | 3 elements | 2,357.8 | 468.1 | 5.04× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,337.5 | 264.5 | 5.06× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 982.0 | 194.0 | 5.06× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,870.0 | 566.5 | 5.07× faster |
| Arguments: clip bounds | 512 × 3, float64 | 10,869.7 | 2,143.1 | 5.07× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,471.4 | 487.0 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,832.5 | 557.5 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,250.0 | 1,033.0 | 5.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,493.0 | 490.5 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,990.5 | 588.0 | 5.09× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,583.1 | 704.5 | 5.09× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,973.8 | 584.7 | 5.09× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,846.0 | 559.5 | 5.09× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,805.5 | 551.0 | 5.09× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 490.5 | 5.10× faster |
| array | 1,024 elements | 32,214.9 | 6,319.5 | 5.10× faster |
| Arguments: take wrap | 512 × 3, float64 | 9,201.9 | 1,804.6 | 5.10× faster |
| radians | 1,024 elements | 1,727.7 | 338.7 | 5.10× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,742.5 | 537.0 | 5.11× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,407.0 | 666.7 | 5.11× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,745.5 | 537.0 | 5.11× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,741.0 | 536.0 | 5.11× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,342.5 | 262.5 | 5.11× faster |
| in-place bitwise and | 3 elements | 2,068.5 | 403.5 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,060.5 | 596.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,917.5 | 568.0 | 5.14× faster |
| Output reuse: greater | 8 × 3, float64 | 3,216.4 | 625.9 | 5.14× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,380.0 | 268.5 | 5.14× faster |
| broadcast to | 3 elements | 5,335.2 | 1,036.2 | 5.15× faster |
| Arguments: var dtype | 512 × 3, float64 | 34,312.3 | 6,659.9 | 5.15× faster |
| linspace | 1,024 elements | 6,003.5 | 1,161.6 | 5.17× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,425.0 | 275.0 | 5.18× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,707.0 | 522.0 | 5.19× faster |
| broadcast shapes | 3 elements | 2,762.5 | 532.7 | 5.19× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,907.0 | 559.5 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,768.0 | 532.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,970.5 | 570.5 | 5.21× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,769.0 | 531.0 | 5.21× faster |
| deg2rad | 1,024 elements | 1,730.8 | 331.9 | 5.21× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,858.0 | 547.5 | 5.22× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,407.5 | 461.0 | 5.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,442.0 | 1,041.5 | 5.23× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,026.5 | 196.0 | 5.24× faster |
| Array method: sum | 3 elements | 549.9 | 104.9 | 5.24× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,307.5 | 4,632.0 | 5.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,756.5 | 525.0 | 5.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,857.0 | 543.5 | 5.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,013.0 | 192.5 | 5.26× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,931.0 | 556.5 | 5.27× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,658.5 | 504.0 | 5.27× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,063.2 | 580.7 | 5.28× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,695.0 | 510.0 | 5.28× faster |
| identity | 2 × 2 | 3,522.7 | 666.6 | 5.28× faster |
| expand dims | 3 elements | 3,638.5 | 688.1 | 5.29× faster |
| Output reuse: log | 8 × 3, float64 | 2,339.8 | 441.3 | 5.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,371.0 | 1,012.0 | 5.31× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,704.0 | 509.0 | 5.31× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,971.5 | 558.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,783.0 | 522.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,498.0 | 468.5 | 5.33× faster |
| zeros like: dtype=bool | 8 elements | 1,079.2 | 202.0 | 5.34× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,939.5 | 550.0 | 5.34× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 2,187.6 | 409.3 | 5.34× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,841.0 | 530.5 | 5.36× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,742.0 | 512.0 | 5.36× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,854.5 | 533.0 | 5.36× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,653.0 | 494.0 | 5.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,726.5 | 507.5 | 5.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,479.0 | 461.0 | 5.38× faster |
| broadcast to | 1,024 elements | 5,462.0 | 1,015.4 | 5.38× faster |
| Output reuse: var | 512 × 3, float64 | 30,920.6 | 5,728.9 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,704.5 | 500.5 | 5.40× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,214.9 | 593.9 | 5.41× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,790.0 | 515.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,711.5 | 500.0 | 5.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,788.0 | 514.0 | 5.42× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,640.5 | 1,038.0 | 5.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,793.5 | 513.5 | 5.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,777.0 | 509.5 | 5.45× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,851.0 | 521.5 | 5.47× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,696.0 | 493.0 | 5.47× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,615.5 | 477.5 | 5.48× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,803.0 | 511.5 | 5.48× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,971.5 | 541.5 | 5.49× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,739.0 | 499.0 | 5.49× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,712.0 | 493.5 | 5.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,293.5 | 235.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,101.5 | 200.0 | 5.51× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,746.5 | 498.0 | 5.52× faster |
| Output reuse: greater equal | 8 × 3, float64 | 2,479.1 | 449.3 | 5.52× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,660.0 | 481.5 | 5.52× faster |
| operator.matmul | 3 elements | 2,661.8 | 481.4 | 5.53× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,674.5 | 483.5 | 5.53× faster |
| Arguments: argsort descending | 512 × 3, float64 | 37,339.7 | 6,735.3 | 5.54× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,132.1 | 1,466.7 | 5.54× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,777.0 | 500.5 | 5.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,101.5 | 917.5 | 5.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,807.5 | 504.5 | 5.56× faster |
| outer | 3 elements | 4,839.5 | 868.3 | 5.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,778.5 | 497.5 | 5.58× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,706.5 | 484.0 | 5.59× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,883.0 | 335.9 | 5.61× faster |
| fabs | 1,024 elements | 5,373.5 | 958.4 | 5.61× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,716.0 | 484.0 | 5.61× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,326.5 | 948.0 | 5.62× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,113.0 | 198.0 | 5.62× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,125.3 | 554.9 | 5.63× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,590.5 | 459.5 | 5.64× faster |
| interp.periodic | 3 elements | 13,263.3 | 2,351.6 | 5.64× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,316.0 | 233.0 | 5.65× faster |
| meshgrid | two 3-element vectors | 27,212.9 | 4,814.5 | 5.65× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,752.5 | 486.5 | 5.66× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,948.0 | 521.0 | 5.66× faster |
| zeros like: dtype=bool | 512 elements | 1,132.4 | 199.7 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,892.5 | 508.5 | 5.69× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,838.0 | 498.5 | 5.69× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,747.5 | 481.0 | 5.71× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,800.2 | 11,829.8 | 5.73× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,761.0 | 479.0 | 5.76× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,957.0 | 513.0 | 5.76× faster |
| Arguments: tobytes order | 512 × 3, float64 | 3,065.1 | 530.7 | 5.78× faster |
| in-place mod | 3 elements | 2,169.5 | 374.5 | 5.79× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,577.0 | 444.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,959.0 | 509.5 | 5.81× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,863.0 | 492.5 | 5.81× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,117.5 | 533.0 | 5.85× faster |
| zeros like: dtype=float | 8 elements | 1,097.8 | 186.8 | 5.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,806.0 | 476.5 | 5.89× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,825.5 | 478.0 | 5.91× faster |
| zeros like: dtype=int | 8 elements | 1,099.2 | 185.9 | 5.91× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 69,366.0 | 11,700.6 | 5.93× faster |
| zeros like: dtype=int | 512 elements | 1,296.1 | 218.1 | 5.94× faster |
| Arguments: unique options | 8 elements | 19,436.7 | 3,263.0 | 5.96× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,877.0 | 481.0 | 5.98× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,869.0 | 479.5 | 5.98× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,216.3 | 535.2 | 6.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,810.0 | 467.5 | 6.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,690.0 | 446.5 | 6.02× faster |
| zeros like: dtype=float | 512 elements | 1,311.7 | 217.3 | 6.04× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,737.0 | 451.0 | 6.07× faster |
| isclose | 1,024 elements | 37,713.4 | 6,202.3 | 6.08× faster |
| around | 3 elements | 1,432.3 | 235.1 | 6.09× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,260.1 | 206.2 | 6.11× faster |
| in-place bitwise xor | 3 elements | 900.0 | 147.0 | 6.12× faster |
| sum | 1,024 elements | 1,835.1 | 298.0 | 6.16× faster |
| 2D vector cross product | pre-existing rows | 457.7 | 73.9 | 6.19× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,773.0 | 446.0 | 6.22× faster |
| in-place right shift | 3 elements | 878.5 | 140.0 | 6.28× faster |
| Arguments: transpose axes | 512 × 3, float64 | 1,880.2 | 298.5 | 6.30× faster |
| nanmin | 1,024 elements, finite/NaN | 12,491.5 | 1,973.6 | 6.33× faster |
| Output reuse: less equal | 8 × 3, float64 | 3,973.6 | 625.1 | 6.36× faster |
| in-place bitwise or | 3 elements | 1,903.0 | 298.0 | 6.39× faster |
| Array protocol: repr | 1,024 int64 elements | 30,269.8 | 4,737.9 | 6.39× faster |
| inner | 3 elements | 1,062.2 | 165.6 | 6.41× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,704.8 | 9,908.5 | 6.43× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,758.5 | 584.5 | 6.43× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,015.5 | 621.0 | 6.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,912.5 | 603.0 | 6.49× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,414.5 | 680.3 | 6.49× faster |
| hstack | 3 elements | 1,239.6 | 189.3 | 6.55× faster |
| Array method: mean | 3 elements | 2,741.5 | 418.2 | 6.56× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,397.8 | 974.9 | 6.56× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,392.6 | 668.1 | 6.57× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,605.4 | 3,573.4 | 6.61× faster |
| Output reuse: left shift | 8 × 3, int64 | 2,375.5 | 358.1 | 6.63× faster |
| random.uniform | 3 elements | 1,618.1 | 242.9 | 6.66× faster |
| allclose | 1,024 elements | 42,031.7 | 6,293.2 | 6.68× faster |
| Array method: all | 3 elements | 1,260.5 | 188.6 | 6.68× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,409.4 | 654.1 | 6.74× faster |
| Arguments: unique equal nan | 8 elements | 9,038.4 | 1,340.0 | 6.75× faster |
| ravel multi index | 1,024 elements | 8,529.4 | 1,252.8 | 6.81× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,497.2 | 2,114.8 | 6.86× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 26,613.0 | 3,876.4 | 6.87× faster |
| ones like | 3 elements | 2,805.1 | 406.2 | 6.91× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 21,876.5 | 3,155.8 | 6.93× faster |
| linspace: dtype=int64 | 8 samples | 5,563.2 | 797.4 | 6.98× faster |
| argmax | 3 elements | 2,154.9 | 308.7 | 6.98× faster |
| ptp | 3 elements | 5,447.7 | 780.2 | 6.98× faster |
| round | 3 elements | 918.9 | 131.1 | 7.01× faster |
| Output reuse: argmin | 8 × 3, float64 | 4,030.2 | 573.7 | 7.02× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,511.2 | 4,611.7 | 7.05× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,916.0 | 409.5 | 7.12× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 71,273.6 | 10,005.1 | 7.12× faster |
| argmin | 3 elements | 2,150.8 | 301.9 | 7.12× faster |
| tile | 1,024 elements | 7,371.7 | 1,027.1 | 7.18× faster |
| sum | 3 elements | 1,577.7 | 219.8 | 7.18× faster |
| Output reuse: ptp | 512 × 3, float64 | 39,494.7 | 5,475.5 | 7.21× faster |
| Arguments: var dtype | 8 × 3, float64 | 12,404.8 | 1,716.2 | 7.23× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,474.5 | 203.5 | 7.25× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,484.1 | 618.2 | 7.25× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,861.0 | 1,624.5 | 7.30× faster |
| integer operator.less equal | 3 elements, int64 | 1,213.0 | 164.7 | 7.36× faster |
| isneginf | 3 elements | 3,419.0 | 463.2 | 7.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,894.0 | 390.5 | 7.41× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,462.4 | 2,737.8 | 7.47× faster |
| prod | 3 elements | 3,525.8 | 471.0 | 7.49× faster |
| zeros like | 1,024 elements | 1,782.8 | 236.9 | 7.53× faster |
| ones | 1,024 elements | 3,846.0 | 507.3 | 7.58× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,826.5 | 371.0 | 7.62× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,439.5 | 320.0 | 7.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,728.0 | 2,062.0 | 7.63× faster |
| cumsum | 3 elements | 3,832.9 | 501.7 | 7.64× faster |
| indices | 2 × 2 | 6,646.2 | 864.3 | 7.69× faster |
| clip | 3 elements | 1,824.8 | 237.1 | 7.70× faster |
| Output reuse: invert | 8 × 3, int64 | 1,334.2 | 171.8 | 7.77× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 352.0 | 7.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,222.0 | 410.5 | 7.85× faster |
| dot | 3 elements | 538.6 | 67.9 | 7.93× faster |
| 3D vector dot product | pre-existing rows | 542.4 | 67.9 | 7.99× faster |
| Output reuse: amin | 512 × 3, float64 | 19,555.1 | 2,445.8 | 8.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,403.0 | 1,926.0 | 8.00× faster |
| 2D vector dot product | pre-existing rows | 542.2 | 67.4 | 8.04× faster |
| Output reuse: all | 512 × 3, float64 | 9,937.8 | 1,234.5 | 8.05× faster |
| diagflat | 32 elements | 11,344.0 | 1,407.4 | 8.06× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,761.4 | 7,646.2 | 8.08× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,223.3 | 7,651.2 | 8.13× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,844.4 | 7,659.3 | 8.20× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,833.5 | 3,251.0 | 8.25× faster |
| diagflat | 3 elements | 9,972.9 | 1,208.0 | 8.26× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,447.1 | 174.8 | 8.28× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,079.8 | 611.9 | 8.30× faster |
| mean function: out | 512 × 4 × 3, float64 | 63,353.2 | 7,598.6 | 8.34× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 2,115.0 | 252.8 | 8.37× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 63,483.8 | 7,587.2 | 8.37× faster |
| Output reuse: isnan | 8 × 3, float64 | 1,613.0 | 191.0 | 8.45× faster |
| determinant | 3 × 3 | 2,230.0 | 263.5 | 8.46× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 1,792.7 | 211.0 | 8.50× faster |
| linalg.det | 3 × 3 | 2,237.3 | 263.3 | 8.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,752.0 | 323.0 | 8.52× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,754.5 | 323.0 | 8.53× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,160.1 | 604.7 | 8.53× faster |
| linspace: dtype=float64 | 8 samples | 4,667.8 | 544.4 | 8.57× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,459.2 | 1,332.4 | 8.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,704.5 | 314.0 | 8.61× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 25,917.0 | 3,000.5 | 8.64× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,719.0 | 314.5 | 8.65× faster |
| unique: return index | 8 elements | 4,841.5 | 555.9 | 8.71× faster |
| mean | 1,024 elements | 6,864.3 | 784.3 | 8.75× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,189.5 | 591.2 | 8.78× faster |
| 2D vector squared length | pre-existing rows | 591.7 | 66.9 | 8.84× faster |
| Output reuse: amax | 512 × 3, float64 | 21,050.6 | 2,371.0 | 8.88× faster |
| Output reuse: prod | 512 × 3, float64 | 9,250.5 | 1,038.9 | 8.90× faster |
| 3D vector squared length | pre-existing rows | 599.9 | 67.1 | 8.94× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,701.5 | 302.0 | 8.95× faster |
| linspace: dtype=bool | 8 samples | 5,102.1 | 563.5 | 9.05× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,196.8 | 572.0 | 9.09× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,783.1 | 195.2 | 9.13× faster |
| Arguments: var correction | 8 × 3, float64 | 15,145.7 | 1,656.6 | 9.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,724.0 | 297.5 | 9.16× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,341.4 | 2,317.4 | 9.21× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,807.0 | 304.5 | 9.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,728.5 | 294.5 | 9.26× faster |
| Output reuse: nanmin | 512 × 3, float64 | 21,903.3 | 2,346.1 | 9.34× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,615.5 | 279.5 | 9.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,954.7 | 2,232.1 | 9.39× faster |
| squared length | 3 elements | 782.7 | 83.3 | 9.40× faster |
| Arguments: index range | 512 × 3, float64 | 100,019.9 | 10,585.1 | 9.45× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 19,638.6 | 2,077.6 | 9.45× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,120.4 | 6,141.0 | 9.46× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,644.0 | 279.0 | 9.48× faster |
| isposinf | 3 elements | 4,368.2 | 460.6 | 9.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 33,267.6 | 3,480.0 | 9.56× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,980.0 | 2,194.1 | 9.56× faster |
| linspace: endpoint=False | 8 samples | 3,866.8 | 401.9 | 9.62× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,481.5 | 6,067.9 | 9.64× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,527.5 | 3,025.0 | 9.76× faster |
| cumprod | 3 elements | 1,790.2 | 181.4 | 9.87× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,878.3 | 6,055.9 | 9.89× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 60,438.5 | 6,035.3 | 10.01× faster |
| linspace: retstep=True | 8 samples | 4,467.4 | 445.8 | 10.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,490.0 | 1,529.0 | 10.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,410.0 | 1,506.0 | 10.23× faster |
| any | 1,024 elements | 5,459.8 | 529.7 | 10.31× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,989.4 | 190.6 | 10.44× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,050.9 | 196.0 | 10.46× faster |
| Arguments: diff order axis | 512 × 3, float64 | 34,182.8 | 3,229.9 | 10.58× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,765.4 | 345.1 | 10.91× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 33,935.3 | 3,090.9 | 10.98× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,769.9 | 342.5 | 11.01× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 30,848.8 | 2,799.6 | 11.02× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,981.9 | 178.7 | 11.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,916.1 | 5,466.4 | 11.14× faster |
| unravel index | 1,024 elements | 22,602.6 | 2,022.5 | 11.18× faster |
| Output reuse: logical and | 8 × 3, float64 | 6,081.1 | 543.3 | 11.19× faster |
| Output reuse: any | 512 × 3, float64 | 8,207.9 | 732.9 | 11.20× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,919.3 | 5,423.9 | 11.23× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,253.1 | 287.2 | 11.33× faster |
| amin | 3 elements | 1,364.3 | 119.9 | 11.38× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,308.4 | 5,531.5 | 11.45× faster |
| nansum | 3 elements, finite/NaN | 9,886.3 | 860.8 | 11.49× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 53,727.3 | 4,660.5 | 11.53× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,757.1 | 5,493.3 | 11.61× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 62,985.8 | 5,403.1 | 11.66× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,246.8 | 191.5 | 11.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,087.0 | 1,276.5 | 11.82× faster |
| roll | 1,024 elements | 16,298.4 | 1,376.5 | 11.84× faster |
| all | 3 elements | 3,306.0 | 278.6 | 11.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,900.4 | 5,461.0 | 11.88× faster |
| Arguments: prod dtype | 512 × 3, float64 | 27,203.5 | 2,272.8 | 11.97× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 45,430.7 | 3,786.4 | 12.00× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 65,129.0 | 5,424.2 | 12.01× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,240.4 | 1,342.8 | 12.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,378.5 | 1,271.5 | 12.09× faster |
| Arguments: var ddof | 512 × 3, float64 | 90,358.6 | 7,466.0 | 12.10× faster |
| any | 3 elements | 5,119.2 | 422.7 | 12.11× faster |
| Output reuse: logical or | 8 × 3, float64 | 6,572.3 | 541.6 | 12.13× faster |
| mean | 3 elements | 5,848.3 | 473.2 | 12.36× faster |
| squared distance | 3 elements | 1,196.0 | 95.5 | 12.52× faster |
| distance | 3 elements | 1,508.0 | 120.3 | 12.54× faster |
| 3D vector length (norm) | pre-existing rows | 1,017.9 | 81.0 | 12.57× faster |
| 3D vector distance | pre-existing rows | 1,518.3 | 120.8 | 12.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,682.0 | 997.0 | 12.72× faster |
| 2D vector distance | pre-existing rows | 1,519.7 | 119.4 | 12.73× faster |
| linalg.norm | 3 elements | 1,006.8 | 79.1 | 12.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,998.5 | 1,020.5 | 12.74× faster |
| Output reuse: all | 8 × 3, float64 | 7,106.1 | 557.7 | 12.74× faster |
| 2D vector length (norm) | pre-existing rows | 1,017.7 | 78.3 | 13.00× faster |
| 2D vector squared distance | pre-existing rows | 976.2 | 75.0 | 13.02× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,695.0 | 974.5 | 13.03× faster |
| 3D vector squared distance | pre-existing rows | 998.6 | 76.3 | 13.09× faster |
| Arguments: interp period | 512 elements | 103,482.7 | 7,820.7 | 13.23× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,609.0 | 945.5 | 13.34× faster |
| unique: axis=0, return counts | 512 × 2 | 196,207.7 | 14,654.6 | 13.39× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,647.5 | 991.0 | 13.77× faster |
| Arguments: searchsorted right | 512 elements | 4,370.5 | 314.6 | 13.89× faster |
| Output reuse: any | 8 × 3, float64 | 8,176.8 | 584.9 | 13.98× faster |
| random.randint | 3 elements | 3,961.1 | 283.3 | 13.98× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,641.5 | 966.5 | 14.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,042.0 | 993.5 | 14.13× faster |
| argwhere | 3 elements | 2,232.0 | 156.9 | 14.23× faster |
| unique: axis=0, return index | 512 × 2 | 205,691.3 | 14,451.5 | 14.23× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 10,369.7 | 727.7 | 14.25× faster |
| roll | 3 elements | 14,805.5 | 1,031.9 | 14.35× faster |
| normalize | 3 elements | 1,847.7 | 128.5 | 14.38× faster |
| Output reuse: nanmax | 8 × 3, float64 | 4,057.5 | 280.0 | 14.49× faster |
| 3D vector normalization | pre-existing rows | 1,734.6 | 118.4 | 14.65× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 325,721.7 | 22,120.7 | 14.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,815.5 | 936.5 | 14.75× faster |
| Output reuse: logical xor | 8 × 3, float64 | 8,201.3 | 549.1 | 14.94× faster |
| Arguments: std dtype | 8 × 3, float64 | 27,030.5 | 1,802.7 | 14.99× faster |
| Arguments: full like shape | 8 × 3, float64 | 5,391.1 | 356.9 | 15.11× faster |
| 2D vector normalization | pre-existing rows | 1,795.9 | 117.8 | 15.25× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 230,266.4 | 15,077.9 | 15.27× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 17,778.0 | 1,157.5 | 15.36× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,598.6 | 166.6 | 15.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,136.5 | 326.5 | 15.73× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,032.0 | 189.3 | 16.02× faster |
| tile | 3 elements | 6,093.1 | 380.0 | 16.03× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,004.5 | 303.0 | 16.52× faster |
| Arguments: ones like shape | 8 × 3, float64 | 5,465.9 | 327.9 | 16.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,364.0 | 731.0 | 16.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,995.0 | 704.0 | 17.04× faster |
| nanmin | 3 elements, finite/NaN | 6,577.6 | 385.1 | 17.08× faster |
| Output reuse: cumprod | 8 × 3, float64 | 7,605.7 | 435.0 | 17.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,181.5 | 692.5 | 17.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,802.0 | 667.5 | 17.68× faster |
| Arguments: index tuple | 512 × 3, float64 | 7,636.9 | 429.9 | 17.76× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 5,805.3 | 325.9 | 17.81× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,160.8 | 845.3 | 17.94× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,508.1 | 580.6 | 18.10× faster |
| unique: return counts | 8 elements | 8,935.5 | 484.2 | 18.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,023.0 | 694.5 | 18.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,212.0 | 704.5 | 18.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,063.0 | 673.0 | 19.41× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,542.0 | 674.5 | 20.08× faster |
| Output reuse: cumsum | 8 × 3, float64 | 8,731.3 | 431.9 | 20.22× faster |
| Array protocol: contains | 3 int64 elements | 1,384.7 | 68.0 | 20.36× faster |
| linspace | 3 elements | 5,673.0 | 271.9 | 20.86× faster |
| nanmax | 3 elements, finite/NaN | 3,894.9 | 184.9 | 21.06× faster |
| Output reuse: add | 8 × 3, float64 | 18,891.2 | 882.4 | 21.41× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,026.5 | 507.0 | 21.75× faster |
| Arguments: clip aliases | 8 × 3, float64 | 9,003.8 | 407.2 | 22.11× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 56,855.8 | 2,507.1 | 22.68× faster |
| Arguments: unique options | 512 elements | 106,815.8 | 4,626.1 | 23.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,572.5 | 496.0 | 23.33× faster |
| Arguments: array split axis | 512 × 3, float64 | 26,085.3 | 1,112.7 | 23.44× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,843.2 | 795.2 | 23.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,952.0 | 460.0 | 23.81× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,715.5 | 473.0 | 24.77× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,764.0 | 504.5 | 25.30× faster |
| Output reuse: sum | 8 × 3, float64 | 7,309.3 | 288.0 | 25.38× faster |
| isclose | 3 elements | 34,346.3 | 1,302.4 | 26.37× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,987.5 | 490.0 | 26.51× faster |
| Arguments: std ddof | 512 × 3, float64 | 190,052.9 | 6,984.5 | 27.21× faster |
| amax | 3 elements | 3,222.3 | 117.5 | 27.42× faster |
| Arguments: var correction | 512 × 3, float64 | 154,984.6 | 5,651.3 | 27.42× faster |
| unique | 3 elements | 8,831.0 | 317.5 | 27.81× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,761.0 | 503.0 | 29.35× faster |
| Output reuse: prod | 8 × 3, float64 | 7,689.0 | 254.5 | 30.21× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,701.5 | 482.5 | 30.47× faster |
| Arguments: std correction | 512 × 3, float64 | 196,500.6 | 6,434.5 | 30.54× faster |
| Output reuse: amin | 8 × 3, float64 | 8,789.5 | 270.6 | 32.48× faster |
| Output reuse: amax | 8 × 3, float64 | 9,105.9 | 273.5 | 33.29× faster |
| std | 3 elements | 13,309.4 | 369.4 | 36.03× faster |
| Output reuse: nanmin | 8 × 3, float64 | 10,647.2 | 277.4 | 38.38× faster |
| Output reuse: mean | 8 × 3, float64 | 14,066.1 | 285.3 | 49.30× faster |
| allclose | 3 elements | 34,380.6 | 671.4 | 51.21× faster |
| unique: axis=0, return index | 8 × 2 | 33,509.0 | 638.2 | 52.51× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,105.1 | 877.4 | 60.53× faster |
| Output reuse: var | 8 × 3, float64 | 35,722.9 | 588.7 | 60.68× faster |
| unique: axis=0, return counts | 8 × 2 | 40,168.5 | 661.2 | 60.75× faster |
| Output reuse: nansum | 8 × 3, float64 | 18,604.9 | 292.1 | 63.69× faster |
| Output reuse: std | 8 × 3, float64 | 42,130.4 | 624.3 | 67.48× faster |
| Arguments: std correction | 8 × 3, float64 | 43,221.9 | 553.2 | 78.13× faster |
| 3D vector cross product | pre-existing rows | 15,344.7 | 127.6 | 120.26× faster |
| Array protocol: repr | 3 int64 elements | 19,270.4 | 104.2 | 184.94× faster |
| cross | 3 elements | 34,322.1 | 127.1 | 270.04× faster |
| coplanar | 4 points | 19,785.3 | 70.2 | 281.84× faster |
| coplanar | 1,024 points | 1,063,915.1 | 2,326.9 | 457.22× faster |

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

# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 12:02 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1855/1997**
Median nvarray vs NumPy: **2.42× faster** · Average nvarray vs NumPy: **4.19× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| rint **NumPy wins** | 1,024 elements | 617.1 | 1,970.7 | 3.19× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 787.5 | 2,493.8 | 3.17× slower |
| floor **NumPy wins** | 1,024 elements | 647.5 | 1,915.3 | 2.96× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 775.3 | 2,238.4 | 2.89× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 785.8 | 2,227.2 | 2.83× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 776.3 | 2,046.0 | 2.64× slower |
| Array method: tolist **NumPy wins** | 3 elements | 125.6 | 314.6 | 2.50× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,404.1 | 3,323.0 | 2.37× slower |
| ceil **NumPy wins** | 1,024 elements | 651.3 | 1,484.1 | 2.28× slower |
| trunc **NumPy wins** | 1,024 elements | 681.8 | 1,444.3 | 2.12× slower |
| fmin.different **NumPy wins** | 1,024 elements | 706.7 | 1,464.9 | 2.07× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,147.0 | 8,454.5 | 2.04× slower |
| fmin **NumPy wins** | 1,024 elements | 753.7 | 1,501.5 | 1.99× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,312.5 | 8,583.5 | 1.99× slower |
| right shift **NumPy wins** | 1,024 elements | 859.4 | 1,705.5 | 1.98× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,276.2 | 12,346.6 | 1.97× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 860.2 | 1,688.5 | 1.96× slower |
| fmax **NumPy wins** | 1,024 elements | 777.2 | 1,502.1 | 1.93× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,864.5 | 8,585.5 | 1.76× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,846.0 | 8,467.5 | 1.75× slower |
| divide **NumPy wins** | 1,024 elements | 1,005.2 | 1,745.0 | 1.74× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,744.6 | 4,762.2 | 1.74× slower |
| true divide **NumPy wins** | 1,024 elements | 1,010.8 | 1,743.4 | 1.72× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,030.5 | 3,366.0 | 1.66× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,728.2 | 2,830.7 | 1.64× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,410.5 | 2,253.1 | 1.60× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,840.8 | 12,484.9 | 1.59× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,428.6 | 2,255.1 | 1.58× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 629.8 | 987.5 | 1.57× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,866.4 | 5,993.0 | 1.55× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,599.3 | 2,457.4 | 1.54× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,134.4 | 4,746.4 | 1.51× slower |
| Array method: max **NumPy wins** | 1,024 elements | 722.5 | 1,089.9 | 1.51× slower |
| Array method: min **NumPy wins** | 1,024 elements | 723.2 | 1,085.1 | 1.50× slower |
| sign **NumPy wins** | 1,024 elements | 1,238.0 | 1,855.4 | 1.50× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,430.0 | 2,113.9 | 1.48× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,199.0 | 6,193.0 | 1.47× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,172.5 | 6,148.5 | 1.47× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,449.4 | 2,113.4 | 1.46× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 824.8 | 1,179.5 | 1.43× slower |
| around **NumPy wins** | 1,024 elements | 1,376.1 | 1,946.7 | 1.41× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 661.9 | 932.4 | 1.41× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 841.5 | 1,181.3 | 1.40× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 689.4 | 967.2 | 1.40× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 1,177.0 | 1,648.0 | 1.40× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,069.1 | 2,888.8 | 1.40× slower |
| minimum **NumPy wins** | 1,024 elements | 764.1 | 1,060.0 | 1.39× slower |
| maximum **NumPy wins** | 1,024 elements | 764.7 | 1,054.6 | 1.38× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,246.0 | 12,688.0 | 1.37× slower |
| not equal **NumPy wins** | 1,024 elements | 547.8 | 750.0 | 1.37× slower |
| round **NumPy wins** | 1,024 elements | 1,379.8 | 1,888.8 | 1.37× slower |
| equal **NumPy wins** | 1,024 elements | 548.8 | 748.1 | 1.36× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,196.5 | 1,589.7 | 1.33× slower |
| arctan **NumPy wins** | 1,024 elements | 6,225.0 | 8,173.2 | 1.31× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,212.8 | 8,087.8 | 1.30× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,729.5 | 6,145.0 | 1.30× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,519.2 | 4,532.4 | 1.29× slower |
| greater **NumPy wins** | 1,024 elements | 543.2 | 691.4 | 1.27× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,592.3 | 4,539.8 | 1.26× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,943.3 | 18,872.5 | 1.26× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,934.0 | 6,203.0 | 1.26× slower |
| Array method: reshape **NumPy wins** | 1,024 elements | 222.8 | 278.9 | 1.25× slower |
| isnan **NumPy wins** | 1,024 elements | 569.0 | 707.6 | 1.24× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,102.5 | 7,572.5 | 1.24× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,106.0 | 7,549.0 | 1.24× slower |
| logical or **NumPy wins** | 1,024 elements | 1,588.2 | 1,945.4 | 1.22× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,913.9 | 10,906.1 | 1.22× slower |
| greater equal **NumPy wins** | 1,024 elements | 551.6 | 671.8 | 1.22× slower |
| less **NumPy wins** | 1,024 elements | 573.1 | 693.6 | 1.21× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,383.5 | 2,835.0 | 1.19× slower |
| isfinite **NumPy wins** | 1,024 elements | 602.5 | 711.3 | 1.18× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,849.0 | 20,929.0 | 1.17× slower |
| less equal **NumPy wins** | 1,024 elements | 573.1 | 667.9 | 1.17× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,986.5 | 20,889.5 | 1.16× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,500.9 | 1,741.7 | 1.16× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,231.4 | 1,426.6 | 1.16× slower |
| sqrt out **NumPy wins** | 512 elements | 782.6 | 905.8 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,537.0 | 21,386.5 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,605.0 | 21,441.0 | 1.15× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,620.8 | 1,859.3 | 1.15× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,597.0 | 5,259.0 | 1.14× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 843.7 | 964.0 | 1.14× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 846.5 | 967.0 | 1.14× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 25,117.8 | 28,691.1 | 1.14× slower |
| isinf **NumPy wins** | 1,024 elements | 592.2 | 676.0 | 1.14× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,458.6 | 2,797.3 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,775.5 | 19,067.0 | 1.14× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,664.5 | 25,714.2 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,848.0 | 19,047.0 | 1.13× slower |
| vecdot **NumPy wins** | 1,024 elements | 827.1 | 930.7 | 1.13× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 596.6 | 667.1 | 1.12× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,752.0 | 5,312.5 | 1.12× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 841.3 | 940.5 | 1.12× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, contiguous | 4,947.0 | 5,515.5 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,962.5 | 18,895.0 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,000.0 | 18,882.5 | 1.11× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,085.5 | 21,144.0 | 1.11× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,803.5 | 5,313.5 | 1.11× slower |
| Array method: tobytes **NumPy wins** | 3 elements | 107.4 | 118.4 | 1.10× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,116.0 | 21,071.5 | 1.10× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,891.5 | 5,368.0 | 1.10× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,085.6 | 69,192.2 | 1.10× slower |
| left shift **NumPy wins** | 1,024 elements | 734.1 | 804.8 | 1.10× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 935.5 | 1,024.5 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,788.0 | 21,488.0 | 1.09× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,595.5 | 20,107.0 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,825.5 | 21,406.0 | 1.08× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,651.2 | 14,724.9 | 1.08× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,727.5 | 20,095.5 | 1.07× slower |
| 2D arcsin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 933.5 | 1,000.5 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,942.0 | 19,155.5 | 1.07× slower |
| logical and **NumPy wins** | 1,024 elements | 1,617.5 | 1,722.6 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,005.5 | 19,133.0 | 1.06× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 627.4 | 666.4 | 1.06× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,143.5 | 12,865.7 | 1.06× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 65,342.9 | 68,934.7 | 1.05× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,584.0 | 10,087.9 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.4 | 87.7 | 1.05× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, reversed | 5,327.5 | 5,579.5 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 82.6 | 86.3 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 82.4 | 85.9 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 84.7 | 87.8 | 1.04× slower |
| argmax **NumPy wins** | 1,024 elements | 1,131.4 | 1,170.8 | 1.03× slower |
| argmin **NumPy wins** | 1,024 elements | 1,131.0 | 1,170.3 | 1.03× slower |
| pow **NumPy wins** | 1,024 elements | 16,754.8 | 17,324.1 | 1.03× slower |
| power **NumPy wins** | 1,024 elements | 16,767.8 | 17,332.7 | 1.03× slower |
| 2D logical or with broadcast output **NumPy wins** | 512 × 3, int64/int64, contiguous | 3,750.0 | 3,869.5 | 1.03× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,344.5 | 18,896.5 | 1.03× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,343.5 | 18,859.5 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,207.5 | 5,348.0 | 1.03× slower |
| divmod **NumPy wins** | 1,024 elements | 10,191.2 | 10,434.8 | 1.02× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 780.4 | 797.3 | 1.02× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 658.6 | 668.0 | 1.01× slower |
| logical not **NumPy wins** | 1,024 elements | 1,085.8 | 1,101.2 | 1.01× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 658.3 | 665.8 | 1.01× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 21,999.0 | 22,150.5 | 1.01× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,288.0 | 5,319.5 | 1.01× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,320.0 | 5,338.5 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.9 | 47.0 | 1.00× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,353.0 | 5,359.5 | 1.00× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 669.1 | 669.2 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 47.1 | 47.1 | same speed |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,046.0 | 69,012.1 | 1.00× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,687.0 | 21,531.0 | 1.01× faster |
| integer less | 1,024 elements, int64 | 681.8 | 668.3 | 1.02× faster |
| unique | 1,024 elements | 10,062.9 | 9,747.2 | 1.03× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,119.6 | 1,082.9 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,867.6 | 60,442.4 | 1.04× faster |
| Output reuse: log | 512 × 3, float64 | 8,856.1 | 8,509.2 | 1.04× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,842.5 | 3,687.5 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,179.5 | 16,465.0 | 1.04× faster |
| integer maximum | 1,024 elements, int64 | 706.2 | 676.6 | 1.04× faster |
| integer operator.equal | 1,024 elements, int64 | 689.3 | 659.9 | 1.04× faster |
| integer mod | 1,024 elements, int64 | 8,494.3 | 8,106.0 | 1.05× faster |
| integer remainder | 1,024 elements, int64 | 8,496.2 | 8,106.8 | 1.05× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,492.4 | 8,097.0 | 1.05× faster |
| log | 1,024 elements | 6,092.0 | 5,785.1 | 1.05× faster |
| integer minimum | 1,024 elements, int64 | 723.8 | 687.1 | 1.05× faster |
| normalize | 1,024 elements | 2,642.7 | 2,488.5 | 1.06× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,249.0 | 4,938.5 | 1.06× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,105.0 | 1,035.0 | 1.07× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 888.0 | 831.5 | 1.07× faster |
| in-place mod | 1,024 elements | 9,032.0 | 8,455.5 | 1.07× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,707.0 | 16,536.5 | 1.07× faster |
| Output reuse: arctan | 8 × 3, float64 | 514.0 | 478.7 | 1.07× faster |
| power | 3 elements | 410.2 | 381.5 | 1.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,356.0 | 4,977.5 | 1.08× faster |
| integer operator.not equal | 1,024 elements, int64 | 710.2 | 659.3 | 1.08× faster |
| pow | 3 elements | 411.1 | 381.6 | 1.08× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,096.3 | 1,017.5 | 1.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,343.5 | 4,925.0 | 1.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,548.0 | 3,257.0 | 1.09× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 7,877.0 | 7,224.5 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,822.7 | 64,879.6 | 1.09× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 938.0 | 856.0 | 1.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,415.5 | 4,937.0 | 1.10× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,599.2 | 3,281.0 | 1.10× faster |
| linalg.norm | 1,024 elements | 1,188.1 | 1,082.5 | 1.10× faster |
| Output reuse: greater equal | 512 × 3, float64 | 847.1 | 770.8 | 1.10× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 888.5 | 808.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 287.2 | 261.1 | 1.10× faster |
| Output reuse: arcsin | 8 × 3, float64 | 526.1 | 476.3 | 1.10× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,925.0 | 22,479.5 | 1.11× faster |
| Array method: transpose | 1,024 elements | 235.2 | 212.0 | 1.11× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,441.0 | 2,187.8 | 1.12× faster |
| log1p | 1,024 elements | 8,370.4 | 7,499.4 | 1.12× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,253.8 | 1,122.5 | 1.12× faster |
| Output reuse: square | 512 × 3, float64 | 774.5 | 692.6 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 139.8 | 124.5 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 135.7 | 120.6 | 1.13× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.1 | 123.6 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 174.7 | 154.9 | 1.13× faster |
| square | 1,024 elements | 628.4 | 556.7 | 1.13× faster |
| remainder | 1,024 elements | 8,159.0 | 7,226.6 | 1.13× faster |
| mod | 1,024 elements | 8,156.2 | 7,223.5 | 1.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,245.5 | 7,301.0 | 1.13× faster |
| bincount | 1,024 elements | 1,273.5 | 1,124.3 | 1.13× faster |
| ptp | 1,024 elements | 2,459.4 | 2,171.1 | 1.13× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,064.3 | 15,936.9 | 1.13× faster |
| arctan2 | 1,024 elements | 16,701.5 | 14,714.0 | 1.14× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,017.5 | 894.0 | 1.14× faster |
| remainder | 3 elements | 389.2 | 341.2 | 1.14× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,383.2 | 2,088.5 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 138.4 | 121.1 | 1.14× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,228.5 | 22,070.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 140.5 | 122.9 | 1.14× faster |
| mod | 3 elements | 394.9 | 345.1 | 1.14× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,038.5 | 907.5 | 1.14× faster |
| integer operator.less | 1,024 elements, int64 | 758.6 | 660.8 | 1.15× faster |
| integer operator.greater | 1,024 elements, int64 | 760.4 | 661.4 | 1.15× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 973.0 | 843.5 | 1.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 763.5 | 661.1 | 1.15× faster |
| Output reuse: signbit | 512 × 3, float64 | 608.8 | 526.4 | 1.16× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,092.5 | 18,229.5 | 1.16× faster |
| log2 | 1,024 elements | 7,410.7 | 6,404.6 | 1.16× faster |
| Array method: transpose | 3 elements | 240.8 | 208.1 | 1.16× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,720.0 | 3,207.0 | 1.16× faster |
| Array method: astype | 1,024 elements | 891.4 | 768.3 | 1.16× faster |
| integer operator.greater equal | 1,024 elements, int64 | 767.6 | 660.2 | 1.16× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,384.1 | 15,753.1 | 1.17× faster |
| Output reuse: degrees | 8 × 3, float64 | 411.1 | 351.8 | 1.17× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,514.1 | 2,144.2 | 1.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,562.0 | 3,889.0 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,678.5 | 3,132.5 | 1.17× faster |
| Output reuse: log1p | 8 × 3, float64 | 572.2 | 486.9 | 1.18× faster |
| floor divide | 1,024 elements | 9,074.0 | 7,685.0 | 1.18× faster |
| float64 | scalar 1,024 | 131.5 | 111.3 | 1.18× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,790.3 | 9,128.8 | 1.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,817.4 | 10,836.1 | 1.18× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,157.0 | 2,667.0 | 1.18× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,757.9 | 69,043.4 | 1.18× faster |
| Output reuse: log | 8 × 3, float64 | 534.3 | 450.6 | 1.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,725.5 | 3,140.5 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,692.5 | 18,279.0 | 1.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,613.0 | 3,032.5 | 1.19× faster |
| trunc | 3 elements | 374.8 | 313.9 | 1.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,695.5 | 3,094.5 | 1.19× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,966.0 | 14,181.0 | 1.20× faster |
| Output reuse: trunc | 8 × 3, float64 | 394.3 | 328.6 | 1.20× faster |
| square | 3 elements | 369.5 | 307.1 | 1.20× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,182.2 | 1,795.4 | 1.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,729.5 | 2,244.5 | 1.22× faster |
| floor divide | 3 elements | 391.7 | 322.0 | 1.22× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,160.3 | 16,519.8 | 1.22× faster |
| exp | 1,024 elements | 6,043.4 | 4,945.6 | 1.22× faster |
| operator.divmod | 1,024 elements | 10,259.8 | 8,390.3 | 1.22× faster |
| integer divmod | 1,024 elements, int64 | 10,224.4 | 8,357.0 | 1.22× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,420.7 | 1,160.3 | 1.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,852.0 | 3,134.0 | 1.23× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,419.5 | 14,124.5 | 1.23× faster |
| Output reuse: square | 8 × 3, float64 | 385.1 | 312.2 | 1.23× faster |
| Array method: tobytes | 1,024 elements | 270.7 | 218.9 | 1.24× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,438.6 | 1,159.6 | 1.24× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,587.5 | 2,887.5 | 1.24× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,444.2 | 10,000.9 | 1.24× faster |
| Output reuse: log2 | 8 × 3, float64 | 559.7 | 449.0 | 1.25× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,519.5 | 2,820.5 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,293.0 | 1,034.5 | 1.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,620.0 | 2,887.5 | 1.25× faster |
| Output reuse: exp | 8 × 3, float64 | 521.5 | 415.0 | 1.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,344.5 | 5,037.5 | 1.26× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,004.9 | 51,604.5 | 1.26× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 511.4 | 405.6 | 1.26× faster |
| Arguments: bincount weights | 512 elements | 1,039.9 | 821.9 | 1.27× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,357.5 | 1,072.9 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,379.0 | 5,030.0 | 1.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,789.5 | 2,197.0 | 1.27× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,276.3 | 1,790.8 | 1.27× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,232.5 | 969.5 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,568.5 | 9,877.5 | 1.27× faster |
| Array method: tolist | 1,024 elements | 16,174.6 | 12,690.6 | 1.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,376.0 | 4,978.5 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,413.5 | 5,000.5 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,530.0 | 9,741.4 | 1.29× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,428.9 | 45,352.8 | 1.29× faster |
| arccos | 1,024 elements | 6,435.5 | 4,990.0 | 1.29× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,973.2 | 2,303.2 | 1.29× faster |
| Output reuse: exp | 512 × 3, float64 | 8,651.1 | 6,687.0 | 1.29× faster |
| Output reuse: log10 | 8 × 3, float64 | 615.0 | 474.5 | 1.30× faster |
| count nonzero | 1,024 elements | 792.2 | 611.2 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,854.0 | 2,957.5 | 1.30× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,570.0 | 16,515.5 | 1.31× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,459.5 | 16,406.0 | 1.31× faster |
| Output reuse: expm1 | 8 × 3, float64 | 554.8 | 423.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,115.0 | 6,132.0 | 1.32× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,398.0 | 2,565.5 | 1.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,662.5 | 1,252.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,323.0 | 994.5 | 1.33× faster |
| integer absolute | 1,024 elements, int64 | 598.6 | 448.5 | 1.33× faster |
| bitwise and | 1,024 elements | 725.9 | 543.5 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,251.0 | 6,158.5 | 1.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,127.0 | 15,713.0 | 1.34× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,895.5 | 14,776.0 | 1.35× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,969.5 | 2,943.5 | 1.35× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,828.8 | 1,350.7 | 1.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,537.5 | 2,604.0 | 1.36× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.6 | 277.5 | 1.36× faster |
| Output reuse: divide | 512 × 3, float64 | 1,473.6 | 1,080.0 | 1.36× faster |
| Array method: all | 1,024 elements | 1,270.4 | 929.0 | 1.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,708.0 | 15,124.0 | 1.37× faster |
| Output reuse: power | 8 × 3, float64 | 1,065.1 | 777.6 | 1.37× faster |
| signbit | 1,024 elements | 539.4 | 393.7 | 1.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,921.5 | 15,205.5 | 1.38× faster |
| random.randint | 1,024 elements | 11,372.0 | 8,255.5 | 1.38× faster |
| expm1 | 1,024 elements | 7,457.7 | 5,407.4 | 1.38× faster |
| squeeze | 1 × 3 | 279.7 | 202.8 | 1.38× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,718.5 | 6,317.5 | 1.38× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,785.0 | 6,348.0 | 1.38× faster |
| hypot | 1,024 elements | 9,234.9 | 6,660.5 | 1.39× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,081.0 | 778.6 | 1.39× faster |
| Arguments: take clip | 512 × 3, float64 | 2,471.8 | 1,780.3 | 1.39× faster |
| integer abs | 1,024 elements, int64 | 622.5 | 448.3 | 1.39× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,437.5 | 1,035.1 | 1.39× faster |
| Array method: ravel | 1,024 elements | 137.9 | 99.1 | 1.39× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,607.0 | 14,083.0 | 1.39× faster |
| Array method: ravel | 3 elements | 138.1 | 99.0 | 1.39× faster |
| integer floor divide | 1,024 elements, int64 | 8,303.8 | 5,950.7 | 1.40× faster |
| Output reuse: tan | 512 × 3, float64 | 11,259.3 | 8,067.6 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,545.0 | 15,419.5 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,203.5 | 5,869.0 | 1.40× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,473.0 | 1,049.5 | 1.40× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,500.3 | 1,068.0 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 19,669.5 | 13,970.5 | 1.41× faster |
| operator.floordiv | 1,024 elements | 8,366.2 | 5,937.7 | 1.41× faster |
| integer multiply | 1,024 elements, int64 | 755.1 | 535.3 | 1.41× faster |
| random.seed | seed value | 1,380.8 | 977.1 | 1.41× faster |
| log10 | 1,024 elements | 9,391.3 | 6,622.2 | 1.42× faster |
| Output reuse: sin | 512 × 3, float64 | 10,342.5 | 7,289.5 | 1.42× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,755.5 | 19,562.0 | 1.42× faster |
| Array method: prod | 1,024 elements | 1,707.8 | 1,203.1 | 1.42× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,535.5 | 2,484.5 | 1.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,961.0 | 2,783.5 | 1.42× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,206.4 | 844.1 | 1.43× faster |
| subtract | 1,024 elements | 858.1 | 598.9 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,035.5 | 2,116.0 | 1.43× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,214.7 | 846.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,369.5 | 5,827.5 | 1.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,235.5 | 2,947.5 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,456.5 | 3,094.5 | 1.44× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,610.1 | 8,055.9 | 1.44× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,242.5 | 19,552.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,048.5 | 2,107.0 | 1.45× faster |
| Arguments: astype dtype | 8 × 3, float64 | 388.6 | 268.0 | 1.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,670.5 | 2,523.0 | 1.45× faster |
| take | 1,024 elements | 2,273.3 | 1,561.1 | 1.46× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,019.4 | 698.6 | 1.46× faster |
| Arguments: take clip | 8 × 3, float64 | 994.1 | 680.7 | 1.46× faster |
| float64 | scalar 3 | 132.0 | 90.1 | 1.47× faster |
| amin | 1,024 elements | 1,514.9 | 1,033.9 | 1.47× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,444.5 | 985.5 | 1.47× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,364.5 | 14,567.5 | 1.47× faster |
| amax | 1,024 elements | 1,519.3 | 1,035.9 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,783.0 | 3,259.5 | 1.47× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,470.0 | 3,046.0 | 1.47× faster |
| integer negative | 1,024 elements, int64 | 544.8 | 370.2 | 1.47× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 548.4 | 372.6 | 1.47× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,120.0 | 2,798.0 | 1.47× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,678.0 | 9,285.9 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,618.0 | 3,132.5 | 1.47× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,900.5 | 14,136.0 | 1.48× faster |
| interp | 1,024 elements | 7,359.9 | 4,973.9 | 1.48× faster |
| Output reuse: floor divide | 8 × 3, float64 | 860.8 | 581.6 | 1.48× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,444.5 | 3,002.0 | 1.48× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,247.0 | 841.0 | 1.48× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 800.2 | 539.4 | 1.48× faster |
| integer subtract | 1,024 elements, int64 | 653.2 | 439.9 | 1.48× faster |
| multiply | 1,024 elements | 845.6 | 569.4 | 1.49× faster |
| Arguments: take wrap | 8 × 3, float64 | 987.6 | 664.2 | 1.49× faster |
| frombuffer.writable | 1,024 elements | 247.7 | 166.3 | 1.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,824.0 | 11,954.0 | 1.49× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,061.4 | 16,782.2 | 1.49× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,618.5 | 3,089.5 | 1.49× faster |
| sin | 1,024 elements | 6,892.4 | 4,597.5 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,808.0 | 4,530.5 | 1.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,291.0 | 11,498.5 | 1.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,166.6 | 16,733.3 | 1.50× faster |
| atleast 1d | 1,024 elements | 246.6 | 163.8 | 1.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,108.0 | 12,025.5 | 1.51× faster |
| iterable | 1,024 elements | 124.7 | 82.6 | 1.51× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,806.0 | 4,508.0 | 1.51× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,835.5 | 2,536.0 | 1.51× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,364.5 | 902.0 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,265.6 | 3,471.7 | 1.52× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,462.0 | 963.5 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,758.0 | 14,336.0 | 1.52× faster |
| atleast 1d | 3 elements | 248.4 | 163.4 | 1.52× faster |
| iterable | 3 elements | 125.8 | 82.7 | 1.52× faster |
| concatenate | 3 elements | 578.9 | 380.5 | 1.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,559.5 | 11,533.5 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,881.0 | 3,205.5 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,775.5 | 2,478.5 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,809.5 | 3,154.0 | 1.52× faster |
| integer operator.absolute | 1,024 elements, int64 | 672.9 | 441.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,931.0 | 2,574.5 | 1.53× faster |
| Arguments: fromiter count | 512 Python integers | 10,366.2 | 6,785.3 | 1.53× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,411.0 | 922.5 | 1.53× faster |
| frombuffer.writable | 3 elements | 251.5 | 164.3 | 1.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,863.5 | 4,483.0 | 1.53× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,430.5 | 934.0 | 1.53× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 942.5 | 615.0 | 1.53× faster |
| Arguments: astype copy | 512 × 3, float64 | 180.5 | 117.5 | 1.54× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 995.5 | 647.9 | 1.54× faster |
| fromiter | 1,024 elements | 20,000.0 | 13,015.8 | 1.54× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 50,728.8 | 32,956.2 | 1.54× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,509.5 | 13,968.5 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,266.5 | 11,818.0 | 1.55× faster |
| Output reuse: abs | 512 × 3, float64 | 766.1 | 495.6 | 1.55× faster |
| integer divide | 1,024 elements, int64 | 2,405.2 | 1,552.5 | 1.55× faster |
| Arguments: astype copy | 8 × 3, float64 | 180.4 | 116.3 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,437.0 | 926.0 | 1.55× faster |
| tan | 1,024 elements | 8,102.8 | 5,215.5 | 1.55× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,027.5 | 13,503.0 | 1.56× faster |
| Output reuse: invert | 512 × 3, int64 | 707.9 | 454.4 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,895.5 | 12,121.5 | 1.56× faster |
| Output reuse: negative | 512 × 3, float64 | 715.1 | 458.7 | 1.56× faster |
| Output reuse: sinh | 8 × 3, float64 | 734.7 | 471.1 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,506.5 | 2,888.5 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,345.0 | 861.5 | 1.56× faster |
| sin out | 512 elements | 4,069.1 | 2,599.4 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,144.5 | 12,213.5 | 1.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,007.5 | 2,556.5 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,501.5 | 11,801.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,449.5 | 924.5 | 1.57× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 828.3 | 527.7 | 1.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,606.0 | 1,022.5 | 1.57× faster |
| concatenate | 1,024 elements | 1,056.1 | 670.3 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,441.5 | 912.5 | 1.58× faster |
| Output reuse: remainder | 8 × 3, float64 | 839.1 | 530.4 | 1.58× faster |
| Output reuse: add | 512 × 3, float64 | 1,005.0 | 634.7 | 1.58× faster |
| Arguments: transpose axes | 512 × 3, float64 | 479.7 | 302.8 | 1.58× faster |
| flip | 3 elements | 413.0 | 260.5 | 1.59× faster |
| clip | 1,024 elements | 2,344.7 | 1,476.5 | 1.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,650.5 | 4,813.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,589.5 | 2,882.0 | 1.59× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,113.0 | 698.5 | 1.59× faster |
| Output reuse: cos | 512 × 3, float64 | 10,692.7 | 6,708.2 | 1.59× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,548.0 | 970.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,132.0 | 2,589.0 | 1.60× faster |
| flip | 1,024 elements | 415.5 | 260.3 | 1.60× faster |
| integer true divide | 1,024 elements, int64 | 2,476.2 | 1,551.2 | 1.60× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,559.0 | 976.5 | 1.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,501.5 | 2,818.5 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,496.5 | 2,811.5 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,264.5 | 789.5 | 1.60× faster |
| Output reuse: logical not | 8 × 3, float64 | 408.6 | 254.9 | 1.60× faster |
| Arguments: transpose axes | 8 × 3, float64 | 480.6 | 299.1 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,470.5 | 2,781.0 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 391.6 | 243.6 | 1.61× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 784.0 | 487.5 | 1.61× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,861.0 | 16,071.5 | 1.61× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,325.1 | 2,065.8 | 1.61× faster |
| nvarray | 3 elements | 168.9 | 104.6 | 1.61× faster |
| integer add | 1,024 elements, int64 | 713.5 | 441.0 | 1.62× faster |
| add | 1,024 elements | 848.8 | 524.1 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,247.5 | 769.5 | 1.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,824.5 | 4,824.0 | 1.62× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,044.9 | 3,108.8 | 1.62× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,108.0 | 679.5 | 1.63× faster |
| in-place right shift | 1,024 elements | 1,308.5 | 802.0 | 1.63× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,045.0 | 16,546.5 | 1.63× faster |
| var | 1,024 elements | 10,252.9 | 6,270.8 | 1.64× faster |
| empty | 3 elements | 167.1 | 102.1 | 1.64× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,228.5 | 750.0 | 1.64× faster |
| diagonal | 32 × 32 | 614.7 | 374.9 | 1.64× faster |
| integer operator.multiply | 1,024 elements, int64 | 864.1 | 525.6 | 1.64× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,695.9 | 2,853.2 | 1.65× faster |
| array equal | 1,024 elements | 1,628.4 | 985.4 | 1.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,162.5 | 14,619.5 | 1.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 23,377.5 | 14,124.0 | 1.66× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 990.5 | 598.0 | 1.66× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,233.6 | 1,345.5 | 1.66× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,557.2 | 1,540.0 | 1.66× faster |
| zeros | 1,024 elements | 338.6 | 203.9 | 1.66× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,081.5 | 3,660.0 | 1.66× faster |
| negative | 1,024 elements | 594.4 | 357.6 | 1.66× faster |
| Array method: reshape | 3 elements | 230.6 | 138.7 | 1.66× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,227.5 | 737.5 | 1.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 23,947.5 | 14,366.0 | 1.67× faster |
| in-place power | 1,024 elements | 783.5 | 468.5 | 1.67× faster |
| in-place floor divide | 1,024 elements | 1,981.0 | 1,184.5 | 1.67× faster |
| bitwise or | 1,024 elements | 721.1 | 431.1 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,363.5 | 813.0 | 1.68× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,543.0 | 919.5 | 1.68× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,223.0 | 728.0 | 1.68× faster |
| Arguments: fromiter count | 8 Python integers | 720.6 | 428.6 | 1.68× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,568.0 | 932.5 | 1.68× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,593.5 | 945.5 | 1.69× faster |
| frombuffer | 1,024 elements | 275.6 | 163.5 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,552.5 | 920.0 | 1.69× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,787.8 | 2,243.1 | 1.69× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 438.5 | 259.5 | 1.69× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 421.0 | 248.0 | 1.70× faster |
| where(condition): 1d | 8 elements | 398.6 | 234.8 | 1.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,876.5 | 14,634.5 | 1.70× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,115.0 | 15,359.0 | 1.70× faster |
| indices | 32 × 32 | 3,213.3 | 1,889.3 | 1.70× faster |
| copysign | 3 elements | 397.2 | 233.5 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,290.0 | 3,692.0 | 1.70× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,538.5 | 902.5 | 1.70× faster |
| ndim | 1,024 elements | 180.4 | 105.7 | 1.71× faster |
| frombuffer | 3 elements | 276.9 | 162.1 | 1.71× faster |
| ndim | 3 elements | 180.4 | 105.6 | 1.71× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,019.7 | 596.4 | 1.71× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,088.3 | 636.0 | 1.71× faster |
| Output reuse: stack | 512 × 3, float64 | 7,079.5 | 4,135.4 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,266.0 | 738.5 | 1.71× faster |
| add | 3 elements | 369.8 | 215.7 | 1.71× faster |
| fromiter | 3 elements | 535.0 | 311.8 | 1.72× faster |
| var | 3 elements | 8,641.8 | 5,029.7 | 1.72× faster |
| Output reuse: take | 8 × 3, float64 | 1,506.0 | 875.3 | 1.72× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,530.0 | 15,934.0 | 1.73× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,244.0 | 720.0 | 1.73× faster |
| interp.periodic | 1,024 elements | 38,061.8 | 22,018.2 | 1.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,522.0 | 2,615.5 | 1.73× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,294.0 | 747.5 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,302.0 | 2,485.0 | 1.73× faster |
| subtract | 3 elements | 368.6 | 212.9 | 1.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,065.5 | 12,740.5 | 1.73× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,298.0 | 747.5 | 1.74× faster |
| multiply | 3 elements | 369.0 | 212.5 | 1.74× faster |
| zeros | 3 elements | 181.9 | 104.7 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,206.0 | 1,845.0 | 1.74× faster |
| diagonal | 1 × 3 | 618.3 | 355.3 | 1.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,116.0 | 2,364.0 | 1.74× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,254.0 | 720.0 | 1.74× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,256.0 | 721.0 | 1.74× faster |
| array equiv | 1,024 elements | 1,908.1 | 1,093.8 | 1.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,097.0 | 1,774.5 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,148.5 | 4,666.5 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 418.5 | 239.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,736.0 | 4,988.0 | 1.75× faster |
| empty like | 3 elements | 280.7 | 160.0 | 1.75× faster |
| Array method: copy | 1,024 elements | 457.4 | 260.6 | 1.76× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,594.0 | 906.0 | 1.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,378.0 | 12,683.0 | 1.76× faster |
| Arguments: bincount weights | 8 elements | 503.4 | 285.3 | 1.76× faster |
| fabs | 3 elements | 359.7 | 203.5 | 1.77× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,651.5 | 4,894.5 | 1.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,091.0 | 13,061.5 | 1.77× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 430.5 | 243.5 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,224.5 | 4,650.5 | 1.77× faster |
| Arguments: tobytes order | 512 × 3, float64 | 946.2 | 533.4 | 1.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,782.5 | 10,014.5 | 1.78× faster |
| Output reuse: radians | 8 × 3, float64 | 413.8 | 232.9 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,017.0 | 2,821.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,080.5 | 2,853.5 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,278.5 | 718.0 | 1.78× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,877.0 | 2,176.5 | 1.78× faster |
| Output reuse: arccos | 8 × 3, float64 | 529.8 | 297.3 | 1.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,291.0 | 13,065.5 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,331.5 | 743.5 | 1.79× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,329.0 | 742.0 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,627.5 | 10,390.0 | 1.79× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,052.0 | 2,817.0 | 1.79× faster |
| fmax | 3 elements | 434.6 | 242.2 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,934.5 | 9,975.5 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,369.0 | 11,885.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,117.0 | 3,397.5 | 1.80× faster |
| fmin | 3 elements | 428.9 | 238.2 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,275.0 | 707.5 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,539.5 | 10,283.0 | 1.80× faster |
| operator.xor | 1,024 elements | 722.6 | 400.1 | 1.81× faster |
| cos | 1,024 elements | 7,658.2 | 4,238.7 | 1.81× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,170.4 | 1,754.0 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,203.0 | 665.5 | 1.81× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,343.5 | 743.0 | 1.81× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,927.0 | 2,170.5 | 1.81× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,170.5 | 1,198.5 | 1.81× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 431.5 | 238.0 | 1.81× faster |
| array | 3 elements | 340.0 | 187.4 | 1.81× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 438.1 | 241.4 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,225.0 | 2,323.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,649.5 | 906.0 | 1.82× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,447.5 | 794.0 | 1.82× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,825.5 | 1,000.5 | 1.82× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,182.0 | 1,195.5 | 1.83× faster |
| Arguments: empty like shape | 512 × 3, float64 | 441.9 | 241.9 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,282.0 | 699.0 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,175.0 | 640.5 | 1.83× faster |
| size | 1,024 elements | 219.6 | 119.7 | 1.83× faster |
| Array protocol: unpickle | 3 int64 elements | 2,896.6 | 1,577.7 | 1.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,709.0 | 2,564.5 | 1.84× faster |
| expm1 | 3 elements | 376.4 | 204.9 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,069.0 | 2,758.5 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,354.5 | 3,457.5 | 1.84× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,105.0 | 600.5 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,727.5 | 11,794.0 | 1.84× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 453.2 | 245.8 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,295.0 | 1,784.0 | 1.85× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,360.5 | 736.5 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,280.5 | 11,518.5 | 1.85× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,004.5 | 2,163.0 | 1.85× faster |
| sinh | 1,024 elements | 13,931.4 | 7,512.5 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,323.5 | 1,790.5 | 1.86× faster |
| integer operator.negative | 1,024 elements, int64 | 668.1 | 359.8 | 1.86× faster |
| Array method: copy | 3 elements | 242.0 | 130.3 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,354.0 | 729.0 | 1.86× faster |
| atleast 2d | 1,024 elements | 472.8 | 254.5 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,436.0 | 2,387.5 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,676.0 | 2,515.5 | 1.86× faster |
| Output reuse: tan | 8 × 3, float64 | 545.4 | 293.0 | 1.86× faster |
| bincount | 3 elements | 354.0 | 190.0 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,224.0 | 2,267.0 | 1.86× faster |
| atleast 2d | 3 elements | 474.7 | 254.7 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,809.0 | 2,041.0 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,478.0 | 2,935.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,682.0 | 2,508.5 | 1.87× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,067.5 | 571.5 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,366.5 | 11,436.5 | 1.87× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,965.5 | 1,051.5 | 1.87× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 447.0 | 239.0 | 1.87× faster |
| size | 3 elements | 221.8 | 118.5 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,338.0 | 714.5 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,340.0 | 715.0 | 1.87× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 744.8 | 397.0 | 1.88× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,812.5 | 1,497.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,762.0 | 2,534.5 | 1.88× faster |
| integer operator.subtract | 1,024 elements, int64 | 767.0 | 408.2 | 1.88× faster |
| Array method: flatten | 3 elements | 246.4 | 131.1 | 1.88× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,031.0 | 2,674.5 | 1.88× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,247.0 | 662.0 | 1.88× faster |
| bitwise xor | 1,024 elements | 711.6 | 377.4 | 1.89× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,214.5 | 2,233.0 | 1.89× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,725.5 | 1,443.5 | 1.89× faster |
| where | 1,024 elements | 1,762.2 | 933.1 | 1.89× faster |
| minimum | 3 elements | 383.0 | 202.8 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,334.5 | 705.5 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,324.5 | 700.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,360.0 | 2,303.0 | 1.89× faster |
| arctan | 3 elements | 375.2 | 198.1 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,894.0 | 1,000.0 | 1.89× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 759.5 | 401.0 | 1.89× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,043.5 | 2,134.5 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,903.0 | 1,004.0 | 1.90× faster |
| log | 3 elements | 373.9 | 197.2 | 1.90× faster |
| Output reuse: sign | 8 × 3, float64 | 403.8 | 212.9 | 1.90× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,147.0 | 604.5 | 1.90× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,380.0 | 2,306.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,331.5 | 700.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,107.0 | 1,633.0 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,533.0 | 805.5 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,423.5 | 2,323.5 | 1.90× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,070.5 | 562.0 | 1.90× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 753.2 | 395.4 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,550.0 | 2,909.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,940.0 | 3,637.5 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,486.0 | 2,349.5 | 1.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,136.0 | 2,685.0 | 1.91× faster |
| arcsin | 3 elements | 375.1 | 196.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,027.0 | 2,626.5 | 1.91× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,781.0 | 21,305.5 | 1.91× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,678.5 | 2,966.0 | 1.91× faster |
| empty | 1,024 elements | 228.4 | 119.2 | 1.92× faster |
| arange | 1,024 elements | 687.8 | 358.5 | 1.92× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,138.5 | 593.0 | 1.92× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,310.8 | 1,724.1 | 1.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,071.0 | 2,639.5 | 1.92× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,321.0 | 686.5 | 1.92× faster |
| log1p | 3 elements | 382.3 | 198.6 | 1.92× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,336.0 | 693.5 | 1.93× faster |
| log2 | 3 elements | 377.3 | 195.7 | 1.93× faster |
| Output reuse: cos | 8 × 3, float64 | 531.0 | 275.4 | 1.93× faster |
| exp | 3 elements | 374.2 | 193.7 | 1.93× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,214.5 | 21,320.0 | 1.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,938.0 | 1,001.0 | 1.94× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,671.0 | 863.0 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 289.0 | 148.9 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,091.0 | 1,591.5 | 1.94× faster |
| rint | 3 elements | 360.8 | 185.7 | 1.94× faster |
| fmin.different | 3 elements | 389.6 | 200.5 | 1.94× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,242.0 | 2,182.5 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,734.5 | 2,948.5 | 1.94× faster |
| 3D vector subtraction | pre-existing rows | 397.0 | 204.0 | 1.95× faster |
| logical xor | 3 elements | 369.9 | 189.9 | 1.95× faster |
| 2D vector subtraction | pre-existing rows | 396.4 | 203.5 | 1.95× faster |
| log10 | 3 elements | 384.6 | 197.3 | 1.95× faster |
| Output reuse: floor | 8 × 3, float64 | 389.0 | 199.5 | 1.95× faster |
| where(condition): 2d | 8 × 2 | 663.0 | 340.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,858.5 | 3,004.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,204.5 | 3,694.0 | 1.95× faster |
| 3D vector addition | pre-existing rows | 399.2 | 204.4 | 1.95× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,370.0 | 700.0 | 1.96× faster |
| sinh | 3 elements | 398.1 | 203.2 | 1.96× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,132.0 | 577.5 | 1.96× faster |
| 2D vector addition | pre-existing rows | 399.0 | 203.4 | 1.96× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,359.0 | 692.5 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,959.0 | 3,033.5 | 1.96× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.6 | 203.2 | 1.97× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,913.5 | 1,990.0 | 1.97× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,216.5 | 2,142.5 | 1.97× faster |
| integer operator.add | 1,024 elements, int64 | 809.7 | 411.2 | 1.97× faster |
| column stack | 1,024 elements | 2,607.8 | 1,324.0 | 1.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,558.0 | 791.0 | 1.97× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,122.0 | 569.5 | 1.97× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,692.0 | 858.5 | 1.97× faster |
| degrees | 3 elements | 327.8 | 166.3 | 1.97× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,068.4 | 10,685.5 | 1.97× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 708.0 | 359.0 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,477.0 | 2,269.5 | 1.97× faster |
| Output reuse: divide | 8 × 3, float64 | 650.6 | 329.7 | 1.97× faster |
| Output reuse: sin | 8 × 3, float64 | 553.2 | 280.2 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,372.0 | 2,214.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,673.5 | 2,862.5 | 1.98× faster |
| invert | 1,024 elements | 599.0 | 302.2 | 1.98× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,347.0 | 679.0 | 1.98× faster |
| rad2deg | 3 elements | 328.8 | 165.7 | 1.98× faster |
| deg2rad | 3 elements | 326.5 | 164.5 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,603.5 | 2,822.0 | 1.99× faster |
| divide | 3 elements | 357.0 | 179.7 | 1.99× faster |
| logical or | 3 elements | 374.2 | 188.3 | 1.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,743.0 | 2,383.5 | 1.99× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,125.5 | 565.5 | 1.99× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,358.5 | 682.5 | 1.99× faster |
| Output reuse: rint | 8 × 3, float64 | 400.3 | 201.0 | 1.99× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,055.8 | 530.1 | 1.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,779.0 | 890.5 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 379.4 | 189.9 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,383.5 | 10,683.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 397.9 | 198.2 | 2.01× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,122.0 | 558.0 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,145.0 | 1,561.0 | 2.01× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,715.6 | 13,247.2 | 2.02× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,129.5 | 560.0 | 2.02× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,977.8 | 1,971.2 | 2.02× faster |
| radians | 3 elements | 333.2 | 165.1 | 2.02× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,144.5 | 566.5 | 2.02× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,321.4 | 653.9 | 2.02× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 724.5 | 358.5 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,754.5 | 10,756.5 | 2.02× faster |
| array split | 1,024 elements | 5,814.4 | 2,874.5 | 2.02× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,957.0 | 1,461.5 | 2.02× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,827.5 | 1,397.0 | 2.02× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,083.0 | 535.0 | 2.02× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,239.0 | 2,586.5 | 2.03× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,880.5 | 2,406.3 | 2.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,754.0 | 2,343.0 | 2.03× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,017.5 | 1,486.0 | 2.03× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,815.5 | 1,386.0 | 2.03× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,934.5 | 1,444.5 | 2.03× faster |
| abs | 1,024 elements | 605.4 | 298.0 | 2.03× faster |
| bitwise invert | 1,024 elements | 612.6 | 301.4 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,114.5 | 1,532.0 | 2.03× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 737.8 | 362.2 | 2.04× faster |
| bitwise not | 1,024 elements | 616.8 | 302.1 | 2.04× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,388.0 | 679.5 | 2.04× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,010.5 | 1,963.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,434.5 | 1,680.5 | 2.04× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,142.0 | 558.5 | 2.04× faster |
| arcsinh | 3 elements | 403.8 | 197.4 | 2.05× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,362.5 | 666.0 | 2.05× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,071.0 | 1,501.0 | 2.05× faster |
| 3D vector component-wise multiplication | pre-existing rows | 418.4 | 203.9 | 2.05× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 723.0 | 352.0 | 2.05× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,139.5 | 554.5 | 2.06× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,187.0 | 577.0 | 2.06× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,160.0 | 563.5 | 2.06× faster |
| cumprod | 1,024 elements | 5,231.8 | 2,540.6 | 2.06× faster |
| integer operator.invert | 1,024 elements, int64 | 603.1 | 292.6 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,209.0 | 10,289.5 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,684.5 | 1,786.0 | 2.06× faster |
| isneginf | 1,024 elements | 1,738.9 | 841.6 | 2.07× faster |
| arange | 3 elements | 354.1 | 171.3 | 2.07× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,191.0 | 575.5 | 2.07× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,145.5 | 553.5 | 2.07× faster |
| split | 1,024 elements | 6,210.0 | 2,999.2 | 2.07× faster |
| Output reuse: add | 8 × 3, float64 | 668.1 | 322.6 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,195.0 | 577.0 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,217.5 | 587.5 | 2.07× faster |
| sin out | 8 elements | 430.1 | 207.4 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,469.0 | 10,335.5 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,206.5 | 580.0 | 2.08× faster |
| operator.divmod | 3 elements | 1,045.8 | 502.6 | 2.08× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,160.0 | 557.0 | 2.08× faster |
| true divide | 3 elements | 374.4 | 179.6 | 2.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,358.5 | 650.5 | 2.09× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,950.5 | 932.5 | 2.09× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,148.5 | 548.5 | 2.09× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,122.0 | 535.5 | 2.10× faster |
| Output reuse: subtract | 8 × 3, float64 | 662.4 | 316.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,446.0 | 2,115.5 | 2.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,827.5 | 2,769.5 | 2.10× faster |
| empty like | 1,024 elements | 334.2 | 158.6 | 2.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,539.5 | 2,152.5 | 2.11× faster |
| prod | 1,024 elements | 2,406.5 | 1,140.0 | 2.11× faster |
| signbit | 3 elements | 364.1 | 172.3 | 2.11× faster |
| integer floor divide | 3 elements, int64 | 386.1 | 182.7 | 2.11× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 520.5 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,380.5 | 653.0 | 2.11× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,661.5 | 2,203.5 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,266.0 | 597.5 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,127.5 | 532.0 | 2.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,488.5 | 5,891.5 | 2.12× faster |
| nvarray | 1,024 elements | 356.4 | 168.0 | 2.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 788.5 | 371.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,668.5 | 2,196.0 | 2.13× faster |
| Output reuse: concatenate | 8 × 3, float64 | 809.7 | 380.8 | 2.13× faster |
| Output reuse: multiply | 8 × 3, float64 | 679.1 | 318.8 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,807.5 | 2,256.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,959.0 | 2,795.5 | 2.13× faster |
| integer remainder | 3 elements, int64 | 387.6 | 181.8 | 2.13× faster |
| nonzero | 1,024 elements | 2,977.7 | 1,396.4 | 2.13× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,347.5 | 631.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,470.5 | 2,091.0 | 2.14× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,598.0 | 1,682.0 | 2.14× faster |
| copy | 3 elements | 430.1 | 200.9 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,123.0 | 524.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,517.0 | 2,107.0 | 2.14× faster |
| Output reuse: isinf | 8 × 3, float64 | 396.1 | 184.5 | 2.15× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,359.5 | 633.0 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,212.5 | 564.5 | 2.15× faster |
| arctan2 | 3 elements | 418.9 | 194.9 | 2.15× faster |
| Output reuse: invert | 8 × 3, int64 | 377.6 | 175.4 | 2.15× faster |
| Output reuse: signbit | 8 × 3, float64 | 387.0 | 179.6 | 2.15× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,707.5 | 1,719.5 | 2.16× faster |
| right shift | 3 elements | 362.7 | 168.1 | 2.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,119.0 | 518.5 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,570.5 | 1,651.5 | 2.16× faster |
| absolute | 1,024 elements | 649.3 | 300.0 | 2.16× faster |
| integer divmod | 3 elements, int64 | 973.6 | 449.8 | 2.16× faster |
| integer minimum | 3 elements, int64 | 391.3 | 180.5 | 2.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,381.0 | 637.0 | 2.17× faster |
| integer not equal | 3 elements, int64 | 367.4 | 169.4 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,175.0 | 1,463.5 | 2.17× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,193.0 | 1,010.5 | 2.17× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,352.9 | 2,466.3 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,828.5 | 840.5 | 2.18× faster |
| sqrt out | 8 elements | 373.4 | 170.9 | 2.18× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,158.5 | 530.0 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 640.5 | 293.0 | 2.19× faster |
| integer greater equal | 3 elements, int64 | 368.8 | 168.6 | 2.19× faster |
| Output reuse: minimum | 8 × 3, float64 | 694.7 | 317.5 | 2.19× faster |
| Output reuse: isnan | 8 × 3, float64 | 397.7 | 181.6 | 2.19× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,256.0 | 573.5 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,935.0 | 2,252.0 | 2.19× faster |
| bitwise xor | 3 elements | 363.8 | 166.0 | 2.19× faster |
| Arguments: interp period | 512 elements | 16,322.5 | 7,447.8 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,181.0 | 2,360.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.5 | 512.5 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,874.0 | 8,136.0 | 2.20× faster |
| sin | 3 elements | 341.4 | 155.4 | 2.20× faster |
| arcsinh | 1,024 elements | 17,029.2 | 7,738.4 | 2.20× faster |
| isinf | 3 elements | 383.4 | 174.2 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,142.0 | 518.0 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,252.5 | 568.0 | 2.21× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,726.9 | 5,309.0 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 401.5 | 181.7 | 2.21× faster |
| integer pow | 3 elements, int64 | 366.8 | 165.8 | 2.21× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,274.5 | 576.0 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,286.5 | 1,485.0 | 2.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 499.0 | 2.22× faster |
| hypot | 3 elements | 375.9 | 169.5 | 2.22× faster |
| Output reuse: maximum | 8 × 3, float64 | 681.5 | 307.3 | 2.22× faster |
| searchsorted | 1,024 elements | 13,650.4 | 6,150.3 | 2.22× faster |
| isfinite | 3 elements | 380.3 | 171.2 | 2.22× faster |
| bitwise and | 3 elements | 367.2 | 165.3 | 2.22× faster |
| left shift | 3 elements | 368.1 | 165.7 | 2.22× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,357.7 | 11,861.5 | 2.22× faster |
| integer mod | 3 elements, int64 | 403.8 | 181.7 | 2.22× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,085.0 | 936.8 | 2.23× faster |
| isnan | 3 elements | 384.3 | 172.5 | 2.23× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,435.5 | 2,438.6 | 2.23× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,263.0 | 565.5 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 865.5 | 387.5 | 2.23× faster |
| integer less | 3 elements, int64 | 377.2 | 168.8 | 2.23× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,246.0 | 557.5 | 2.23× faster |
| array split | 3 elements | 4,998.6 | 2,231.9 | 2.24× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,814.5 | 1,703.0 | 2.24× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,241.0 | 554.0 | 2.24× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,648.0 | 1,181.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,809.0 | 2,142.0 | 2.25× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,179.7 | 1,416.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,878.5 | 2,172.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 827.0 | 368.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,854.5 | 2,158.5 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,218.0 | 541.5 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,356.5 | 603.0 | 2.25× faster |
| floor | 3 elements | 338.4 | 150.4 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,138.5 | 506.0 | 2.25× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,370.5 | 609.0 | 2.25× faster |
| integer power | 3 elements, int64 | 366.4 | 162.8 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 819.5 | 364.0 | 2.25× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,926.7 | 2,187.9 | 2.25× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,510.0 | 5,554.1 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 880.0 | 390.5 | 2.25× faster |
| Output reuse: positive | 8 × 3, float64 | 387.2 | 171.7 | 2.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,360.5 | 603.0 | 2.26× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,257.0 | 556.5 | 2.26× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 822.8 | 364.2 | 2.26× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,333.5 | 590.0 | 2.26× faster |
| equal | 3 elements | 379.5 | 167.8 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,712.0 | 1,199.0 | 2.26× faster |
| ceil | 3 elements | 338.4 | 149.6 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 904.0 | 399.0 | 2.27× faster |
| not equal | 3 elements | 376.8 | 166.3 | 2.27× faster |
| greater | 3 elements | 379.1 | 167.3 | 2.27× faster |
| squared distance | 1,024 elements | 1,734.6 | 765.1 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 6,417.5 | 2,829.5 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,931.0 | 1,292.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,829.5 | 2,128.5 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 23,914.0 | 10,538.5 | 2.27× faster |
| greater equal | 3 elements | 377.6 | 166.3 | 2.27× faster |
| integer equal | 3 elements, int64 | 384.3 | 169.0 | 2.27× faster |
| less equal | 3 elements | 378.2 | 166.3 | 2.27× faster |
| where(condition): 1d | 512 elements | 1,521.6 | 668.5 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,995.0 | 7,900.0 | 2.28× faster |
| Output reuse: round | 8 × 3, float64 | 939.7 | 412.4 | 2.28× faster |
| integer greater | 3 elements, int64 | 385.8 | 169.2 | 2.28× faster |
| less | 3 elements | 380.0 | 166.5 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,745.5 | 10,836.5 | 2.28× faster |
| tan | 3 elements | 361.8 | 158.4 | 2.28× faster |
| Output reuse: abs | 8 × 3, float64 | 392.4 | 171.7 | 2.29× faster |
| integer less equal | 3 elements, int64 | 386.5 | 169.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,258.5 | 550.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,661.0 | 3,346.0 | 2.29× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,739.0 | 1,195.5 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,309.5 | 571.5 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,786.5 | 1,216.0 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,377.0 | 8,019.0 | 2.29× faster |
| Output reuse: right shift | 8 × 3, int64 | 747.4 | 326.1 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,289.5 | 562.5 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,330.0 | 580.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,394.0 | 1,475.5 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,205.5 | 523.5 | 2.30× faster |
| cos | 3 elements | 359.0 | 155.7 | 2.31× faster |
| flatnonzero | 1,024 elements | 3,428.6 | 1,485.4 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,777.0 | 769.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,033.5 | 2,177.5 | 2.31× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,265.0 | 547.0 | 2.31× faster |
| bitwise or | 3 elements | 385.6 | 166.7 | 2.31× faster |
| Output reuse: left shift | 8 × 3, int64 | 751.3 | 324.7 | 2.31× faster |
| split | 3 elements | 5,444.9 | 2,352.6 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,956.5 | 1,709.5 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 814.0 | 351.5 | 2.32× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,942.0 | 1,702.0 | 2.32× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,356.0 | 1,448.0 | 2.32× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 644.5 | 278.0 | 2.32× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,344.0 | 579.0 | 2.32× faster |
| integer add | 3 elements, int64 | 363.9 | 156.7 | 2.32× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,311.5 | 564.5 | 2.32× faster |
| integer operator.remainder | 3 elements, int64 | 407.6 | 175.4 | 2.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,990.5 | 2,146.5 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 901.5 | 387.5 | 2.33× faster |
| Output reuse: fabs | 8 × 3, float64 | 403.0 | 173.2 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,490.8 | 11,384.1 | 2.33× faster |
| 3D vector component-wise division | pre-existing rows | 391.2 | 168.1 | 2.33× faster |
| 2D vector component-wise division | pre-existing rows | 386.0 | 165.7 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,901.0 | 7,668.5 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,826.5 | 1,210.5 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,372.5 | 585.5 | 2.34× faster |
| Array method: astype | 3 elements | 346.8 | 147.9 | 2.34× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,103.0 | 2,175.0 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 901.0 | 384.0 | 2.35× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,253.5 | 534.0 | 2.35× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,027.5 | 2,141.5 | 2.35× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,331.5 | 567.0 | 2.35× faster |
| integer multiply | 3 elements, int64 | 364.8 | 155.2 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 833.5 | 354.5 | 2.35× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 769.0 | 327.0 | 2.35× faster |
| maximum | 3 elements | 398.2 | 169.3 | 2.35× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,289.0 | 548.0 | 2.35× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,334.5 | 566.0 | 2.36× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,878.0 | 1,219.0 | 2.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,941.0 | 1,245.0 | 2.36× faster |
| all | 1,024 elements | 2,079.4 | 880.1 | 2.36× faster |
| isscalar | 3 elements | 681.1 | 288.2 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,749.0 | 1,586.0 | 2.36× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,376.0 | 1,004.8 | 2.36× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,305.0 | 551.5 | 2.37× faster |
| isscalar | 1,024 elements | 680.7 | 287.5 | 2.37× faster |
| Output reuse: vecdot | 8 × 3, float64 | 897.6 | 378.8 | 2.37× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,783.0 | 1,174.0 | 2.37× faster |
| unique: return counts | 512 elements | 12,049.9 | 5,081.6 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,958.5 | 3,355.0 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 669.5 | 282.0 | 2.37× faster |
| copysign | 1,024 elements | 1,255.3 | 528.6 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 830.0 | 349.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,443.5 | 10,689.5 | 2.38× faster |
| operator.floordiv | 3 elements | 413.1 | 173.3 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,826.0 | 1,184.5 | 2.39× faster |
| linspace: dtype=int64 | 512 samples | 7,182.8 | 3,010.2 | 2.39× faster |
| logical and | 3 elements | 374.0 | 156.7 | 2.39× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,065.5 | 1,284.3 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,923.0 | 10,424.0 | 2.39× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,142.2 | 895.9 | 2.39× faster |
| divmod | 3 elements | 972.2 | 406.5 | 2.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,364.5 | 569.5 | 2.40× faster |
| integer subtract | 3 elements, int64 | 373.9 | 156.0 | 2.40× faster |
| Array protocol: iter | 1,024 int64 elements | 28,201.0 | 11,765.6 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,897.5 | 2,043.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 881.0 | 367.5 | 2.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,848.5 | 1,604.5 | 2.40× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 806.0 | 335.5 | 2.40× faster |
| integer power | 1,024 elements, int64 | 2,361.3 | 981.8 | 2.41× faster |
| Array method: flatten | 1,024 elements | 458.9 | 190.4 | 2.41× faster |
| Array protocol: pickle | 3 int64 elements | 4,336.8 | 1,795.9 | 2.41× faster |
| result type | 3 elements | 183.4 | 75.9 | 2.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,787.5 | 1,567.0 | 2.42× faster |
| shape | 1,024 elements | 203.3 | 84.1 | 2.42× faster |
| Output reuse: take | 512 × 3, float64 | 3,485.8 | 1,441.1 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,455.0 | 2,251.5 | 2.42× faster |
| integer pow | 1,024 elements, int64 | 2,381.7 | 982.7 | 2.42× faster |
| result type | 1,024 elements | 183.8 | 75.8 | 2.42× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,335.0 | 550.0 | 2.43× faster |
| Output reuse: hypot | 8 × 3, float64 | 843.6 | 347.1 | 2.43× faster |
| transpose | 16 × 64 | 366.8 | 150.9 | 2.43× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,525.0 | 1,859.0 | 2.43× faster |
| copy | 1,024 elements | 669.9 | 275.2 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,413.5 | 580.5 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,353.5 | 555.5 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 756.0 | 310.0 | 2.44× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,332.0 | 546.0 | 2.44× faster |
| Output reuse: negative | 8 × 3, float64 | 418.6 | 171.5 | 2.44× faster |
| integer operator.power | 3 elements, int64 | 392.6 | 160.8 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,292.0 | 1,756.5 | 2.44× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,293.5 | 1,347.5 | 2.44× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,324.0 | 541.0 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 771.0 | 315.0 | 2.45× faster |
| arccos | 3 elements | 367.3 | 150.0 | 2.45× faster |
| shape | 3 elements | 204.3 | 83.4 | 2.45× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 668.0 | 272.5 | 2.45× faster |
| integer operator.bitwise and | 3 elements, int64 | 398.5 | 162.5 | 2.45× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,383.0 | 1,379.5 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,474.0 | 2,231.0 | 2.45× faster |
| integer operator.bitwise or | 3 elements, int64 | 399.7 | 162.9 | 2.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,921.0 | 1,190.0 | 2.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,520.0 | 2,247.0 | 2.46× faster |
| nonzero | 3 elements | 515.6 | 209.7 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,487.5 | 2,231.0 | 2.46× faster |
| unravel index | 3 elements | 770.2 | 312.9 | 2.46× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,347.0 | 546.5 | 2.46× faster |
| transpose | 1 × 3 | 367.3 | 149.0 | 2.47× faster |
| bitwise invert | 3 elements | 329.8 | 133.4 | 2.47× faster |
| invert | 3 elements | 329.8 | 133.3 | 2.47× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 760.0 | 307.0 | 2.48× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,776.5 | 1,521.0 | 2.48× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,844.1 | 742.4 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,526.5 | 2,221.0 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,270.5 | 510.0 | 2.49× faster |
| operator.xor | 3 elements | 395.1 | 158.4 | 2.49× faster |
| Arguments: tobytes order | 8 × 3, float64 | 374.5 | 150.1 | 2.50× faster |
| repeat | 1,024 elements | 2,869.9 | 1,146.7 | 2.50× faster |
| interp.unordered | 3 elements | 803.7 | 320.8 | 2.51× faster |
| reshape | 1,024 elements | 624.2 | 249.0 | 2.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,289.5 | 513.5 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,638.5 | 9,411.5 | 2.51× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,394.0 | 554.5 | 2.51× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,408.0 | 560.0 | 2.51× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 936.7 | 372.4 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 22,669.5 | 9,012.0 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,622.0 | 1,836.5 | 2.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,415.5 | 1,753.5 | 2.52× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,325.0 | 526.0 | 2.52× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 647.5 | 257.0 | 2.52× faster |
| sign | 3 elements | 341.4 | 135.1 | 2.53× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 697.5 | 276.0 | 2.53× faster |
| vstack | 1,024 elements | 2,368.5 | 936.0 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,521.0 | 2,179.0 | 2.53× faster |
| integer positive | 3 elements, int64 | 332.3 | 131.0 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,766.0 | 9,365.5 | 2.54× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,086.0 | 19,728.0 | 2.54× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,312.5 | 516.5 | 2.54× faster |
| random.rand | 3 elements | 532.1 | 209.0 | 2.55× faster |
| positive | 3 elements | 334.6 | 131.3 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,926.0 | 8,993.5 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,346.0 | 528.0 | 2.55× faster |
| integer operator.power | 1,024 elements, int64 | 2,491.1 | 976.9 | 2.55× faster |
| bitwise not | 3 elements | 340.2 | 133.1 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,414.5 | 553.0 | 2.56× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 650.0 | 254.0 | 2.56× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,441.5 | 19,692.0 | 2.56× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,384.5 | 1,710.0 | 2.56× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,433.5 | 559.0 | 2.56× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 676.0 | 263.5 | 2.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,866.5 | 727.0 | 2.57× faster |
| logical not | 3 elements | 338.9 | 131.9 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,659.0 | 1,809.0 | 2.58× faster |
| interp | 3 elements | 800.0 | 310.1 | 2.58× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 720.6 | 279.1 | 2.58× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,815.0 | 2,639.5 | 2.58× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,420.0 | 549.0 | 2.59× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 690.5 | 265.5 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,398.0 | 537.0 | 2.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,290.5 | 494.5 | 2.61× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 606.1 | 232.0 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,115.0 | 426.5 | 2.61× faster |
| in-place floor divide | 3 elements | 922.5 | 352.5 | 2.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,494.0 | 570.0 | 2.62× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,675.5 | 2,162.0 | 2.63× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,664.0 | 1,395.5 | 2.63× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,465.0 | 557.5 | 2.63× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,421.0 | 540.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,161.0 | 1,200.5 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,099.0 | 1,175.0 | 2.64× faster |
| matmul | 1,024 elements | 889.5 | 336.8 | 2.64× faster |
| Arguments: index range | 512 × 3, float64 | 26,697.5 | 10,102.3 | 2.64× faster |
| operator.right shift | 3 elements | 418.9 | 158.5 | 2.64× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 529.5 | 2.64× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,081.5 | 2,676.5 | 2.65× faster |
| integer maximum | 3 elements, int64 | 389.0 | 147.0 | 2.65× faster |
| in-place mod | 3 elements | 945.0 | 357.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,219.0 | 1,216.0 | 2.65× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,419.0 | 535.5 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,035.5 | 2,273.0 | 2.66× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,494.0 | 562.5 | 2.66× faster |
| integer operator.less equal | 3 elements, int64 | 439.7 | 165.5 | 2.66× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,679.5 | 1,384.5 | 2.66× faster |
| diff | 1,024 elements | 2,440.7 | 915.4 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,405.0 | 526.5 | 2.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,742.5 | 2,150.5 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,508.5 | 1,312.5 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,150.0 | 1,176.0 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,328.0 | 495.5 | 2.68× faster |
| integer operator.greater equal | 3 elements, int64 | 441.5 | 164.7 | 2.68× faster |
| integer operator.subtract | 3 elements, int64 | 393.9 | 146.7 | 2.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,428.5 | 532.0 | 2.69× faster |
| around.decimals | 3 elements | 2,280.4 | 849.1 | 2.69× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,827.5 | 9,984.5 | 2.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,728.5 | 1,386.5 | 2.69× faster |
| integer abs | 3 elements, int64 | 348.3 | 129.5 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,732.5 | 1,387.5 | 2.69× faster |
| integer operator.add | 3 elements, int64 | 396.9 | 147.4 | 2.69× faster |
| integer absolute | 3 elements, int64 | 350.6 | 130.2 | 2.69× faster |
| integer operator.greater | 3 elements, int64 | 443.7 | 164.7 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,371.0 | 508.0 | 2.70× faster |
| integer operator.multiply | 3 elements, int64 | 395.4 | 146.2 | 2.70× faster |
| round.decimals | 3 elements | 2,349.5 | 867.8 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,393.5 | 514.5 | 2.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,110.5 | 4,840.0 | 2.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,424.0 | 525.0 | 2.71× faster |
| Arguments: unique equal nan | 512 elements | 11,042.5 | 4,061.3 | 2.72× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,139.9 | 1,153.4 | 2.72× faster |
| operator.left shift | 3 elements | 428.4 | 157.3 | 2.72× faster |
| integer operator.less | 3 elements, int64 | 443.6 | 162.8 | 2.72× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,764.0 | 1,379.5 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,316.5 | 1,214.5 | 2.73× faster |
| integer operator.not equal | 3 elements, int64 | 451.1 | 164.9 | 2.74× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 411.8 | 150.3 | 2.74× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,770.5 | 1,375.5 | 2.74× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,331.0 | 1,210.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,399.5 | 1,234.5 | 2.75× faster |
| dot | 1,024 elements | 641.1 | 232.6 | 2.76× faster |
| abs | 3 elements | 342.6 | 124.3 | 2.76× faster |
| sqrt | 3 elements | 327.2 | 118.5 | 2.76× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,309.5 | 474.0 | 2.76× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,100.0 | 2,930.0 | 2.76× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,293.0 | 1,189.5 | 2.77× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,592.8 | 935.7 | 2.77× faster |
| reshape | 3 elements | 642.4 | 231.7 | 2.77× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,331.0 | 479.5 | 2.78× faster |
| count nonzero | 3 elements | 280.4 | 100.8 | 2.78× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,374.5 | 1,213.0 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,403.5 | 504.5 | 2.78× faster |
| 3D vector absolute value | pre-existing rows | 346.8 | 124.6 | 2.78× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,892.5 | 1,397.5 | 2.79× faster |
| argwhere | 1,024 elements | 5,232.3 | 1,869.8 | 2.80× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,347.0 | 836.5 | 2.81× faster |
| absolute | 3 elements | 343.1 | 122.2 | 2.81× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,276.4 | 808.6 | 2.82× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,546.5 | 5,515.5 | 2.82× faster |
| squared length | 1,024 elements | 656.5 | 232.7 | 2.82× faster |
| in-place bitwise or | 1,024 elements | 1,130.0 | 400.5 | 2.82× faster |
| linspace: dtype=float64 | 512 samples | 5,549.2 | 1,964.8 | 2.82× faster |
| integer operator.invert | 3 elements, int64 | 350.1 | 123.8 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,341.0 | 474.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,451.0 | 1,218.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,360.0 | 480.0 | 2.83× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,508.3 | 532.1 | 2.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,917.0 | 1,381.0 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,338.0 | 471.0 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,519.5 | 2,291.5 | 2.85× faster |
| integer operator.equal | 3 elements, int64 | 470.9 | 165.5 | 2.85× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,488.5 | 1,577.5 | 2.85× faster |
| column stack | 3 elements | 1,619.6 | 568.9 | 2.85× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,202.7 | 422.3 | 2.85× faster |
| vstack | 3 elements | 1,786.7 | 626.7 | 2.85× faster |
| 2D vector absolute value | pre-existing rows | 347.0 | 121.7 | 2.85× faster |
| integer true divide | 3 elements, int64 | 840.5 | 294.2 | 2.86× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,025.0 | 5,255.5 | 2.86× faster |
| integer negative | 3 elements, int64 | 370.5 | 129.3 | 2.87× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,677.5 | 4,423.0 | 2.87× faster |
| sort | 3 elements, non-monotonic | 802.2 | 279.6 | 2.87× faster |
| frombuffer.offset | 1,024 elements | 510.4 | 177.8 | 2.87× faster |
| integer operator.absolute | 3 elements, int64 | 352.7 | 122.8 | 2.87× faster |
| fliplr | 1,024 elements | 355.0 | 123.6 | 2.87× faster |
| integer divide | 3 elements, int64 | 845.9 | 294.2 | 2.88× faster |
| moveaxis | 1 × 3 | 2,122.1 | 737.8 | 2.88× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,287.5 | 447.5 | 2.88× faster |
| fliplr | 3 elements | 353.0 | 122.4 | 2.88× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,304.1 | 3,224.3 | 2.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,373.0 | 475.5 | 2.89× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,727.0 | 9,948.0 | 2.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,826.0 | 2,707.0 | 2.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,367.5 | 473.0 | 2.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,780.0 | 2,681.5 | 2.90× faster |
| inner | 1,024 elements | 842.2 | 289.8 | 2.91× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,883.9 | 647.4 | 2.91× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,798.8 | 618.0 | 2.91× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 751.0 | 258.0 | 2.91× faster |
| stack | 1,024 elements | 2,548.2 | 874.3 | 2.91× faster |
| frombuffer.offset | 3 elements | 517.4 | 176.9 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,519.5 | 1,544.5 | 2.93× faster |
| moveaxis | 16 × 64 | 2,171.3 | 741.6 | 2.93× faster |
| Output reuse: clip | 8 × 3, float64 | 1,822.0 | 621.8 | 2.93× faster |
| ones | 1,024 elements | 1,119.8 | 381.3 | 2.94× faster |
| negative | 3 elements | 363.0 | 123.6 | 2.94× faster |
| 2D vector unary plus | pre-existing rows | 374.3 | 127.4 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,847.0 | 1,308.0 | 2.94× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,395.5 | 473.5 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,409.0 | 1,494.5 | 2.95× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,794.0 | 1,284.0 | 2.95× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,517.5 | 1,187.5 | 2.96× faster |
| 3D vector unary plus | pre-existing rows | 373.7 | 126.1 | 2.96× faster |
| operator.matmul | 1,024 elements | 881.0 | 297.0 | 2.97× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,368.5 | 461.0 | 2.97× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 599.6 | 201.7 | 2.97× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,456.8 | 489.8 | 2.97× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,529.5 | 1,184.0 | 2.98× faster |
| Output reuse: stack | 8 × 3, float64 | 2,279.3 | 764.2 | 2.98× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,474.5 | 5,185.5 | 2.98× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,877.5 | 629.1 | 2.98× faster |
| broadcast arrays | 3 elements | 1,064.6 | 356.6 | 2.99× faster |
| linspace: endpoint=False | 512 samples | 4,602.4 | 1,540.6 | 2.99× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,347.5 | 1,453.5 | 2.99× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,037.9 | 346.7 | 2.99× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,206.1 | 736.4 | 3.00× faster |
| integer operator.positive | 3 elements, int64 | 371.7 | 123.9 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,433.5 | 476.0 | 3.01× faster |
| distance | 1,024 elements | 2,451.4 | 813.9 | 3.01× faster |
| isposinf | 1,024 elements | 2,195.4 | 727.5 | 3.02× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,359.0 | 450.0 | 3.02× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,863.5 | 4,921.0 | 3.02× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,002.5 | 1,323.5 | 3.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,061.0 | 4,315.5 | 3.03× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,929.5 | 1,628.5 | 3.03× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,810.0 | 1,256.5 | 3.03× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,356.5 | 447.0 | 3.03× faster |
| integer positive | 1,024 elements, int64 | 602.0 | 197.8 | 3.04× faster |
| array equiv | 3 elements | 1,513.5 | 497.0 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,856.0 | 1,265.5 | 3.05× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,468.5 | 1,464.0 | 3.05× faster |
| integer operator.negative | 3 elements, int64 | 383.5 | 125.6 | 3.05× faster |
| bool | scalar 3 | 256.3 | 83.9 | 3.05× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,462.5 | 1,458.5 | 3.06× faster |
| diag | 3 elements | 1,080.2 | 350.6 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,375.0 | 446.0 | 3.08× faster |
| integer operator.true divide | 3 elements, int64 | 875.0 | 283.6 | 3.09× faster |
| bool | scalar 1,024 | 255.8 | 82.9 | 3.09× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,242.7 | 726.7 | 3.09× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,035.7 | 983.1 | 3.09× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,914.0 | 1,265.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,343.0 | 3,665.0 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,911.0 | 1,583.5 | 3.10× faster |
| broadcast arrays | 1,024 elements | 1,107.6 | 356.9 | 3.10× faster |
| 3D vector negation | pre-existing rows | 366.1 | 117.9 | 3.11× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,640.0 | 1,494.0 | 3.11× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,162.0 | 1,335.5 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,236.0 | 3,604.0 | 3.12× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,136.5 | 364.5 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,497.0 | 1,442.0 | 3.12× faster |
| Array method: sum | 1,024 elements | 782.7 | 250.8 | 3.12× faster |
| linspace: dtype=bool | 512 samples | 6,311.0 | 2,021.7 | 3.12× faster |
| flatnonzero | 3 elements | 929.4 | 297.6 | 3.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,520.0 | 1,446.0 | 3.13× faster |
| in-place power | 3 elements | 455.5 | 145.0 | 3.14× faster |
| 2D vector negation | pre-existing rows | 366.0 | 116.4 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,187.0 | 3,869.0 | 3.15× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,945.5 | 1,246.5 | 3.17× faster |
| array equal | 3 elements | 1,261.8 | 398.3 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,332.5 | 3,892.5 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,960.0 | 1,249.0 | 3.17× faster |
| Output reuse: fmax | 8 × 3, float64 | 674.9 | 212.7 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,414.0 | 442.5 | 3.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 691.4 | 216.1 | 3.20× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,111.5 | 1,284.5 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,657.5 | 3,952.5 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,313.5 | 3,843.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,503.0 | 3,588.5 | 3.21× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,507.5 | 470.0 | 3.21× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,356.5 | 1,358.0 | 3.21× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 684.1 | 213.2 | 3.21× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,389.0 | 432.5 | 3.21× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,094.5 | 1,274.0 | 3.21× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,382.0 | 430.0 | 3.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,372.5 | 425.0 | 3.23× faster |
| Arguments: index range | 8 × 3, float64 | 2,147.6 | 664.8 | 3.23× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,457.1 | 449.7 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,359.5 | 3,504.0 | 3.24× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,928.1 | 592.6 | 3.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,596.5 | 1,412.5 | 3.25× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,469.6 | 451.2 | 3.26× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,423.0 | 3,506.5 | 3.26× faster |
| Arguments: searchsorted right | 512 elements | 985.5 | 302.4 | 3.26× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 695.6 | 212.9 | 3.27× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,559.0 | 1,393.0 | 3.27× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,468.5 | 1,364.5 | 3.27× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,275.0 | 389.0 | 3.28× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,478.5 | 451.0 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,819.0 | 3,593.0 | 3.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,573.0 | 1,389.0 | 3.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,631.0 | 1,404.5 | 3.30× faster |
| full | 1,024 elements | 989.6 | 300.1 | 3.30× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,934.4 | 586.1 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 10,740.0 | 3,253.5 | 3.30× faster |
| ones like | 1,024 elements | 1,383.5 | 418.9 | 3.30× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,887.9 | 872.5 | 3.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,622.5 | 1,396.5 | 3.31× faster |
| Array protocol: contains | 1,024 int64 elements | 1,885.4 | 569.4 | 3.31× faster |
| Output reuse: equal | 8 × 3, float64 | 648.8 | 195.9 | 3.31× faster |
| nanmax | 1,024 elements, finite/NaN | 2,958.0 | 892.6 | 3.31× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,730.5 | 3,234.5 | 3.32× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,535.5 | 1,065.4 | 3.32× faster |
| Output reuse: not equal | 8 × 3, float64 | 656.6 | 197.6 | 3.32× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,647.6 | 1,097.0 | 3.33× faster |
| Output reuse: argmin | 8 × 3, float64 | 885.2 | 266.2 | 3.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,660.0 | 1,400.5 | 3.33× faster |
| trace | 32 × 32 | 1,034.1 | 310.6 | 3.33× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,393.8 | 718.5 | 3.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,610.0 | 1,382.0 | 3.34× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,166.0 | 349.5 | 3.34× faster |
| cumsum | 1,024 elements | 3,908.5 | 1,169.6 | 3.34× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,139.1 | 2,134.7 | 3.34× faster |
| diag | 32 elements | 1,507.2 | 450.5 | 3.35× faster |
| Output reuse: positive | 512 × 3, float64 | 1,024.6 | 305.6 | 3.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,694.0 | 3,485.0 | 3.36× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,183.0 | 352.5 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,252.0 | 3,351.5 | 3.36× faster |
| full like | 1,024 elements | 1,161.9 | 346.0 | 3.36× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,118.5 | 333.0 | 3.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,363.5 | 1,299.0 | 3.36× faster |
| diff | 3 elements | 1,803.2 | 536.7 | 3.36× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,430.0 | 1,318.5 | 3.36× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,353.6 | 7,533.0 | 3.37× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 383.1 | 113.8 | 3.37× faster |
| Array method: any | 3 elements | 1,137.7 | 337.8 | 3.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,430.0 | 424.5 | 3.37× faster |
| Array method: min | 3 elements | 554.5 | 164.6 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,270.5 | 3,335.0 | 3.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,645.5 | 3,445.0 | 3.38× faster |
| Output reuse: less equal | 8 × 3, float64 | 656.9 | 194.2 | 3.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,137.5 | 3,880.5 | 3.39× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,564.5 | 1,348.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,670.0 | 3,145.5 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 10,842.5 | 3,196.0 | 3.39× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,411.5 | 416.0 | 3.39× faster |
| eye | 2 × 2 | 1,111.8 | 327.5 | 3.39× faster |
| Array method: prod | 3 elements | 697.7 | 205.3 | 3.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,981.8 | 876.1 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,426.5 | 418.5 | 3.41× faster |
| Output reuse: less | 8 × 3, float64 | 663.3 | 194.4 | 3.41× faster |
| Output reuse: argmax | 8 × 3, float64 | 907.5 | 264.6 | 3.43× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,399.4 | 696.6 | 3.44× faster |
| Output reuse: greater | 8 × 3, float64 | 656.6 | 190.6 | 3.44× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,357.5 | 3,877.0 | 3.45× faster |
| Output reuse: copysign | 8 × 3, float64 | 658.3 | 190.9 | 3.45× faster |
| stack | 3 elements | 1,837.8 | 532.5 | 3.45× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,536.0 | 1,314.0 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,469.0 | 1,294.5 | 3.45× faster |
| in-place bitwise and | 1,024 elements | 1,146.5 | 332.0 | 3.45× faster |
| Output reuse: greater equal | 8 × 3, float64 | 655.2 | 189.7 | 3.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,218.0 | 3,826.0 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,554.0 | 1,318.0 | 3.46× faster |
| trace | 1 × 3 | 1,013.1 | 293.2 | 3.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,301.5 | 1,821.5 | 3.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,443.0 | 3,877.5 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,546.5 | 3,028.0 | 3.48× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,211.0 | 347.0 | 3.49× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,917.9 | 548.7 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,275.5 | 1,222.5 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 1,165.0 | 333.0 | 3.50× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,312.0 | 374.5 | 3.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 5,041.4 | 1,435.4 | 3.51× faster |
| hstack | 1,024 elements | 1,927.9 | 548.5 | 3.51× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,681.0 | 3,036.0 | 3.52× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,303.0 | 1,791.5 | 3.52× faster |
| take | 3 elements | 874.6 | 248.5 | 3.52× faster |
| intp | scalar 1,024 | 289.9 | 81.9 | 3.54× faster |
| intp | scalar 3 | 290.0 | 81.9 | 3.54× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,702.0 | 1,327.0 | 3.54× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,643.8 | 463.4 | 3.55× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,137.0 | 1,728.8 | 3.55× faster |
| ix  | 1,024 elements | 1,906.5 | 536.6 | 3.55× faster |
| rollaxis | 1 × 3 | 623.3 | 175.2 | 3.56× faster |
| int64 | scalar 1,024 | 289.7 | 81.4 | 3.56× faster |
| rollaxis | 16 × 64 | 625.0 | 175.4 | 3.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,525.0 | 1,268.0 | 3.57× faster |
| int64 | scalar 3 | 289.7 | 81.1 | 3.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,430.0 | 3,479.0 | 3.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,507.5 | 3,498.5 | 3.58× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,313.0 | 1,205.0 | 3.58× faster |
| linspace: retstep=True | 512 samples | 5,200.1 | 1,442.4 | 3.61× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,649.6 | 457.2 | 3.61× faster |
| cross | 1,024 × 3 | 23,100.0 | 6,394.4 | 3.61× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,471.1 | 1,235.1 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,651.0 | 3,492.0 | 3.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,449.0 | 399.5 | 3.63× faster |
| nanmin | 1,024 elements, finite/NaN | 2,923.6 | 804.5 | 3.63× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,831.5 | 1,042.5 | 3.68× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,158.0 | 587.0 | 3.68× faster |
| expand dims | 1,024 elements | 1,307.3 | 355.6 | 3.68× faster |
| eye | 32 × 32 | 1,570.6 | 427.1 | 3.68× faster |
| ix  | 3 elements | 1,913.3 | 519.1 | 3.69× faster |
| where(condition): 2d | 512 × 2 | 5,520.2 | 1,494.0 | 3.69× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,229.5 | 601.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,561.5 | 1,229.0 | 3.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,784.0 | 3,443.0 | 3.71× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 824.5 | 221.7 | 3.72× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,540.0 | 1,218.5 | 3.73× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 858.0 | 230.0 | 3.73× faster |
| integer operator.positive | 1,024 elements, int64 | 706.7 | 189.1 | 3.74× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,367.6 | 898.5 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,220.5 | 590.0 | 3.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,559.0 | 1,474.5 | 3.77× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,423.5 | 1,438.5 | 3.77× faster |
| expand dims | 3 elements | 1,323.5 | 350.5 | 3.78× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,519.0 | 2,520.1 | 3.78× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,054.0 | 1,333.5 | 3.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,063.0 | 1,071.5 | 3.79× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 871.0 | 229.5 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,115.5 | 557.0 | 3.80× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,709.0 | 1,762.5 | 3.81× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,016.5 | 1,317.0 | 3.81× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,845.0 | 1,270.5 | 3.81× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,933.0 | 1,030.5 | 3.82× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,595.7 | 2,512.0 | 3.82× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,549.0 | 405.5 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 837.0 | 218.9 | 3.82× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 849.3 | 222.0 | 3.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,493.5 | 651.5 | 3.83× faster |
| 2D vector addition | indexed row, tuple as left operand | 866.1 | 226.2 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,707.0 | 1,490.5 | 3.83× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,367.5 | 618.0 | 3.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,716.0 | 1,490.5 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,091.0 | 1,065.0 | 3.84× faster |
| rad2deg | 1,024 elements | 1,779.3 | 463.2 | 3.84× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 862.3 | 223.8 | 3.85× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,123.0 | 549.0 | 3.87× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,224.0 | 574.0 | 3.87× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 863.3 | 222.4 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,393.0 | 616.0 | 3.88× faster |
| unique: return index | 512 elements | 14,316.0 | 3,677.4 | 3.89× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,501.0 | 1,412.5 | 3.89× faster |
| Output reuse: sum | 512 × 3, float64 | 9,039.8 | 2,319.8 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,608.5 | 1,438.0 | 3.90× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,280.5 | 584.0 | 3.90× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,519.0 | 1,411.5 | 3.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,104.0 | 1,305.0 | 3.91× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,372.0 | 605.5 | 3.92× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 883.4 | 225.5 | 3.92× faster |
| full like | 3 elements | 846.1 | 215.5 | 3.93× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 882.4 | 223.9 | 3.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,745.0 | 1,455.5 | 3.95× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,028.0 | 1,271.0 | 3.96× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,876.0 | 1,485.0 | 3.96× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,290.0 | 578.5 | 3.96× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,875.7 | 726.2 | 3.96× faster |
| Array protocol: iter | 3 int64 elements | 601.9 | 151.9 | 3.96× faster |
| 3D vector addition | indexed row, tuple as left operand | 902.5 | 227.7 | 3.96× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,291.0 | 577.5 | 3.97× faster |
| outer | 1,024 elements | 12,266.9 | 3,092.1 | 3.97× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,311.5 | 330.5 | 3.97× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 907.0 | 228.5 | 3.97× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.5 | 609.0 | 3.97× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,140.0 | 539.0 | 3.97× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 888.0 | 223.4 | 3.97× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,296.5 | 325.5 | 3.98× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 891.0 | 223.6 | 3.98× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 897.2 | 225.1 | 3.99× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,069.0 | 1,271.5 | 3.99× faster |
| Arguments: searchsorted right | 8 elements | 959.0 | 240.5 | 3.99× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,187.5 | 1,299.5 | 3.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,423.5 | 607.0 | 3.99× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 876.5 | 219.5 | 3.99× faster |
| nansum | 1,024 elements, finite/NaN | 7,292.4 | 1,824.4 | 4.00× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 882.6 | 220.6 | 4.00× faster |
| 3D vector addition | indexed row, tuple as right operand | 907.4 | 226.4 | 4.01× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,449.5 | 610.0 | 4.02× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,285.0 | 568.0 | 4.02× faster |
| 2D vector addition | indexed row, tuple as right operand | 905.2 | 225.0 | 4.02× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,044.0 | 1,252.5 | 4.03× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,031.0 | 1,249.0 | 4.03× faster |
| degrees | 1,024 elements | 1,786.6 | 443.4 | 4.03× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,274.5 | 564.0 | 4.03× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,455.0 | 607.0 | 4.04× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,164.6 | 287.9 | 4.05× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,474.0 | 611.0 | 4.05× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 576.0 | 4.05× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,645.0 | 653.0 | 4.05× faster |
| linalg.det | 32 × 32 | 9,565.2 | 2,358.2 | 4.06× faster |
| ravel multi index | 3 elements | 1,054.7 | 260.0 | 4.06× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,427.0 | 598.0 | 4.06× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,239.5 | 551.5 | 4.06× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,822.0 | 1,433.0 | 4.06× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,418.0 | 594.0 | 4.07× faster |
| Array method: max | 3 elements | 701.7 | 172.2 | 4.07× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,285.0 | 560.5 | 4.08× faster |
| determinant | 32 × 32 | 9,597.2 | 2,351.7 | 4.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,545.0 | 623.0 | 4.09× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 916.1 | 223.9 | 4.09× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,470.5 | 601.0 | 4.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,185.0 | 1,260.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,261.5 | 548.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,057.5 | 1,225.5 | 4.13× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,307.5 | 559.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 4,956.5 | 1,200.0 | 4.13× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,325.5 | 563.0 | 4.13× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,451.0 | 590.5 | 4.15× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,450.0 | 590.0 | 4.15× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,274.5 | 547.5 | 4.15× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,203.0 | 530.0 | 4.16× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,164.5 | 279.4 | 4.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,432.0 | 583.5 | 4.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,111.0 | 1,224.5 | 4.17× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,162.0 | 278.0 | 4.18× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,473.0 | 591.5 | 4.18× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,438.0 | 583.0 | 4.18× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,413.0 | 577.0 | 4.18× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 995.5 | 238.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,440.5 | 1,539.0 | 4.18× faster |
| full | 3 elements | 706.1 | 168.6 | 4.19× faster |
| Array method: any | 1,024 elements | 1,421.6 | 338.9 | 4.19× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,403.0 | 572.5 | 4.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,548.5 | 607.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,375.5 | 565.0 | 4.20× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,565.5 | 609.0 | 4.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,366.5 | 1,272.5 | 4.22× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,344.0 | 554.5 | 4.23× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,272.5 | 537.5 | 4.23× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,493.5 | 589.5 | 4.23× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,468.0 | 583.0 | 4.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,391.5 | 1,273.0 | 4.24× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,285.0 | 539.5 | 4.24× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,304.0 | 543.5 | 4.24× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,315.0 | 545.0 | 4.25× faster |
| broadcast shapes | 1,024 elements | 1,177.7 | 276.7 | 4.26× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,366.5 | 556.0 | 4.26× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,946.0 | 691.5 | 4.26× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,198.1 | 3,096.7 | 4.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 919.0 | 215.5 | 4.26× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,337.0 | 548.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,452.5 | 575.0 | 4.27× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,104.0 | 493.0 | 4.27× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,189.5 | 513.0 | 4.27× faster |
| std | 1,024 elements | 10,884.9 | 2,546.4 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,001.5 | 1,169.5 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,275.5 | 1,233.5 | 4.28× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,528.0 | 591.0 | 4.28× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,341.5 | 546.5 | 4.28× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,303.5 | 537.6 | 4.28× faster |
| broadcast shapes | 3 elements | 1,181.8 | 275.8 | 4.28× faster |
| Output reuse: radians | 512 × 3, float64 | 2,419.2 | 563.9 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,603.5 | 605.0 | 4.30× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,801.1 | 418.5 | 4.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,614.5 | 607.5 | 4.30× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,148.5 | 266.5 | 4.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,150.0 | 1,195.0 | 4.31× faster |
| identity | 2 × 2 | 1,537.9 | 356.3 | 4.32× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,810.1 | 418.8 | 4.32× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,550.0 | 589.0 | 4.33× faster |
| repeat | 3 elements | 855.6 | 197.6 | 4.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 4,981.0 | 1,147.5 | 4.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,169.0 | 269.0 | 4.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,673.0 | 1,304.0 | 4.35× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,367.0 | 543.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,650.5 | 1,065.5 | 4.36× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,333.0 | 534.5 | 4.36× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,327.0 | 532.5 | 4.37× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,772.5 | 1,319.0 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,554.5 | 1,040.5 | 4.38× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,364.0 | 768.1 | 4.38× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,225.5 | 279.5 | 4.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,764.7 | 629.8 | 4.39× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,387.5 | 543.5 | 4.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 4,965.5 | 1,130.0 | 4.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,695.5 | 1,068.5 | 4.39× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,502.5 | 569.0 | 4.40× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,761.9 | 627.1 | 4.40× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,476.0 | 562.0 | 4.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,176.5 | 492.5 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,193.0 | 1,172.5 | 4.43× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,323.0 | 748.8 | 4.44× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,630.5 | 591.5 | 4.45× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,770.3 | 397.4 | 4.45× faster |
| meshgrid | two 32-element vectors | 11,988.4 | 2,689.1 | 4.46× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,675.3 | 1,945.6 | 4.46× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,757.0 | 1,064.5 | 4.47× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,830.0 | 1,974.8 | 4.47× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,283.5 | 287.0 | 4.47× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,268.5 | 1,175.2 | 4.48× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,340.5 | 522.0 | 4.48× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,138.0 | 253.5 | 4.49× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,508.5 | 558.5 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,267.0 | 282.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,307.5 | 513.5 | 4.49× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,505.5 | 557.5 | 4.49× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,518.0 | 560.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,517.0 | 559.5 | 4.50× faster |
| positive | 1,024 elements | 860.5 | 191.1 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,512.5 | 1,000.5 | 4.51× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,558.0 | 567.0 | 4.51× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,445.5 | 542.0 | 4.51× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,488.5 | 551.0 | 4.52× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,322.0 | 514.0 | 4.52× faster |
| Output reuse: var | 512 × 3, float64 | 28,506.6 | 6,299.8 | 4.53× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,287.3 | 1,167.9 | 4.53× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,240.0 | 494.5 | 4.53× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,137.0 | 251.0 | 4.53× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,419.0 | 533.5 | 4.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,559.5 | 1,224.0 | 4.54× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,560.5 | 563.5 | 4.54× faster |
| where | 3 elements | 836.7 | 184.0 | 4.55× faster |
| identity | 32 × 32 | 2,036.3 | 447.5 | 4.55× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,442.5 | 536.5 | 4.55× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,345.5 | 514.5 | 4.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,535.5 | 556.0 | 4.56× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,347.0 | 514.0 | 4.57× faster |
| matmul | 3 elements | 781.5 | 171.1 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,390.5 | 522.5 | 4.58× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,378.5 | 519.5 | 4.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,216.0 | 483.5 | 4.58× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,555.5 | 557.5 | 4.58× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,842.5 | 6,290.0 | 4.59× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,411.0 | 525.5 | 4.59× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,533.0 | 552.0 | 4.59× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,134.5 | 247.0 | 4.59× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,283.5 | 497.0 | 4.59× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,334.0 | 507.5 | 4.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,285.5 | 496.5 | 4.60× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,413.5 | 523.5 | 4.61× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,442.5 | 529.5 | 4.61× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,874.0 | 6,258.0 | 4.61× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,418.5 | 524.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,359.0 | 510.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,346.0 | 507.0 | 4.63× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,287.4 | 2,005.9 | 4.63× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,456.0 | 530.0 | 4.63× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,155.0 | 248.5 | 4.65× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,129.0 | 242.5 | 4.66× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,869.5 | 1,045.5 | 4.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,399.0 | 515.0 | 4.66× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,356.5 | 505.5 | 4.66× faster |
| broadcast to | 1,024 elements | 2,169.8 | 465.2 | 4.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,983.5 | 1,282.5 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,349.5 | 503.5 | 4.67× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 958.1 | 205.3 | 4.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 5,511.3 | 1,179.9 | 4.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,968.5 | 635.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,352.5 | 502.5 | 4.68× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,687.5 | 1,001.0 | 4.68× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,426.5 | 517.5 | 4.69× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,566.0 | 547.0 | 4.69× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,423.5 | 516.5 | 4.69× faster |
| Output reuse: std | 512 × 3, float64 | 29,744.2 | 6,336.6 | 4.69× faster |
| broadcast to | 3 elements | 2,182.2 | 464.7 | 4.70× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,438.5 | 519.0 | 4.70× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,489.0 | 529.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,505.0 | 531.5 | 4.71× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 695.2 | 147.5 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,536.5 | 538.0 | 4.71× faster |
| fabs | 1,024 elements | 1,792.6 | 380.2 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,520.5 | 534.0 | 4.72× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,145.5 | 242.5 | 4.72× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,862.2 | 817.1 | 4.73× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,423.5 | 512.0 | 4.73× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,689.5 | 566.9 | 4.74× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,055.0 | 1,064.0 | 4.75× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,863.5 | 5,231.5 | 4.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,866.0 | 603.0 | 4.75× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,549.6 | 536.3 | 4.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,563.0 | 539.0 | 4.76× faster |
| 2D vector subtraction | existing row, tuple as left operand | 701.4 | 147.5 | 4.76× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,367.5 | 497.5 | 4.76× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,577.4 | 541.0 | 4.76× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,556.0 | 535.5 | 4.77× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,134.0 | 237.5 | 4.77× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,497.0 | 521.5 | 4.79× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,361.0 | 492.5 | 4.79× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,374.5 | 495.0 | 4.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,388.5 | 497.0 | 4.81× faster |
| 2D vector addition | existing row, tuple as left operand | 716.7 | 148.9 | 4.81× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 14,213.9 | 2,952.5 | 4.81× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,846.0 | 591.0 | 4.82× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,442.0 | 506.5 | 4.82× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,561.5 | 531.0 | 4.82× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,632.9 | 6,136.9 | 4.83× faster |
| 2D vector subtraction | existing row, tuple as right operand | 699.6 | 144.3 | 4.85× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,854.3 | 6,150.7 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,459.0 | 506.5 | 4.85× faster |
| 3D vector addition | existing row, tuple as left operand | 738.3 | 151.9 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,703.5 | 556.0 | 4.86× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 725.1 | 149.0 | 4.87× faster |
| Output reuse: mean | 512 × 3, float64 | 11,469.0 | 2,355.7 | 4.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,527.5 | 519.0 | 4.87× faster |
| 2D vector addition | existing row, tuple as right operand | 715.9 | 147.0 | 4.87× faster |
| Arguments: std correction | 512 × 3, float64 | 29,736.5 | 6,103.6 | 4.87× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 724.1 | 148.5 | 4.88× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,246.0 | 255.5 | 4.88× faster |
| 3D vector addition | existing row, tuple as right operand | 741.3 | 151.9 | 4.88× faster |
| 3D vector subtraction | existing row, tuple as left operand | 734.6 | 150.3 | 4.89× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,583.0 | 937.5 | 4.89× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,544.5 | 520.5 | 4.89× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,470.0 | 504.0 | 4.90× faster |
| interp.unordered | 1,024 elements | 61,404.2 | 12,510.0 | 4.91× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,497.0 | 508.5 | 4.91× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,302.8 | 265.3 | 4.91× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,401.5 | 489.0 | 4.91× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 716.8 | 145.7 | 4.92× faster |
| vecdot | 3 elements | 750.4 | 151.9 | 4.94× faster |
| 3D vector subtraction | existing row, tuple as right operand | 735.6 | 148.7 | 4.95× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 700.3 | 141.3 | 4.96× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,400.5 | 484.0 | 4.96× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,539.5 | 511.5 | 4.96× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,480.0 | 498.0 | 4.98× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,831.5 | 970.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,658.5 | 533.0 | 4.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,434.5 | 1,287.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,625.0 | 523.5 | 5.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 763.2 | 151.5 | 5.04× faster |
| array | 1,024 elements | 29,826.2 | 5,917.1 | 5.04× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,452.5 | 486.5 | 5.04× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,456.1 | 1,476.6 | 5.05× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 753.9 | 149.3 | 5.05× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,411.0 | 475.0 | 5.08× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 733.2 | 144.2 | 5.08× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,434.1 | 477.1 | 5.10× faster |
| outer | 3 elements | 1,774.0 | 347.6 | 5.10× faster |
| Arguments: var correction | 512 × 3, float64 | 28,288.4 | 5,541.9 | 5.10× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,570.0 | 498.0 | 5.16× faster |
| radians | 1,024 elements | 1,807.2 | 349.3 | 5.17× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,650.5 | 511.0 | 5.19× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,924.3 | 5,558.8 | 5.20× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,794.2 | 5,510.0 | 5.23× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,268.5 | 4,637.0 | 5.23× faster |
| zeros like: dtype=bool | 8 elements | 1,056.0 | 201.0 | 5.25× faster |
| linspace | 1,024 elements | 5,258.4 | 996.0 | 5.28× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,910.1 | 550.2 | 5.29× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,158.4 | 12,829.5 | 5.31× faster |
| deg2rad | 1,024 elements | 1,797.7 | 337.4 | 5.33× faster |
| searchsorted | 3 elements | 885.6 | 166.2 | 5.33× faster |
| Array method: mean | 1,024 elements | 2,427.6 | 454.7 | 5.34× faster |
| integer operator.matmul | 3 elements, int64 | 775.9 | 145.3 | 5.34× faster |
| zeros like: dtype=int | 8 elements | 1,034.3 | 192.7 | 5.37× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,933.9 | 541.9 | 5.41× faster |
| zeros like: dtype=float | 8 elements | 1,038.3 | 191.4 | 5.42× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,386.9 | 991.7 | 5.43× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,797.4 | 873.6 | 5.49× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 79,985.0 | 14,501.0 | 5.52× faster |
| Arguments: interp period | 8 elements | 9,210.1 | 1,663.6 | 5.54× faster |
| Array method: all | 3 elements | 985.7 | 178.0 | 5.54× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,078.9 | 1,817.4 | 5.55× faster |
| meshgrid | two 3-element vectors | 10,756.6 | 1,936.9 | 5.55× faster |
| around | 3 elements | 956.2 | 171.6 | 5.57× faster |
| zeros like: dtype=bool | 512 elements | 1,143.3 | 204.5 | 5.59× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,332.8 | 11,887.2 | 5.66× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,931.9 | 1,573.2 | 5.68× faster |
| Array method: sum | 3 elements | 611.6 | 107.5 | 5.69× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,210.5 | 382.5 | 5.78× faster |
| argsort | 3 elements, non-monotonic | 1,165.0 | 201.4 | 5.78× faster |
| zeros like: dtype=int | 512 elements | 1,320.8 | 227.8 | 5.80× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,168.8 | 889.5 | 5.81× faster |
| interp.periodic | 3 elements | 8,945.6 | 1,528.8 | 5.85× faster |
| zeros like: dtype=float | 512 elements | 1,330.5 | 226.5 | 5.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,667.5 | 622.0 | 5.90× faster |
| argmax | 3 elements | 907.3 | 153.6 | 5.91× faster |
| isclose | 1,024 elements | 16,764.1 | 2,815.4 | 5.95× faster |
| inner | 3 elements | 736.2 | 123.2 | 5.98× faster |
| argmin | 3 elements | 913.6 | 152.8 | 5.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,782.0 | 632.0 | 5.98× faster |
| 2D vector cross product | pre-existing rows | 446.9 | 74.0 | 6.04× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,790.0 | 627.5 | 6.04× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,548.5 | 421.5 | 6.05× faster |
| operator.matmul | 3 elements | 795.0 | 131.3 | 6.05× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,562.5 | 423.0 | 6.06× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,597.1 | 260.3 | 6.14× faster |
| Array protocol: repr | 1,024 int64 elements | 29,820.2 | 4,817.4 | 6.19× faster |
| sum | 1,024 elements | 1,603.4 | 259.0 | 6.19× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,450.5 | 395.5 | 6.20× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,228.7 | 680.0 | 6.22× faster |
| random.uniform | 3 elements | 1,628.3 | 256.8 | 6.34× faster |
| in-place left shift | 3 elements | 901.5 | 142.0 | 6.35× faster |
| in-place bitwise or | 3 elements | 878.5 | 138.0 | 6.37× faster |
| ones like | 3 elements | 1,043.4 | 163.8 | 6.37× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,080.5 | 954.2 | 6.37× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 64,254.8 | 10,071.6 | 6.38× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,172.3 | 652.1 | 6.40× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,822.9 | 2,004.1 | 6.40× faster |
| in-place right shift | 3 elements | 897.0 | 140.0 | 6.41× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,594.7 | 403.8 | 6.43× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,837.6 | 3,542.3 | 6.45× faster |
| hstack | 3 elements | 1,222.9 | 189.6 | 6.45× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,769.0 | 272.1 | 6.50× faster |
| in-place bitwise xor | 3 elements | 911.0 | 140.0 | 6.51× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,421.0 | 371.5 | 6.52× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,411.5 | 370.0 | 6.52× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,318.0 | 355.0 | 6.53× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,240.5 | 342.5 | 6.54× faster |
| in-place bitwise and | 3 elements | 906.0 | 138.0 | 6.57× faster |
| ptp | 3 elements | 2,033.8 | 307.3 | 6.62× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,674.8 | 252.1 | 6.64× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,554.8 | 684.4 | 6.66× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,831.3 | 272.9 | 6.71× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,703.1 | 5,441.9 | 6.74× faster |
| Output reuse: all | 512 × 3, float64 | 8,364.7 | 1,238.7 | 6.75× faster |
| round | 3 elements | 886.7 | 131.1 | 6.76× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,241.8 | 182.7 | 6.80× faster |
| Array method: mean | 3 elements | 2,052.2 | 300.9 | 6.82× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,973.0 | 435.5 | 6.83× faster |
| Arguments: unique options | 512 elements | 31,373.8 | 4,594.8 | 6.83× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,477.5 | 4,589.1 | 6.86× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 69,158.0 | 10,042.7 | 6.89× faster |
| allclose | 1,024 elements | 19,145.0 | 2,767.5 | 6.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,294.5 | 331.5 | 6.92× faster |
| isneginf | 3 elements | 1,209.0 | 173.9 | 6.95× faster |
| Output reuse: sum | 8 × 3, float64 | 1,886.0 | 271.1 | 6.96× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,413.0 | 344.5 | 7.00× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,334.5 | 618.8 | 7.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,230.0 | 1,591.0 | 7.06× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,445.3 | 204.7 | 7.06× faster |
| linspace: dtype=int64 | 8 samples | 5,720.7 | 808.4 | 7.08× faster |
| zeros like | 1,024 elements | 1,276.6 | 180.3 | 7.08× faster |
| indices | 2 × 2 | 2,208.4 | 311.6 | 7.09× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,372.5 | 334.5 | 7.09× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,837.9 | 2,792.3 | 7.10× faster |
| tile | 1,024 elements | 2,846.5 | 399.6 | 7.12× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,549.5 | 354.5 | 7.19× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,389.5 | 332.0 | 7.20× faster |
| ravel multi index | 1,024 elements | 6,073.0 | 842.7 | 7.21× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 32,450.1 | 4,434.5 | 7.32× faster |
| Output reuse: prod | 8 × 3, float64 | 1,816.9 | 243.9 | 7.45× faster |
| cumsum | 3 elements | 1,356.7 | 182.0 | 7.45× faster |
| Output reuse: all | 8 × 3, float64 | 1,862.7 | 249.3 | 7.47× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,647.0 | 618.9 | 7.51× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,323.5 | 308.5 | 7.53× faster |
| ones | 3 elements | 816.3 | 108.1 | 7.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,635.0 | 2,067.0 | 7.56× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,665.8 | 615.1 | 7.59× faster |
| clip | 3 elements | 1,703.7 | 221.9 | 7.68× faster |
| Output reuse: any | 8 × 3, float64 | 1,862.0 | 241.3 | 7.72× faster |
| Output reuse: amax | 8 × 3, float64 | 2,100.9 | 270.6 | 7.76× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 294.5 | 7.78× faster |
| Output reuse: amin | 8 × 3, float64 | 2,124.5 | 271.4 | 7.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,220.0 | 1,927.0 | 7.90× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,689.4 | 213.6 | 7.91× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,427.5 | 305.5 | 7.95× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,737.0 | 594.0 | 7.97× faster |
| 2D vector dot product | pre-existing rows | 543.0 | 68.0 | 7.99× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,317.4 | 7,649.2 | 8.02× faster |
| dot | 3 elements | 540.9 | 67.4 | 8.03× faster |
| mean | 1,024 elements | 2,643.1 | 328.5 | 8.05× faster |
| 3D vector dot product | pre-existing rows | 541.4 | 67.2 | 8.06× faster |
| Output reuse: amin | 512 × 3, float64 | 19,031.2 | 2,356.0 | 8.08× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,667.0 | 3,287.0 | 8.11× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,020.8 | 7,601.8 | 8.16× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,036.1 | 7,600.1 | 8.16× faster |
| zeros like | 3 elements | 961.7 | 116.8 | 8.23× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,479.8 | 177.6 | 8.33× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,921.1 | 2,388.1 | 8.34× faster |
| prod | 3 elements | 1,273.2 | 152.5 | 8.35× faster |
| Output reuse: amax | 512 × 3, float64 | 18,980.0 | 2,272.5 | 8.35× faster |
| diagflat | 32 elements | 4,447.0 | 530.3 | 8.39× faster |
| unique: return index | 8 elements | 4,688.8 | 558.7 | 8.39× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,104.7 | 7,444.8 | 8.48× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,910.4 | 576.7 | 8.51× faster |
| any | 3 elements | 1,821.3 | 213.7 | 8.52× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,600.8 | 187.4 | 8.54× faster |
| linspace: dtype=float64 | 8 samples | 4,797.7 | 555.3 | 8.64× faster |
| squared length | 3 elements | 581.1 | 66.8 | 8.70× faster |
| 2D vector squared length | pre-existing rows | 582.8 | 66.9 | 8.71× faster |
| 3D vector squared length | pre-existing rows | 584.5 | 66.9 | 8.74× faster |
| cumprod | 3 elements | 1,227.1 | 138.4 | 8.87× faster |
| determinant | 3 × 3 | 2,336.9 | 262.7 | 8.90× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,879.2 | 2,198.3 | 9.04× faster |
| linspace: dtype=bool | 8 samples | 5,221.2 | 574.2 | 9.09× faster |
| diagflat | 3 elements | 3,975.6 | 435.4 | 9.13× faster |
| linalg.det | 3 × 3 | 2,425.7 | 262.7 | 9.23× faster |
| isposinf | 3 elements | 1,567.4 | 167.1 | 9.38× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,429.8 | 6,110.8 | 9.40× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,508.8 | 6,103.0 | 9.42× faster |
| linspace: endpoint=False | 8 samples | 3,844.9 | 407.4 | 9.44× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,658.5 | 174.9 | 9.48× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,486.0 | 3,080.5 | 9.57× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,906.0 | 194.9 | 9.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,278.0 | 1,557.5 | 9.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,222.0 | 1,548.0 | 9.83× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,611.1 | 2,197.4 | 9.83× faster |
| Output reuse: prod | 512 × 3, float64 | 8,710.6 | 883.3 | 9.86× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,875.0 | 189.4 | 9.90× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,988.7 | 6,043.8 | 9.93× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 60,081.9 | 6,040.2 | 9.95× faster |
| linspace: retstep=True | 8 samples | 4,474.7 | 444.0 | 10.08× faster |
| Output reuse: any | 512 × 3, float64 | 7,467.0 | 738.0 | 10.12× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,244.7 | 906.2 | 10.20× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,968.0 | 192.7 | 10.21× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,908.1 | 283.5 | 10.26× faster |
| any | 1,024 elements | 2,215.7 | 214.2 | 10.34× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,896.0 | 276.5 | 10.47× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,651.4 | 346.0 | 10.55× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,657.2 | 342.8 | 10.67× faster |
| amin | 3 elements | 1,249.5 | 114.4 | 10.92× faster |
| sum | 3 elements | 1,291.3 | 117.6 | 10.98× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,453.0 | 5,497.5 | 11.00× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,459.2 | 5,436.9 | 11.12× faster |
| unravel index | 1,024 elements | 15,393.9 | 1,358.4 | 11.33× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,885.7 | 254.3 | 11.35× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,113.9 | 5,544.6 | 11.38× faster |
| amax | 3 elements | 1,300.4 | 113.9 | 11.42× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,758.9 | 1,371.5 | 11.49× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,338.0 | 5,496.5 | 11.52× faster |
| nansum | 3 elements, finite/NaN | 3,447.1 | 297.4 | 11.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,103.5 | 1,042.0 | 11.62× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,705.7 | 5,471.5 | 11.64× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,919.0 | 1,278.5 | 11.67× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 63,176.5 | 5,409.1 | 11.68× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,910.0 | 1,274.5 | 11.70× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,976.9 | 5,431.4 | 11.78× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,046.5 | 1,010.5 | 11.92× faster |
| tile | 3 elements | 2,287.9 | 191.4 | 11.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,896.5 | 982.5 | 12.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,181.0 | 994.5 | 12.25× faster |
| mean | 3 elements | 2,287.7 | 186.3 | 12.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,621.5 | 366.0 | 12.63× faster |
| 3D vector distance | pre-existing rows | 1,544.4 | 120.4 | 12.83× faster |
| all | 3 elements | 1,658.6 | 129.1 | 12.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,249.5 | 1,024.0 | 12.94× faster |
| distance | 3 elements | 1,565.0 | 120.3 | 13.01× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 279,558.5 | 21,475.4 | 13.02× faster |
| roll | 1,024 elements | 6,417.3 | 492.4 | 13.03× faster |
| 2D vector distance | pre-existing rows | 1,560.7 | 119.3 | 13.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,214.0 | 1,008.5 | 13.10× faster |
| linalg.norm | 3 elements | 1,041.5 | 78.8 | 13.22× faster |
| argwhere | 3 elements | 1,952.1 | 147.1 | 13.27× faster |
| 3D vector length (norm) | pre-existing rows | 1,042.2 | 78.5 | 13.28× faster |
| squared distance | 3 elements | 1,024.6 | 76.3 | 13.43× faster |
| 2D vector length (norm) | pre-existing rows | 1,044.2 | 77.7 | 13.44× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,054.5 | 964.5 | 13.53× faster |
| unique: axis=0, return counts | 512 × 2 | 196,649.8 | 14,497.6 | 13.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,974.5 | 955.5 | 13.58× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,954.1 | 216.9 | 13.62× faster |
| 2D vector squared distance | pre-existing rows | 1,025.5 | 75.2 | 13.64× faster |
| random.randint | 3 elements | 3,973.4 | 285.8 | 13.90× faster |
| 3D vector squared distance | pre-existing rows | 1,065.9 | 76.4 | 13.95× faster |
| Output reuse: mean | 8 × 3, float64 | 3,903.4 | 276.1 | 14.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,553.0 | 318.5 | 14.30× faster |
| unique: axis=0, return index | 512 × 2 | 206,085.2 | 14,301.7 | 14.41× faster |
| normalize | 3 elements | 1,773.5 | 120.7 | 14.69× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,470.9 | 167.2 | 14.78× faster |
| 2D vector normalization | pre-existing rows | 1,803.0 | 120.7 | 14.94× faster |
| 3D vector normalization | pre-existing rows | 1,821.5 | 120.4 | 15.13× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,042.2 | 14,900.0 | 15.37× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,535.0 | 742.0 | 15.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,267.5 | 716.5 | 15.73× faster |
| roll | 3 elements | 5,759.5 | 362.8 | 15.88× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,086.2 | 191.3 | 16.13× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,318.0 | 699.5 | 16.18× faster |
| linspace | 3 elements | 4,047.9 | 248.5 | 16.29× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,740.0 | 717.5 | 16.36× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,321.1 | 854.0 | 16.77× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,381.5 | 730.0 | 16.96× faster |
| Output reuse: var | 8 × 3, float64 | 9,649.8 | 557.0 | 17.32× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,666.5 | 730.5 | 17.34× faster |
| Output reuse: std | 8 × 3, float64 | 10,203.8 | 588.2 | 17.35× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,699.6 | 269.8 | 17.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,262.5 | 695.0 | 17.64× faster |
| unique: return counts | 8 elements | 8,754.2 | 491.4 | 17.81× faster |
| nanmin | 3 elements, finite/NaN | 2,502.2 | 139.6 | 17.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,735.0 | 699.5 | 18.21× faster |
| nanmax | 3 elements, finite/NaN | 2,495.5 | 136.9 | 18.23× faster |
| Arguments: unique equal nan | 8 elements | 8,569.9 | 461.2 | 18.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,626.0 | 544.0 | 19.53× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,924.1 | 472.6 | 21.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,125.0 | 529.5 | 21.01× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,474.0 | 485.7 | 21.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,520.0 | 484.0 | 21.74× faster |
| Array protocol: contains | 3 int64 elements | 1,505.3 | 67.7 | 22.23× faster |
| Arguments: var correction | 8 × 3, float64 | 9,801.8 | 437.7 | 22.39× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,078.3 | 795.9 | 22.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,068.5 | 485.0 | 22.82× faster |
| Arguments: std correction | 8 × 3, float64 | 10,409.4 | 450.2 | 23.12× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,403.0 | 446.2 | 23.31× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,874.9 | 415.2 | 23.78× faster |
| Arguments: unique options | 8 elements | 18,254.7 | 746.1 | 24.47× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,518.5 | 510.0 | 24.55× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,860.0 | 519.0 | 24.78× faster |
| isclose | 3 elements | 13,153.5 | 509.2 | 25.83× faster |
| unique | 3 elements | 7,167.0 | 275.8 | 25.99× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,062.0 | 528.5 | 26.61× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,102.0 | 520.0 | 27.12× faster |
| std | 3 elements | 9,260.5 | 275.3 | 33.64× faster |
| allclose | 3 elements | 15,095.6 | 349.8 | 43.15× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,035.1 | 880.9 | 47.72× faster |
| unique: axis=0, return index | 8 × 2 | 32,013.8 | 646.6 | 49.51× faster |
| unique: axis=0, return counts | 8 × 2 | 38,711.1 | 663.9 | 58.31× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,325.4 | 872.4 | 58.83× faster |
| 3D vector cross product | pre-existing rows | 14,948.4 | 129.9 | 115.08× faster |
| cross | 3 elements | 14,964.2 | 129.0 | 116.00× faster |
| Array protocol: repr | 3 int64 elements | 19,191.6 | 104.3 | 184.00× faster |
| coplanar | 4 points | 20,819.5 | 70.7 | 294.48× faster |
| coplanar | 1,024 points | 1,095,400.0 | 2,327.7 | 470.59× faster |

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

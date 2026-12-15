# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 11:46 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1861/1997**
Median nvarray vs NumPy: **2.50× faster** · Average nvarray vs NumPy: **4.42× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 773.6 | 2,505.5 | 3.24× slower |
| floor **NumPy wins** | 1,024 elements | 607.7 | 1,912.6 | 3.15× slower |
| rint **NumPy wins** | 1,024 elements | 635.9 | 1,956.9 | 3.08× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 767.0 | 2,231.8 | 2.91× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 774.9 | 2,221.6 | 2.87× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 776.9 | 2,043.9 | 2.63× slower |
| ceil **NumPy wins** | 1,024 elements | 594.3 | 1,487.5 | 2.50× slower |
| right shift **NumPy wins** | 1,024 elements | 720.5 | 1,704.2 | 2.37× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,430.9 | 3,346.0 | 2.34× slower |
| trunc **NumPy wins** | 1,024 elements | 662.2 | 1,443.1 | 2.18× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 785.5 | 1,686.5 | 2.15× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,175.3 | 12,321.9 | 2.00× slower |
| fmin.different **NumPy wins** | 1,024 elements | 731.2 | 1,457.9 | 1.99× slower |
| fmin **NumPy wins** | 1,024 elements | 784.1 | 1,505.1 | 1.92× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,755.5 | 3,341.0 | 1.90× slower |
| fmax **NumPy wins** | 1,024 elements | 801.5 | 1,496.2 | 1.87× slower |
| divide **NumPy wins** | 1,024 elements | 937.4 | 1,742.9 | 1.86× slower |
| true divide **NumPy wins** | 1,024 elements | 937.9 | 1,742.8 | 1.86× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,648.0 | 8,574.0 | 1.84× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,699.0 | 4,762.2 | 1.76× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,835.5 | 8,506.0 | 1.76× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,616.3 | 2,830.6 | 1.75× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,373.8 | 2,251.8 | 1.64× slower |
| minimum **NumPy wins** | 1,024 elements | 656.5 | 1,053.2 | 1.60× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,406.5 | 2,251.4 | 1.60× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,427.5 | 8,679.5 | 1.60× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,822.4 | 12,481.7 | 1.60× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,491.0 | 8,636.5 | 1.57× slower |
| maximum **NumPy wins** | 1,024 elements | 668.9 | 1,051.1 | 1.57× slower |
| sign **NumPy wins** | 1,024 elements | 1,188.6 | 1,858.0 | 1.56× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 628.9 | 979.5 | 1.56× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,053.0 | 4,749.8 | 1.56× slower |
| power **NumPy wins** | 1,024 elements | 16,676.4 | 25,821.7 | 1.55× slower |
| pow **NumPy wins** | 1,024 elements | 16,699.9 | 25,844.0 | 1.55× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,587.2 | 2,454.7 | 1.55× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,927.9 | 6,019.5 | 1.53× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 25,074.9 | 38,413.5 | 1.53× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,390.1 | 2,112.2 | 1.52× slower |
| Array method: min **NumPy wins** | 1,024 elements | 715.5 | 1,084.6 | 1.52× slower |
| round **NumPy wins** | 1,024 elements | 1,246.2 | 1,888.3 | 1.52× slower |
| Array method: max **NumPy wins** | 1,024 elements | 719.1 | 1,086.2 | 1.51× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,874.5 | 26,416.0 | 1.48× slower |
| around **NumPy wins** | 1,024 elements | 1,317.5 | 1,939.9 | 1.47× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,450.7 | 2,115.9 | 1.46× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 800.1 | 1,158.4 | 1.45× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 815.6 | 1,173.6 | 1.44× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 1,187.0 | 1,676.0 | 1.41× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 660.6 | 929.1 | 1.41× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 690.2 | 964.9 | 1.40× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,146.7 | 1,587.8 | 1.38× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,244.2 | 12,724.3 | 1.38× slower |
| equal **NumPy wins** | 1,024 elements | 546.4 | 745.2 | 1.36× slower |
| not equal **NumPy wins** | 1,024 elements | 541.3 | 737.8 | 1.36× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,525.0 | 6,153.5 | 1.36× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,080.0 | 2,807.5 | 1.35× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,153.5 | 2,886.3 | 1.34× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,244.3 | 8,355.6 | 1.34× slower |
| isnan **NumPy wins** | 1,024 elements | 557.6 | 711.9 | 1.28× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,876.5 | 6,224.0 | 1.28× slower |
| greater equal **NumPy wins** | 1,024 elements | 529.3 | 672.2 | 1.27× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,601.6 | 4,572.4 | 1.27× slower |
| greater **NumPy wins** | 1,024 elements | 548.4 | 692.4 | 1.26× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,958.9 | 18,804.8 | 1.26× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,126.0 | 7,579.5 | 1.24× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,101.5 | 7,539.5 | 1.24× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 21,493.5 | 26,398.0 | 1.23× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,707.9 | 4,536.2 | 1.22× slower |
| arctan **NumPy wins** | 1,024 elements | 6,197.4 | 7,567.8 | 1.22× slower |
| vecdot **NumPy wins** | 1,024 elements | 771.9 | 939.6 | 1.22× slower |
| logical or **NumPy wins** | 1,024 elements | 1,594.5 | 1,935.6 | 1.21× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 801.2 | 961.4 | 1.20× slower |
| isfinite **NumPy wins** | 1,024 elements | 595.7 | 714.7 | 1.20× slower |
| less **NumPy wins** | 1,024 elements | 578.3 | 689.8 | 1.19× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 813.2 | 964.5 | 1.19× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,051.0 | 1,245.5 | 1.19× slower |
| less equal **NumPy wins** | 1,024 elements | 562.3 | 665.7 | 1.18× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,204.0 | 1,421.2 | 1.18× slower |
| left shift **NumPy wins** | 1,024 elements | 679.1 | 801.3 | 1.18× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 799.2 | 938.9 | 1.17× slower |
| sqrt out **NumPy wins** | 512 elements | 776.3 | 905.2 | 1.17× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,495.0 | 1,742.4 | 1.17× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,589.6 | 1,850.7 | 1.16× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,355.5 | 6,214.5 | 1.16× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,376.0 | 6,211.0 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,530.5 | 21,403.0 | 1.16× slower |
| isinf **NumPy wins** | 1,024 elements | 582.9 | 672.8 | 1.15× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 579.9 | 664.5 | 1.15× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,680.5 | 19,030.5 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,706.5 | 19,036.5 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,073.0 | 21,418.5 | 1.12× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 712.6 | 796.9 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,951.0 | 18,894.0 | 1.11× slower |
| 2D arcsin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 908.0 | 1,011.5 | 1.11× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,994.0 | 21,121.5 | 1.11× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,516.6 | 2,795.0 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,042.5 | 18,893.0 | 1.11× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,096.5 | 21,103.5 | 1.11× slower |
| integer maximum **NumPy wins** | 1,024 elements, int64 | 633.0 | 695.4 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,597.5 | 21,506.0 | 1.10× slower |
| integer minimum **NumPy wins** | 1,024 elements, int64 | 635.2 | 696.1 | 1.10× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,195.1 | 69,025.7 | 1.09× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 608.0 | 663.9 | 1.09× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,626.5 | 14,724.9 | 1.08× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,560.0 | 20,007.5 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,842.5 | 21,325.5 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,830.0 | 19,125.0 | 1.07× slower |
| logical and **NumPy wins** | 1,024 elements | 1,608.0 | 1,720.9 | 1.07× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,738.0 | 20,047.5 | 1.07× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,621.4 | 69,036.7 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,941.5 | 19,132.5 | 1.07× slower |
| argmin **NumPy wins** | 1,024 elements | 1,098.4 | 1,168.9 | 1.06× slower |
| argmax **NumPy wins** | 1,024 elements | 1,102.2 | 1,171.4 | 1.06× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,114.3 | 12,846.4 | 1.06× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,568.3 | 10,096.1 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 82.2 | 86.7 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 81.6 | 86.0 | 1.05× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 24,682.8 | 25,790.6 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 84.2 | 87.8 | 1.04× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 8,844.0 | 9,171.5 | 1.04× slower |
| logical not **NumPy wins** | 1,024 elements | 1,066.0 | 1,103.2 | 1.03× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, contiguous | 5,117.0 | 5,286.5 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,127.5 | 5,297.0 | 1.03× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,267.0 | 18,831.0 | 1.03× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,336.5 | 18,865.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 85.5 | 87.7 | 1.03× slower |
| divmod **NumPy wins** | 1,024 elements | 10,173.1 | 10,416.8 | 1.02× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 650.9 | 665.6 | 1.02× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 654.3 | 666.8 | 1.02× slower |
| 2D logical or with broadcast output **NumPy wins** | 512 × 3, int64/int64, contiguous | 3,805.0 | 3,874.0 | 1.02× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 657.3 | 667.2 | 1.02× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,137.5 | 17,386.0 | 1.01× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 656.3 | 665.1 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.1 | 47.4 | 1.01× slower |
| log **NumPy wins** | 1,024 elements | 6,083.5 | 6,099.3 | 1.00× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,303.5 | 5,313.5 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 47.0 | 47.0 | same speed |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,186.0 | 69,019.8 | 1.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,342.5 | 5,329.5 | 1.00× faster |
| integer operator.equal | 1,024 elements, int64 | 663.6 | 658.2 | 1.01× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 876.0 | 865.5 | 1.01× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,027.1 | 1,012.7 | 1.01× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,414.5 | 22,054.0 | 1.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,436.0 | 5,341.0 | 1.02× faster |
| power | 3 elements | 410.5 | 401.9 | 1.02× faster |
| integer operator.not equal | 1,024 elements, int64 | 671.7 | 656.8 | 1.02× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,111.6 | 1,086.8 | 1.02× faster |
| pow | 3 elements | 410.2 | 400.8 | 1.02× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,303.0 | 1,269.0 | 1.03× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,647.5 | 17,131.0 | 1.03× faster |
| integer operator.greater | 1,024 elements, int64 | 683.2 | 658.0 | 1.04× faster |
| Output reuse: greater equal | 512 × 3, float64 | 800.2 | 770.3 | 1.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,420.5 | 8,096.7 | 1.04× faster |
| integer mod | 1,024 elements, int64 | 8,450.2 | 8,112.3 | 1.04× faster |
| integer remainder | 1,024 elements, int64 | 8,449.2 | 8,110.7 | 1.04× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 71,960.8 | 68,961.0 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,716.1 | 60,021.9 | 1.04× faster |
| Output reuse: arctan | 512 × 3, float64 | 11,172.7 | 10,548.2 | 1.06× faster |
| integer operator.less | 1,024 elements, int64 | 698.9 | 658.6 | 1.06× faster |
| normalize | 1,024 elements | 2,648.4 | 2,491.7 | 1.06× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,109.5 | 1,039.5 | 1.07× faster |
| Array method: astype | 1,024 elements | 814.4 | 762.5 | 1.07× faster |
| integer operator.less equal | 1,024 elements, int64 | 704.0 | 658.3 | 1.07× faster |
| unique | 1,024 elements | 10,586.0 | 9,870.6 | 1.07× faster |
| in-place mod | 1,024 elements | 9,046.5 | 8,431.5 | 1.07× faster |
| integer operator.greater equal | 1,024 elements, int64 | 711.5 | 657.8 | 1.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,516.0 | 3,249.5 | 1.08× faster |
| multiply | 1,024 elements | 644.3 | 593.5 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 285.0 | 261.0 | 1.09× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.9 | 129.0 | 1.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,800.0 | 5,308.5 | 1.09× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,594.4 | 3,282.7 | 1.09× faster |
| Output reuse: log1p | 8 × 3, float64 | 565.5 | 516.0 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,364.6 | 64,160.7 | 1.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,816.0 | 5,300.0 | 1.10× faster |
| ptp | 1,024 elements | 2,378.2 | 2,166.4 | 1.10× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,231.9 | 1,121.2 | 1.10× faster |
| Array method: tolist | 1,024 elements | 13,892.6 | 12,637.5 | 1.10× faster |
| square | 1,024 elements | 615.0 | 559.3 | 1.10× faster |
| log1p | 1,024 elements | 8,372.8 | 7,609.0 | 1.10× faster |
| Output reuse: log | 8 × 3, float64 | 522.7 | 474.7 | 1.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,875.5 | 5,319.5 | 1.10× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,013.5 | 916.5 | 1.11× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,586.1 | 15,901.8 | 1.11× faster |
| Output reuse: power | 8 × 3, float64 | 1,039.2 | 939.6 | 1.11× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,129.0 | 22,715.5 | 1.11× faster |
| mod | 1,024 elements | 8,045.4 | 7,259.4 | 1.11× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 933.0 | 840.0 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 885.5 | 796.5 | 1.11× faster |
| remainder | 1,024 elements | 8,054.7 | 7,232.8 | 1.11× faster |
| Array method: tolist | 3 elements | 124.8 | 111.9 | 1.12× faster |
| Output reuse: square | 512 × 3, float64 | 774.1 | 692.8 | 1.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,990.0 | 5,338.5 | 1.12× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,343.1 | 2,087.2 | 1.12× faster |
| linalg.norm | 1,024 elements | 1,181.4 | 1,052.1 | 1.12× faster |
| Array method: transpose | 3 elements | 236.5 | 210.5 | 1.12× faster |
| bitwise and | 1,024 elements | 609.2 | 542.0 | 1.12× faster |
| Output reuse: arcsin | 8 × 3, float64 | 525.7 | 467.0 | 1.13× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,273.0 | 22,429.0 | 1.13× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,467.5 | 2,187.4 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 139.5 | 123.1 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 138.7 | 122.3 | 1.13× faster |
| Array method: tobytes | 1,024 elements | 224.1 | 197.6 | 1.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,080.0 | 18,586.5 | 1.13× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,097.4 | 15,942.9 | 1.14× faster |
| bincount | 1,024 elements | 1,276.9 | 1,122.7 | 1.14× faster |
| arctan2 | 1,024 elements | 16,629.8 | 14,519.5 | 1.15× faster |
| remainder | 3 elements | 389.2 | 338.6 | 1.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,113.0 | 5,314.0 | 1.15× faster |
| mod | 3 elements | 389.7 | 338.5 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 139.0 | 120.6 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,712.0 | 4,939.5 | 1.16× faster |
| Arguments: asarray copy | 512 × 3, float64 | 138.6 | 119.8 | 1.16× faster |
| Output reuse: signbit | 512 × 3, float64 | 603.8 | 521.8 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,781.5 | 4,992.5 | 1.16× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,578.5 | 18,614.0 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 178.2 | 153.1 | 1.16× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,839.8 | 11,014.0 | 1.17× faster |
| Output reuse: degrees | 8 × 3, float64 | 400.2 | 341.9 | 1.17× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,512.3 | 2,145.3 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,803.0 | 4,954.5 | 1.17× faster |
| floor divide | 1,024 elements | 8,997.7 | 7,678.0 | 1.17× faster |
| Output reuse: trunc | 8 × 3, float64 | 386.8 | 329.5 | 1.17× faster |
| log2 | 1,024 elements | 7,406.4 | 6,301.3 | 1.18× faster |
| Array method: transpose | 1,024 elements | 236.9 | 201.0 | 1.18× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,881.5 | 4,988.5 | 1.18× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 984.5 | 832.5 | 1.18× faster |
| Output reuse: arctan | 8 × 3, float64 | 551.0 | 465.5 | 1.18× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,385.4 | 1,161.2 | 1.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,631.5 | 3,879.5 | 1.19× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,917.0 | 14,163.0 | 1.19× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,796.8 | 9,036.6 | 1.19× faster |
| Array method: tobytes | 3 elements | 107.2 | 89.4 | 1.20× faster |
| exp | 1,024 elements | 6,105.7 | 5,083.8 | 1.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,174.0 | 3,450.5 | 1.21× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 25,960.5 | 21,431.0 | 1.21× faster |
| square | 3 elements | 369.8 | 304.9 | 1.21× faster |
| operator.divmod | 1,024 elements | 10,187.5 | 8,396.5 | 1.21× faster |
| integer divmod | 1,024 elements, int64 | 10,145.8 | 8,361.9 | 1.21× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,193.0 | 2,631.5 | 1.21× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,023.5 | 16,485.3 | 1.21× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,389.1 | 1,132.8 | 1.23× faster |
| Output reuse: square | 8 × 3, float64 | 384.9 | 312.7 | 1.23× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,418.0 | 14,096.5 | 1.24× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,141.5 | 922.5 | 1.24× faster |
| floor divide | 3 elements | 391.5 | 316.3 | 1.24× faster |
| Output reuse: log2 | 8 × 3, float64 | 551.3 | 444.5 | 1.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,883.5 | 3,120.0 | 1.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,312.5 | 3,455.0 | 1.25× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,263.9 | 1,803.8 | 1.26× faster |
| Output reuse: exp | 8 × 3, float64 | 520.8 | 414.5 | 1.26× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,426.5 | 52,003.7 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,620.8 | 9,979.2 | 1.26× faster |
| trunc | 3 elements | 392.3 | 308.8 | 1.27× faster |
| arccos | 1,024 elements | 6,322.2 | 4,960.4 | 1.27× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 508.7 | 399.1 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,600.1 | 9,867.2 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,345.6 | 45,509.4 | 1.28× faster |
| count nonzero | 1,024 elements | 782.0 | 609.7 | 1.28× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,232.5 | 955.0 | 1.29× faster |
| Output reuse: exp | 512 × 3, float64 | 8,653.4 | 6,692.6 | 1.29× faster |
| Output reuse: log10 | 8 × 3, float64 | 613.5 | 473.1 | 1.30× faster |
| Output reuse: expm1 | 8 × 3, float64 | 548.3 | 421.9 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,702.1 | 9,762.4 | 1.30× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 702.2 | 537.5 | 1.31× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,471.0 | 16,425.5 | 1.31× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,542.5 | 16,474.5 | 1.31× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,359.5 | 1,039.2 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,511.5 | 7,252.5 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,413.0 | 7,147.5 | 1.32× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,308.0 | 993.0 | 1.32× faster |
| Arguments: astype dtype | 8 × 3, float64 | 352.3 | 267.4 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,001.0 | 2,276.0 | 1.32× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,056.3 | 2,299.5 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,652.5 | 1,243.0 | 1.33× faster |
| integer absolute | 1,024 elements, int64 | 600.7 | 449.8 | 1.34× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,831.5 | 5,097.5 | 1.34× faster |
| integer abs | 1,024 elements, int64 | 603.5 | 449.7 | 1.34× faster |
| arctan | 3 elements | 373.9 | 278.6 | 1.34× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,861.0 | 14,764.5 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.1 | 116.0 | 1.35× faster |
| Output reuse: divide | 512 × 3, float64 | 1,449.6 | 1,075.5 | 1.35× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,770.0 | 5,021.0 | 1.35× faster |
| integer negative | 1,024 elements, int64 | 506.0 | 375.2 | 1.35× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,768.5 | 5,016.5 | 1.35× faster |
| signbit | 1,024 elements | 531.7 | 393.8 | 1.35× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,986.5 | 2,950.0 | 1.35× faster |
| subtract | 1,024 elements | 768.6 | 568.4 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,204.0 | 3,098.5 | 1.36× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,390.8 | 1,023.2 | 1.36× faster |
| expm1 | 1,024 elements | 7,470.4 | 5,488.4 | 1.36× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.3 | 115.5 | 1.36× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,890.5 | 5,052.5 | 1.36× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 379.2 | 276.7 | 1.37× faster |
| squeeze | 1 × 3 | 281.4 | 204.2 | 1.38× faster |
| Arguments: take clip | 512 × 3, float64 | 2,468.3 | 1,790.6 | 1.38× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,487.9 | 1,797.8 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,042.0 | 2,197.5 | 1.38× faster |
| hypot | 1,024 elements | 9,078.9 | 6,551.7 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,099.0 | 2,956.0 | 1.39× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,553.0 | 19,854.0 | 1.39× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,033.5 | 2,901.0 | 1.39× faster |
| Array method: all | 1,024 elements | 1,297.8 | 928.7 | 1.40× faster |
| random.randint | 1,024 elements | 11,444.3 | 8,186.4 | 1.40× faster |
| log10 | 1,024 elements | 9,371.5 | 6,698.2 | 1.40× faster |
| Array method: ravel | 3 elements | 137.9 | 98.5 | 1.40× faster |
| Array method: ravel | 1,024 elements | 137.9 | 98.5 | 1.40× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,057.1 | 754.4 | 1.40× faster |
| operator.floordiv | 1,024 elements | 8,336.0 | 5,940.1 | 1.40× faster |
| integer multiply | 1,024 elements, int64 | 747.1 | 531.3 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,139.8 | 809.9 | 1.41× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,900.4 | 1,350.1 | 1.41× faster |
| amin | 1,024 elements | 1,460.4 | 1,034.4 | 1.41× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,825.5 | 14,037.5 | 1.41× faster |
| random.seed | seed value | 1,375.3 | 973.3 | 1.41× faster |
| integer floor divide | 1,024 elements, int64 | 8,397.6 | 5,942.5 | 1.41× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,199.5 | 19,844.5 | 1.42× faster |
| Output reuse: sin | 512 × 3, float64 | 10,382.0 | 7,296.3 | 1.42× faster |
| amax | 1,024 elements | 1,476.0 | 1,036.5 | 1.42× faster |
| Output reuse: floor divide | 8 × 3, float64 | 823.4 | 577.8 | 1.43× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,486.3 | 1,042.1 | 1.43× faster |
| Array method: prod | 1,024 elements | 1,717.5 | 1,203.9 | 1.43× faster |
| integer operator.absolute | 1,024 elements, int64 | 630.4 | 441.7 | 1.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,134.5 | 2,892.0 | 1.43× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,566.3 | 8,089.5 | 1.43× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,398.0 | 3,071.5 | 1.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,116.0 | 2,865.0 | 1.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,226.5 | 2,941.5 | 1.44× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,002.6 | 697.7 | 1.44× faster |
| add | 1,024 elements | 752.0 | 523.1 | 1.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,294.0 | 2,984.5 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,283.0 | 890.5 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,011.0 | 3,473.0 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,501.0 | 1,036.5 | 1.45× faster |
| take | 1,024 elements | 2,261.7 | 1,560.3 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,610.0 | 2,488.0 | 1.45× faster |
| frombuffer.writable | 3 elements | 239.0 | 164.6 | 1.45× faster |
| float64 | scalar 1,024 | 132.3 | 91.0 | 1.45× faster |
| integer add | 1,024 elements, int64 | 637.5 | 438.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,112.0 | 3,505.0 | 1.46× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,669.4 | 9,345.3 | 1.46× faster |
| float64 | scalar 3 | 132.1 | 90.3 | 1.46× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,207.0 | 15,173.0 | 1.46× faster |
| Output reuse: invert | 512 × 3, int64 | 651.4 | 445.0 | 1.46× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 542.0 | 368.0 | 1.47× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,232.3 | 836.5 | 1.47× faster |
| integer subtract | 1,024 elements, int64 | 639.5 | 433.9 | 1.47× faster |
| interp | 1,024 elements | 7,391.7 | 5,006.9 | 1.48× faster |
| Arguments: take clip | 8 × 3, float64 | 1,006.3 | 681.4 | 1.48× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,235.1 | 835.4 | 1.48× faster |
| Array method: reshape | 1,024 elements | 230.9 | 155.4 | 1.49× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,889.0 | 2,614.5 | 1.49× faster |
| atleast 1d | 1,024 elements | 243.0 | 163.3 | 1.49× faster |
| atleast 1d | 3 elements | 244.4 | 163.5 | 1.49× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,414.5 | 945.0 | 1.50× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,449.5 | 15,643.5 | 1.50× faster |
| sin | 1,024 elements | 6,898.6 | 4,595.1 | 1.50× faster |
| frombuffer.writable | 1,024 elements | 248.0 | 165.1 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,802.5 | 4,519.5 | 1.51× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,471.5 | 977.5 | 1.51× faster |
| iterable | 3 elements | 124.8 | 82.7 | 1.51× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,387.0 | 918.5 | 1.51× faster |
| frombuffer | 1,024 elements | 249.8 | 165.4 | 1.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,816.0 | 3,171.5 | 1.52× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,839.0 | 4,501.0 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,527.5 | 15,479.0 | 1.52× faster |
| integer true divide | 1,024 elements, int64 | 2,363.1 | 1,554.0 | 1.52× faster |
| integer divide | 1,024 elements, int64 | 2,364.7 | 1,554.7 | 1.52× faster |
| iterable | 1,024 elements | 125.8 | 82.5 | 1.52× faster |
| fromiter | 1,024 elements | 20,012.0 | 13,087.2 | 1.53× faster |
| concatenate | 3 elements | 578.3 | 378.0 | 1.53× faster |
| Output reuse: remainder | 8 × 3, float64 | 806.2 | 526.3 | 1.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,985.5 | 3,252.5 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,005.5 | 14,986.5 | 1.54× faster |
| frombuffer | 3 elements | 249.4 | 162.2 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,932.5 | 4,504.5 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,339.0 | 2,165.0 | 1.54× faster |
| Arguments: fromiter count | 512 Python integers | 10,388.4 | 6,733.6 | 1.54× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,074.3 | 695.2 | 1.55× faster |
| Output reuse: sinh | 8 × 3, float64 | 723.5 | 468.1 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,478.0 | 6,122.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,431.5 | 924.5 | 1.55× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,017.8 | 656.9 | 1.55× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,543.5 | 13,891.0 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 466.1 | 300.5 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,493.5 | 962.0 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 467.5 | 301.0 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,445.5 | 929.0 | 1.56× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,053.3 | 676.1 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,420.0 | 6,028.5 | 1.56× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 843.7 | 539.4 | 1.56× faster |
| clip | 1,024 elements | 2,310.5 | 1,476.8 | 1.56× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,413.6 | 3,459.9 | 1.56× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,001.6 | 639.5 | 1.57× faster |
| Output reuse: add | 512 × 3, float64 | 989.9 | 631.8 | 1.57× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,082.5 | 2,602.5 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,444.0 | 920.5 | 1.57× faster |
| concatenate | 1,024 elements | 1,046.0 | 666.0 | 1.57× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,014.5 | 13,376.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,009.0 | 3,186.0 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,228.5 | 11,587.5 | 1.57× faster |
| flip | 3 elements | 406.7 | 258.5 | 1.57× faster |
| integer operator.negative | 1,024 elements, int64 | 567.8 | 360.8 | 1.57× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,343.0 | 853.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 970.0 | 615.5 | 1.58× faster |
| Output reuse: logical not | 8 × 3, float64 | 401.1 | 254.5 | 1.58× faster |
| sin out | 512 elements | 4,050.8 | 2,565.4 | 1.58× faster |
| flip | 1,024 elements | 407.7 | 258.1 | 1.58× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,523.4 | 16,753.2 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,780.0 | 14,388.5 | 1.58× faster |
| tan | 1,024 elements | 8,189.4 | 5,170.7 | 1.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,082.0 | 1.59× faster |
| Output reuse: abs | 512 × 3, float64 | 781.6 | 492.9 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,526.5 | 2,854.5 | 1.59× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,269.0 | 800.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,492.0 | 2,829.0 | 1.59× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,475.5 | 928.5 | 1.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,056.0 | 2,551.5 | 1.59× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,658.4 | 16,731.0 | 1.59× faster |
| Output reuse: cos | 512 × 3, float64 | 10,689.4 | 6,706.2 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,247.0 | 13,937.0 | 1.60× faster |
| zeros | 3 elements | 169.0 | 105.8 | 1.60× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,575.0 | 981.5 | 1.60× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,631.0 | 1,016.0 | 1.61× faster |
| bitwise invert | 1,024 elements | 548.6 | 341.0 | 1.61× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,275.7 | 16,909.9 | 1.61× faster |
| array equal | 1,024 elements | 1,588.4 | 984.1 | 1.61× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,574.0 | 973.5 | 1.62× faster |
| nvarray | 3 elements | 169.2 | 104.4 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,268.5 | 5,705.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,649.0 | 13,933.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,336.0 | 6,338.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,142.5 | 6,217.0 | 1.63× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.5 | 742.5 | 1.63× faster |
| empty | 3 elements | 167.0 | 102.1 | 1.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,070.0 | 3,095.0 | 1.64× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,353.0 | 825.5 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,610.5 | 11,353.5 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,213.0 | 12,329.5 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,569.0 | 957.0 | 1.64× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,841.5 | 15,750.5 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,532.5 | 11,900.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,025.5 | 3,059.5 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,461.0 | 11,844.0 | 1.64× faster |
| integer operator.multiply | 1,024 elements, int64 | 872.5 | 530.6 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,241.0 | 2,579.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,129.0 | 2,506.5 | 1.65× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,518.0 | 920.0 | 1.65× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,510.0 | 913.5 | 1.65× faster |
| Array method: reshape | 3 elements | 229.5 | 138.8 | 1.65× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,097.5 | 16,385.5 | 1.65× faster |
| in-place right shift | 1,024 elements | 1,347.5 | 814.0 | 1.66× faster |
| Output reuse: tan | 512 × 3, float64 | 13,414.1 | 8,073.0 | 1.66× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,722.2 | 2,841.0 | 1.66× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,520.0 | 914.0 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,717.0 | 14,244.5 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,655.0 | 5,798.5 | 1.67× faster |
| in-place power | 1,024 elements | 811.0 | 486.5 | 1.67× faster |
| where(condition): 1d | 8 elements | 371.2 | 222.6 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 417.0 | 250.0 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,660.5 | 11,777.0 | 1.67× faster |
| Arguments: fromiter count | 8 Python integers | 720.9 | 431.6 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,199.0 | 716.5 | 1.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,611.0 | 2,753.0 | 1.67× faster |
| bitwise xor | 1,024 elements | 609.9 | 364.1 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,774.5 | 2,847.5 | 1.68× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 999.0 | 595.5 | 1.68× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,602.0 | 954.0 | 1.68× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,236.1 | 1,330.6 | 1.68× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,000.7 | 595.2 | 1.68× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,407.5 | 16,297.5 | 1.68× faster |
| ndim | 3 elements | 179.8 | 106.8 | 1.68× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 783.6 | 465.3 | 1.68× faster |
| fromiter | 3 elements | 531.0 | 315.2 | 1.68× faster |
| diagonal | 1 × 3 | 609.9 | 361.7 | 1.69× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 427.5 | 253.5 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 751.8 | 445.4 | 1.69× faster |
| ndim | 1,024 elements | 179.4 | 106.2 | 1.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,485.0 | 12,125.5 | 1.69× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,212.5 | 717.5 | 1.69× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,602.5 | 1,538.5 | 1.69× faster |
| in-place floor divide | 1,024 elements | 1,998.0 | 1,180.0 | 1.69× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,246.5 | 736.0 | 1.69× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,242.5 | 733.5 | 1.69× faster |
| bitwise or | 1,024 elements | 615.4 | 363.1 | 1.69× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.5 | 737.5 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,792.5 | 11,639.5 | 1.70× faster |
| indices | 32 × 32 | 3,222.5 | 1,889.1 | 1.71× faster |
| array equiv | 1,024 elements | 1,898.4 | 1,112.3 | 1.71× faster |
| Arguments: empty like shape | 8 × 3, float64 | 412.8 | 241.8 | 1.71× faster |
| var | 1,024 elements | 10,446.6 | 6,117.1 | 1.71× faster |
| copysign | 3 elements | 396.5 | 232.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,220.5 | 714.0 | 1.71× faster |
| diagonal | 32 × 32 | 614.8 | 359.4 | 1.71× faster |
| bitwise not | 1,024 elements | 584.3 | 340.2 | 1.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,377.0 | 2,546.5 | 1.72× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,232.1 | 3,041.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,544.5 | 2,637.0 | 1.72× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,481.0 | 2,600.0 | 1.72× faster |
| add | 3 elements | 369.6 | 214.2 | 1.73× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,581.5 | 916.5 | 1.73× faster |
| array | 3 elements | 320.7 | 185.8 | 1.73× faster |
| Output reuse: stack | 512 × 3, float64 | 7,079.8 | 4,093.9 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,490.0 | 2,591.5 | 1.73× faster |
| interp.periodic | 1,024 elements | 38,399.3 | 22,089.4 | 1.74× faster |
| nvarray | 1,024 elements | 291.9 | 167.8 | 1.74× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,069.0 | 14,982.0 | 1.74× faster |
| zeros | 1,024 elements | 320.3 | 184.0 | 1.74× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,582.0 | 908.5 | 1.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,929.5 | 2,828.5 | 1.74× faster |
| abs | 1,024 elements | 597.7 | 342.1 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,273.5 | 728.0 | 1.75× faster |
| negative | 1,024 elements | 577.3 | 329.7 | 1.75× faster |
| integer operator.subtract | 1,024 elements, int64 | 749.8 | 427.4 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,032.0 | 2,867.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,660.5 | 2,654.5 | 1.76× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,926.3 | 2,235.7 | 1.76× faster |
| subtract | 3 elements | 368.5 | 209.8 | 1.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,801.5 | 1,024.5 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,527.0 | 2,573.0 | 1.76× faster |
| multiply | 3 elements | 369.0 | 209.7 | 1.76× faster |
| empty like | 3 elements | 278.6 | 158.3 | 1.76× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,287.0 | 731.0 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 431.5 | 245.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,018.5 | 2,835.0 | 1.77× faster |
| fabs | 3 elements | 364.9 | 205.6 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,626.0 | 916.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,158.5 | 2,898.5 | 1.78× faster |
| cos | 1,024 elements | 7,565.9 | 4,243.9 | 1.78× faster |
| Output reuse: take | 8 × 3, float64 | 1,539.1 | 863.1 | 1.78× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,119.1 | 1,746.3 | 1.79× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,291.0 | 722.0 | 1.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,379.0 | 770.5 | 1.79× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,249.0 | 696.5 | 1.79× faster |
| size | 3 elements | 218.3 | 121.7 | 1.79× faster |
| bincount | 3 elements | 348.2 | 193.9 | 1.80× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,570.5 | 14,215.5 | 1.80× faster |
| size | 1,024 elements | 218.4 | 121.4 | 1.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,236.5 | 14,582.0 | 1.80× faster |
| fmin | 3 elements | 428.0 | 237.3 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,325.5 | 734.0 | 1.81× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,323.0 | 731.5 | 1.81× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,889.0 | 2,149.0 | 1.81× faster |
| var | 3 elements | 8,787.7 | 4,852.9 | 1.81× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,317.0 | 727.0 | 1.81× faster |
| fmax | 3 elements | 427.0 | 235.7 | 1.81× faster |
| invert | 1,024 elements | 551.5 | 303.6 | 1.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,671.0 | 14,124.0 | 1.82× faster |
| integer operator.add | 1,024 elements, int64 | 751.3 | 413.3 | 1.82× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,699.7 | 2,033.6 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,293.5 | 709.0 | 1.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,924.5 | 2,148.0 | 1.83× faster |
| Output reuse: radians | 8 × 3, float64 | 397.8 | 217.6 | 1.83× faster |
| atleast 2d | 3 elements | 466.5 | 255.0 | 1.83× faster |
| empty | 1,024 elements | 217.4 | 118.7 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,307.0 | 713.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,330.0 | 725.5 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,319.0 | 719.0 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,836.0 | 1,000.5 | 1.84× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 443.5 | 241.5 | 1.84× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,205.0 | 1,200.5 | 1.84× faster |
| Output reuse: arccos | 8 × 3, float64 | 539.6 | 293.7 | 1.84× faster |
| atleast 2d | 1,024 elements | 468.3 | 254.4 | 1.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,863.5 | 1,011.0 | 1.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,966.0 | 2,151.5 | 1.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,490.5 | 808.5 | 1.84× faster |
| expm1 | 3 elements | 375.3 | 203.4 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,219.5 | 1,201.5 | 1.85× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,016.0 | 2,171.5 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,448.5 | 1,860.5 | 1.85× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,056.0 | 2,184.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,349.0 | 2,338.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,171.5 | 629.0 | 1.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,293.0 | 14,639.5 | 1.86× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,267.3 | 679.6 | 1.86× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,283.5 | 688.0 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,971.0 | 2,127.5 | 1.87× faster |
| sinh | 1,024 elements | 13,906.3 | 7,447.9 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,218.5 | 2,793.5 | 1.87× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,358.0 | 725.5 | 1.87× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,323.5 | 702.5 | 1.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,746.5 | 13,127.0 | 1.89× faster |
| where | 1,024 elements | 1,733.5 | 918.8 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,302.0 | 2,810.0 | 1.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,840.5 | 12,629.0 | 1.89× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 424.0 | 224.5 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,350.5 | 714.0 | 1.89× faster |
| Array method: copy | 3 elements | 241.2 | 127.5 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,264.0 | 2,775.0 | 1.90× faster |
| Output reuse: divide | 8 × 3, float64 | 625.0 | 329.2 | 1.90× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 470.0 | 247.4 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,167.5 | 614.5 | 1.90× faster |
| Output reuse: cos | 8 × 3, float64 | 524.3 | 275.8 | 1.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,869.5 | 12,537.0 | 1.90× faster |
| squeeze | 1 × 16 × 64 | 284.1 | 149.2 | 1.90× faster |
| arcsin | 3 elements | 373.2 | 195.9 | 1.91× faster |
| operator.xor | 1,024 elements | 682.9 | 358.4 | 1.91× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,662.5 | 871.5 | 1.91× faster |
| arange | 1,024 elements | 672.5 | 352.4 | 1.91× faster |
| Array method: flatten | 3 elements | 246.2 | 129.0 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,311.0 | 686.5 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,424.5 | 1,792.0 | 1.91× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,123.0 | 587.5 | 1.91× faster |
| Arguments: tobytes order | 512 × 3, float64 | 985.4 | 515.4 | 1.91× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,688.5 | 2,973.0 | 1.91× faster |
| log | 3 elements | 371.8 | 194.3 | 1.91× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,879.0 | 2,027.0 | 1.91× faster |
| Output reuse: sign | 8 × 3, float64 | 407.0 | 212.6 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,685.5 | 10,278.5 | 1.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,175.5 | 2,179.5 | 1.92× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,311.0 | 682.5 | 1.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,674.0 | 12,832.5 | 1.92× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,183.3 | 614.2 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,469.5 | 2,315.0 | 1.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,662.0 | 2,932.5 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,861.0 | 9,765.5 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,127.0 | 9,897.5 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,453.0 | 2,301.0 | 1.94× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,331.0 | 687.5 | 1.94× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,174.0 | 21,266.5 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 386.0 | 199.3 | 1.94× faster |
| exp | 3 elements | 375.6 | 193.9 | 1.94× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.0 | 577.0 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,489.5 | 2,317.0 | 1.94× faster |
| squared distance | 1,024 elements | 1,473.5 | 759.7 | 1.94× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,338.5 | 689.0 | 1.94× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 728.1 | 374.7 | 1.94× faster |
| logical xor | 3 elements | 370.3 | 190.5 | 1.94× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,711.0 | 880.0 | 1.94× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,975.5 | 1,015.5 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,302.5 | 4,780.0 | 1.95× faster |
| log1p | 3 elements | 380.3 | 195.4 | 1.95× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,134.0 | 582.5 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,887.5 | 10,206.0 | 1.95× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,123.5 | 576.5 | 1.95× faster |
| log2 | 3 elements | 379.1 | 194.5 | 1.95× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 440.5 | 226.0 | 1.95× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 473.7 | 242.6 | 1.95× faster |
| Output reuse: rint | 8 × 3, float64 | 390.6 | 199.7 | 1.96× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 732.3 | 374.2 | 1.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,291.5 | 3,725.0 | 1.96× faster |
| Output reuse: sin | 8 × 3, float64 | 546.3 | 279.0 | 1.96× faster |
| integer operator.invert | 1,024 elements, int64 | 577.2 | 294.4 | 1.96× faster |
| rint | 3 elements | 359.5 | 183.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,185.5 | 4,675.0 | 1.96× faster |
| Output reuse: ceil | 8 × 3, float64 | 389.2 | 197.8 | 1.97× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,042.5 | 529.8 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,699.5 | 2,388.0 | 1.97× faster |
| Arguments: bincount weights | 8 elements | 551.1 | 279.9 | 1.97× faster |
| 3D vector subtraction | pre-existing rows | 396.8 | 201.4 | 1.97× faster |
| column stack | 1,024 elements | 2,607.6 | 1,322.8 | 1.97× faster |
| sinh | 3 elements | 395.2 | 200.4 | 1.97× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,166.5 | 591.5 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,686.5 | 2,879.5 | 1.97× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 41,567.5 | 21,047.5 | 1.97× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 730.9 | 369.8 | 1.98× faster |
| 3D vector addition | pre-existing rows | 399.6 | 202.1 | 1.98× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,224.5 | 2,136.0 | 1.98× faster |
| 2D vector subtraction | pre-existing rows | 396.8 | 200.6 | 1.98× faster |
| log10 | 3 elements | 382.8 | 193.5 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.6 | 201.9 | 1.98× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,091.0 | 3,582.5 | 1.98× faster |
| absolute | 1,024 elements | 595.4 | 300.8 | 1.98× faster |
| degrees | 3 elements | 327.2 | 165.3 | 1.98× faster |
| Output reuse: tan | 8 × 3, float64 | 581.9 | 293.9 | 1.98× faster |
| rad2deg | 3 elements | 327.5 | 165.4 | 1.98× faster |
| Output reuse: add | 8 × 3, float64 | 637.2 | 321.6 | 1.98× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,076.0 | 543.0 | 1.98× faster |
| Array protocol: unpickle | 3 int64 elements | 3,191.0 | 1,609.9 | 1.98× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,131.0 | 570.5 | 1.98× faster |
| 2D vector addition | pre-existing rows | 399.6 | 201.4 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,650.0 | 2,847.0 | 1.98× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.5 | 680.5 | 1.98× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 710.7 | 358.0 | 1.99× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.5 | 201.0 | 1.99× faster |
| Output reuse: sqrt | 8 × 3, float64 | 376.1 | 189.2 | 1.99× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,248.5 | 627.0 | 1.99× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,219.5 | 4,628.5 | 1.99× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,132.5 | 568.0 | 1.99× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,047.0 | 525.0 | 1.99× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,800.0 | 2,908.0 | 1.99× faster |
| logical or | 3 elements | 377.3 | 189.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,436.5 | 2,221.5 | 2.00× faster |
| deg2rad | 3 elements | 326.3 | 163.3 | 2.00× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,401.4 | 10,707.6 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.0 | 557.5 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,145.0 | 571.0 | 2.01× faster |
| divide | 3 elements | 356.4 | 177.7 | 2.01× faster |
| true divide | 3 elements | 356.5 | 177.7 | 2.01× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,114.5 | 2,548.5 | 2.01× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,137.0 | 2,556.5 | 2.01× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,122.5 | 558.5 | 2.01× faster |
| fmin.different | 3 elements | 399.9 | 198.4 | 2.02× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,865.0 | 2,908.5 | 2.02× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,708.9 | 2,333.6 | 2.02× faster |
| radians | 3 elements | 326.9 | 161.5 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,316.5 | 1,633.0 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,922.5 | 11,269.5 | 2.03× faster |
| Arguments: empty like shape | 512 × 3, float64 | 487.9 | 239.8 | 2.03× faster |
| isneginf | 1,024 elements | 1,705.6 | 838.2 | 2.03× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,332.0 | 654.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,714.5 | 2,314.5 | 2.04× faster |
| Output reuse: multiply | 8 × 3, float64 | 643.8 | 316.0 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,699.0 | 11,631.0 | 2.04× faster |
| where(condition): 2d | 8 × 2 | 664.9 | 326.3 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,253.5 | 11,406.0 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,857.5 | 11,697.0 | 2.04× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,022.4 | 1,968.7 | 2.04× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,348.0 | 659.5 | 2.04× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,031.0 | 1,970.4 | 2.05× faster |
| Output reuse: subtract | 8 × 3, float64 | 644.5 | 314.9 | 2.05× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,203.5 | 2,542.0 | 2.05× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,624.5 | 4,697.0 | 2.05× faster |
| sin out | 8 elements | 427.5 | 208.5 | 2.05× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,145.5 | 558.0 | 2.05× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,333.5 | 649.5 | 2.05× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,157.5 | 2,509.5 | 2.06× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,325.5 | 644.5 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,449.0 | 1,676.0 | 2.06× faster |
| array split | 1,024 elements | 5,699.8 | 2,768.3 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,491.0 | 2,666.5 | 2.06× faster |
| prod | 1,024 elements | 2,352.1 | 1,140.4 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,558.5 | 2,694.5 | 2.06× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,124.0 | 544.5 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,821.5 | 2,331.0 | 2.07× faster |
| arcsinh | 3 elements | 403.1 | 194.4 | 2.07× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,367.5 | 659.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.5 | 3,080.5 | 2.08× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,966.5 | 945.0 | 2.08× faster |
| integer divmod | 3 elements, int64 | 980.6 | 470.6 | 2.08× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,167.5 | 559.0 | 2.09× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,128.0 | 540.0 | 2.09× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,950.6 | 933.6 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,899.5 | 2,343.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,852.5 | 2,320.5 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,003.5 | 4,773.0 | 2.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,530.0 | 2,160.5 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,195.5 | 4,861.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,357.5 | 3,029.5 | 2.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,580.0 | 2,657.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.5 | 2,662.5 | 2.10× faster |
| arange | 3 elements | 355.8 | 168.8 | 2.11× faster |
| integer mod | 3 elements, int64 | 385.7 | 182.9 | 2.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,182.0 | 3,404.0 | 2.11× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,571.0 | 2,166.0 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,552.0 | 1,681.5 | 2.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,342.0 | 3,470.5 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,124.5 | 531.5 | 2.12× faster |
| cumprod | 1,024 elements | 5,369.4 | 2,537.6 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.0 | 527.5 | 2.12× faster |
| arctan2 | 3 elements | 401.2 | 188.9 | 2.12× faster |
| Output reuse: minimum | 8 × 3, float64 | 654.0 | 307.8 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,590.5 | 1,689.0 | 2.13× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 812.5 | 382.0 | 2.13× faster |
| signbit | 3 elements | 363.2 | 170.7 | 2.13× faster |
| copy | 3 elements | 424.5 | 199.5 | 2.13× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,381.0 | 649.0 | 2.13× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,138.5 | 535.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,363.5 | 1,579.0 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,368.0 | 1,579.5 | 2.13× faster |
| minimum | 3 elements | 381.1 | 178.6 | 2.13× faster |
| nonzero | 1,024 elements | 2,973.4 | 1,393.4 | 2.13× faster |
| Output reuse: maximum | 8 × 3, float64 | 652.7 | 305.7 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,812.0 | 2,253.5 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 386.4 | 180.7 | 2.14× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 765.0 | 357.0 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,645.5 | 1,699.5 | 2.15× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,115.5 | 520.0 | 2.15× faster |
| empty like | 1,024 elements | 339.0 | 158.0 | 2.15× faster |
| Output reuse: signbit | 8 × 3, float64 | 379.3 | 176.7 | 2.15× faster |
| integer remainder | 3 elements, int64 | 386.0 | 179.8 | 2.15× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,769.1 | 1,752.9 | 2.15× faster |
| Output reuse: concatenate | 8 × 3, float64 | 815.3 | 378.9 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,780.5 | 2,217.0 | 2.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,143.5 | 530.0 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,001.0 | 10,644.0 | 2.16× faster |
| tan | 3 elements | 341.4 | 157.9 | 2.16× faster |
| Output reuse: isinf | 8 × 3, float64 | 395.0 | 182.5 | 2.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,180.5 | 544.5 | 2.17× faster |
| Output reuse: isfinite | 8 × 3, float64 | 393.9 | 181.5 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,810.5 | 2,214.5 | 2.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,151.5 | 1,450.5 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,129.0 | 519.0 | 2.18× faster |
| split | 1,024 elements | 6,201.2 | 2,849.8 | 2.18× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,186.5 | 1,003.5 | 2.18× faster |
| Output reuse: isnan | 8 × 3, float64 | 393.3 | 180.5 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 797.0 | 365.5 | 2.18× faster |
| isnan | 3 elements | 377.0 | 172.7 | 2.18× faster |
| right shift | 3 elements | 362.6 | 166.1 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,022.0 | 1,839.5 | 2.19× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,257.5 | 575.0 | 2.19× faster |
| isfinite | 3 elements | 376.9 | 172.3 | 2.19× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,407.6 | 12,985.8 | 2.19× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,950.0 | 3,634.0 | 2.19× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,214.0 | 3,749.0 | 2.19× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,377.1 | 2,452.9 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,488.0 | 1,591.0 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,339.5 | 2,891.5 | 2.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,405.0 | 1,553.0 | 2.19× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,735.5 | 5,802.5 | 2.19× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,152.0 | 524.5 | 2.20× faster |
| sqrt out | 8 elements | 371.0 | 168.9 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 826.5 | 376.0 | 2.20× faster |
| cos | 3 elements | 341.4 | 155.1 | 2.20× faster |
| arcsinh | 1,024 elements | 17,049.4 | 7,739.6 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,953.0 | 886.5 | 2.20× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,391.5 | 631.5 | 2.20× faster |
| isinf | 3 elements | 377.5 | 171.3 | 2.20× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 803.8 | 364.6 | 2.20× faster |
| Array method: astype | 3 elements | 312.7 | 141.7 | 2.21× faster |
| Array method: flatten | 1,024 elements | 423.6 | 191.8 | 2.21× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,359.6 | 5,594.3 | 2.21× faster |
| integer greater | 3 elements, int64 | 368.5 | 166.7 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,227.0 | 2,364.0 | 2.21× faster |
| operator.divmod | 3 elements | 1,040.3 | 469.4 | 2.22× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,258.0 | 567.5 | 2.22× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,244.0 | 561.0 | 2.22× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,791.6 | 5,316.7 | 2.22× faster |
| bitwise and | 3 elements | 363.3 | 163.8 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 838.5 | 378.0 | 2.22× faster |
| Output reuse: invert | 8 × 3, int64 | 379.8 | 171.2 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,551.0 | 699.0 | 2.22× faster |
| searchsorted | 1,024 elements | 13,655.0 | 6,151.4 | 2.22× faster |
| where(condition): 1d | 512 elements | 1,453.9 | 654.4 | 2.22× faster |
| bitwise xor | 3 elements | 364.1 | 163.7 | 2.22× faster |
| left shift | 3 elements | 368.6 | 165.7 | 2.22× faster |
| bitwise or | 3 elements | 363.6 | 163.3 | 2.23× faster |
| integer pow | 3 elements, int64 | 366.5 | 164.4 | 2.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,571.6 | 11,893.4 | 2.23× faster |
| sin | 3 elements | 341.2 | 152.6 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,922.5 | 10,249.5 | 2.24× faster |
| integer equal | 3 elements, int64 | 366.2 | 163.6 | 2.24× faster |
| integer less equal | 3 elements, int64 | 366.7 | 163.8 | 2.24× faster |
| integer less | 3 elements, int64 | 366.7 | 163.5 | 2.24× faster |
| integer power | 3 elements, int64 | 366.6 | 163.4 | 2.24× faster |
| integer not equal | 3 elements, int64 | 366.1 | 163.1 | 2.24× faster |
| arccos | 3 elements | 336.5 | 149.9 | 2.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,464.0 | 1,542.5 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,352.0 | 2,827.5 | 2.25× faster |
| Arguments: interp period | 512 elements | 16,663.8 | 7,409.6 | 2.25× faster |
| floor | 3 elements | 338.3 | 150.4 | 2.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,162.0 | 516.0 | 2.25× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,260.0 | 559.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,317.0 | 2,802.0 | 2.25× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,134.0 | 503.0 | 2.25× faster |
| hypot | 3 elements | 377.4 | 167.4 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,820.0 | 10,562.0 | 2.26× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,245.0 | 551.5 | 2.26× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,953.2 | 2,193.7 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 866.5 | 383.5 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 861.0 | 381.0 | 2.26× faster |
| ceil | 3 elements | 339.5 | 150.2 | 2.26× faster |
| less equal | 3 elements | 376.5 | 166.5 | 2.26× faster |
| flatnonzero | 1,024 elements | 3,374.9 | 1,491.8 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,097.5 | 10,208.0 | 2.26× faster |
| Output reuse: abs | 8 × 3, float64 | 389.6 | 172.1 | 2.26× faster |
| Array method: copy | 1,024 elements | 427.9 | 188.9 | 2.27× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,322.5 | 1,466.5 | 2.27× faster |
| integer greater equal | 3 elements, int64 | 367.5 | 162.1 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,280.0 | 1,446.5 | 2.27× faster |
| Output reuse: right shift | 8 × 3, int64 | 735.2 | 324.1 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 777.0 | 342.5 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 775.0 | 341.5 | 2.27× faster |
| not equal | 3 elements | 376.8 | 166.0 | 2.27× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,264.0 | 556.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,424.0 | 2,825.0 | 2.27× faster |
| Output reuse: left shift | 8 × 3, int64 | 740.1 | 325.1 | 2.28× faster |
| greater | 3 elements | 379.1 | 166.2 | 2.28× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,253.0 | 549.0 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,346.5 | 589.5 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 847.0 | 370.5 | 2.29× faster |
| Output reuse: positive | 8 × 3, float64 | 387.0 | 169.1 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,157.5 | 505.5 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 784.5 | 342.5 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,276.5 | 556.0 | 2.30× faster |
| equal | 3 elements | 379.3 | 165.2 | 2.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,372.5 | 597.5 | 2.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,920.0 | 2,141.5 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,394.0 | 1,476.0 | 2.30× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,603.4 | 2,436.6 | 2.30× faster |
| greater equal | 3 elements | 378.9 | 164.6 | 2.30× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,256.0 | 545.5 | 2.30× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,946.0 | 2,147.5 | 2.30× faster |
| matmul | 1,024 elements | 837.4 | 363.5 | 2.30× faster |
| transpose | 16 × 64 | 359.4 | 155.9 | 2.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,444.0 | 1,491.5 | 2.31× faster |
| array split | 3 elements | 5,024.3 | 2,174.2 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,476.5 | 1,503.5 | 2.31× faster |
| less | 3 elements | 377.9 | 163.4 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,056.0 | 2,181.0 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,973.0 | 2,144.5 | 2.32× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 708.5 | 305.5 | 2.32× faster |
| linspace: dtype=int64 | 512 samples | 6,937.3 | 2,991.3 | 2.32× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,441.0 | 1,483.5 | 2.32× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,273.5 | 549.0 | 2.32× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,592.0 | 686.0 | 2.32× faster |
| 3D vector component-wise division | pre-existing rows | 386.1 | 166.1 | 2.32× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,824.5 | 2,075.0 | 2.33× faster |
| integer add | 3 elements, int64 | 363.8 | 156.4 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,376.0 | 591.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 882.5 | 379.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,266.5 | 543.5 | 2.33× faster |
| Output reuse: round | 8 × 3, float64 | 957.1 | 410.5 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,079.0 | 2,176.5 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,546.0 | 662.0 | 2.34× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,190.0 | 509.5 | 2.34× faster |
| maximum | 3 elements | 380.8 | 162.8 | 2.34× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,004.5 | 2,137.0 | 2.34× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,299.0 | 554.5 | 2.34× faster |
| nonzero | 3 elements | 500.8 | 213.7 | 2.34× faster |
| Output reuse: fabs | 8 × 3, float64 | 401.1 | 171.1 | 2.34× faster |
| integer subtract | 3 elements, int64 | 362.6 | 154.5 | 2.35× faster |
| integer multiply | 3 elements, int64 | 363.5 | 154.7 | 2.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,066.0 | 1,304.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,933.5 | 2,097.0 | 2.35× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,509.4 | 11,253.9 | 2.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,105.5 | 1,742.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,938.5 | 2,094.5 | 2.36× faster |
| integer minimum | 3 elements, int64 | 374.0 | 158.6 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 877.5 | 372.0 | 2.36× faster |
| 2D vector component-wise division | pre-existing rows | 385.8 | 163.5 | 2.36× faster |
| integer operator.remainder | 3 elements, int64 | 407.3 | 172.0 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 817.0 | 344.5 | 2.37× faster |
| unravel index | 3 elements | 755.6 | 318.3 | 2.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,305.0 | 2,230.5 | 2.38× faster |
| logical and | 3 elements | 376.9 | 158.4 | 2.38× faster |
| Output reuse: negative | 8 × 3, float64 | 407.9 | 171.3 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,921.5 | 7,945.5 | 2.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,331.5 | 559.0 | 2.38× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 791.0 | 332.0 | 2.38× faster |
| operator.floordiv | 3 elements | 413.2 | 173.4 | 2.38× faster |
| result type | 3 elements | 183.5 | 77.0 | 2.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,249.0 | 522.5 | 2.39× faster |
| result type | 1,024 elements | 183.4 | 76.7 | 2.39× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,346.5 | 562.5 | 2.39× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,195.5 | 1,752.5 | 2.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,079.5 | 1,704.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,286.0 | 2,205.5 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,629.5 | 1,513.5 | 2.40× faster |
| shape | 3 elements | 203.2 | 84.7 | 2.40× faster |
| integer power | 1,024 elements, int64 | 2,354.4 | 980.6 | 2.40× faster |
| integer pow | 1,024 elements, int64 | 2,355.4 | 980.9 | 2.40× faster |
| copysign | 1,024 elements | 1,270.4 | 528.4 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,391.0 | 578.0 | 2.41× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,453.5 | 1,435.0 | 2.41× faster |
| interp.unordered | 3 elements | 775.9 | 322.4 | 2.41× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 785.0 | 325.5 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 854.0 | 354.0 | 2.41× faster |
| Output reuse: hypot | 8 × 3, float64 | 809.0 | 335.2 | 2.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,974.5 | 816.5 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,980.5 | 1,645.5 | 2.42× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,472.0 | 1,434.5 | 2.42× faster |
| shape | 1,024 elements | 203.8 | 84.1 | 2.42× faster |
| transpose | 1 × 3 | 357.7 | 147.5 | 2.43× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,191.5 | 1,721.5 | 2.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,373.5 | 563.0 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 687.5 | 281.5 | 2.44× faster |
| Array protocol: pickle | 3 int64 elements | 4,285.5 | 1,753.2 | 2.44× faster |
| repeat | 1,024 elements | 2,840.8 | 1,161.7 | 2.45× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,443.0 | 590.0 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,382.0 | 2,198.0 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,927.5 | 787.0 | 2.45× faster |
| copy | 1,024 elements | 662.0 | 270.1 | 2.45× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,333.5 | 544.0 | 2.45× faster |
| isscalar | 3 elements | 674.9 | 275.2 | 2.45× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 687.2 | 280.2 | 2.45× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,360.5 | 554.5 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,294.0 | 1,749.0 | 2.46× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,395.0 | 568.0 | 2.46× faster |
| isscalar | 1,024 elements | 675.4 | 274.9 | 2.46× faster |
| integer operator.power | 1,024 elements, int64 | 2,399.0 | 975.2 | 2.46× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,425.0 | 1,391.5 | 2.46× faster |
| split | 3 elements | 5,568.1 | 2,261.6 | 2.46× faster |
| in-place mod | 3 elements | 911.0 | 370.0 | 2.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,525.0 | 1,837.5 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,346.5 | 2,166.0 | 2.47× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,329.0 | 1,348.5 | 2.47× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,287.0 | 2,140.5 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,455.0 | 1,397.0 | 2.47× faster |
| operator.right shift | 3 elements | 391.9 | 158.4 | 2.47× faster |
| Array protocol: iter | 1,024 int64 elements | 29,132.6 | 11,773.3 | 2.47× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,467.2 | 995.9 | 2.48× faster |
| integer operator.power | 3 elements, int64 | 386.4 | 155.9 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,422.0 | 2,186.5 | 2.48× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,418.0 | 2,182.5 | 2.48× faster |
| divmod | 3 elements | 952.1 | 383.4 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,992.0 | 7,644.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,740.0 | 7,941.0 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,063.0 | 427.0 | 2.49× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,598.0 | 641.5 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,852.0 | 10,752.5 | 2.50× faster |
| operator.xor | 3 elements | 395.2 | 158.2 | 2.50× faster |
| Output reuse: take | 512 × 3, float64 | 3,543.4 | 1,418.3 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,122.0 | 1,249.5 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,324.5 | 530.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,042.5 | 10,415.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,889.0 | 10,351.5 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,112.5 | 7,641.5 | 2.50× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,303.9 | 1,320.1 | 2.50× faster |
| integer positive | 3 elements, int64 | 329.0 | 131.4 | 2.50× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,854.3 | 740.1 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,548.0 | 2,214.0 | 2.51× faster |
| integer operator.bitwise or | 3 elements, int64 | 394.8 | 157.4 | 2.51× faster |
| integer operator.bitwise and | 3 elements, int64 | 395.2 | 157.5 | 2.51× faster |
| bitwise not | 3 elements | 334.9 | 133.3 | 2.51× faster |
| integer operator.equal | 3 elements, int64 | 394.6 | 157.0 | 2.51× faster |
| bitwise invert | 3 elements | 334.4 | 133.0 | 2.51× faster |
| positive | 3 elements | 334.3 | 132.9 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,509.0 | 2,190.0 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,485.5 | 2,180.5 | 2.52× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,437.0 | 571.0 | 2.52× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,368.5 | 543.5 | 2.52× faster |
| unique: return counts | 512 elements | 12,859.8 | 5,106.7 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,229.0 | 1,678.5 | 2.52× faster |
| logical not | 3 elements | 335.7 | 133.2 | 2.52× faster |
| sign | 3 elements | 341.1 | 135.3 | 2.52× faster |
| operator.left shift | 3 elements | 397.8 | 157.5 | 2.53× faster |
| integer operator.not equal | 3 elements, int64 | 394.2 | 156.0 | 2.53× faster |
| invert | 3 elements | 335.1 | 132.6 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,629.5 | 1,830.0 | 2.53× faster |
| integer operator.greater | 3 elements, int64 | 396.3 | 156.6 | 2.53× faster |
| random.rand | 3 elements | 511.6 | 202.0 | 2.53× faster |
| interp | 3 elements | 774.3 | 305.6 | 2.53× faster |
| vstack | 1,024 elements | 2,370.7 | 934.1 | 2.54× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,408.0 | 554.5 | 2.54× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,050.0 | 19,706.5 | 2.54× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,428.0 | 561.5 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,527.0 | 10,805.0 | 2.55× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,404.5 | 551.0 | 2.55× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,429.0 | 560.5 | 2.55× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 723.0 | 283.5 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,616.5 | 1,807.0 | 2.55× faster |
| integer abs | 3 elements, int64 | 330.7 | 129.4 | 2.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 809.0 | 316.5 | 2.56× faster |
| integer absolute | 3 elements, int64 | 331.7 | 129.7 | 2.56× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,399.0 | 546.5 | 2.56× faster |
| Output reuse: vecdot | 8 × 3, float64 | 965.6 | 376.5 | 2.56× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,622.5 | 2,189.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,373.0 | 534.5 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,457.0 | 567.0 | 2.57× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,545.0 | 19,652.0 | 2.57× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,197.0 | 853.4 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 793.5 | 308.0 | 2.58× faster |
| column stack | 3 elements | 1,562.3 | 606.3 | 2.58× faster |
| integer negative | 3 elements, int64 | 334.8 | 129.7 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,451.5 | 562.0 | 2.58× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,610.5 | 623.0 | 2.59× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,023.5 | 1,166.5 | 2.59× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,391.0 | 1,307.5 | 2.59× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,601.5 | 2,156.0 | 2.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,569.0 | 602.0 | 2.61× faster |
| integer maximum | 3 elements, int64 | 372.4 | 142.7 | 2.61× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 603.4 | 231.1 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,399.0 | 535.5 | 2.61× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,126.0 | 1,196.5 | 2.61× faster |
| diff | 1,024 elements | 2,370.9 | 906.4 | 2.62× faster |
| Arguments: tobytes order | 8 × 3, float64 | 393.0 | 150.1 | 2.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,403.0 | 534.5 | 2.62× faster |
| reshape | 1,024 elements | 650.9 | 247.9 | 2.63× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,260.5 | 1,241.5 | 2.63× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,180.0 | 1,210.0 | 2.63× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,390.5 | 527.0 | 2.64× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 708.5 | 268.5 | 2.64× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,430.5 | 542.0 | 2.64× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 787.0 | 297.5 | 2.65× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,417.0 | 535.0 | 2.65× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 399.4 | 150.7 | 2.65× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,442.0 | 544.0 | 2.65× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,395.5 | 526.0 | 2.65× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,531.0 | 576.0 | 2.66× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 545.0 | 2.66× faster |
| all | 1,024 elements | 2,347.7 | 880.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,303.5 | 1,236.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,469.0 | 549.0 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 26,796.1 | 10,003.3 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,150.0 | 9,008.5 | 2.68× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,396.5 | 520.5 | 2.68× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,418.5 | 528.5 | 2.68× faster |
| integer operator.less | 3 elements, int64 | 420.8 | 156.4 | 2.69× faster |
| integer operator.multiply | 3 elements, int64 | 393.1 | 146.1 | 2.69× faster |
| count nonzero | 3 elements | 268.6 | 99.8 | 2.69× faster |
| integer operator.less equal | 3 elements, int64 | 420.4 | 156.1 | 2.69× faster |
| integer operator.subtract | 3 elements, int64 | 392.3 | 145.6 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,696.0 | 1,741.5 | 2.70× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,667.5 | 1,729.5 | 2.70× faster |
| frombuffer.offset | 3 elements | 478.7 | 177.1 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,091.0 | 8,910.0 | 2.70× faster |
| frombuffer.offset | 1,024 elements | 478.8 | 177.0 | 2.71× faster |
| integer operator.add | 3 elements, int64 | 395.3 | 146.1 | 2.71× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,201.5 | 1,179.5 | 2.71× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,281.5 | 10,050.5 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,371.0 | 505.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,319.5 | 9,310.0 | 2.72× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,766.0 | 1,384.5 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,502.0 | 9,366.5 | 2.72× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,334.0 | 1,224.0 | 2.72× faster |
| argwhere | 1,024 elements | 5,096.9 | 1,869.6 | 2.73× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,478.0 | 542.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,747.5 | 1,374.0 | 2.73× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,547.5 | 933.9 | 2.73× faster |
| integer operator.greater equal | 3 elements, int64 | 425.9 | 155.9 | 2.73× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 775.0 | 283.5 | 2.73× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,421.0 | 519.5 | 2.74× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,414.0 | 516.0 | 2.74× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,815.0 | 1,392.0 | 2.74× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,768.0 | 1,374.0 | 2.74× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 744.5 | 271.0 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,742.5 | 1,361.0 | 2.75× faster |
| 3D vector absolute value | pre-existing rows | 344.4 | 125.1 | 2.75× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,835.0 | 1,393.0 | 2.75× faster |
| sort | 3 elements, non-monotonic | 768.8 | 279.2 | 2.75× faster |
| sqrt | 3 elements | 327.1 | 118.7 | 2.76× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,099.0 | 2,933.0 | 2.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,003.5 | 725.5 | 2.76× faster |
| absolute | 3 elements | 342.8 | 124.1 | 2.76× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,551.5 | 4,904.5 | 2.76× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,502.0 | 2,706.0 | 2.77× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,303.0 | 1,191.0 | 2.77× faster |
| reshape | 3 elements | 641.7 | 231.3 | 2.77× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 748.0 | 269.5 | 2.78× faster |
| around.decimals | 3 elements | 2,376.9 | 856.2 | 2.78× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,433.5 | 2,677.5 | 2.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,028.5 | 3,252.0 | 2.78× faster |
| negative | 3 elements | 343.3 | 123.5 | 2.78× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,217.8 | 1,154.7 | 2.79× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,429.0 | 5,535.0 | 2.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,202.0 | 3,300.5 | 2.79× faster |
| 2D vector absolute value | pre-existing rows | 343.3 | 123.1 | 2.79× faster |
| linspace: dtype=float64 | 512 samples | 5,501.2 | 1,972.2 | 2.79× faster |
| Arguments: unique equal nan | 512 elements | 11,391.2 | 4,080.8 | 2.79× faster |
| round.decimals | 3 elements | 2,361.1 | 844.4 | 2.80× faster |
| abs | 3 elements | 342.5 | 122.4 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,841.5 | 1,372.0 | 2.80× faster |
| fliplr | 3 elements | 343.3 | 122.5 | 2.80× faster |
| fliplr | 1,024 elements | 343.9 | 122.6 | 2.81× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,034.1 | 368.6 | 2.81× faster |
| integer operator.positive | 3 elements, int64 | 348.7 | 124.2 | 2.81× faster |
| inner | 1,024 elements | 809.0 | 287.6 | 2.81× faster |
| in-place bitwise or | 1,024 elements | 1,180.0 | 419.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,544.5 | 1,258.5 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,386.0 | 1,202.0 | 2.82× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,549.5 | 550.0 | 2.82× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,932.0 | 5,298.5 | 2.82× faster |
| vstack | 3 elements | 1,749.3 | 619.8 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,535.0 | 1,252.0 | 2.82× faster |
| ones | 1,024 elements | 1,078.5 | 381.5 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,453.0 | 1,575.0 | 2.83× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,885.5 | 10,199.5 | 2.83× faster |
| 3D vector unary plus | pre-existing rows | 354.6 | 125.0 | 2.84× faster |
| 2D vector unary plus | pre-existing rows | 354.3 | 124.6 | 2.84× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,906.0 | 1,373.0 | 2.84× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,570.0 | 1,605.5 | 2.85× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,235.5 | 1,135.0 | 2.85× faster |
| integer operator.absolute | 3 elements, int64 | 350.9 | 122.7 | 2.86× faster |
| integer operator.negative | 3 elements, int64 | 353.8 | 123.5 | 2.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 573.2 | 199.6 | 2.87× faster |
| operator.matmul | 1,024 elements | 852.4 | 296.7 | 2.87× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 738.5 | 257.0 | 2.87× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 734.5 | 255.5 | 2.87× faster |
| integer true divide | 3 elements, int64 | 845.6 | 293.8 | 2.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,569.0 | 545.0 | 2.88× faster |
| dot | 1,024 elements | 672.6 | 233.2 | 2.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,787.0 | 2,699.5 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,431.5 | 1,535.5 | 2.89× faster |
| distance | 1,024 elements | 2,355.5 | 813.6 | 2.90× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,512.5 | 1,558.0 | 2.90× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,537.2 | 529.6 | 2.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,527.5 | 526.0 | 2.90× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,766.0 | 2,674.0 | 2.90× faster |
| in-place floor divide | 3 elements | 963.0 | 331.0 | 2.91× faster |
| flatnonzero | 3 elements | 880.8 | 302.2 | 2.91× faster |
| integer divide | 3 elements, int64 | 850.0 | 291.2 | 2.92× faster |
| integer operator.invert | 3 elements, int64 | 362.0 | 124.0 | 2.92× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,484.6 | 3,245.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,459.0 | 1,181.0 | 2.93× faster |
| diag | 3 elements | 1,031.9 | 351.5 | 2.94× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,536.0 | 521.5 | 2.95× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,360.0 | 5,210.5 | 2.95× faster |
| broadcast arrays | 3 elements | 1,060.0 | 357.9 | 2.96× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,562.0 | 1,201.5 | 2.96× faster |
| broadcast arrays | 1,024 elements | 1,063.6 | 358.4 | 2.97× faster |
| linspace: endpoint=False | 512 samples | 4,597.7 | 1,546.8 | 2.97× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,772.5 | 4,966.0 | 2.97× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,291.5 | 434.0 | 2.98× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,586.5 | 530.5 | 2.99× faster |
| Output reuse: clip | 8 × 3, float64 | 1,848.2 | 618.0 | 2.99× faster |
| integer operator.true divide | 3 elements, int64 | 837.0 | 279.7 | 2.99× faster |
| integer positive | 1,024 elements, int64 | 577.6 | 192.8 | 3.00× faster |
| isposinf | 1,024 elements | 2,177.9 | 726.2 | 3.00× faster |
| eye | 2 × 2 | 994.3 | 331.4 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,778.0 | 1,255.5 | 3.01× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,529.0 | 508.0 | 3.01× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,778.0 | 1,252.5 | 3.02× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 646.7 | 214.1 | 3.02× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,678.5 | 1,217.5 | 3.02× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,867.5 | 1,278.0 | 3.03× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,217.7 | 731.0 | 3.03× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,235.2 | 734.0 | 3.05× faster |
| nanmax | 1,024 elements, finite/NaN | 2,768.8 | 908.4 | 3.05× faster |
| bool | scalar 3 | 255.8 | 83.9 | 3.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,556.0 | 508.0 | 3.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,414.5 | 1,439.0 | 3.07× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,280.0 | 416.6 | 3.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,494.0 | 1,136.5 | 3.07× faster |
| bool | scalar 1,024 | 255.7 | 83.1 | 3.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,198.0 | 389.0 | 3.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,512.5 | 491.0 | 3.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,451.5 | 1,444.5 | 3.08× faster |
| moveaxis | 16 × 64 | 2,065.9 | 669.1 | 3.09× faster |
| Output reuse: fmax | 8 × 3, float64 | 656.9 | 212.5 | 3.09× faster |
| squared length | 1,024 elements | 722.8 | 233.7 | 3.09× faster |
| array equiv | 3 elements | 1,498.9 | 484.1 | 3.10× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,540.0 | 496.6 | 3.10× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,734.0 | 1,202.5 | 3.11× faster |
| moveaxis | 1 × 3 | 2,063.5 | 664.5 | 3.11× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,619.0 | 520.5 | 3.11× faster |
| linspace: dtype=bool | 512 samples | 6,185.7 | 1,985.0 | 3.12× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,465.0 | 1,431.0 | 3.12× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,297.4 | 735.4 | 3.12× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,091.2 | 348.9 | 3.13× faster |
| Array method: sum | 1,024 elements | 772.1 | 246.7 | 3.13× faster |
| integer operator.positive | 1,024 elements, int64 | 605.5 | 192.9 | 3.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,561.5 | 1,452.5 | 3.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,531.0 | 487.5 | 3.14× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,916.7 | 609.4 | 3.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,575.5 | 1,453.0 | 3.15× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,517.0 | 481.5 | 3.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,364.5 | 1,384.5 | 3.15× faster |
| Arguments: searchsorted right | 512 elements | 951.9 | 301.9 | 3.15× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,666.5 | 528.5 | 3.15× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 673.7 | 213.1 | 3.16× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,631.5 | 515.5 | 3.16× faster |
| Output reuse: fmin | 8 × 3, float64 | 674.8 | 212.8 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,889.5 | 1,226.5 | 3.17× faster |
| diag | 32 elements | 1,411.2 | 444.8 | 3.17× faster |
| 3D vector negation | pre-existing rows | 367.1 | 115.6 | 3.18× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,204.0 | 1,323.0 | 3.18× faster |
| 2D vector negation | pre-existing rows | 365.8 | 115.1 | 3.18× faster |
| full like | 1,024 elements | 1,094.6 | 344.0 | 3.18× faster |
| diff | 3 elements | 1,672.0 | 525.4 | 3.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,634.5 | 4,270.5 | 3.19× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,070.0 | 2,213.5 | 3.19× faster |
| Array method: prod | 3 elements | 663.3 | 207.6 | 3.20× faster |
| Output reuse: stack | 8 × 3, float64 | 2,299.0 | 718.2 | 3.20× faster |
| trace | 32 × 32 | 1,015.6 | 317.1 | 3.20× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 367.0 | 114.4 | 3.21× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,118.0 | 1,594.0 | 3.21× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,496.5 | 465.5 | 3.21× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,090.0 | 1,272.0 | 3.22× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 791.0 | 246.0 | 3.22× faster |
| array equal | 3 elements | 1,273.6 | 396.0 | 3.22× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,346.0 | 1,351.0 | 3.22× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,277.5 | 2,258.0 | 3.22× faster |
| Array protocol: contains | 1,024 int64 elements | 1,840.4 | 569.8 | 3.23× faster |
| ones like | 1,024 elements | 1,356.2 | 419.8 | 3.23× faster |
| full | 1,024 elements | 983.1 | 304.1 | 3.23× faster |
| in-place bitwise xor | 1,024 elements | 1,145.0 | 353.0 | 3.24× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,893.6 | 4,270.1 | 3.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,303.5 | 400.5 | 3.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,541.5 | 473.0 | 3.26× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,052.5 | 1,548.0 | 3.26× faster |
| Output reuse: not equal | 8 × 3, float64 | 635.7 | 194.6 | 3.27× faster |
| Array method: min | 3 elements | 537.5 | 164.5 | 3.27× faster |
| Output reuse: less equal | 8 × 3, float64 | 627.8 | 192.1 | 3.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,623.5 | 495.5 | 3.28× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,020.0 | 616.5 | 3.28× faster |
| Output reuse: copysign | 8 × 3, float64 | 630.3 | 192.3 | 3.28× faster |
| cumsum | 1,024 elements | 3,840.7 | 1,171.0 | 3.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,591.0 | 485.0 | 3.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,586.5 | 1,398.0 | 3.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,616.0 | 1,405.5 | 3.28× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,477.0 | 449.5 | 3.29× faster |
| Output reuse: equal | 8 × 3, float64 | 637.8 | 193.1 | 3.30× faster |
| Array method: max | 3 elements | 538.7 | 162.9 | 3.31× faster |
| nanmin | 1,024 elements, finite/NaN | 2,663.7 | 804.7 | 3.31× faster |
| stack | 1,024 elements | 2,716.8 | 819.2 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,572.0 | 474.0 | 3.32× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,516.5 | 456.8 | 3.32× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,269.0 | 382.0 | 3.32× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,430.0 | 1,326.5 | 3.34× faster |
| Output reuse: greater | 8 × 3, float64 | 633.7 | 189.6 | 3.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,551.5 | 464.0 | 3.34× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,626.0 | 1,382.5 | 3.35× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,462.5 | 437.0 | 3.35× faster |
| Output reuse: less | 8 × 3, float64 | 635.6 | 189.3 | 3.36× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,619.5 | 1,374.5 | 3.36× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,626.0 | 1,374.5 | 3.37× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,313.8 | 2,166.8 | 3.38× faster |
| in-place bitwise and | 1,024 elements | 1,212.5 | 359.0 | 3.38× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,546.0 | 457.4 | 3.38× faster |
| Array method: any | 3 elements | 1,111.3 | 328.7 | 3.38× faster |
| Arguments: index range | 8 × 3, float64 | 2,150.2 | 635.9 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,425.5 | 1,308.0 | 3.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,427.5 | 1,306.5 | 3.39× faster |
| Output reuse: greater equal | 8 × 3, float64 | 634.4 | 187.1 | 3.39× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,175.0 | 641.0 | 3.39× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,026.8 | 597.2 | 3.39× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,473.0 | 1,315.5 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,645.0 | 483.0 | 3.41× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,570.8 | 461.1 | 3.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,645.5 | 483.0 | 3.41× faster |
| Output reuse: positive | 512 × 3, float64 | 1,011.6 | 296.9 | 3.41× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,702.0 | 1,379.0 | 3.41× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,622.0 | 475.0 | 3.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,637.5 | 479.0 | 3.42× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,200.6 | 1,805.2 | 3.43× faster |
| rollaxis | 1 × 3 | 605.8 | 175.8 | 3.45× faster |
| in-place power | 3 elements | 480.0 | 139.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,553.0 | 1,607.5 | 3.45× faster |
| take | 3 elements | 863.8 | 249.9 | 3.46× faster |
| eye | 32 × 32 | 1,457.0 | 420.9 | 3.46× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,877.5 | 542.0 | 3.46× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,438.0 | 1,281.0 | 3.46× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,201.0 | 1,211.5 | 3.47× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,064.7 | 595.4 | 3.47× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,412.7 | 983.6 | 3.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,458.0 | 1,279.5 | 3.48× faster |
| Output reuse: argmin | 8 × 3, float64 | 910.8 | 261.4 | 3.48× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,196.5 | 1,490.5 | 3.49× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,557.0 | 445.0 | 3.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,249.5 | 1,212.0 | 3.51× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,443.5 | 1,266.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,576.5 | 3,579.5 | 3.51× faster |
| rollaxis | 16 × 64 | 609.1 | 173.3 | 3.51× faster |
| Output reuse: argmax | 8 × 3, float64 | 917.7 | 261.0 | 3.52× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,165.2 | 896.0 | 3.53× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,747.1 | 7,569.4 | 3.53× faster |
| trace | 1 × 3 | 1,057.2 | 299.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,431.5 | 3,511.5 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,632.0 | 1,589.0 | 3.54× faster |
| linspace: retstep=True | 512 samples | 5,126.4 | 1,443.9 | 3.55× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,213.2 | 900.2 | 3.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,535.5 | 429.5 | 3.58× faster |
| intp | scalar 3 | 289.7 | 81.0 | 3.58× faster |
| int64 | scalar 1,024 | 289.9 | 81.0 | 3.58× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,291.5 | 1,199.0 | 3.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,573.5 | 439.5 | 3.58× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,635.5 | 1,294.0 | 3.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,220.5 | 1,457.0 | 3.58× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,400.6 | 668.7 | 3.59× faster |
| intp | scalar 1,024 | 290.4 | 80.8 | 3.59× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,484.0 | 1,247.0 | 3.60× faster |
| int64 | scalar 3 | 289.4 | 80.4 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,491.0 | 3,468.0 | 3.60× faster |
| hstack | 1,024 elements | 1,965.9 | 545.1 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,632.5 | 3,500.0 | 3.61× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,320.5 | 365.5 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,582.0 | 3,204.5 | 3.61× faster |
| where(condition): 2d | 512 × 2 | 5,433.7 | 1,503.0 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,594.0 | 3,757.5 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,936.0 | 3,850.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,681.5 | 3,224.5 | 3.62× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,624.5 | 1,273.0 | 3.63× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,950.4 | 1,085.9 | 3.64× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,524.0 | 1,243.5 | 3.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,077.0 | 1,395.5 | 3.64× faster |
| cross | 1,024 × 3 | 23,466.6 | 6,425.6 | 3.65× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,628.8 | 445.8 | 3.65× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,117.0 | 578.5 | 3.66× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,032.6 | 1,098.7 | 3.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,623.5 | 442.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,596.0 | 434.0 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,037.5 | 3,270.0 | 3.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,881.5 | 3,767.5 | 3.68× faster |
| ravel multi index | 3 elements | 962.0 | 261.0 | 3.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,536.5 | 1,224.5 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,894.5 | 3,743.0 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,048.0 | 3,491.5 | 3.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,030.5 | 3,485.0 | 3.74× faster |
| expand dims | 3 elements | 1,223.9 | 326.4 | 3.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,933.5 | 1,847.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,130.0 | 1,366.5 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,120.0 | 3,224.0 | 3.76× faster |
| expand dims | 1,024 elements | 1,223.3 | 325.3 | 3.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,355.5 | 3,283.0 | 3.76× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,740.5 | 1,786.5 | 3.77× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,642.1 | 434.8 | 3.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,233.0 | 3,235.5 | 3.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,586.0 | 419.0 | 3.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,558.0 | 1,460.5 | 3.81× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,946.0 | 1,299.5 | 3.81× faster |
| nansum | 1,024 elements, finite/NaN | 6,967.2 | 1,824.5 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,192.0 | 3,448.5 | 3.83× faster |
| Array protocol: iter | 3 int64 elements | 579.6 | 151.5 | 3.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,994.5 | 1,302.5 | 3.83× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,748.5 | 716.0 | 3.84× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,398.0 | 3,484.5 | 3.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,984.5 | 1,816.5 | 3.85× faster |
| full like | 3 elements | 830.9 | 215.9 | 3.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,467.0 | 1,417.0 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,843.5 | 3,846.5 | 3.86× faster |
| Arguments: searchsorted right | 8 elements | 923.8 | 239.0 | 3.87× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,378.0 | 615.0 | 3.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,733.5 | 1,479.5 | 3.88× faster |
| stack | 3 elements | 1,880.7 | 484.0 | 3.89× faster |
| degrees | 1,024 elements | 1,733.1 | 445.8 | 3.89× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,089.0 | 1,048.5 | 3.90× faster |
| rad2deg | 1,024 elements | 1,734.9 | 444.7 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,536.0 | 650.0 | 3.90× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,486.0 | 380.5 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,109.5 | 1,307.5 | 3.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,679.5 | 3,754.0 | 3.91× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 863.6 | 220.8 | 3.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,617.0 | 413.0 | 3.92× faster |
| 2D vector addition | indexed row, tuple as right operand | 870.1 | 222.2 | 3.92× faster |
| ix  | 1,024 elements | 2,093.7 | 534.3 | 3.92× faster |
| outer | 1,024 elements | 12,288.8 | 3,131.6 | 3.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,412.5 | 1,377.5 | 3.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,725.5 | 1,455.5 | 3.93× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,469.0 | 1,389.0 | 3.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,961.5 | 3,799.0 | 3.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,897.0 | 3,778.5 | 3.94× faster |
| broadcast shapes | 1,024 elements | 1,101.5 | 279.3 | 3.94× faster |
| 2D vector addition | indexed row, tuple as left operand | 881.2 | 223.3 | 3.95× faster |
| unique: return index | 512 elements | 14,580.1 | 3,687.4 | 3.95× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 873.5 | 220.4 | 3.96× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 866.8 | 218.2 | 3.97× faster |
| Output reuse: sum | 512 × 3, float64 | 9,251.7 | 2,325.9 | 3.98× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,095.5 | 1,279.5 | 3.98× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 863.5 | 215.7 | 4.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 885.5 | 220.9 | 4.01× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,315.5 | 328.0 | 4.01× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,598.0 | 398.0 | 4.02× faster |
| broadcast shapes | 3 elements | 1,111.7 | 276.8 | 4.02× faster |
| ix  | 3 elements | 2,090.1 | 517.9 | 4.04× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,129.0 | 2,507.2 | 4.04× faster |
| identity | 2 × 2 | 1,426.1 | 352.9 | 4.04× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,025.5 | 1,243.0 | 4.04× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 886.3 | 218.8 | 4.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,784.5 | 2,909.0 | 4.05× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,145.3 | 1,021.5 | 4.06× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,136.0 | 1,758.4 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,017.0 | 2,959.5 | 4.06× faster |
| 3D vector addition | indexed row, tuple as right operand | 904.7 | 222.8 | 4.06× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,058.5 | 3,459.0 | 4.06× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,192.8 | 2,506.7 | 4.07× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 901.3 | 221.6 | 4.07× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,373.5 | 1,070.5 | 4.09× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,313.0 | 321.0 | 4.09× faster |
| determinant | 32 × 32 | 9,792.7 | 2,388.6 | 4.10× faster |
| full | 3 elements | 699.3 | 170.5 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,223.0 | 3,461.0 | 4.11× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 908.6 | 220.7 | 4.12× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,763.4 | 911.4 | 4.13× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 907.2 | 219.3 | 4.14× faster |
| linalg.det | 32 × 32 | 9,768.9 | 2,359.1 | 4.14× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,079.0 | 1,468.0 | 4.14× faster |
| 3D vector addition | indexed row, tuple as left operand | 926.4 | 223.5 | 4.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,530.0 | 1,092.5 | 4.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,269.5 | 3,436.5 | 4.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,223.0 | 1,254.0 | 4.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,414.5 | 3,458.5 | 4.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,221.5 | 1,492.5 | 4.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,041.5 | 1,443.0 | 4.19× faster |
| positive | 1,024 elements | 805.5 | 192.1 | 4.19× faster |
| std | 1,024 elements | 10,788.1 | 2,569.5 | 4.20× faster |
| integer operator.matmul | 3 elements, int64 | 712.8 | 169.5 | 4.21× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,340.0 | 1,028.0 | 4.22× faster |
| Array method: any | 1,024 elements | 1,396.4 | 330.1 | 4.23× faster |
| repeat | 3 elements | 840.7 | 198.7 | 4.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,560.0 | 1,548.0 | 4.24× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 930.5 | 219.5 | 4.24× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,172.5 | 1,456.0 | 4.24× faster |
| broadcast to | 3 elements | 2,049.4 | 482.3 | 4.25× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 923.4 | 216.5 | 4.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,476.5 | 1,283.5 | 4.27× faster |
| identity | 32 × 32 | 1,896.8 | 443.5 | 4.28× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,599.5 | 1,306.0 | 4.29× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,216.9 | 283.6 | 4.29× faster |
| matmul | 3 elements | 735.6 | 171.1 | 4.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,832.5 | 658.0 | 4.30× faster |
| meshgrid | two 32-element vectors | 11,530.1 | 2,658.6 | 4.34× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 959.3 | 221.1 | 4.34× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,649.5 | 1,300.0 | 4.35× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,577.5 | 1,049.0 | 4.36× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,215.9 | 278.6 | 4.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,547.5 | 1,266.0 | 4.38× faster |
| broadcast to | 1,024 elements | 2,054.6 | 468.6 | 4.38× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,480.5 | 565.0 | 4.39× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,756.0 | 1,310.5 | 4.39× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,226.1 | 278.6 | 4.40× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,732.2 | 392.0 | 4.42× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,509.5 | 340.5 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,716.0 | 611.0 | 4.45× faster |
| vecdot | 3 elements | 694.8 | 155.8 | 4.46× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,634.5 | 590.0 | 4.47× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,598.0 | 1,252.5 | 4.47× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,965.0 | 3,121.4 | 4.47× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,522.0 | 340.0 | 4.48× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,341.5 | 299.5 | 4.48× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,848.0 | 632.5 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,894.5 | 642.5 | 4.51× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,826.5 | 627.0 | 4.51× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,684.0 | 594.5 | 4.51× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,769.6 | 1,941.3 | 4.52× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,578.0 | 570.5 | 4.52× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,549.5 | 563.5 | 4.52× faster |
| Output reuse: radians | 512 × 3, float64 | 2,411.1 | 532.1 | 4.53× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,934.5 | 647.5 | 4.53× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,271.3 | 721.6 | 4.53× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 663.4 | 146.0 | 4.54× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,940.8 | 1,965.7 | 4.55× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,733.5 | 6,292.0 | 4.57× faster |
| interp.unordered | 1,024 elements | 61,464.8 | 13,451.3 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,803.0 | 612.0 | 4.58× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,637.5 | 6,247.5 | 4.58× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,677.5 | 584.0 | 4.58× faster |
| fabs | 1,024 elements | 1,758.6 | 383.5 | 4.59× faster |
| 2D vector subtraction | existing row, tuple as left operand | 677.7 | 147.5 | 4.59× faster |
| 2D vector addition | existing row, tuple as left operand | 681.9 | 148.4 | 4.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,773.0 | 602.5 | 4.60× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,564.5 | 1,206.5 | 4.61× faster |
| 2D vector addition | existing row, tuple as right operand | 678.2 | 146.8 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,047.0 | 1,092.0 | 4.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,545.0 | 550.5 | 4.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,999.0 | 648.5 | 4.62× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,740.5 | 591.5 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,832.0 | 609.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,867.0 | 616.0 | 4.65× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,637.9 | 780.0 | 4.66× faster |
| 2D vector subtraction | existing row, tuple as right operand | 672.6 | 144.2 | 4.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,895.0 | 1,261.5 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,848.5 | 608.5 | 4.68× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,821.5 | 602.0 | 4.69× faster |
| outer | 3 elements | 1,645.6 | 350.6 | 4.69× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,724.5 | 579.5 | 4.70× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 692.4 | 147.2 | 4.70× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,427.5 | 303.0 | 4.71× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 686.6 | 145.7 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,854.5 | 605.0 | 4.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,161.0 | 1,091.5 | 4.73× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 667.6 | 141.1 | 4.73× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 611.5 | 4.74× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,875.5 | 5,244.5 | 4.74× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,781.3 | 795.9 | 4.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,892.0 | 608.5 | 4.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,846.5 | 597.5 | 4.76× faster |
| 3D vector addition | existing row, tuple as left operand | 716.0 | 150.2 | 4.77× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 696.9 | 146.1 | 4.77× faster |
| Output reuse: std | 512 × 3, float64 | 30,426.3 | 6,370.2 | 4.78× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,816.5 | 589.5 | 4.78× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,431.0 | 299.0 | 4.79× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,645.3 | 550.7 | 4.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,866.5 | 596.0 | 4.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,945.5 | 612.0 | 4.81× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,919.0 | 606.0 | 4.82× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,780.5 | 577.0 | 4.82× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,772.4 | 2,027.4 | 4.82× faster |
| 3D vector subtraction | existing row, tuple as left operand | 712.7 | 147.7 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,920.5 | 605.0 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,605.0 | 539.5 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,779.0 | 575.5 | 4.83× faster |
| 3D vector addition | existing row, tuple as right operand | 712.9 | 147.6 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,795.0 | 578.5 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,832.0 | 585.5 | 4.84× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,799.0 | 578.0 | 4.84× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,148.2 | 649.7 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,924.0 | 603.0 | 4.85× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,644.0 | 544.5 | 4.86× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,174.8 | 653.6 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,981.0 | 613.0 | 4.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,651.5 | 544.5 | 4.87× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,911.0 | 597.5 | 4.87× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,796.0 | 573.5 | 4.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,733.0 | 560.5 | 4.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,940.5 | 602.5 | 4.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,776.0 | 568.0 | 4.89× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 696.9 | 142.5 | 4.89× faster |
| 3D vector subtraction | existing row, tuple as right operand | 710.4 | 145.2 | 4.89× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,054.5 | 624.0 | 4.90× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,308.0 | 267.0 | 4.90× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,354.2 | 276.2 | 4.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 722.0 | 146.8 | 4.92× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 727.0 | 147.5 | 4.93× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,904.5 | 588.5 | 4.94× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,845.0 | 576.0 | 4.94× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,519.5 | 1,117.1 | 4.94× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,555.5 | 516.0 | 4.95× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,997.0 | 605.0 | 4.95× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,873.0 | 579.5 | 4.96× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 997.3 | 201.1 | 4.96× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,737.0 | 551.5 | 4.96× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,740.0 | 551.5 | 4.97× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,680.5 | 539.0 | 4.97× faster |
| where | 3 elements | 841.3 | 169.1 | 4.98× faster |
| Arguments: std correction | 512 × 3, float64 | 30,198.6 | 6,045.8 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,710.5 | 542.5 | 5.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,781.8 | 756.5 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,403.5 | 1,279.5 | 5.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,355.0 | 1,269.5 | 5.01× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,523.2 | 6,086.7 | 5.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,311.5 | 261.5 | 5.02× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,712.0 | 1,336.0 | 5.02× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,373.3 | 1,467.6 | 5.02× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,129.5 | 622.0 | 5.03× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,113.2 | 419.5 | 5.04× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,811.0 | 558.0 | 5.04× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,283.5 | 254.5 | 5.04× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,769.5 | 549.0 | 5.04× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,814.0 | 557.5 | 5.05× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,854.5 | 565.5 | 5.05× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,663.0 | 1,319.0 | 5.05× faster |
| Output reuse: var | 512 × 3, float64 | 29,462.0 | 5,829.5 | 5.05× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,562.0 | 505.5 | 5.07× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,813.5 | 555.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,877.5 | 566.5 | 5.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,831.5 | 557.0 | 5.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,548.5 | 501.0 | 5.09× faster |
| Array method: sum | 3 elements | 533.8 | 104.9 | 5.09× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,927.0 | 575.0 | 5.09× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,345.0 | 264.0 | 5.09× faster |
| Output reuse: mean | 512 × 3, float64 | 11,999.8 | 2,353.9 | 5.10× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,310.5 | 1,236.5 | 5.10× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,678.5 | 1,308.0 | 5.11× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,823.0 | 552.5 | 5.11× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,901.5 | 567.5 | 5.11× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,002.9 | 6,063.6 | 5.11× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,117.1 | 414.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,778.5 | 1,322.5 | 5.13× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,776.0 | 541.5 | 5.13× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,863.0 | 558.0 | 5.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,419.0 | 1,056.0 | 5.13× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,673.5 | 520.5 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,721.5 | 529.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,761.0 | 536.5 | 5.15× faster |
| Array method: mean | 1,024 elements | 2,306.5 | 447.2 | 5.16× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,842.5 | 551.0 | 5.16× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,717.5 | 525.5 | 5.17× faster |
| linspace | 1,024 elements | 5,162.7 | 997.5 | 5.18× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,838.5 | 547.0 | 5.19× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,776.5 | 535.0 | 5.19× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,766.6 | 1,109.9 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,178.0 | 611.5 | 5.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,882.5 | 554.5 | 5.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,432.5 | 1,237.0 | 5.20× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,957.0 | 568.5 | 5.20× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,873.5 | 551.5 | 5.21× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,025.0 | 580.5 | 5.21× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,989.5 | 573.5 | 5.21× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,737.0 | 525.0 | 5.21× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,623.5 | 1,077.0 | 5.22× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,265.5 | 4,647.0 | 5.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,353.0 | 259.0 | 5.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,174.0 | 607.5 | 5.22× faster |
| Arguments: var correction | 512 × 3, float64 | 29,087.5 | 5,567.1 | 5.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,893.5 | 553.0 | 5.23× faster |
| deg2rad | 1,024 elements | 1,727.4 | 330.0 | 5.23× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,761.0 | 527.0 | 5.24× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,845.5 | 542.5 | 5.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,773.5 | 528.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,468.5 | 1,230.0 | 5.26× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,984.0 | 567.0 | 5.26× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,042.5 | 578.0 | 5.26× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,685.5 | 510.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,708.5 | 1,084.0 | 5.27× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,774.5 | 526.5 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,278.0 | 1,001.0 | 5.27× faster |
| radians | 1,024 elements | 1,724.5 | 326.4 | 5.28× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,183.2 | 790.8 | 5.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,661.0 | 1,069.5 | 5.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,827.5 | 534.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,481.0 | 1,223.5 | 5.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,046.5 | 574.0 | 5.31× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,826.5 | 532.5 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,411.0 | 1,205.5 | 5.32× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,556.5 | 480.5 | 5.32× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,004.5 | 563.0 | 5.34× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,510.8 | 5,528.7 | 5.34× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,808.4 | 5,583.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,905.0 | 544.0 | 5.34× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,286.0 | 1,176.5 | 5.34× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,014.5 | 564.0 | 5.34× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,444.5 | 270.0 | 5.35× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,076.5 | 575.0 | 5.35× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,830.0 | 528.5 | 5.35× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,989.5 | 558.0 | 5.36× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,907.5 | 541.5 | 5.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,857.0 | 531.5 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,571.0 | 1,221.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,796.5 | 519.5 | 5.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,276.0 | 1,165.5 | 5.38× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,072.3 | 570.0 | 5.39× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,416.6 | 448.2 | 5.39× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,701.5 | 501.0 | 5.39× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,933.2 | 729.3 | 5.39× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,364.0 | 252.5 | 5.40× faster |
| zeros like: dtype=bool | 8 elements | 1,077.5 | 199.4 | 5.40× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,801.0 | 518.0 | 5.41× faster |
| searchsorted | 3 elements | 909.6 | 168.2 | 5.41× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,501.0 | 1,015.0 | 5.42× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,839.5 | 522.0 | 5.44× faster |
| meshgrid | two 3-element vectors | 10,195.8 | 1,873.1 | 5.44× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,604.0 | 1,213.0 | 5.44× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,122.5 | 573.5 | 5.44× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,751.5 | 504.5 | 5.45× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,338.0 | 244.5 | 5.47× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,446.5 | 1,177.5 | 5.47× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,990.5 | 545.5 | 5.48× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,378.0 | 1,162.0 | 5.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,480.0 | 269.0 | 5.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,295.0 | 234.5 | 5.52× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,689.5 | 487.0 | 5.52× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,743.0 | 496.5 | 5.52× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,097.0 | 560.5 | 5.53× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,913.5 | 525.0 | 5.55× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,825.0 | 508.5 | 5.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,039.5 | 547.0 | 5.56× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,951.5 | 530.5 | 5.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,255.5 | 584.5 | 5.57× faster |
| Arguments: interp period | 8 elements | 9,258.7 | 1,662.3 | 5.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,901.5 | 520.0 | 5.58× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,897.5 | 519.0 | 5.58× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,206.3 | 573.9 | 5.59× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,074.5 | 549.0 | 5.60× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,963.5 | 529.0 | 5.60× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,757.0 | 492.0 | 5.60× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,097.5 | 195.5 | 5.61× faster |
| zeros like: dtype=bool | 512 elements | 1,135.8 | 201.7 | 5.63× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,025.9 | 537.1 | 5.63× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,046.6 | 539.8 | 5.64× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,971.0 | 525.5 | 5.65× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,859.0 | 505.0 | 5.66× faster |
| argsort | 3 elements, non-monotonic | 1,143.1 | 201.8 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,984.0 | 525.5 | 5.68× faster |
| around | 3 elements | 984.0 | 173.2 | 5.68× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,981.0 | 524.0 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,599.0 | 981.0 | 5.71× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,141.5 | 200.0 | 5.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,822.5 | 494.0 | 5.71× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,292.5 | 226.0 | 5.72× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,760.0 | 482.0 | 5.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,413.5 | 945.0 | 5.73× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,864.0 | 499.5 | 5.73× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,321.2 | 579.2 | 5.73× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,486.3 | 1,823.8 | 5.75× faster |
| zeros like: dtype=int | 8 elements | 1,088.3 | 188.9 | 5.76× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,934.5 | 1,029.0 | 5.77× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,990.4 | 11,763.3 | 5.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,873.5 | 497.0 | 5.78× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,097.5 | 535.5 | 5.78× faster |
| argmax | 3 elements | 888.3 | 153.5 | 5.79× faster |
| zeros like: dtype=float | 8 elements | 1,083.5 | 187.1 | 5.79× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,114.7 | 1,573.9 | 5.79× faster |
| interp.periodic | 3 elements | 9,049.0 | 1,561.6 | 5.79× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,992.5 | 515.0 | 5.81× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,227.3 | 555.1 | 5.81× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,067.5 | 527.5 | 5.82× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,139.0 | 195.5 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,995.5 | 514.0 | 5.83× faster |
| zeros like: dtype=int | 512 elements | 1,314.2 | 223.0 | 5.89× faster |
| operator.matmul | 3 elements | 775.3 | 131.4 | 5.90× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,255.9 | 382.1 | 5.90× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,173.0 | 536.5 | 5.91× faster |
| in-place bitwise and | 3 elements | 900.0 | 152.0 | 5.92× faster |
| zeros like: dtype=float | 512 elements | 1,304.1 | 219.9 | 5.93× faster |
| inner | 3 elements | 722.4 | 121.8 | 5.93× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,923.5 | 489.0 | 5.98× faster |
| argmin | 3 elements | 917.3 | 153.0 | 6.00× faster |
| Array method: all | 3 elements | 1,070.3 | 177.6 | 6.03× faster |
| isclose | 1,024 elements | 16,982.3 | 2,808.2 | 6.05× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 71,316.4 | 11,726.4 | 6.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,039.5 | 496.0 | 6.13× faster |
| sum | 1,024 elements | 1,609.3 | 259.3 | 6.21× faster |
| ones like | 3 elements | 1,028.2 | 164.7 | 6.24× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,738.7 | 917.9 | 6.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,202.5 | 192.0 | 6.26× faster |
| ptp | 3 elements | 1,940.2 | 307.6 | 6.31× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,308.2 | 10,019.4 | 6.32× faster |
| in-place bitwise xor | 3 elements | 879.5 | 139.0 | 6.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,203.0 | 190.0 | 6.33× faster |
| Array protocol: repr | 1,024 int64 elements | 30,173.2 | 4,754.3 | 6.35× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,546.2 | 400.1 | 6.36× faster |
| in-place left shift | 3 elements | 911.0 | 141.0 | 6.46× faster |
| Array method: mean | 3 elements | 1,941.1 | 299.2 | 6.49× faster |
| 2D vector cross product | pre-existing rows | 479.9 | 73.9 | 6.49× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,776.0 | 272.7 | 6.51× faster |
| hstack | 3 elements | 1,244.8 | 189.4 | 6.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,095.5 | 621.5 | 6.59× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,718.1 | 259.4 | 6.62× faster |
| ravel multi index | 1,024 elements | 5,633.7 | 847.1 | 6.65× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,069.0 | 608.5 | 6.69× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,211.5 | 181.0 | 6.69× faster |
| in-place bitwise or | 3 elements | 924.0 | 138.0 | 6.70× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,613.6 | 2,022.4 | 6.73× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,036.5 | 599.0 | 6.74× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,068.1 | 5,483.9 | 6.76× faster |
| in-place right shift | 3 elements | 934.0 | 138.0 | 6.77× faster |
| tile | 1,024 elements | 2,886.6 | 426.4 | 6.77× faster |
| random.uniform | 3 elements | 1,670.1 | 246.2 | 6.78× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,202.3 | 177.1 | 6.79× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,983.0 | 3,523.7 | 6.81× faster |
| allclose | 1,024 elements | 19,048.8 | 2,768.7 | 6.88× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,728.5 | 249.6 | 6.93× faster |
| zeros like | 1,024 elements | 1,262.8 | 178.7 | 7.07× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,526.7 | 640.4 | 7.07× faster |
| round | 3 elements | 932.2 | 131.5 | 7.09× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,700.5 | 4,605.7 | 7.10× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,648.1 | 654.5 | 7.10× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,646.3 | 653.8 | 7.11× faster |
| Arguments: unique options | 512 elements | 31,821.1 | 4,460.0 | 7.13× faster |
| Output reuse: all | 512 × 3, float64 | 8,860.0 | 1,237.7 | 7.16× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,058.6 | 983.2 | 7.18× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 71,710.9 | 9,968.8 | 7.19× faster |
| linspace: dtype=int64 | 8 samples | 5,626.5 | 777.4 | 7.24× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,091.0 | 2,774.2 | 7.24× faster |
| indices | 2 × 2 | 2,272.2 | 313.5 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,908.5 | 401.0 | 7.25× faster |
| cumsum | 3 elements | 1,325.9 | 182.0 | 7.29× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,932.0 | 1,637.5 | 7.29× faster |
| 3D vector squared length | pre-existing rows | 592.9 | 80.6 | 7.36× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,501.7 | 203.1 | 7.39× faster |
| ones | 3 elements | 799.3 | 108.1 | 7.39× faster |
| squared length | 3 elements | 589.4 | 79.2 | 7.44× faster |
| isneginf | 3 elements | 1,261.5 | 169.0 | 7.46× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,982.0 | 396.5 | 7.52× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,936.5 | 387.0 | 7.59× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,795.8 | 625.6 | 7.67× faster |
| dot | 3 elements | 524.9 | 68.1 | 7.71× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,631.0 | 2,022.0 | 7.73× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,494.6 | 192.8 | 7.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,765.5 | 356.5 | 7.76× faster |
| mean | 1,024 elements | 2,607.0 | 331.0 | 7.88× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,312.5 | 420.5 | 7.88× faster |
| clip | 3 elements | 1,753.6 | 222.2 | 7.89× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,160.4 | 271.9 | 7.95× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,317.0 | 1,925.0 | 7.96× faster |
| 3D vector dot product | pre-existing rows | 544.3 | 68.0 | 8.00× faster |
| any | 3 elements | 1,719.2 | 214.6 | 8.01× faster |
| zeros like | 3 elements | 942.0 | 117.4 | 8.02× faster |
| 2D vector dot product | pre-existing rows | 543.9 | 67.4 | 8.07× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,032.2 | 7,678.9 | 8.08× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,891.5 | 3,319.5 | 8.10× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,715.6 | 211.3 | 8.12× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,985.6 | 7,631.1 | 8.12× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,106.1 | 7,632.6 | 8.14× faster |
| unique: return index | 8 elements | 4,696.5 | 576.3 | 8.15× faster |
| Output reuse: amin | 512 × 3, float64 | 19,195.2 | 2,348.3 | 8.17× faster |
| diagflat | 32 elements | 4,346.1 | 529.1 | 8.21× faster |
| Output reuse: sum | 8 × 3, float64 | 2,226.4 | 267.8 | 8.31× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,108.2 | 2,409.5 | 8.35× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,816.0 | 336.0 | 8.38× faster |
| Output reuse: amax | 512 × 3, float64 | 19,166.8 | 2,276.4 | 8.42× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 64,868.9 | 7,616.4 | 8.52× faster |
| prod | 3 elements | 1,295.8 | 151.8 | 8.54× faster |
| mean function: out | 512 × 4 × 3, float64 | 64,673.3 | 7,573.8 | 8.54× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,713.0 | 316.0 | 8.59× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,253.9 | 611.1 | 8.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,920.5 | 337.5 | 8.65× faster |
| diagflat | 3 elements | 3,739.4 | 431.5 | 8.67× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,423.3 | 623.7 | 8.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,850.5 | 327.0 | 8.72× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,585.8 | 181.9 | 8.72× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,780.5 | 318.0 | 8.74× faster |
| 2D vector squared length | pre-existing rows | 589.9 | 67.2 | 8.78× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,401.6 | 614.6 | 8.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,790.0 | 313.0 | 8.91× faster |
| Output reuse: amax | 8 × 3, float64 | 2,379.6 | 266.4 | 8.93× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,535.8 | 171.4 | 8.96× faster |
| Output reuse: prod | 8 × 3, float64 | 2,171.3 | 241.8 | 8.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,789.5 | 310.0 | 9.00× faster |
| Output reuse: amin | 8 × 3, float64 | 2,435.7 | 270.1 | 9.02× faster |
| isposinf | 3 elements | 1,563.2 | 168.8 | 9.26× faster |
| Output reuse: all | 8 × 3, float64 | 2,259.8 | 242.9 | 9.30× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,949.0 | 316.0 | 9.33× faster |
| linspace: dtype=float64 | 8 samples | 4,869.7 | 521.4 | 9.34× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,099.0 | 3,109.5 | 9.36× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,318.7 | 6,175.9 | 9.44× faster |
| linalg.det | 3 × 3 | 2,492.7 | 263.1 | 9.47× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,868.4 | 6,106.6 | 9.48× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,134.0 | 2,228.1 | 9.49× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,130.8 | 2,219.3 | 9.52× faster |
| linspace: dtype=bool | 8 samples | 5,244.2 | 550.5 | 9.53× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,654.0 | 278.5 | 9.53× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,924.6 | 2,299.8 | 9.53× faster |
| determinant | 3 × 3 | 2,514.9 | 263.2 | 9.56× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,702.0 | 278.5 | 9.70× faster |
| Output reuse: any | 8 × 3, float64 | 2,279.7 | 234.6 | 9.72× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,672.4 | 582.5 | 9.74× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,829.5 | 187.3 | 9.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,262.0 | 1,556.0 | 9.81× faster |
| cumprod | 3 elements | 1,337.9 | 136.4 | 9.81× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,501.2 | 6,061.1 | 9.82× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,797.9 | 6,081.8 | 9.83× faster |
| any | 1,024 elements | 2,128.7 | 213.6 | 9.97× faster |
| Output reuse: prod | 512 × 3, float64 | 8,931.6 | 890.2 | 10.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,255.0 | 1,518.5 | 10.05× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,891.0 | 280.5 | 10.31× faster |
| linspace: endpoint=False | 8 samples | 4,111.9 | 395.7 | 10.39× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,391.0 | 899.7 | 10.44× faster |
| linspace: retstep=True | 8 samples | 4,441.6 | 420.6 | 10.56× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 66,961.4 | 6,312.2 | 10.61× faster |
| Output reuse: any | 512 × 3, float64 | 7,883.2 | 736.2 | 10.71× faster |
| amin | 3 elements | 1,224.8 | 114.1 | 10.73× faster |
| sum | 3 elements | 1,267.6 | 116.4 | 10.89× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,101.9 | 192.2 | 10.94× faster |
| amax | 3 elements | 1,252.5 | 114.4 | 10.95× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,761.2 | 5,492.5 | 11.06× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,888.3 | 5,474.5 | 11.12× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,853.1 | 346.4 | 11.12× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,082.2 | 274.4 | 11.23× faster |
| unravel index | 1,024 elements | 15,416.7 | 1,362.3 | 11.32× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,087.5 | 272.2 | 11.34× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 62,331.1 | 5,407.7 | 11.53× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,983.3 | 345.4 | 11.53× faster |
| mean | 3 elements | 2,150.6 | 186.4 | 11.54× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,623.6 | 5,490.6 | 11.59× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,980.0 | 1,288.0 | 11.63× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,965.0 | 5,481.4 | 11.67× faster |
| nansum | 3 elements, finite/NaN | 3,483.1 | 296.9 | 11.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,871.5 | 1,262.0 | 11.78× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,295.7 | 193.0 | 11.89× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,701.0 | 1,378.5 | 12.12× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 66,288.1 | 5,450.8 | 12.16× faster |
| tile | 3 elements | 2,310.1 | 189.4 | 12.20× faster |
| 3D vector distance | pre-existing rows | 1,563.4 | 126.3 | 12.38× faster |
| distance | 3 elements | 1,564.7 | 126.1 | 12.41× faster |
| 2D vector distance | pre-existing rows | 1,561.6 | 124.7 | 12.52× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,649.0 | 21,461.2 | 12.70× faster |
| argwhere | 3 elements | 1,917.1 | 146.9 | 13.05× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,652.5 | 1,041.5 | 13.11× faster |
| roll | 1,024 elements | 6,472.1 | 492.0 | 13.15× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,362.0 | 254.1 | 13.23× faster |
| 2D vector squared distance | pre-existing rows | 996.7 | 75.1 | 13.27× faster |
| squared distance | 3 elements | 1,024.4 | 76.4 | 13.41× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,449.0 | 1,003.0 | 13.41× faster |
| 3D vector squared distance | pre-existing rows | 1,032.1 | 76.5 | 13.49× faster |
| 3D vector length (norm) | pre-existing rows | 1,086.5 | 80.4 | 13.51× faster |
| linalg.norm | 3 elements | 1,079.0 | 78.9 | 13.68× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,990.3 | 217.1 | 13.77× faster |
| unique: axis=0, return counts | 512 × 2 | 200,289.5 | 14,508.5 | 13.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,448.5 | 1,028.5 | 14.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,575.0 | 1,034.0 | 14.10× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,473.0 | 949.0 | 14.20× faster |
| random.randint | 3 elements | 4,080.1 | 285.6 | 14.29× faster |
| 2D vector length (norm) | pre-existing rows | 1,113.9 | 77.9 | 14.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,758.0 | 952.5 | 14.44× faster |
| array | 1,024 elements | 85,199.7 | 5,881.9 | 14.49× faster |
| unique: axis=0, return index | 512 × 2 | 208,333.9 | 14,367.5 | 14.50× faster |
| normalize | 3 elements | 1,747.6 | 119.6 | 14.61× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,541.4 | 167.3 | 15.19× faster |
| all | 3 elements | 1,962.4 | 128.2 | 15.31× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,418.5 | 939.0 | 15.36× faster |
| 2D vector normalization | pre-existing rows | 1,826.6 | 118.5 | 15.41× faster |
| 3D vector normalization | pre-existing rows | 1,841.8 | 119.3 | 15.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,554.0 | 359.5 | 15.45× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 232,095.9 | 14,961.2 | 15.51× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,637.0 | 933.0 | 15.69× faster |
| nanmax | 3 elements, finite/NaN | 2,286.7 | 142.9 | 16.00× faster |
| linspace | 3 elements | 4,009.8 | 250.3 | 16.02× faster |
| Output reuse: mean | 8 × 3, float64 | 4,443.3 | 272.0 | 16.34× faster |
| roll | 3 elements | 6,008.3 | 362.5 | 16.57× faster |
| nanmin | 3 elements, finite/NaN | 2,302.5 | 138.3 | 16.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,316.0 | 787.0 | 16.92× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,802.5 | 754.0 | 16.98× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,246.4 | 189.4 | 17.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,297.5 | 304.0 | 17.43× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,077.5 | 732.5 | 17.85× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,849.5 | 765.5 | 18.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,960.0 | 709.5 | 18.27× faster |
| Output reuse: var | 8 × 3, float64 | 10,647.1 | 579.6 | 18.37× faster |
| unique: return counts | 8 elements | 9,048.4 | 489.8 | 18.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,152.0 | 755.5 | 18.73× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,453.5 | 817.1 | 18.91× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,157.6 | 267.7 | 19.27× faster |
| Arguments: unique equal nan | 8 elements | 8,812.7 | 455.5 | 19.35× faster |
| Output reuse: std | 8 × 3, float64 | 11,139.9 | 561.0 | 19.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,159.5 | 711.0 | 19.91× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,870.0 | 682.0 | 20.34× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,662.0 | 531.5 | 21.94× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,908.7 | 496.7 | 21.96× faster |
| Array protocol: contains | 3 int64 elements | 1,541.6 | 68.1 | 22.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,951.5 | 526.0 | 22.72× faster |
| Arguments: var correction | 8 × 3, float64 | 10,611.1 | 461.4 | 23.00× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,089.5 | 824.9 | 23.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,454.5 | 493.5 | 23.21× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,021.5 | 531.5 | 24.50× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,736.6 | 437.4 | 24.55× faster |
| Arguments: unique options | 8 elements | 18,956.1 | 762.0 | 24.88× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,430.1 | 456.7 | 25.03× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,182.0 | 480.0 | 25.38× faster |
| isclose | 3 elements | 13,162.3 | 503.1 | 26.16× faster |
| Arguments: std correction | 8 × 3, float64 | 11,240.2 | 422.8 | 26.59× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,064.0 | 482.5 | 27.08× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,418.4 | 420.1 | 27.18× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,584.5 | 510.5 | 28.57× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,788.5 | 501.5 | 29.49× faster |
| unique | 3 elements | 7,862.0 | 260.8 | 30.15× faster |
| std | 3 elements | 9,519.5 | 277.0 | 34.37× faster |
| allclose | 3 elements | 14,870.3 | 353.6 | 42.05× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,915.9 | 867.7 | 50.61× faster |
| unique: axis=0, return index | 8 × 2 | 33,890.0 | 647.6 | 52.33× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,378.9 | 881.7 | 60.54× faster |
| unique: axis=0, return counts | 8 × 2 | 40,622.1 | 662.9 | 61.28× faster |
| cross | 3 elements | 15,178.6 | 127.6 | 118.95× faster |
| 3D vector cross product | pre-existing rows | 15,213.8 | 127.7 | 119.14× faster |
| Array protocol: repr | 3 int64 elements | 19,617.7 | 103.6 | 189.36× faster |
| coplanar | 4 points | 20,087.3 | 70.4 | 285.33× faster |
| coplanar | 1,024 points | 1,173,562.1 | 2,326.3 | 504.48× faster |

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

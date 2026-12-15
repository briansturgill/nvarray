# nvarray full benchmark (x86_64, linux)

**2026-12-15 12:40 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1903/1997**
Median nvarray vs NumPy: **2.47× faster** · Average nvarray vs NumPy: **4.41× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 751.0 | 2,883.5 | 3.84× slower |
| rint **NumPy wins** | 1,024 elements | 624.4 | 1,985.5 | 3.18× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 761.0 | 2,223.5 | 2.92× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 769.5 | 2,243.8 | 2.92× slower |
| floor **NumPy wins** | 1,024 elements | 599.7 | 1,652.7 | 2.76× slower |
| ceil **NumPy wins** | 1,024 elements | 597.8 | 1,644.3 | 2.75× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 756.6 | 2,038.1 | 2.69× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,406.0 | 3,281.4 | 2.33× slower |
| right shift **NumPy wins** | 1,024 elements | 760.6 | 1,718.2 | 2.26× slower |
| trunc **NumPy wins** | 1,024 elements | 648.8 | 1,442.0 | 2.22× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 830.1 | 1,710.9 | 2.06× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,187.5 | 12,453.2 | 2.01× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,807.7 | 12,567.8 | 1.61× slower |
| true divide **NumPy wins** | 1,024 elements | 920.5 | 1,443.7 | 1.57× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,815.3 | 5,953.4 | 1.56× slower |
| divide **NumPy wins** | 1,024 elements | 941.0 | 1,442.2 | 1.53× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 772.4 | 1,179.5 | 1.53× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 770.4 | 1,138.5 | 1.48× slower |
| round **NumPy wins** | 1,024 elements | 1,297.3 | 1,883.5 | 1.45× slower |
| count nonzero **NumPy wins** | 1,024 elements | 784.9 | 1,109.1 | 1.41× slower |
| around **NumPy wins** | 1,024 elements | 1,393.0 | 1,947.1 | 1.40× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,203.8 | 12,598.8 | 1.37× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,108.5 | 2,786.5 | 1.32× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,588.7 | 4,574.7 | 1.27× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,613.7 | 4,594.2 | 1.27× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 767.7 | 961.9 | 1.25× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,026.0 | 7,504.5 | 1.25× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,071.5 | 7,533.5 | 1.24× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,052.6 | 14,916.6 | 1.24× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 764.5 | 935.7 | 1.22× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 789.1 | 959.7 | 1.22× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,223.2 | 7,543.7 | 1.21× slower |
| left shift **NumPy wins** | 1,024 elements | 661.6 | 800.2 | 1.21× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,902.1 | 10,688.7 | 1.20× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,490.7 | 1,786.1 | 1.20× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,005.2 | 2,387.0 | 1.19× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,355.6 | 1,612.0 | 1.19× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,592.8 | 16,024.2 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,409.5 | 21,651.5 | 1.18× slower |
| isfinite **NumPy wins** | 1,024 elements | 612.9 | 720.2 | 1.18× slower |
| arctan **NumPy wins** | 1,024 elements | 6,195.4 | 7,223.5 | 1.17× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,021.0 | 22,167.5 | 1.17× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,983.0 | 21,982.0 | 1.16× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,988.5 | 19,523.0 | 1.15× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,093.0 | 19,541.5 | 1.14× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,911.0 | 20,459.5 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,922.0 | 19,291.0 | 1.14× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,589.4 | 25,733.7 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,951.0 | 19,276.0 | 1.14× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 584.4 | 664.4 | 1.14× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,010.0 | 20,447.0 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,166.0 | 21,672.0 | 1.13× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 670.4 | 738.9 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,671.0 | 21,610.0 | 1.10× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 606.9 | 665.2 | 1.10× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,867.0 | 19,566.0 | 1.10× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,957.0 | 19,648.5 | 1.09× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 720.9 | 788.2 | 1.09× slower |
| unique **NumPy wins** | 1,024 elements | 10,171.7 | 11,101.6 | 1.09× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,048.2 | 68,639.6 | 1.09× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,355.4 | 1,475.3 | 1.09× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,045.0 | 2,219.5 | 1.09× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 919.5 | 995.0 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,755.0 | 21,339.5 | 1.08× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,373.9 | 2,549.1 | 1.07× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 613.5 | 658.7 | 1.07× slower |
| 2D arcsin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 916.5 | 982.0 | 1.07× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,230.8 | 68,562.1 | 1.07× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,554.9 | 10,190.0 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.9 | 88.4 | 1.07× slower |
| logical not **NumPy wins** | 1,024 elements | 1,060.5 | 1,129.7 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 81.9 | 86.3 | 1.05× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,845.9 | 15,641.0 | 1.05× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,547.5 | 19,453.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.6 | 87.4 | 1.05× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,689.0 | 19,484.5 | 1.04× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,262.5 | 19,019.5 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 82.8 | 86.2 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,376.0 | 19,070.0 | 1.04× slower |
| vecdot **NumPy wins** | 1,024 elements | 882.2 | 915.1 | 1.04× slower |
| remainder **NumPy wins** | 1,024 elements | 8,060.2 | 8,357.4 | 1.04× slower |
| mod **NumPy wins** | 1,024 elements | 8,056.3 | 8,351.0 | 1.04× slower |
| integer operator.not equal **NumPy wins** | 1,024 elements, int64 | 635.4 | 658.3 | 1.04× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 611.5 | 627.7 | 1.03× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 611.9 | 627.2 | 1.03× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 652.2 | 666.8 | 1.02× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 650.6 | 664.1 | 1.02× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 657.5 | 666.5 | 1.01× slower |
| integer operator.absolute **NumPy wins** | 1,024 elements, int64 | 617.0 | 620.9 | 1.01× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 663.7 | 665.8 | 1.00× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,568.8 | 68,732.8 | 1.00× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 595.2 | 596.5 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 46.8 | 46.8 | same speed |
| Array protocol: len | 1,024 int64 elements | 47.0 | 47.0 | same speed |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,151.5 | 68,714.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 25,065.0 | 24,850.5 | 1.01× faster |
| Output reuse: greater equal | 512 × 3, float64 | 782.5 | 769.1 | 1.02× faster |
| integer minimum | 1,024 elements, int64 | 688.3 | 675.1 | 1.02× faster |
| log | 1,024 elements | 6,085.5 | 5,945.3 | 1.02× faster |
| integer operator.greater | 1,024 elements, int64 | 678.3 | 658.4 | 1.03× faster |
| Output reuse: isnan | 512 × 3, float64 | 628.0 | 608.5 | 1.03× faster |
| integer operator.less | 1,024 elements, int64 | 680.8 | 659.4 | 1.03× faster |
| Output reuse: log | 512 × 3, float64 | 8,794.0 | 8,487.8 | 1.04× faster |
| integer operator.less equal | 1,024 elements, int64 | 685.6 | 661.6 | 1.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,546.0 | 1,491.5 | 1.04× faster |
| integer operator.greater equal | 1,024 elements, int64 | 682.9 | 658.1 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,191.7 | 67,481.2 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 227.8 | 218.5 | 1.04× faster |
| linalg.norm | 1,024 elements | 1,116.6 | 1,070.9 | 1.04× faster |
| floor divide | 1,024 elements | 9,017.3 | 8,593.6 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,332.6 | 59,205.2 | 1.05× faster |
| isinf | 1,024 elements | 585.1 | 555.3 | 1.05× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,259.1 | 2,116.1 | 1.07× faster |
| normalize | 1,024 elements | 2,591.4 | 2,423.4 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,779.6 | 12,866.3 | 1.07× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 891.0 | 830.0 | 1.07× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,549.5 | 3,295.5 | 1.08× faster |
| power | 1,024 elements | 16,688.3 | 15,471.2 | 1.08× faster |
| pow | 1,024 elements | 16,736.8 | 15,492.5 | 1.08× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,262.0 | 2,087.5 | 1.08× faster |
| Output reuse: arctan | 8 × 3, float64 | 509.9 | 470.5 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,693.1 | 2,484.6 | 1.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,157.5 | 4,757.5 | 1.08× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 941.5 | 864.0 | 1.09× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,144.0 | 1,048.0 | 1.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,830.5 | 3,505.0 | 1.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,230.0 | 4,784.5 | 1.09× faster |
| integer mod | 1,024 elements, int64 | 8,354.2 | 7,637.8 | 1.09× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,389.8 | 7,624.4 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 285.1 | 259.0 | 1.10× faster |
| add | 1,024 elements | 622.3 | 565.3 | 1.10× faster |
| integer remainder | 1,024 elements, int64 | 8,402.9 | 7,633.1 | 1.10× faster |
| in-place mod | 1,024 elements | 9,057.5 | 8,224.5 | 1.10× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,327.8 | 16,629.9 | 1.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,537.0 | 3,203.0 | 1.10× faster |
| Array method: tolist | 3 elements | 126.5 | 114.2 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.5 | 127.6 | 1.11× faster |
| Output reuse: log | 8 × 3, float64 | 503.4 | 452.2 | 1.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,587.0 | 3,217.0 | 1.12× faster |
| Output reuse: square | 512 × 3, float64 | 771.0 | 690.8 | 1.12× faster |
| pow | 3 elements | 416.1 | 372.7 | 1.12× faster |
| power | 3 elements | 416.7 | 372.6 | 1.12× faster |
| Output reuse: arcsin | 8 × 3, float64 | 522.4 | 466.8 | 1.12× faster |
| square | 1,024 elements | 620.1 | 553.5 | 1.12× faster |
| log1p | 1,024 elements | 8,380.1 | 7,463.7 | 1.12× faster |
| bincount | 1,024 elements | 1,278.9 | 1,133.3 | 1.13× faster |
| maximum | 1,024 elements | 663.5 | 583.5 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 885.0 | 776.5 | 1.14× faster |
| logical and | 1,024 elements | 1,591.1 | 1,394.0 | 1.14× faster |
| arctan2 | 1,024 elements | 16,647.3 | 14,576.0 | 1.14× faster |
| Output reuse: degrees | 8 × 3, float64 | 397.3 | 346.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.7 | 119.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 139.2 | 120.8 | 1.15× faster |
| Array method: transpose | 3 elements | 237.0 | 205.0 | 1.16× faster |
| Array method: transpose | 1,024 elements | 240.4 | 207.1 | 1.16× faster |
| multiply | 1,024 elements | 681.8 | 586.7 | 1.16× faster |
| less equal | 1,024 elements | 529.4 | 455.1 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 140.9 | 121.1 | 1.16× faster |
| mod | 3 elements | 393.8 | 338.4 | 1.16× faster |
| remainder | 3 elements | 392.2 | 336.4 | 1.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,564.5 | 4,763.5 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,579.6 | 1,349.9 | 1.17× faster |
| fmin | 1,024 elements | 750.7 | 640.9 | 1.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,181.0 | 2,707.0 | 1.18× faster |
| signbit | 1,024 elements | 536.5 | 456.4 | 1.18× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,013.5 | 861.0 | 1.18× faster |
| less | 1,024 elements | 535.0 | 454.4 | 1.18× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,365.8 | 1,158.8 | 1.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,673.5 | 4,808.5 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.6 | 119.1 | 1.18× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,346.4 | 17,193.8 | 1.18× faster |
| Output reuse: log1p | 8 × 3, float64 | 565.5 | 477.7 | 1.18× faster |
| minimum | 1,024 elements | 683.6 | 576.7 | 1.19× faster |
| divmod | 1,024 elements | 10,143.5 | 8,551.7 | 1.19× faster |
| fmax | 1,024 elements | 752.5 | 633.2 | 1.19× faster |
| Output reuse: trunc | 8 × 3, float64 | 385.6 | 324.0 | 1.19× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.8 | 147.5 | 1.19× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,923.5 | 14,194.0 | 1.19× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,378.5 | 2,824.5 | 1.20× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,816.7 | 10,708.1 | 1.20× faster |
| interp | 1,024 elements | 7,275.1 | 6,075.6 | 1.20× faster |
| fmin.different | 1,024 elements | 704.8 | 587.5 | 1.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,502.0 | 2,917.5 | 1.20× faster |
| square | 3 elements | 371.0 | 308.8 | 1.20× faster |
| not equal | 1,024 elements | 549.3 | 455.7 | 1.21× faster |
| exp | 1,024 elements | 6,003.3 | 4,975.9 | 1.21× faster |
| operator.divmod | 1,024 elements | 10,156.3 | 8,402.1 | 1.21× faster |
| integer divmod | 1,024 elements, int64 | 10,121.8 | 8,372.8 | 1.21× faster |
| trunc | 3 elements | 379.2 | 313.1 | 1.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,862.5 | 3,180.5 | 1.21× faster |
| Array method: tobytes | 3 elements | 106.8 | 87.9 | 1.22× faster |
| Output reuse: exp | 8 × 3, float64 | 499.5 | 411.1 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,798.5 | 3,124.5 | 1.22× faster |
| logical xor | 1,024 elements | 1,591.3 | 1,308.2 | 1.22× faster |
| greater equal | 1,024 elements | 552.2 | 453.7 | 1.22× faster |
| log2 | 1,024 elements | 7,422.7 | 6,054.8 | 1.23× faster |
| isnan | 1,024 elements | 566.7 | 461.4 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,070.5 | 2,490.0 | 1.23× faster |
| Output reuse: square | 8 × 3, float64 | 382.6 | 309.1 | 1.24× faster |
| Output reuse: log2 | 8 × 3, float64 | 546.7 | 438.6 | 1.25× faster |
| take | 1,024 elements | 2,250.2 | 1,804.7 | 1.25× faster |
| equal | 1,024 elements | 564.9 | 451.9 | 1.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,724.0 | 2,978.5 | 1.25× faster |
| floor divide | 3 elements | 395.3 | 315.9 | 1.25× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,530.0 | 2,818.5 | 1.25× faster |
| bitwise and | 1,024 elements | 678.7 | 540.8 | 1.25× faster |
| Arguments: bincount weights | 512 elements | 1,009.4 | 803.8 | 1.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,621.0 | 3,678.5 | 1.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,784.5 | 3,011.0 | 1.26× faster |
| integer maximum | 1,024 elements, int64 | 647.8 | 512.7 | 1.26× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,651.5 | 2,886.5 | 1.27× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 509.5 | 402.7 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,280.5 | 46,059.0 | 1.27× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,228.0 | 1,758.6 | 1.27× faster |
| Array method: astype | 1,024 elements | 814.6 | 642.7 | 1.27× faster |
| Output reuse: log10 | 8 × 3, float64 | 592.2 | 467.1 | 1.27× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,401.0 | 13,720.5 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,483.7 | 9,842.6 | 1.27× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,088.4 | 854.2 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,539.6 | 9,838.7 | 1.27× faster |
| greater | 1,024 elements | 576.1 | 452.0 | 1.27× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,765.9 | 8,442.9 | 1.28× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 682.5 | 534.0 | 1.28× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,269.9 | 990.2 | 1.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,529.0 | 3,521.0 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,423.6 | 50,803.9 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,275.5 | 6,425.0 | 1.29× faster |
| arccos | 1,024 elements | 6,332.2 | 4,915.2 | 1.29× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,294.0 | 1,003.5 | 1.29× faster |
| Output reuse: exp | 512 × 3, float64 | 8,632.0 | 6,687.3 | 1.29× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,755.5 | 2,890.5 | 1.30× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 995.5 | 765.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,220.0 | 937.5 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,502.8 | 9,604.1 | 1.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,581.0 | 6,573.5 | 1.31× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,276.0 | 977.0 | 1.31× faster |
| Array method: reshape | 1,024 elements | 206.8 | 158.2 | 1.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,811.5 | 2,899.0 | 1.31× faster |
| Output reuse: divide | 512 × 3, float64 | 1,410.1 | 1,071.9 | 1.32× faster |
| Output reuse: subtract | 512 × 3, float64 | 916.2 | 695.3 | 1.32× faster |
| Output reuse: expm1 | 8 × 3, float64 | 547.8 | 414.8 | 1.32× faster |
| integer true divide | 1,024 elements, int64 | 2,379.7 | 1,793.6 | 1.33× faster |
| Output reuse: isfinite | 512 × 3, float64 | 682.2 | 513.4 | 1.33× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,274.6 | 959.0 | 1.33× faster |
| random.randint | 1,024 elements | 11,577.2 | 8,702.7 | 1.33× faster |
| integer divide | 1,024 elements, int64 | 2,392.0 | 1,792.8 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 155.9 | 116.3 | 1.34× faster |
| sqrt | 1,024 elements | 1,148.5 | 856.6 | 1.34× faster |
| Output reuse: sign | 512 × 3, float64 | 1,714.2 | 1,273.7 | 1.35× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,940.0 | 2,927.5 | 1.35× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,870.7 | 13,250.6 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.5 | 115.7 | 1.35× faster |
| Output reuse: floor divide | 8 × 3, float64 | 790.8 | 584.2 | 1.35× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,191.8 | 875.6 | 1.36× faster |
| Output reuse: negative | 512 × 3, float64 | 673.6 | 490.8 | 1.37× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,381.5 | 3,192.0 | 1.37× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,639.0 | 15,763.5 | 1.37× faster |
| integer multiply | 1,024 elements, int64 | 726.6 | 529.3 | 1.37× faster |
| squeeze | 1 × 3 | 283.9 | 205.5 | 1.38× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,431.8 | 1,033.5 | 1.39× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,517.0 | 2,538.0 | 1.39× faster |
| Array method: ravel | 1,024 elements | 137.8 | 99.2 | 1.39× faster |
| Array method: ravel | 3 elements | 137.6 | 99.0 | 1.39× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,877.2 | 1,350.3 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,473.5 | 3,216.0 | 1.39× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,371.5 | 15,315.5 | 1.40× faster |
| sign | 1,024 elements | 1,187.6 | 851.0 | 1.40× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,485.2 | 1,778.6 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,549.0 | 6,117.0 | 1.40× faster |
| repeat | 1,024 elements | 2,821.5 | 2,010.9 | 1.40× faster |
| hypot | 1,024 elements | 9,076.1 | 6,465.3 | 1.40× faster |
| Arguments: astype dtype | 8 × 3, float64 | 381.7 | 271.8 | 1.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,857.5 | 2,738.0 | 1.41× faster |
| Output reuse: power | 8 × 3, float64 | 1,004.1 | 711.8 | 1.41× faster |
| Array method: prod | 1,024 elements | 1,705.3 | 1,204.8 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,835.5 | 6,225.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,808.0 | 4,785.5 | 1.42× faster |
| Output reuse: remainder | 8 × 3, float64 | 772.8 | 542.6 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,033.5 | 2,129.0 | 1.42× faster |
| frombuffer.writable | 1,024 elements | 243.8 | 171.1 | 1.42× faster |
| operator.floordiv | 1,024 elements | 8,286.3 | 5,813.4 | 1.43× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,693.5 | 3,282.6 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 8,336.7 | 5,815.6 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,509.0 | 1,051.5 | 1.44× faster |
| frombuffer.writable | 3 elements | 245.0 | 170.5 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,403.0 | 975.0 | 1.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,216.0 | 2,929.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,924.0 | 6,196.5 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,005.0 | 2,082.0 | 1.44× faster |
| random.seed | seed value | 1,409.0 | 974.1 | 1.45× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,182.1 | 816.0 | 1.45× faster |
| float64 | scalar 1,024 | 131.7 | 90.8 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,290.0 | 14,678.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,984.0 | 4,807.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,633.5 | 3,182.5 | 1.46× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,086.4 | 745.6 | 1.46× faster |
| expm1 | 1,024 elements | 7,477.3 | 5,126.2 | 1.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,788.5 | 2,595.0 | 1.46× faster |
| log10 | 1,024 elements | 9,337.1 | 6,386.7 | 1.46× faster |
| nonzero | 1,024 elements | 2,954.1 | 2,018.7 | 1.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,766.5 | 2,571.5 | 1.46× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,192.8 | 3,542.5 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,775.0 | 3,257.0 | 1.47× faster |
| Output reuse: invert | 512 × 3, int64 | 638.7 | 435.1 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,747.5 | 2,552.5 | 1.47× faster |
| sqrt out | 512 elements | 774.3 | 526.8 | 1.47× faster |
| float64 | scalar 3 | 132.8 | 90.3 | 1.47× faster |
| Array method: reshape | 3 elements | 207.0 | 140.6 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,755.5 | 2,547.5 | 1.47× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,570.5 | 3,100.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,678.0 | 2,493.0 | 1.48× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,171.0 | 14,996.0 | 1.48× faster |
| Arguments: take clip | 8 × 3, float64 | 989.3 | 669.1 | 1.48× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,156.0 | 14,961.5 | 1.48× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,718.1 | 2,502.3 | 1.49× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,208.5 | 813.2 | 1.49× faster |
| iterable | 3 elements | 124.5 | 83.7 | 1.49× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,366.0 | 916.5 | 1.49× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 940.1 | 630.3 | 1.49× faster |
| fromiter | 1,024 elements | 19,949.8 | 13,375.0 | 1.49× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,582.5 | 14,463.0 | 1.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,774.0 | 3,192.5 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,256.0 | 839.5 | 1.50× faster |
| Arguments: fromiter count | 512 Python integers | 10,394.9 | 6,943.4 | 1.50× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,492.3 | 2,332.2 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,845.0 | 2,565.5 | 1.50× faster |
| interp.periodic | 1,024 elements | 38,554.8 | 25,722.5 | 1.50× faster |
| frombuffer | 1,024 elements | 251.9 | 168.0 | 1.50× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,573.3 | 7,717.6 | 1.50× faster |
| iterable | 1,024 elements | 125.1 | 83.4 | 1.50× faster |
| Output reuse: add | 512 × 3, float64 | 916.6 | 609.5 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,592.5 | 1,055.0 | 1.51× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 550.2 | 364.0 | 1.51× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,506.0 | 6,286.5 | 1.51× faster |
| frombuffer | 3 elements | 253.1 | 167.2 | 1.51× faster |
| atleast 1d | 1,024 elements | 245.6 | 162.1 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,125.5 | 14,575.5 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,406.5 | 14,755.0 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,673.5 | 14,272.0 | 1.52× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,444.0 | 950.5 | 1.52× faster |
| Arguments: take wrap | 8 × 3, float64 | 993.5 | 653.9 | 1.52× faster |
| atleast 1d | 3 elements | 247.2 | 162.4 | 1.52× faster |
| Output reuse: sinh | 8 × 3, float64 | 701.4 | 459.9 | 1.53× faster |
| concatenate | 1,024 elements | 1,034.7 | 677.9 | 1.53× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,397.0 | 914.0 | 1.53× faster |
| subtract | 1,024 elements | 779.9 | 509.8 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,655.5 | 11,468.0 | 1.54× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,854.4 | 16,786.9 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,511.5 | 979.0 | 1.54× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 674.1 | 436.5 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,931.5 | 11,608.5 | 1.54× faster |
| Output reuse: abs | 512 × 3, float64 | 765.8 | 495.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,889.0 | 14,144.0 | 1.55× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,646.7 | 8,812.8 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,430.5 | 923.5 | 1.55× faster |
| integer operator.multiply | 1,024 elements, int64 | 810.1 | 522.7 | 1.55× faster |
| flip | 1,024 elements | 409.4 | 263.6 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 466.6 | 300.4 | 1.55× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,326.0 | 853.0 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,481.5 | 953.0 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 465.2 | 298.4 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,819.5 | 12,017.5 | 1.57× faster |
| Output reuse: multiply | 512 × 3, float64 | 928.2 | 592.6 | 1.57× faster |
| Output reuse: logical not | 8 × 3, float64 | 397.7 | 253.6 | 1.57× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,001.5 | 16,570.7 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,483.5 | 945.0 | 1.57× faster |
| integer subtract | 1,024 elements, int64 | 680.1 | 432.8 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,718.0 | 11,911.5 | 1.57× faster |
| flip | 3 elements | 412.0 | 261.4 | 1.58× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,765.3 | 16,923.8 | 1.58× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,270.0 | 3,331.7 | 1.58× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 831.5 | 524.9 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,774.5 | 12,472.5 | 1.59× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,462.0 | 921.5 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,777.0 | 11,761.5 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,224.5 | 766.5 | 1.60× faster |
| flatnonzero | 1,024 elements | 3,380.2 | 2,113.4 | 1.60× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,039.0 | 648.5 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,646.0 | 2,898.5 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,948.5 | 11,818.0 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,397.0 | 12,096.0 | 1.60× faster |
| integer add | 1,024 elements, int64 | 698.2 | 434.4 | 1.61× faster |
| concatenate | 3 elements | 601.8 | 374.3 | 1.61× faster |
| Arguments: fromiter count | 8 Python integers | 685.6 | 426.4 | 1.61× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,449.5 | 900.0 | 1.61× faster |
| zeros | 3 elements | 168.9 | 104.8 | 1.61× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,169.5 | 723.5 | 1.62× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,338.7 | 2,065.2 | 1.62× faster |
| nvarray | 3 elements | 169.9 | 104.6 | 1.62× faster |
| in-place power | 1,024 elements | 774.0 | 476.0 | 1.63× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,109.0 | 16,652.5 | 1.63× faster |
| Arguments: empty like shape | 8 × 3, float64 | 387.7 | 238.0 | 1.63× faster |
| diagonal | 32 × 32 | 609.6 | 374.0 | 1.63× faster |
| empty | 3 elements | 166.9 | 102.1 | 1.63× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,168.5 | 713.5 | 1.64× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,384.0 | 845.0 | 1.64× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,183.0 | 722.0 | 1.64× faster |
| where(condition): 1d | 8 elements | 371.1 | 226.3 | 1.64× faster |
| integer negative | 1,024 elements, int64 | 531.5 | 323.8 | 1.64× faster |
| arange | 1,024 elements | 671.3 | 408.8 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,556.5 | 947.0 | 1.64× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,628.5 | 989.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,741.0 | 2,877.0 | 1.65× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,195.5 | 725.0 | 1.65× faster |
| Arguments: take clip | 512 × 3, float64 | 2,419.6 | 1,467.2 | 1.65× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,766.0 | 2,281.0 | 1.65× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,075.4 | 650.8 | 1.65× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,287.5 | 15,894.5 | 1.65× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,185.0 | 713.5 | 1.66× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,133.3 | 1,282.7 | 1.66× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,511.0 | 908.5 | 1.66× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 409.5 | 246.0 | 1.66× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,263.5 | 758.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,259.5 | 754.5 | 1.67× faster |
| in-place floor divide | 1,024 elements | 1,990.0 | 1,191.5 | 1.67× faster |
| indices | 32 × 32 | 3,178.4 | 1,894.6 | 1.68× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,206.5 | 719.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,781.0 | 2,844.0 | 1.68× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,699.0 | 2,200.0 | 1.68× faster |
| logical or | 1,024 elements | 1,594.4 | 948.1 | 1.68× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,188.5 | 706.5 | 1.68× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 782.7 | 464.9 | 1.68× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,235.5 | 733.0 | 1.69× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,201.5 | 712.5 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,618.0 | 5,096.5 | 1.69× faster |
| copysign | 1,024 elements | 1,253.9 | 740.4 | 1.69× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,236.5 | 730.0 | 1.69× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,226.0 | 723.5 | 1.69× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,090.0 | 643.0 | 1.70× faster |
| ndim | 3 elements | 181.2 | 106.6 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,264.0 | 4,860.0 | 1.70× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,159.5 | 15,371.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,076.5 | 4,738.5 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,197.0 | 701.0 | 1.71× faster |
| diagonal | 1 × 3 | 633.0 | 370.2 | 1.71× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,101.5 | 642.0 | 1.72× faster |
| array | 3 elements | 318.7 | 185.6 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,554.0 | 4,980.5 | 1.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,182.0 | 1,852.5 | 1.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,885.5 | 2,841.5 | 1.72× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,439.5 | 15,944.5 | 1.72× faster |
| Array method: max | 1,024 elements | 701.7 | 407.0 | 1.72× faster |
| copysign | 3 elements | 400.1 | 231.9 | 1.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,207.0 | 14,596.0 | 1.73× faster |
| integer operator.negative | 1,024 elements, int64 | 547.3 | 316.8 | 1.73× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,565.5 | 906.0 | 1.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,731.5 | 2,738.0 | 1.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,685.5 | 3,285.0 | 1.73× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 431.0 | 249.0 | 1.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,085.5 | 2,360.0 | 1.73× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,226.5 | 708.0 | 1.73× faster |
| Output reuse: clip | 512 × 3, float64 | 2,452.7 | 1,415.5 | 1.73× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 402.5 | 232.0 | 1.73× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 415.0 | 239.0 | 1.74× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,092.0 | 627.5 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,731.5 | 1,568.5 | 1.74× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.0 | 641.0 | 1.74× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,247.5 | 715.5 | 1.74× faster |
| zeros | 1,024 elements | 320.1 | 183.5 | 1.74× faster |
| Array method: min | 1,024 elements | 698.9 | 400.5 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,642.5 | 3,805.5 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,280.0 | 732.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,260.0 | 720.5 | 1.75× faster |
| integer operator.subtract | 1,024 elements, int64 | 705.1 | 403.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,889.5 | 2,793.5 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,352.0 | 772.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,252.0 | 712.5 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 393.0 | 223.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,982.5 | 2,827.0 | 1.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,151.0 | 14,266.0 | 1.76× faster |
| Arguments: empty like shape | 512 × 3, float64 | 420.4 | 238.4 | 1.76× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,599.5 | 906.5 | 1.76× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 442.7 | 250.6 | 1.77× faster |
| nvarray | 1,024 elements | 295.4 | 167.1 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,926.0 | 2,220.0 | 1.77× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,285.5 | 726.5 | 1.77× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,896.0 | 2,201.5 | 1.77× faster |
| add | 3 elements | 369.4 | 208.7 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,538.5 | 3,694.0 | 1.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,274.0 | 13,141.0 | 1.77× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,263.0 | 713.0 | 1.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,073.0 | 14,718.0 | 1.77× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,247.5 | 704.0 | 1.77× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,869.5 | 2,183.5 | 1.77× faster |
| size | 3 elements | 216.1 | 121.7 | 1.78× faster |
| integer operator.add | 1,024 elements, int64 | 712.7 | 401.2 | 1.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,532.0 | 2,549.5 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,328.5 | 4,681.5 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,068.5 | 600.0 | 1.78× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,021.5 | 2,255.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,543.0 | 2,547.0 | 1.78× faster |
| Output reuse: arccos | 8 × 3, float64 | 526.8 | 295.2 | 1.78× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,019.0 | 2,252.0 | 1.78× faster |
| column stack | 1,024 elements | 2,544.3 | 1,423.4 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,875.0 | 10,558.5 | 1.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,235.0 | 14,111.0 | 1.79× faster |
| empty like | 3 elements | 284.3 | 158.9 | 1.79× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,118.5 | 624.7 | 1.79× faster |
| multiply | 3 elements | 370.3 | 206.7 | 1.79× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,958.0 | 2,767.0 | 1.79× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,002.5 | 2,233.0 | 1.79× faster |
| subtract | 3 elements | 367.6 | 204.9 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,668.0 | 2,601.5 | 1.79× faster |
| fmax | 3 elements | 430.5 | 239.9 | 1.79× faster |
| fmin | 3 elements | 428.0 | 238.1 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,254.5 | 2,361.5 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,757.0 | 2,085.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,222.0 | 1,788.0 | 1.80× faster |
| fabs | 3 elements | 362.4 | 201.1 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,131.0 | 2,287.5 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,116.5 | 10,017.5 | 1.81× faster |
| size | 1,024 elements | 219.4 | 121.3 | 1.81× faster |
| Output reuse: divide | 8 × 3, float64 | 589.6 | 325.8 | 1.81× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,232.5 | 681.0 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,130.5 | 2,281.5 | 1.81× faster |
| Output reuse: radians | 8 × 3, float64 | 395.0 | 218.1 | 1.81× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 419.5 | 231.5 | 1.81× faster |
| fromiter | 3 elements | 566.7 | 312.7 | 1.81× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,214.0 | 2,325.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,690.5 | 4,783.5 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,089.0 | 2,800.5 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,105.0 | 2,258.0 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,380.0 | 13,401.5 | 1.82× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 442.4 | 243.0 | 1.82× faster |
| Arguments: tobytes order | 512 × 3, float64 | 930.1 | 510.7 | 1.82× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,379.7 | 757.0 | 1.82× faster |
| Arguments: bincount weights | 8 elements | 499.0 | 273.7 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,745.5 | 1,505.5 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,680.5 | 2,560.5 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,256.5 | 687.0 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,609.0 | 879.0 | 1.83× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,390.5 | 759.4 | 1.83× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,613.0 | 2,518.0 | 1.83× faster |
| Output reuse: take | 8 × 3, float64 | 1,497.7 | 817.4 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,747.5 | 2,590.5 | 1.83× faster |
| bincount | 3 elements | 372.5 | 203.2 | 1.83× faster |
| Output reuse: rint | 8 × 3, float64 | 372.4 | 203.0 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,075.5 | 2,218.5 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,161.5 | 2,264.5 | 1.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,670.5 | 12,877.5 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,673.5 | 2,542.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,767.0 | 2,592.0 | 1.84× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,289.5 | 701.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,223.5 | 2,292.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,112.5 | 1,689.0 | 1.84× faster |
| ndim | 1,024 elements | 197.0 | 106.9 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,249.5 | 10,437.5 | 1.84× faster |
| Output reuse: stack | 512 × 3, float64 | 7,151.9 | 3,877.1 | 1.84× faster |
| bitwise not | 1,024 elements | 551.8 | 298.6 | 1.85× faster |
| bitwise xor | 1,024 elements | 674.0 | 364.7 | 1.85× faster |
| bitwise or | 1,024 elements | 676.9 | 366.1 | 1.85× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,852.5 | 11,808.5 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,269.5 | 9,861.5 | 1.85× faster |
| operator.xor | 1,024 elements | 658.6 | 355.4 | 1.85× faster |
| Array protocol: unpickle | 3 int64 elements | 2,906.4 | 1,567.1 | 1.85× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,751.5 | 2,561.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,203.5 | 648.0 | 1.86× faster |
| bitwise invert | 1,024 elements | 554.3 | 298.4 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,592.0 | 3,547.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,848.5 | 2,608.5 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,601.0 | 2,474.5 | 1.86× faster |
| atleast 2d | 3 elements | 471.1 | 253.2 | 1.86× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,043.0 | 560.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,041.5 | 559.0 | 1.86× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,093.0 | 586.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,742.5 | 2,540.0 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,261.5 | 675.5 | 1.87× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 379.3 | 203.0 | 1.87× faster |
| integer operator.invert | 1,024 elements, int64 | 544.1 | 291.2 | 1.87× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,599.8 | 2,461.1 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,861.5 | 2,599.5 | 1.87× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,204.0 | 1,177.5 | 1.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,861.0 | 12,747.5 | 1.87× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,993.2 | 1,062.2 | 1.88× faster |
| empty | 1,024 elements | 216.8 | 115.5 | 1.88× faster |
| var | 1,024 elements | 11,592.5 | 6,152.7 | 1.88× faster |
| atleast 2d | 1,024 elements | 475.6 | 252.3 | 1.89× faster |
| Array method: copy | 3 elements | 241.2 | 127.9 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,973.0 | 2,106.5 | 1.89× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,093.0 | 2,699.0 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,035.5 | 548.5 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,034.0 | 547.5 | 1.89× faster |
| negative | 1,024 elements | 561.1 | 296.5 | 1.89× faster |
| Output reuse: add | 8 × 3, float64 | 601.6 | 317.9 | 1.89× faster |
| Array method: flatten | 3 elements | 246.3 | 130.1 | 1.89× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,995.0 | 2,110.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,506.0 | 3,434.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,504.0 | 793.5 | 1.90× faster |
| Array method: all | 1,024 elements | 1,296.4 | 683.9 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,363.0 | 2,300.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,847.0 | 3,082.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,130.5 | 2,703.0 | 1.90× faster |
| exp | 3 elements | 376.2 | 197.9 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,037.0 | 545.0 | 1.90× faster |
| arctan | 3 elements | 377.7 | 198.5 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,514.5 | 2,371.5 | 1.90× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,871.0 | 14,112.4 | 1.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,846.0 | 2,019.0 | 1.90× faster |
| invert | 1,024 elements | 568.0 | 298.0 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,772.5 | 1,453.5 | 1.91× faster |
| log1p | 3 elements | 381.8 | 199.9 | 1.91× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 697.2 | 364.8 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,118.5 | 4,769.0 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 20,874.5 | 10,916.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,299.5 | 2,767.0 | 1.92× faster |
| sinh | 3 elements | 418.1 | 218.3 | 1.92× faster |
| degrees | 3 elements | 329.9 | 172.2 | 1.92× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,067.0 | 556.5 | 1.92× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,067.0 | 556.0 | 1.92× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,840.5 | 959.0 | 1.92× faster |
| log | 3 elements | 374.5 | 195.1 | 1.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,931.0 | 3,089.5 | 1.92× faster |
| Output reuse: subtract | 8 × 3, float64 | 604.1 | 314.6 | 1.92× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,273.5 | 663.0 | 1.92× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 698.8 | 363.4 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 290.6 | 151.1 | 1.92× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,068.5 | 555.0 | 1.93× faster |
| deg2rad | 3 elements | 328.7 | 170.7 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,249.5 | 2,205.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,464.5 | 2,316.5 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,373.5 | 2,787.0 | 1.93× faster |
| log2 | 3 elements | 377.6 | 195.8 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,066.0 | 1,587.5 | 1.93× faster |
| arcsin | 3 elements | 379.1 | 196.2 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,052.0 | 1,578.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,236.5 | 1,671.5 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,421.5 | 2,283.0 | 1.94× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,695.5 | 11,191.5 | 1.94× faster |
| radians | 3 elements | 328.5 | 169.3 | 1.94× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,042.0 | 537.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,487.0 | 2,826.5 | 1.94× faster |
| Output reuse: multiply | 8 × 3, float64 | 604.2 | 311.2 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,725.0 | 1,402.0 | 1.94× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,316.3 | 1,704.7 | 1.95× faster |
| fmin.different | 3 elements | 390.9 | 200.8 | 1.95× faster |
| rint | 3 elements | 360.1 | 184.9 | 1.95× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,290.0 | 661.5 | 1.95× faster |
| abs | 1,024 elements | 574.4 | 294.5 | 1.95× faster |
| where(condition): 2d | 8 × 2 | 641.7 | 328.8 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,555.0 | 2,332.5 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,487.0 | 3,833.5 | 1.95× faster |
| logical xor | 3 elements | 373.2 | 190.8 | 1.96× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,654.0 | 845.5 | 1.96× faster |
| rad2deg | 3 elements | 328.5 | 167.8 | 1.96× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,263.5 | 1,667.0 | 1.96× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,734.5 | 2,929.0 | 1.96× faster |
| 3D vector subtraction | pre-existing rows | 396.1 | 202.0 | 1.96× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,655.0 | 844.0 | 1.96× faster |
| expm1 | 3 elements | 401.8 | 204.6 | 1.96× faster |
| 3D vector component-wise multiplication | pre-existing rows | 398.8 | 203.0 | 1.96× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,032.0 | 2,561.0 | 1.96× faster |
| 2D vector subtraction | pre-existing rows | 395.4 | 201.1 | 1.97× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,411.5 | 2,751.0 | 1.97× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,400.5 | 4,777.5 | 1.97× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,155.0 | 2,110.0 | 1.97× faster |
| Output reuse: ceil | 8 × 3, float64 | 385.0 | 195.2 | 1.97× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 41,000.0 | 20,783.0 | 1.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,374.5 | 696.5 | 1.97× faster |
| Output reuse: floor | 8 × 3, float64 | 384.5 | 194.8 | 1.97× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.5 | 201.7 | 1.98× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,890.7 | 1,968.8 | 1.98× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,299.0 | 657.0 | 1.98× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 719.3 | 363.6 | 1.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,486.5 | 2,265.5 | 1.98× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,033.7 | 520.9 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,375.5 | 1,699.5 | 1.99× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,972.5 | 993.0 | 1.99× faster |
| log10 | 3 elements | 385.1 | 193.8 | 1.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,192.0 | 2,108.5 | 1.99× faster |
| sinh | 1,024 elements | 13,891.8 | 6,986.2 | 1.99× faster |
| where(condition): 1d | 512 elements | 1,448.8 | 727.8 | 1.99× faster |
| true divide | 3 elements | 356.2 | 178.8 | 1.99× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,067.0 | 535.5 | 1.99× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,210.0 | 1,109.0 | 1.99× faster |
| Output reuse: concatenate | 8 × 3, float64 | 767.6 | 385.0 | 1.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,075.0 | 539.0 | 1.99× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,305.0 | 654.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,196.0 | 599.0 | 2.00× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,431.0 | 20,747.5 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,682.5 | 842.5 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,302.0 | 651.5 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,325.5 | 1,662.5 | 2.00× faster |
| logical or | 3 elements | 377.3 | 188.6 | 2.00× faster |
| divide | 3 elements | 358.1 | 179.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,922.0 | 2,457.5 | 2.00× faster |
| arcsinh | 3 elements | 410.3 | 204.6 | 2.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,332.0 | 1,660.5 | 2.01× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,343.5 | 3,658.5 | 2.01× faster |
| empty like | 1,024 elements | 315.8 | 157.3 | 2.01× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,845.0 | 1,415.5 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,845.0 | 1,413.5 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,587.5 | 788.5 | 2.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,863.5 | 925.5 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,777.0 | 11,312.0 | 2.01× faster |
| absolute | 1,024 elements | 594.4 | 294.7 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,200.5 | 595.0 | 2.02× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,373.5 | 1,670.5 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,985.5 | 10,886.5 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,500.5 | 1,731.0 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,555.5 | 1,757.5 | 2.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,542.0 | 762.0 | 2.02× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,068.5 | 528.0 | 2.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,892.0 | 934.5 | 2.02× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,052.5 | 2,001.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,004.0 | 11,355.5 | 2.03× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,048.0 | 517.0 | 2.03× faster |
| array split | 1,024 elements | 5,977.5 | 2,943.8 | 2.03× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,316.0 | 647.5 | 2.03× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,971.0 | 1,460.5 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,350.5 | 663.5 | 2.04× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,082.0 | 531.5 | 2.04× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,081.0 | 530.5 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,768.0 | 2,829.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,300.0 | 2,599.0 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,620.0 | 11,091.0 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,460.0 | 11,011.5 | 2.04× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,476.8 | 2,683.4 | 2.04× faster |
| 3D vector addition | pre-existing rows | 417.6 | 204.4 | 2.04× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,080.0 | 528.0 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,062.0 | 1,496.5 | 2.05× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,044.8 | 10,280.9 | 2.05× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,177.5 | 575.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,232.0 | 2,552.0 | 2.05× faster |
| 2D vector addition | pre-existing rows | 415.1 | 202.4 | 2.05× faster |
| Array method: copy | 1,024 elements | 403.6 | 196.7 | 2.05× faster |
| var | 3 elements | 9,704.1 | 4,727.9 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,562.5 | 1,735.5 | 2.05× faster |
| cumprod | 1,024 elements | 5,207.5 | 2,534.5 | 2.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,824.0 | 2,830.0 | 2.06× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,891.4 | 5,776.8 | 2.06× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,552.7 | 2,693.4 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,254.5 | 1,576.0 | 2.07× faster |
| prod | 1,024 elements | 2,359.1 | 1,141.8 | 2.07× faster |
| Arguments: interp period | 512 elements | 16,383.6 | 7,925.3 | 2.07× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.5 | 544.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,121.0 | 10,639.0 | 2.08× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,065.5 | 512.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,897.0 | 1,392.0 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,150.0 | 552.5 | 2.08× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,036.0 | 1,937.9 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,432.2 | 5,963.2 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,883.5 | 1,382.5 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,554.5 | 2,182.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,396.0 | 2,105.5 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,972.0 | 1,422.5 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,044.0 | 10,550.0 | 2.09× faster |
| arange | 3 elements | 353.9 | 169.1 | 2.09× faster |
| signbit | 3 elements | 364.7 | 174.1 | 2.09× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,067.0 | 509.0 | 2.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,088.0 | 519.0 | 2.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,556.0 | 2,172.0 | 2.10× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,960.0 | 932.0 | 2.10× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,416.3 | 672.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,805.0 | 2,279.5 | 2.11× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,918.5 | 2,331.5 | 2.11× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,278.5 | 1,553.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,173.5 | 1,501.5 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,850.5 | 1,348.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,067.0 | 504.5 | 2.11× faster |
| arctan2 | 3 elements | 402.2 | 190.1 | 2.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,494.5 | 2,124.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,198.5 | 566.0 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,081.0 | 509.5 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,199.0 | 564.5 | 2.12× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,075.0 | 11,796.5 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,116.0 | 1,465.5 | 2.13× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,196.5 | 562.5 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,614.0 | 1,698.0 | 2.13× faster |
| squared distance | 1,024 elements | 1,493.6 | 701.4 | 2.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,738.5 | 3,150.0 | 2.14× faster |
| Array method: astype | 3 elements | 310.0 | 144.9 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 385.1 | 180.0 | 2.14× faster |
| operator.divmod | 3 elements | 999.5 | 466.8 | 2.14× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,674.5 | 1,713.0 | 2.15× faster |
| split | 1,024 elements | 6,502.8 | 3,031.1 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,736.0 | 3,137.5 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,741.0 | 2,207.5 | 2.15× faster |
| tan | 3 elements | 343.1 | 159.7 | 2.15× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,089.5 | 507.0 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,203.5 | 560.0 | 2.15× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,183.0 | 550.0 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,203.0 | 559.0 | 2.15× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,188.0 | 552.0 | 2.15× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 557.5 | 2.15× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,204.5 | 559.5 | 2.15× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.0 | 503.5 | 2.15× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,371.5 | 636.5 | 2.15× faster |
| integer remainder | 3 elements, int64 | 384.9 | 178.5 | 2.16× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,071.5 | 495.5 | 2.16× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,213.5 | 561.0 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,714.5 | 792.5 | 2.16× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,362.5 | 5,713.0 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 711.0 | 328.5 | 2.16× faster |
| argmax | 1,024 elements | 1,134.2 | 523.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 814.5 | 375.5 | 2.17× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 712.0 | 328.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,218.0 | 561.0 | 2.17× faster |
| integer mod | 3 elements, int64 | 384.5 | 177.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,584.5 | 2,110.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,071.5 | 493.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,788.5 | 2,203.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,816.5 | 1,755.5 | 2.17× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,146.2 | 1,447.1 | 2.17× faster |
| Output reuse: sign | 8 × 3, float64 | 404.4 | 185.9 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,806.0 | 1,747.5 | 2.18× faster |
| integer divmod | 3 elements, int64 | 973.0 | 446.7 | 2.18× faster |
| Output reuse: isfinite | 8 × 3, float64 | 396.1 | 181.7 | 2.18× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,063.5 | 2.18× faster |
| copy | 3 elements | 429.3 | 196.8 | 2.18× faster |
| Output reuse: sqrt | 8 × 3, float64 | 375.0 | 171.9 | 2.18× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.5 | 2,198.0 | 2.18× faster |
| right shift | 3 elements | 363.0 | 166.2 | 2.18× faster |
| cos | 3 elements | 341.8 | 156.4 | 2.19× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.5 | 508.0 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,072.5 | 1,404.0 | 2.19× faster |
| isinf | 3 elements | 380.3 | 173.7 | 2.19× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,859.0 | 2,218.0 | 2.19× faster |
| Output reuse: signbit | 8 × 3, float64 | 378.4 | 172.7 | 2.19× faster |
| Output reuse: right shift | 8 × 3, int64 | 700.2 | 319.5 | 2.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,838.5 | 2,205.5 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,438.5 | 7,932.5 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 823.5 | 374.5 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,414.5 | 642.5 | 2.20× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,009.5 | 458.5 | 2.20× faster |
| bitwise xor | 3 elements | 363.4 | 165.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,723.5 | 2,142.0 | 2.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,930.0 | 1,328.0 | 2.21× faster |
| isnan | 3 elements | 382.4 | 173.3 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 853.0 | 386.5 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 390.9 | 177.0 | 2.21× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.5 | 566.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,771.0 | 2,159.0 | 2.21× faster |
| integer power | 3 elements, int64 | 365.4 | 165.2 | 2.21× faster |
| searchsorted | 1,024 elements | 13,612.8 | 6,152.8 | 2.21× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,411.3 | 637.6 | 2.21× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,319.5 | 595.5 | 2.22× faster |
| integer pow | 3 elements, int64 | 366.1 | 165.1 | 2.22× faster |
| sin | 3 elements | 341.3 | 153.9 | 2.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,662.0 | 749.0 | 2.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,425.5 | 640.5 | 2.23× faster |
| unique: return counts | 512 elements | 12,176.9 | 5,470.7 | 2.23× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,916.5 | 3,106.0 | 2.23× faster |
| isneginf | 1,024 elements | 1,700.9 | 763.0 | 2.23× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,268.0 | 568.0 | 2.23× faster |
| sin out | 8 elements | 427.7 | 191.5 | 2.23× faster |
| left shift | 3 elements | 368.4 | 164.9 | 2.23× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,306.0 | 11,326.0 | 2.23× faster |
| bitwise or | 3 elements | 366.9 | 164.0 | 2.24× faster |
| integer less | 3 elements, int64 | 366.3 | 163.6 | 2.24× faster |
| bitwise and | 3 elements | 366.4 | 163.6 | 2.24× faster |
| integer not equal | 3 elements, int64 | 366.9 | 163.8 | 2.24× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,223.0 | 545.5 | 2.24× faster |
| Output reuse: left shift | 8 × 3, int64 | 703.3 | 313.6 | 2.24× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,709.5 | 1,653.5 | 2.24× faster |
| Output reuse: invert | 8 × 3, int64 | 374.7 | 167.0 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 724.5 | 322.5 | 2.25× faster |
| integer less equal | 3 elements, int64 | 369.8 | 164.3 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 853.5 | 379.0 | 2.25× faster |
| Output reuse: tan | 8 × 3, float64 | 545.6 | 242.2 | 2.25× faster |
| sqrt out | 8 elements | 368.9 | 163.5 | 2.26× faster |
| integer greater equal | 3 elements, int64 | 367.5 | 162.7 | 2.26× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,313.5 | 581.5 | 2.26× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,928.0 | 2,181.5 | 2.26× faster |
| floor | 3 elements | 338.3 | 149.7 | 2.26× faster |
| integer greater | 3 elements, int64 | 367.5 | 162.5 | 2.26× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,266.5 | 559.5 | 2.26× faster |
| array equal | 1,024 elements | 1,636.6 | 722.0 | 2.27× faster |
| arcsinh | 1,024 elements | 17,055.6 | 7,524.2 | 2.27× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,006.5 | 444.0 | 2.27× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,291.0 | 569.5 | 2.27× faster |
| Array protocol: pickle | 3 int64 elements | 4,150.1 | 1,829.4 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,980.5 | 2,195.0 | 2.27× faster |
| Output reuse: negative | 8 × 3, float64 | 387.5 | 170.4 | 2.27× faster |
| Output reuse: abs | 8 × 3, float64 | 386.4 | 169.9 | 2.27× faster |
| less equal | 3 elements | 376.7 | 165.6 | 2.27× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,224.0 | 1,417.1 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,256.0 | 552.0 | 2.28× faster |
| where | 1,024 elements | 1,673.3 | 735.3 | 2.28× faster |
| arccos | 3 elements | 337.5 | 148.3 | 2.28× faster |
| isfinite | 3 elements | 389.2 | 171.0 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,572.0 | 1,129.5 | 2.28× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 831.5 | 365.1 | 2.28× faster |
| integer equal | 3 elements, int64 | 370.7 | 162.7 | 2.28× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,958.2 | 2,172.1 | 2.28× faster |
| less | 3 elements | 382.4 | 167.4 | 2.28× faster |
| ceil | 3 elements | 338.2 | 147.9 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,302.5 | 569.5 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 867.0 | 378.5 | 2.29× faster |
| hypot | 3 elements | 389.2 | 169.9 | 2.29× faster |
| not equal | 3 elements | 380.4 | 165.8 | 2.29× faster |
| Output reuse: positive | 8 × 3, float64 | 386.0 | 168.1 | 2.30× faster |
| equal | 3 elements | 379.6 | 165.2 | 2.30× faster |
| array split | 3 elements | 5,199.2 | 2,262.6 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 830.5 | 361.0 | 2.30× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,232.5 | 535.0 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 856.0 | 371.5 | 2.30× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,276.0 | 553.5 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,020.0 | 2,176.0 | 2.31× faster |
| Output reuse: isinf | 8 × 3, float64 | 406.4 | 176.1 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,192.5 | 516.5 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,953.0 | 2,138.5 | 2.32× faster |
| 3D vector component-wise division | pre-existing rows | 386.0 | 166.6 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 856.5 | 369.5 | 2.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,803.5 | 1,209.0 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,249.5 | 8,299.5 | 2.32× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,469.0 | 1,063.5 | 2.32× faster |
| greater equal | 3 elements | 381.8 | 164.2 | 2.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,350.0 | 580.5 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,682.0 | 1,152.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,824.0 | 10,655.5 | 2.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,265.0 | 971.0 | 2.33× faster |
| 2D vector component-wise division | pre-existing rows | 385.2 | 165.1 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,275.0 | 546.0 | 2.34× faster |
| Output reuse: cos | 8 × 3, float64 | 523.9 | 224.2 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 743.5 | 318.0 | 2.34× faster |
| diff | 1,024 elements | 2,398.1 | 1,024.6 | 2.34× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,337.3 | 998.6 | 2.34× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,283.0 | 547.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,791.0 | 2,042.0 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,425.5 | 7,847.0 | 2.35× faster |
| Output reuse: fabs | 8 × 3, float64 | 396.7 | 168.9 | 2.35× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,834.0 | 1,204.5 | 2.35× faster |
| Output reuse: hypot | 8 × 3, float64 | 784.0 | 332.9 | 2.36× faster |
| integer pow | 1,024 elements, int64 | 2,354.6 | 999.7 | 2.36× faster |
| integer power | 1,024 elements, int64 | 2,354.4 | 999.3 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,491.0 | 8,272.5 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 878.0 | 372.5 | 2.36× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,782.0 | 1,179.0 | 2.36× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,287.5 | 545.5 | 2.36× faster |
| logical and | 3 elements | 376.8 | 159.6 | 2.36× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,356.0 | 574.0 | 2.36× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,984.5 | 2,109.0 | 2.36× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,258.5 | 532.0 | 2.37× faster |
| operator.floordiv | 3 elements | 412.4 | 174.1 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 682.5 | 288.0 | 2.37× faster |
| Array method: flatten | 1,024 elements | 446.1 | 187.9 | 2.37× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,786.0 | 1,172.5 | 2.38× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,382.0 | 581.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,422.0 | 2,277.5 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,334.0 | 11,054.5 | 2.38× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,175.5 | 7,201.0 | 2.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,399.5 | 2,262.5 | 2.39× faster |
| Output reuse: vecdot | 8 × 3, float64 | 890.2 | 373.0 | 2.39× faster |
| Output reuse: round | 8 × 3, float64 | 931.2 | 389.9 | 2.39× faster |
| transpose | 16 × 64 | 364.1 | 152.4 | 2.39× faster |
| greater | 3 elements | 391.6 | 163.7 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,700.5 | 11,150.0 | 2.39× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,748.0 | 1,146.0 | 2.40× faster |
| random.rand | 3 elements | 493.9 | 205.9 | 2.40× faster |
| integer subtract | 3 elements, int64 | 366.1 | 152.6 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,204.0 | 10,497.5 | 2.40× faster |
| integer operator.power | 1,024 elements, int64 | 2,377.0 | 990.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,364.0 | 2,233.5 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,227.5 | 511.0 | 2.40× faster |
| maximum | 3 elements | 389.6 | 162.0 | 2.40× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,494.5 | 11,001.5 | 2.41× faster |
| integer operator.remainder | 3 elements, int64 | 407.1 | 169.0 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,434.0 | 2,255.5 | 2.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,327.0 | 550.5 | 2.41× faster |
| transpose | 1 × 3 | 363.1 | 150.6 | 2.41× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,252.7 | 934.2 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 895.0 | 371.0 | 2.41× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 669.5 | 277.5 | 2.41× faster |
| integer add | 3 elements, int64 | 367.2 | 152.2 | 2.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,226.5 | 508.0 | 2.41× faster |
| minimum | 3 elements | 390.4 | 161.6 | 2.42× faster |
| array equiv | 1,024 elements | 1,950.3 | 806.8 | 2.42× faster |
| result type | 1,024 elements | 183.4 | 75.8 | 2.42× faster |
| copy | 1,024 elements | 639.5 | 264.2 | 2.42× faster |
| nonzero | 3 elements | 506.3 | 209.0 | 2.42× faster |
| frombuffer.offset | 3 elements | 484.1 | 199.8 | 2.42× faster |
| Output reuse: tan | 512 × 3, float64 | 11,138.9 | 4,595.6 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,398.0 | 2,227.0 | 2.42× faster |
| Output reuse: sin | 8 × 3, float64 | 547.5 | 225.7 | 2.43× faster |
| result type | 3 elements | 183.4 | 75.6 | 2.43× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 672.0 | 277.0 | 2.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,352.5 | 557.5 | 2.43× faster |
| integer multiply | 3 elements, int64 | 367.9 | 151.5 | 2.43× faster |
| linspace: dtype=int64 | 512 samples | 6,753.6 | 2,780.1 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,334.0 | 549.0 | 2.43× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,597.5 | 7,240.0 | 2.43× faster |
| frombuffer.offset | 1,024 elements | 485.6 | 199.7 | 2.43× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,706.5 | 1,523.0 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 833.5 | 342.0 | 2.44× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 785.5 | 322.0 | 2.44× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,340.0 | 549.0 | 2.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,221.5 | 499.5 | 2.45× faster |
| isscalar | 3 elements | 676.0 | 276.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,759.0 | 1,534.5 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 850.5 | 347.0 | 2.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,768.5 | 1,129.5 | 2.45× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 666.5 | 271.5 | 2.45× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,812.6 | 737.6 | 2.46× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,328.0 | 539.0 | 2.46× faster |
| integer operator.power | 3 elements, int64 | 386.4 | 156.8 | 2.46× faster |
| interp.unordered | 3 elements | 780.6 | 316.5 | 2.47× faster |
| shape | 1,024 elements | 207.1 | 83.8 | 2.47× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,310.3 | 529.7 | 2.47× faster |
| divmod | 3 elements | 946.7 | 382.7 | 2.47× faster |
| shape | 3 elements | 206.5 | 83.4 | 2.48× faster |
| operator.right shift | 3 elements | 392.4 | 158.3 | 2.48× faster |
| integer operator.less equal | 3 elements, int64 | 398.3 | 160.6 | 2.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,369.0 | 551.5 | 2.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,229.0 | 1,701.0 | 2.49× faster |
| integer operator.equal | 3 elements, int64 | 398.4 | 160.0 | 2.49× faster |
| Arguments: tobytes order | 8 × 3, float64 | 373.5 | 150.0 | 2.49× faster |
| split | 3 elements | 5,807.2 | 2,331.7 | 2.49× faster |
| isscalar | 1,024 elements | 678.3 | 272.3 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 22,843.0 | 9,166.5 | 2.49× faster |
| integer operator.not equal | 3 elements, int64 | 395.1 | 158.5 | 2.49× faster |
| integer operator.less | 3 elements, int64 | 394.7 | 158.1 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,151.0 | 9,671.0 | 2.50× faster |
| integer operator.greater | 3 elements, int64 | 395.4 | 158.1 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,222.5 | 3,287.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,072.5 | 428.5 | 2.50× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,126.3 | 849.3 | 2.50× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,567.5 | 11,408.5 | 2.50× faster |
| matmul | 1,024 elements | 856.9 | 342.0 | 2.51× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,750.0 | 1,496.0 | 2.51× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,312.0 | 1,718.5 | 2.51× faster |
| operator.xor | 3 elements | 395.0 | 157.4 | 2.51× faster |
| integer operator.greater equal | 3 elements, int64 | 395.3 | 157.4 | 2.51× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,857.0 | 1,535.5 | 2.51× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,892.0 | 1,549.0 | 2.51× faster |
| integer operator.bitwise and | 3 elements, int64 | 399.1 | 158.8 | 2.51× faster |
| vstack | 1,024 elements | 2,353.3 | 935.6 | 2.52× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,363.0 | 3,323.5 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 744.0 | 295.5 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,581.5 | 1,819.5 | 2.52× faster |
| integer positive | 3 elements, int64 | 332.3 | 131.9 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 680.5 | 270.0 | 2.52× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 915.7 | 363.3 | 2.52× faster |
| invert | 3 elements | 330.3 | 131.0 | 2.52× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,508.0 | 1,787.5 | 2.52× faster |
| bitwise not | 3 elements | 330.4 | 131.0 | 2.52× faster |
| Output reuse: take | 512 × 3, float64 | 3,514.4 | 1,392.8 | 2.52× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,294.0 | 512.5 | 2.52× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,015.0 | 1,194.0 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,470.0 | 9,686.5 | 2.53× faster |
| operator.left shift | 3 elements | 396.8 | 156.9 | 2.53× faster |
| integer operator.bitwise or | 3 elements, int64 | 397.8 | 157.2 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,234.0 | 1,673.0 | 2.53× faster |
| sign | 3 elements | 341.5 | 134.9 | 2.53× faster |
| interp | 3 elements | 777.8 | 307.0 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 752.5 | 297.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,971.0 | 1,172.5 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,248.0 | 1,673.0 | 2.54× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,339.5 | 527.5 | 2.54× faster |
| positive | 3 elements | 334.2 | 131.6 | 2.54× faster |
| integer maximum | 3 elements, int64 | 372.5 | 146.2 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,091.5 | 1,212.0 | 2.55× faster |
| logical not | 3 elements | 335.8 | 131.6 | 2.55× faster |
| integer negative | 3 elements, int64 | 338.1 | 132.5 | 2.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,360.5 | 533.0 | 2.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,265.5 | 495.0 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,355.5 | 9,130.5 | 2.56× faster |
| in-place right shift | 1,024 elements | 1,296.5 | 506.5 | 2.56× faster |
| reshape | 1,024 elements | 643.6 | 251.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,238.0 | 2,042.5 | 2.56× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,210.5 | 2,028.5 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 673.0 | 262.0 | 2.57× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 706.0 | 274.5 | 2.57× faster |
| dot | 1,024 elements | 609.4 | 236.7 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,630.0 | 1,798.0 | 2.58× faster |
| integer abs | 3 elements, int64 | 330.6 | 128.3 | 2.58× faster |
| integer minimum | 3 elements, int64 | 372.2 | 144.4 | 2.58× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,380.0 | 535.0 | 2.58× faster |
| integer absolute | 3 elements, int64 | 331.5 | 128.3 | 2.58× faster |
| count nonzero | 3 elements | 273.1 | 105.4 | 2.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,257.5 | 485.0 | 2.59× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,370.0 | 1,685.0 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,536.0 | 2,134.5 | 2.59× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,722.0 | 10,281.5 | 2.60× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,296.0 | 2,036.5 | 2.60× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,364.0 | 2,062.5 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,584.0 | 2,147.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,101.5 | 1,192.5 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,362.0 | 523.0 | 2.60× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 591.2 | 227.0 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,588.5 | 2,142.0 | 2.61× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,330.0 | 1,659.5 | 2.61× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,366.5 | 523.5 | 2.61× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 697.0 | 267.0 | 2.61× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,103.5 | 7,690.0 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,270.5 | 484.5 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.5 | 1,678.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,314.5 | 501.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,337.0 | 509.5 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,081.5 | 1,554.5 | 2.63× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 694.5 | 264.5 | 2.63× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,382.0 | 525.0 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,570.5 | 2,114.0 | 2.64× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,411.0 | 535.0 | 2.64× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,663.4 | 10,108.6 | 2.64× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,386.5 | 525.5 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,342.0 | 508.5 | 2.64× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,370.0 | 518.5 | 2.64× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,307.0 | 19,029.0 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,672.5 | 1,388.5 | 2.64× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 781.5 | 295.0 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,171.5 | 1,574.5 | 2.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,432.0 | 1,670.5 | 2.65× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,363.0 | 513.5 | 2.65× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,364.5 | 514.0 | 2.65× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,203.5 | 1,580.5 | 2.66× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,664.5 | 2,127.5 | 2.66× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,703.0 | 18,993.0 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,714.5 | 1,388.5 | 2.68× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,352.0 | 1,626.5 | 2.68× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,660.5 | 2,114.5 | 2.68× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,458.5 | 542.5 | 2.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,383.0 | 514.0 | 2.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,340.0 | 498.0 | 2.69× faster |
| around.decimals | 3 elements | 2,291.6 | 851.3 | 2.69× faster |
| sqrt | 3 elements | 327.3 | 121.5 | 2.69× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,431.0 | 531.0 | 2.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,505.0 | 1,671.0 | 2.70× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,691.0 | 1,369.0 | 2.70× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,361.5 | 1,617.5 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,342.0 | 497.5 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,177.5 | 1,176.0 | 2.70× faster |
| integer operator.subtract | 3 elements, int64 | 396.1 | 146.4 | 2.71× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,485.0 | 1,656.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,291.0 | 2,322.0 | 2.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,392.0 | 513.0 | 2.71× faster |
| round.decimals | 3 elements | 2,322.3 | 855.7 | 2.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,732.0 | 1,375.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,242.5 | 2,299.0 | 2.72× faster |
| 2D vector absolute value | pre-existing rows | 343.0 | 126.1 | 2.72× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,731.0 | 1,371.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,308.0 | 1,215.5 | 2.72× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,419.2 | 521.3 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,299.5 | 476.5 | 2.73× faster |
| integer divide | 3 elements, int64 | 811.3 | 296.7 | 2.73× faster |
| integer operator.multiply | 3 elements, int64 | 397.7 | 145.4 | 2.74× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,756.0 | 1,368.0 | 2.75× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,459.5 | 531.5 | 2.75× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 407.0 | 148.2 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,771.5 | 1,369.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,758.0 | 1,362.0 | 2.76× faster |
| Output reuse: minimum | 8 × 3, float64 | 617.5 | 223.6 | 2.76× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,374.5 | 1,221.5 | 2.76× faster |
| 3D vector absolute value | pre-existing rows | 342.9 | 124.1 | 2.76× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,303.0 | 2,279.5 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,316.0 | 1,196.5 | 2.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,402.0 | 1,586.0 | 2.78× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,758.5 | 7,100.5 | 2.78× faster |
| integer operator.invert | 3 elements, int64 | 350.0 | 125.5 | 2.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,420.0 | 509.0 | 2.79× faster |
| 3D vector unary plus | pre-existing rows | 354.4 | 127.0 | 2.79× faster |
| 2D vector unary plus | pre-existing rows | 353.6 | 126.7 | 2.79× faster |
| abs | 3 elements | 343.0 | 122.9 | 2.79× faster |
| in-place mod | 3 elements | 905.5 | 324.0 | 2.79× faster |
| absolute | 3 elements | 343.8 | 122.9 | 2.80× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,227.4 | 1,151.3 | 2.80× faster |
| tan | 1,024 elements | 8,121.5 | 2,895.7 | 2.80× faster |
| sin out | 512 elements | 4,006.8 | 1,423.7 | 2.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,358.0 | 482.5 | 2.81× faster |
| integer operator.positive | 3 elements, int64 | 352.6 | 125.1 | 2.82× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,315.0 | 466.5 | 2.82× faster |
| nanmax | 1,024 elements, finite/NaN | 2,794.1 | 990.7 | 2.82× faster |
| column stack | 3 elements | 1,593.1 | 563.6 | 2.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,354.5 | 1,539.5 | 2.83× faster |
| diag | 3 elements | 1,008.2 | 356.2 | 2.83× faster |
| Output reuse: maximum | 8 × 3, float64 | 617.8 | 218.1 | 2.83× faster |
| negative | 3 elements | 343.1 | 121.1 | 2.83× faster |
| isposinf | 1,024 elements | 2,165.6 | 764.2 | 2.83× faster |
| Output reuse: sin | 512 × 3, float64 | 10,339.2 | 3,645.6 | 2.84× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,456.0 | 1,571.0 | 2.84× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,338.0 | 471.5 | 2.84× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,350.0 | 474.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,361.0 | 2,232.0 | 2.85× faster |
| Arguments: index range | 512 × 3, float64 | 26,805.9 | 9,405.3 | 2.85× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,679.6 | 4,446.1 | 2.85× faster |
| fliplr | 1,024 elements | 351.5 | 123.1 | 2.86× faster |
| fliplr | 3 elements | 351.2 | 122.9 | 2.86× faster |
| integer operator.negative | 3 elements, int64 | 357.3 | 125.0 | 2.86× faster |
| in-place bitwise or | 1,024 elements | 1,140.5 | 398.5 | 2.86× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,193.1 | 416.0 | 2.87× faster |
| integer operator.absolute | 3 elements, int64 | 351.3 | 122.4 | 2.87× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,493.0 | 7,479.0 | 2.87× faster |
| sort | 3 elements, non-monotonic | 814.8 | 283.5 | 2.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,305.5 | 453.5 | 2.88× faster |
| reshape | 3 elements | 669.7 | 232.6 | 2.88× faster |
| broadcast arrays | 1,024 elements | 1,061.7 | 368.1 | 2.88× faster |
| distance | 1,024 elements | 2,174.2 | 752.7 | 2.89× faster |
| unravel index | 3 elements | 905.9 | 313.6 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,792.5 | 2,350.0 | 2.89× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,227.9 | 3,192.1 | 2.89× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 568.3 | 196.5 | 2.89× faster |
| integer operator.add | 3 elements, int64 | 419.1 | 144.8 | 2.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,732.0 | 2,671.0 | 2.89× faster |
| broadcast arrays | 3 elements | 1,064.2 | 367.6 | 2.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,368.0 | 472.5 | 2.90× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,729.0 | 2,668.5 | 2.90× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,135.5 | 7,280.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,601.0 | 2,269.5 | 2.91× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,057.0 | 1,393.5 | 2.91× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 771.5 | 264.5 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,407.5 | 482.5 | 2.92× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,261.0 | 432.0 | 2.92× faster |
| Output reuse: cos | 512 × 3, float64 | 10,667.0 | 3,648.6 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,368.5 | 468.0 | 2.92× faster |
| Array protocol: iter | 1,024 int64 elements | 29,109.7 | 9,953.4 | 2.92× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,014.0 | 7,167.5 | 2.93× faster |
| Output reuse: fmin | 8 × 3, float64 | 629.3 | 214.5 | 2.93× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 635.3 | 215.9 | 2.94× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,881.0 | 638.2 | 2.95× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,674.5 | 5,317.0 | 2.95× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,549.5 | 7,293.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,509.5 | 1,526.0 | 2.96× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,941.5 | 5,049.0 | 2.96× faster |
| integer true divide | 3 elements, int64 | 865.2 | 291.9 | 2.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,163.5 | 4,440.0 | 2.96× faster |
| in-place floor divide | 3 elements | 928.0 | 312.5 | 2.97× faster |
| integer operator.true divide | 3 elements, int64 | 841.9 | 281.5 | 2.99× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,139.5 | 4,384.0 | 3.00× faster |
| squared length | 1,024 elements | 690.7 | 230.3 | 3.00× faster |
| diag | 32 elements | 1,353.2 | 450.8 | 3.00× faster |
| linspace: endpoint=False | 512 samples | 4,639.4 | 1,543.9 | 3.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,025.8 | 1,006.1 | 3.01× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,059.0 | 2,676.5 | 3.01× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,184.4 | 724.3 | 3.02× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,471.8 | 486.4 | 3.03× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,129.9 | 703.2 | 3.03× faster |
| vstack | 3 elements | 1,823.6 | 601.8 | 3.03× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,483.5 | 1,479.0 | 3.03× faster |
| array equiv | 3 elements | 1,488.7 | 490.0 | 3.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,838.3 | 603.8 | 3.04× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,361.5 | 446.0 | 3.05× faster |
| bool | scalar 3 | 256.2 | 83.8 | 3.06× faster |
| inner | 1,024 elements | 886.3 | 289.7 | 3.06× faster |
| Array method: sum | 1,024 elements | 755.1 | 246.8 | 3.06× faster |
| argmin | 1,024 elements | 1,129.3 | 368.4 | 3.07× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,140.1 | 697.9 | 3.07× faster |
| array equal | 3 elements | 1,279.1 | 417.1 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,685.0 | 5,111.5 | 3.07× faster |
| integer positive | 1,024 elements, int64 | 593.4 | 193.3 | 3.07× faster |
| bool | scalar 1,024 | 256.4 | 83.5 | 3.07× faster |
| sin | 1,024 elements | 6,788.8 | 2,201.4 | 3.08× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,871.5 | 1,254.5 | 3.09× faster |
| eye | 2 × 2 | 1,014.6 | 328.7 | 3.09× faster |
| Output reuse: clip | 8 × 3, float64 | 1,826.9 | 590.8 | 3.09× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,485.5 | 802.9 | 3.10× faster |
| all | 1,024 elements | 1,954.4 | 631.0 | 3.10× faster |
| flatnonzero | 3 elements | 919.8 | 296.5 | 3.10× faster |
| linspace: dtype=bool | 512 samples | 6,160.0 | 1,982.4 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,759.5 | 1,208.0 | 3.11× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,111.5 | 4,847.5 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,940.5 | 1,262.0 | 3.12× faster |
| ptp | 1,024 elements | 2,465.6 | 789.4 | 3.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,902.5 | 1,568.5 | 3.13× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,069.4 | 342.1 | 3.13× faster |
| Array method: prod | 3 elements | 670.8 | 214.5 | 3.13× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,394.5 | 1,402.0 | 3.13× faster |
| 3D vector negation | pre-existing rows | 365.2 | 116.4 | 3.14× faster |
| moveaxis | 1 × 3 | 2,064.4 | 657.5 | 3.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,323.0 | 421.0 | 3.14× faster |
| 2D vector negation | pre-existing rows | 365.1 | 116.1 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,501.0 | 1,430.0 | 3.15× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,407.0 | 445.5 | 3.16× faster |
| moveaxis | 16 × 64 | 2,079.4 | 658.2 | 3.16× faster |
| Output reuse: stack | 8 × 3, float64 | 2,205.1 | 697.0 | 3.16× faster |
| Output reuse: less equal | 8 × 3, float64 | 601.0 | 189.7 | 3.17× faster |
| Array method: max | 3 elements | 518.1 | 163.3 | 3.17× faster |
| Arguments: searchsorted right | 512 elements | 952.4 | 299.6 | 3.18× faster |
| Output reuse: not equal | 8 × 3, float64 | 606.9 | 190.9 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,840.5 | 1,521.5 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,595.5 | 3,642.0 | 3.18× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,379.5 | 432.0 | 3.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,336.0 | 417.5 | 3.20× faster |
| Output reuse: equal | 8 × 3, float64 | 604.9 | 188.8 | 3.20× faster |
| Array protocol: contains | 1,024 int64 elements | 1,829.3 | 570.5 | 3.21× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 1,231.5 | 3.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,360.5 | 423.0 | 3.22× faster |
| Output reuse: less | 8 × 3, float64 | 606.0 | 188.4 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,931.0 | 1,222.0 | 3.22× faster |
| operator.matmul | 1,024 elements | 966.2 | 300.3 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,806.5 | 3,979.0 | 3.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,389.0 | 431.5 | 3.22× faster |
| linspace: dtype=float64 | 512 samples | 5,519.4 | 1,712.2 | 3.22× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,858.0 | 1,193.0 | 3.23× faster |
| in-place left shift | 1,024 elements | 1,158.0 | 358.0 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,814.0 | 3,957.5 | 3.24× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,455.8 | 449.4 | 3.24× faster |
| Output reuse: copysign | 8 × 3, float64 | 607.9 | 187.6 | 3.24× faster |
| cumsum | 1,024 elements | 3,791.8 | 1,169.5 | 3.24× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,949.5 | 1,218.0 | 3.24× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,803.0 | 1,171.5 | 3.25× faster |
| Output reuse: greater | 8 × 3, float64 | 612.3 | 188.6 | 3.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,509.5 | 1,388.0 | 3.25× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,703.4 | 1,754.1 | 3.25× faster |
| Output reuse: greater equal | 8 × 3, float64 | 602.6 | 185.2 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,612.5 | 3,568.0 | 3.25× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,449.7 | 444.4 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,751.5 | 3,579.0 | 3.28× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,454.7 | 442.9 | 3.28× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 373.5 | 113.7 | 3.28× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,494.5 | 1,368.0 | 3.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,567.0 | 1,390.0 | 3.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,854.0 | 3,909.0 | 3.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,571.5 | 1,390.0 | 3.29× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,912.8 | 581.5 | 3.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,554.0 | 1,384.0 | 3.29× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,019.5 | 917.5 | 3.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,680.5 | 3,853.0 | 3.29× faster |
| Output reuse: positive | 512 × 3, float64 | 1,004.3 | 305.1 | 3.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,563.0 | 1,384.0 | 3.30× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 683.0 | 207.1 | 3.30× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,778.8 | 539.3 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,042.5 | 3,650.5 | 3.30× faster |
| full | 1,024 elements | 977.6 | 296.3 | 3.30× faster |
| full like | 1,024 elements | 1,134.9 | 342.7 | 3.31× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,159.0 | 349.5 | 3.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 1,326.5 | 3.32× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,113.5 | 335.5 | 3.32× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,558.5 | 1,373.0 | 3.32× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.5 | 1,686.0 | 3.32× faster |
| trace | 32 × 32 | 1,034.8 | 311.3 | 3.32× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,894.6 | 869.3 | 3.33× faster |
| integer operator.positive | 1,024 elements, int64 | 596.2 | 179.0 | 3.33× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,850.8 | 553.9 | 3.34× faster |
| Array method: min | 3 elements | 549.4 | 164.4 | 3.34× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,071.9 | 2,113.4 | 3.35× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,562.3 | 1,063.4 | 3.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,604.0 | 1,672.5 | 3.35× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,970.0 | 3,570.0 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,635.5 | 1,675.5 | 3.36× faster |
| Arguments: unique equal nan | 512 elements | 11,156.0 | 3,312.7 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,083.0 | 3,561.0 | 3.39× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,687.0 | 1,676.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,154.0 | 3,286.0 | 3.39× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 694.5 | 204.3 | 3.40× faster |
| stack | 1,024 elements | 2,736.5 | 804.7 | 3.40× faster |
| eye | 32 × 32 | 1,428.7 | 419.6 | 3.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,993.3 | 878.7 | 3.41× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,138.0 | 334.0 | 3.41× faster |
| rollaxis | 1 × 3 | 617.4 | 181.0 | 3.41× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,414.0 | 413.5 | 3.42× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,681.9 | 1,076.7 | 3.42× faster |
| where(condition): 2d | 512 × 2 | 5,446.0 | 1,590.3 | 3.42× faster |
| Output reuse: fmax | 8 × 3, float64 | 702.6 | 205.1 | 3.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,317.5 | 1,843.0 | 3.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,174.5 | 3,255.0 | 3.43× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,294.5 | 377.0 | 3.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,373.5 | 3,310.5 | 3.44× faster |
| Output reuse: argmin | 8 × 3, float64 | 893.4 | 259.8 | 3.44× faster |
| ix  | 1,024 elements | 1,867.9 | 542.3 | 3.44× faster |
| cos | 1,024 elements | 7,548.1 | 2,188.4 | 3.45× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,475.0 | 715.3 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,309.0 | 3,266.0 | 3.46× faster |
| rollaxis | 16 × 64 | 618.6 | 178.5 | 3.47× faster |
| Output reuse: argmax | 8 × 3, float64 | 899.1 | 259.4 | 3.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,292.5 | 1,809.5 | 3.48× faster |
| nanmin | 1,024 elements, finite/NaN | 2,793.5 | 802.9 | 3.48× faster |
| diff | 3 elements | 1,808.3 | 519.7 | 3.48× faster |
| in-place power | 3 elements | 478.5 | 137.5 | 3.48× faster |
| trace | 1 × 3 | 1,018.1 | 292.5 | 3.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,480.0 | 3,583.5 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,466.0 | 3,291.5 | 3.48× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,060.5 | 3,461.5 | 3.48× faster |
| Arguments: index range | 8 × 3, float64 | 2,094.7 | 599.2 | 3.50× faster |
| hstack | 1,024 elements | 1,900.4 | 543.3 | 3.50× faster |
| take | 3 elements | 874.7 | 249.8 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,525.0 | 1,576.5 | 3.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,545.8 | 1,011.0 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,034.0 | 3,988.0 | 3.52× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,535.5 | 1,572.5 | 3.52× faster |
| linspace: retstep=True | 512 samples | 5,067.3 | 1,438.8 | 3.52× faster |
| cross | 1,024 × 3 | 22,607.6 | 6,414.7 | 3.52× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,588.0 | 1,301.0 | 3.53× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,390.4 | 677.4 | 3.53× faster |
| in-place bitwise xor | 1,024 elements | 1,162.0 | 328.0 | 3.54× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,008.5 | 3,954.0 | 3.54× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,655.5 | 3,847.0 | 3.55× faster |
| int64 | scalar 1,024 | 290.0 | 81.6 | 3.55× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 365.0 | 3.56× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,462.0 | 409.5 | 3.57× faster |
| int64 | scalar 3 | 290.7 | 81.3 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,715.5 | 3,272.5 | 3.58× faster |
| intp | scalar 1,024 | 292.5 | 81.6 | 3.58× faster |
| intp | scalar 3 | 293.7 | 81.7 | 3.59× faster |
| in-place bitwise and | 1,024 elements | 1,183.0 | 328.0 | 3.61× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,036.0 | 564.5 | 3.61× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,927.0 | 533.0 | 3.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,814.5 | 3,815.5 | 3.62× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,274.5 | 349.5 | 3.65× faster |
| ix  | 3 elements | 1,909.3 | 521.7 | 3.66× faster |
| clip | 1,024 elements | 2,304.4 | 626.5 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,850.5 | 2,947.5 | 3.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,503.0 | 1,221.0 | 3.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,090.5 | 3,549.5 | 3.69× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,978.0 | 1,074.5 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,907.0 | 1,049.5 | 3.72× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,373.6 | 1,711.6 | 3.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,202.0 | 3,545.0 | 3.72× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,182.4 | 7,010.9 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 832.5 | 222.9 | 3.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,544.5 | 1,216.0 | 3.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,105.5 | 3,495.5 | 3.75× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 843.0 | 224.7 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,104.0 | 560.0 | 3.76× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,736.7 | 994.5 | 3.76× faster |
| 2D vector addition | indexed row, tuple as left operand | 857.2 | 226.9 | 3.78× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,520.5 | 1,196.0 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,992.5 | 1,319.5 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,920.0 | 1,035.5 | 3.79× faster |
| stack | 3 elements | 1,827.6 | 481.7 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,968.5 | 1,308.5 | 3.80× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,323.3 | 874.4 | 3.80× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,715.0 | 1,766.0 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,283.5 | 3,483.0 | 3.81× faster |
| Output reuse: sum | 512 × 3, float64 | 8,841.4 | 2,317.8 | 3.81× faster |
| 2D vector addition | indexed row, tuple as right operand | 846.0 | 221.7 | 3.82× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 856.2 | 224.1 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 834.9 | 218.5 | 3.82× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,407.5 | 627.0 | 3.84× faster |
| bitwise invert | 3 elements | 588.7 | 153.3 | 3.84× faster |
| argwhere | 1,024 elements | 5,226.4 | 1,360.7 | 3.84× faster |
| Arguments: searchsorted right | 8 elements | 921.0 | 239.5 | 3.85× faster |
| expand dims | 3 elements | 1,250.7 | 324.9 | 3.85× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 843.6 | 219.1 | 3.85× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,462.0 | 1,417.5 | 3.85× faster |
| Array protocol: iter | 3 int64 elements | 574.2 | 148.8 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,102.5 | 1,063.0 | 3.86× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 871.8 | 225.8 | 3.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,371.0 | 614.0 | 3.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,581.0 | 1,445.0 | 3.86× faster |
| degrees | 1,024 elements | 1,724.8 | 445.7 | 3.87× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,206.5 | 2,894.5 | 3.87× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,454.5 | 633.0 | 3.88× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,173.5 | 302.5 | 3.88× faster |
| full | 3 elements | 711.5 | 183.2 | 3.88× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,729.0 | 1,475.0 | 3.88× faster |
| expand dims | 1,024 elements | 1,262.9 | 324.9 | 3.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,720.5 | 7,129.5 | 3.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,180.0 | 7,240.0 | 3.89× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,196.0 | 564.0 | 3.89× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,419.0 | 619.0 | 3.91× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 884.3 | 226.2 | 3.91× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,218.0 | 567.0 | 3.91× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,417.0 | 617.0 | 3.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,321.5 | 591.0 | 3.93× faster |
| 3D vector addition | indexed row, tuple as left operand | 898.1 | 227.9 | 3.94× faster |
| rad2deg | 1,024 elements | 1,766.5 | 448.0 | 3.94× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,316.0 | 587.0 | 3.95× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,592.3 | 403.5 | 3.95× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,322.5 | 586.5 | 3.96× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,327.5 | 587.0 | 3.97× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 873.2 | 219.7 | 3.97× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,026.5 | 509.5 | 3.98× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,082.5 | 523.5 | 3.98× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 892.7 | 224.2 | 3.98× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,392.0 | 2,358.0 | 3.98× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,247.5 | 563.5 | 3.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,311.5 | 579.5 | 3.99× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,621.9 | 406.5 | 3.99× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 887.9 | 222.3 | 3.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,349.0 | 588.0 | 3.99× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,439.6 | 2,359.4 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,383.0 | 595.5 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,151.0 | 535.0 | 4.02× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,202.0 | 546.5 | 4.03× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,412.0 | 598.5 | 4.03× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,288.0 | 567.5 | 4.03× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 889.0 | 220.4 | 4.03× faster |
| 3D vector addition | indexed row, tuple as right operand | 901.4 | 223.4 | 4.03× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,691.0 | 1,403.5 | 4.05× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,207.5 | 544.0 | 4.06× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,431.5 | 599.0 | 4.06× faster |
| identity | 2 × 2 | 1,461.2 | 358.7 | 4.07× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,328.5 | 571.0 | 4.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,205.0 | 540.5 | 4.08× faster |
| amin | 1,024 elements | 1,423.5 | 348.2 | 4.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,056.5 | 1,236.0 | 4.09× faster |
| amax | 1,024 elements | 1,453.2 | 354.9 | 4.09× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,295.0 | 560.0 | 4.10× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,368.5 | 577.5 | 4.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,177.5 | 1,260.5 | 4.11× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,364.5 | 575.0 | 4.11× faster |
| broadcast shapes | 1,024 elements | 1,128.4 | 274.3 | 4.11× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,353.0 | 571.5 | 4.12× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,398.5 | 1,554.0 | 4.12× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,192.1 | 531.0 | 4.13× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,314.5 | 560.5 | 4.13× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,498.5 | 604.5 | 4.13× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,242.5 | 542.5 | 4.13× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 940.4 | 227.4 | 4.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,294.5 | 554.5 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,336.0 | 564.5 | 4.14× faster |
| ones | 1,024 elements | 1,079.3 | 260.3 | 4.15× faster |
| positive | 1,024 elements | 804.4 | 194.0 | 4.15× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,146.3 | 276.1 | 4.15× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,288.5 | 551.0 | 4.15× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,239.0 | 539.0 | 4.15× faster |
| outer | 1,024 elements | 12,850.9 | 3,093.3 | 4.15× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,305.5 | 554.0 | 4.16× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,615.4 | 2,070.1 | 4.16× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,277.0 | 546.5 | 4.17× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,173.0 | 281.5 | 4.17× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,156.9 | 277.0 | 4.18× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,307.0 | 312.5 | 4.18× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,112.5 | 504.0 | 4.19× faster |
| broadcast shapes | 3 elements | 1,149.3 | 274.1 | 4.19× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,109.5 | 502.5 | 4.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,372.0 | 564.5 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,204.5 | 524.0 | 4.21× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,120.0 | 503.0 | 4.21× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,292.0 | 543.0 | 4.22× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,366.5 | 560.0 | 4.23× faster |
| fabs | 1,024 elements | 1,758.9 | 415.8 | 4.23× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,451.8 | 3,178.4 | 4.23× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,295.0 | 542.0 | 4.23× faster |
| full like | 3 elements | 900.8 | 212.6 | 4.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,445.5 | 577.0 | 4.24× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,244.0 | 528.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,390.0 | 562.0 | 4.25× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,282.9 | 1,707.8 | 4.26× faster |
| where | 3 elements | 783.4 | 183.7 | 4.26× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,367.0 | 555.0 | 4.26× faster |
| identity | 32 × 32 | 1,933.4 | 452.9 | 4.27× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,341.5 | 313.5 | 4.28× faster |
| repeat | 3 elements | 845.4 | 197.5 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,224.0 | 518.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,247.5 | 523.0 | 4.30× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,123.0 | 493.0 | 4.31× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,344.0 | 543.5 | 4.31× faster |
| Array method: any | 3 elements | 1,462.0 | 338.6 | 4.32× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,313.0 | 534.5 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,721.5 | 1,320.5 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,480.5 | 1,034.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,411.5 | 1,246.5 | 4.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,945.5 | 1,367.5 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,731.0 | 1,318.0 | 4.35× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,628.5 | 1,063.5 | 4.35× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,531.0 | 581.5 | 4.35× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,457.3 | 1,942.6 | 4.35× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,370.5 | 543.5 | 4.36× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,031.0 | 465.5 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,723.5 | 1,311.0 | 4.37× faster |
| Output reuse: radians | 512 × 3, float64 | 2,409.0 | 551.7 | 4.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,065.5 | 472.5 | 4.37× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,825.1 | 417.3 | 4.37× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,266.5 | 518.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,455.0 | 561.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,589.0 | 590.0 | 4.39× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,273.0 | 517.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,412.5 | 1,231.0 | 4.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,351.0 | 534.5 | 4.40× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,493.0 | 566.0 | 4.40× faster |
| linalg.det | 32 × 32 | 9,515.3 | 2,158.5 | 4.41× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,311.4 | 751.0 | 4.41× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,334.0 | 529.0 | 4.41× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,072.7 | 696.3 | 4.41× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,425.5 | 549.5 | 4.41× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,722.0 | 390.1 | 4.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,193.0 | 496.5 | 4.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,808.5 | 635.5 | 4.42× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,451.0 | 554.5 | 4.42× faster |
| determinant | 32 × 32 | 9,564.2 | 2,161.3 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,367.0 | 534.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,423.0 | 546.5 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,811.0 | 634.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,194.5 | 494.5 | 4.44× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,838.7 | 414.2 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,132.5 | 480.0 | 4.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,295.0 | 516.5 | 4.44× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,406.9 | 766.7 | 4.44× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,365.0 | 531.0 | 4.45× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,357.5 | 529.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,727.5 | 1,284.5 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,550.0 | 1,244.0 | 4.46× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,263.0 | 504.0 | 4.49× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 871.5 | 194.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,615.5 | 581.5 | 4.50× faster |
| 2D vector addition | existing row, tuple as left operand | 685.6 | 152.4 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,482.5 | 551.0 | 4.51× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 667.1 | 148.0 | 4.51× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,564.0 | 568.5 | 4.51× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,925.5 | 1,089.5 | 4.52× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,298.0 | 508.0 | 4.52× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,418.0 | 534.5 | 4.52× faster |
| matmul | 3 elements | 772.8 | 170.6 | 4.53× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 901.5 | 199.0 | 4.53× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,478.5 | 547.0 | 4.53× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,657.5 | 586.5 | 4.53× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,460.5 | 543.0 | 4.53× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,236.5 | 493.5 | 4.53× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,193.0 | 483.5 | 4.54× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 885.5 | 195.0 | 4.54× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,105.9 | 1,124.3 | 4.54× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,577.5 | 1,227.5 | 4.54× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,280.0 | 500.5 | 4.56× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,863.2 | 627.7 | 4.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,627.0 | 1,232.0 | 4.57× faster |
| 2D vector subtraction | existing row, tuple as left operand | 683.7 | 149.6 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,422.5 | 530.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,245.0 | 490.5 | 4.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,958.0 | 1,082.5 | 4.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,711.5 | 1,247.0 | 4.58× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 889.0 | 194.0 | 4.58× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,219.5 | 265.0 | 4.60× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,449.5 | 531.0 | 4.61× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,148.8 | 1,115.9 | 4.61× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,255.0 | 488.5 | 4.62× faster |
| ones like | 1,024 elements | 1,360.9 | 294.8 | 4.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,369.5 | 513.0 | 4.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,460.0 | 1,397.5 | 4.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,333.0 | 504.0 | 4.63× faster |
| ravel multi index | 3 elements | 1,217.2 | 262.4 | 4.64× faster |
| Output reuse: std | 512 × 3, float64 | 29,373.8 | 6,330.3 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,337.0 | 1,148.5 | 4.65× faster |
| 2D vector subtraction | existing row, tuple as right operand | 677.5 | 145.5 | 4.66× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,316.0 | 497.0 | 4.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,494.0 | 535.0 | 4.66× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,534.5 | 1,187.0 | 4.66× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 699.1 | 149.9 | 4.66× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,727.5 | 6,153.5 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,148.0 | 460.0 | 4.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,360.5 | 719.5 | 4.67× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 671.4 | 143.7 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,417.5 | 1,158.5 | 4.68× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,311.0 | 494.0 | 4.68× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,361.5 | 504.5 | 4.68× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,738.5 | 6,139.5 | 4.68× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,086.6 | 2,152.7 | 4.69× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 922.8 | 196.7 | 4.69× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,116.0 | 237.5 | 4.70× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,123.0 | 1,087.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,282.0 | 484.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,241.0 | 475.0 | 4.72× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,388.0 | 506.0 | 4.72× faster |
| meshgrid | two 32-element vectors | 13,177.9 | 2,791.7 | 4.72× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,492.5 | 528.0 | 4.72× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,388.5 | 505.5 | 4.73× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,381.5 | 504.0 | 4.73× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,347.5 | 496.5 | 4.73× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,604.5 | 550.5 | 4.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,855.0 | 1,025.5 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,293.5 | 1,118.0 | 4.73× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,998.3 | 632.6 | 4.74× faster |
| 3D vector addition | existing row, tuple as left operand | 726.0 | 153.1 | 4.74× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,395.5 | 505.0 | 4.74× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 692.2 | 145.7 | 4.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,396.0 | 503.5 | 4.76× faster |
| 3D vector subtraction | existing row, tuple as left operand | 716.6 | 150.5 | 4.76× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,801.5 | 5,204.5 | 4.77× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,247.0 | 471.0 | 4.77× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,542.5 | 532.5 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,441.0 | 1,138.0 | 4.78× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,253.0 | 262.0 | 4.78× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,439.5 | 510.0 | 4.78× faster |
| 2D vector addition | existing row, tuple as right operand | 695.0 | 145.2 | 4.79× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,510.0 | 524.0 | 4.79× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 955.0 | 199.0 | 4.80× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,386.0 | 497.0 | 4.80× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,515.0 | 523.0 | 4.81× faster |
| unique: return index | 512 elements | 14,414.1 | 2,996.1 | 4.81× faster |
| ravel multi index | 1,024 elements | 6,087.5 | 1,265.1 | 4.81× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,273.5 | 472.0 | 4.82× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,415.0 | 501.0 | 4.82× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,822.5 | 1,000.0 | 4.82× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,554.2 | 529.2 | 4.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,218.0 | 252.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,615.5 | 1,161.0 | 4.84× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 963.5 | 198.5 | 4.85× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,127.0 | 232.0 | 4.86× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,580.6 | 530.7 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,416.0 | 496.5 | 4.87× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,077.5 | 1,043.0 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,358.5 | 484.0 | 4.87× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,136.0 | 233.0 | 4.88× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,292.6 | 264.6 | 4.89× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,644.1 | 6,067.3 | 4.89× faster |
| Output reuse: mean | 512 × 3, float64 | 11,445.3 | 2,341.3 | 4.89× faster |
| Arguments: std correction | 512 × 3, float64 | 29,539.3 | 6,037.6 | 4.89× faster |
| 3D vector subtraction | existing row, tuple as right operand | 712.9 | 145.7 | 4.89× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,611.5 | 533.5 | 4.90× faster |
| Array method: sum | 3 elements | 514.5 | 105.1 | 4.90× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,517.0 | 513.5 | 4.90× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,434.0 | 496.0 | 4.91× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,765.1 | 563.2 | 4.91× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,145.0 | 233.0 | 4.91× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,101.0 | 224.0 | 4.92× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,144.0 | 232.5 | 4.92× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,844.1 | 6,063.0 | 4.92× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,833.5 | 778.5 | 4.92× faster |
| Array method: any | 1,024 elements | 1,713.7 | 347.9 | 4.93× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 702.0 | 142.4 | 4.93× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 723.5 | 146.7 | 4.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 744.4 | 150.7 | 4.94× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,395.5 | 484.5 | 4.94× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,285.5 | 461.0 | 4.96× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,156.5 | 233.0 | 4.96× faster |
| 3D vector addition | existing row, tuple as right operand | 735.4 | 148.0 | 4.97× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,607.5 | 524.5 | 4.97× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,433.5 | 488.5 | 4.98× faster |
| Output reuse: var | 512 × 3, float64 | 28,558.8 | 5,731.1 | 4.98× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,125.0 | 225.5 | 4.99× faster |
| vecdot | 3 elements | 773.4 | 154.3 | 5.01× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,921.0 | 980.5 | 5.02× faster |
| zeros like: dtype=bool | 8 elements | 1,012.8 | 200.8 | 5.04× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,229.0 | 243.5 | 5.05× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,552.5 | 703.8 | 5.05× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,472.0 | 489.0 | 5.06× faster |
| deg2rad | 1,024 elements | 1,724.1 | 340.8 | 5.06× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 740.1 | 146.2 | 5.06× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,163.5 | 229.5 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,567.0 | 504.0 | 5.09× faster |
| Array protocol: repr | 1,024 int64 elements | 29,817.1 | 5,838.9 | 5.11× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,467.0 | 482.5 | 5.11× faster |
| integer operator.matmul | 3 elements, int64 | 744.9 | 145.5 | 5.12× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,344.2 | 1,823.8 | 5.12× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,434.0 | 475.0 | 5.12× faster |
| interp.unordered | 1,024 elements | 61,478.1 | 11,978.8 | 5.13× faster |
| searchsorted | 3 elements | 872.9 | 169.4 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,532.5 | 490.5 | 5.16× faster |
| radians | 1,024 elements | 1,728.4 | 334.4 | 5.17× faster |
| Arguments: var correction | 512 × 3, float64 | 28,536.9 | 5,505.6 | 5.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,361.5 | 455.5 | 5.18× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,581.5 | 496.5 | 5.20× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,934.5 | 5,555.7 | 5.21× faster |
| linspace | 1,024 elements | 5,204.6 | 997.3 | 5.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,844.0 | 928.0 | 5.22× faster |
| broadcast to | 3 elements | 2,426.9 | 464.4 | 5.23× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,381.7 | 455.3 | 5.23× faster |
| Array method: mean | 1,024 elements | 2,338.6 | 446.9 | 5.23× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,434.5 | 465.0 | 5.24× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,922.5 | 5,520.2 | 5.24× faster |
| broadcast to | 1,024 elements | 2,449.7 | 463.9 | 5.28× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,649.9 | 499.6 | 5.30× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,531.5 | 476.0 | 5.32× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,268.5 | 425.5 | 5.33× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,396.0 | 4,548.0 | 5.36× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,433.0 | 453.5 | 5.36× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,383.9 | 1,562.2 | 5.37× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,441.5 | 453.0 | 5.39× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,431.5 | 450.5 | 5.40× faster |
| zeros like: dtype=bool | 512 elements | 1,086.2 | 199.7 | 5.44× faster |
| around | 3 elements | 961.6 | 176.0 | 5.46× faster |
| zeros like: dtype=int | 8 elements | 1,019.7 | 185.9 | 5.49× faster |
| zeros like: dtype=float | 8 elements | 1,017.8 | 185.5 | 5.49× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,031.7 | 732.4 | 5.50× faster |
| in-place left shift | 3 elements | 861.5 | 156.0 | 5.52× faster |
| Array method: all | 3 elements | 981.3 | 177.1 | 5.54× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,341.5 | 420.5 | 5.57× faster |
| Arguments: interp period | 8 elements | 9,273.9 | 1,632.4 | 5.68× faster |
| array | 1,024 elements | 30,276.1 | 5,322.8 | 5.69× faster |
| argsort | 3 elements, non-monotonic | 1,157.3 | 203.1 | 5.70× faster |
| zeros like: dtype=int | 512 elements | 1,251.9 | 219.5 | 5.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,642.5 | 632.0 | 5.76× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,708.9 | 11,659.4 | 5.81× faster |
| in-place right shift | 3 elements | 903.0 | 155.0 | 5.83× faster |
| argmin | 3 elements | 895.2 | 153.6 | 5.83× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,694.8 | 971.7 | 5.86× faster |
| zeros like: dtype=float | 512 elements | 1,260.6 | 214.9 | 5.87× faster |
| sum | 1,024 elements | 1,514.7 | 256.5 | 5.91× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,066.1 | 856.5 | 5.91× faster |
| argmax | 3 elements | 911.8 | 153.7 | 5.93× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,526.7 | 11,488.6 | 5.96× faster |
| isclose | 1,024 elements | 17,043.4 | 2,820.4 | 6.04× faster |
| in-place bitwise and | 3 elements | 853.5 | 141.0 | 6.05× faster |
| interp.periodic | 3 elements | 9,082.6 | 1,492.9 | 6.08× faster |
| inner | 3 elements | 730.9 | 118.9 | 6.15× faster |
| in-place bitwise xor | 3 elements | 872.0 | 141.0 | 6.18× faster |
| outer | 3 elements | 2,162.8 | 349.1 | 6.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,705.5 | 597.0 | 6.21× faster |
| in-place bitwise or | 3 elements | 879.5 | 140.5 | 6.26× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,792.0 | 605.0 | 6.27× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,973.5 | 473.7 | 6.28× faster |
| 2D vector cross product | pre-existing rows | 454.5 | 72.4 | 6.28× faster |
| meshgrid | two 3-element vectors | 11,794.4 | 1,873.8 | 6.29× faster |
| hstack | 3 elements | 1,202.4 | 190.9 | 6.30× faster |
| Array method: mean | 3 elements | 1,912.9 | 301.9 | 6.34× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,725.8 | 271.2 | 6.36× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,552.8 | 400.4 | 6.38× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,221.3 | 348.2 | 6.38× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,964.1 | 9,689.3 | 6.40× faster |
| operator.matmul | 3 elements | 841.2 | 131.4 | 6.40× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,773.6 | 9,663.9 | 6.50× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,034.0 | 2,002.1 | 6.51× faster |
| tile | 1,024 elements | 2,767.9 | 423.7 | 6.53× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,954.5 | 3,507.8 | 6.54× faster |
| ptp | 3 elements | 2,031.8 | 309.9 | 6.56× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,622.4 | 245.4 | 6.61× faster |
| ones like | 3 elements | 1,079.5 | 162.9 | 6.63× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,658.4 | 250.1 | 6.63× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,230.1 | 929.4 | 6.70× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,212.9 | 627.0 | 6.72× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,964.0 | 441.0 | 6.72× faster |
| Output reuse: all | 512 × 3, float64 | 8,318.5 | 1,235.2 | 6.73× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,604.4 | 5,423.7 | 6.75× faster |
| zeros like | 1,024 elements | 1,216.9 | 179.7 | 6.77× faster |
| random.uniform | 3 elements | 1,712.2 | 250.9 | 6.82× faster |
| Output reuse: sum | 8 × 3, float64 | 1,821.0 | 266.4 | 6.84× faster |
| std | 1,024 elements | 12,027.6 | 1,758.9 | 6.84× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,428.0 | 354.5 | 6.85× faster |
| round | 3 elements | 885.9 | 127.3 | 6.96× faster |
| nansum | 1,024 elements, finite/NaN | 7,006.5 | 1,005.7 | 6.97× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,223.5 | 318.5 | 6.98× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,237.2 | 177.2 | 6.98× faster |
| ones | 3 elements | 768.6 | 109.8 | 7.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,420.1 | 201.2 | 7.06× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,412.5 | 340.5 | 7.09× faster |
| cumsum | 3 elements | 1,300.6 | 183.3 | 7.10× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,382.5 | 333.0 | 7.15× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,737.8 | 242.8 | 7.16× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,444.5 | 3,973.0 | 7.16× faster |
| allclose | 1,024 elements | 18,826.7 | 2,609.2 | 7.22× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,303.5 | 319.0 | 7.22× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,245.5 | 310.5 | 7.23× faster |
| isneginf | 3 elements | 1,234.4 | 170.6 | 7.24× faster |
| linspace: dtype=int64 | 8 samples | 5,524.4 | 762.6 | 7.24× faster |
| indices | 2 × 2 | 2,286.2 | 313.2 | 7.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,509.0 | 1,572.0 | 7.32× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,816.7 | 2,701.9 | 7.33× faster |
| Output reuse: prod | 8 × 3, float64 | 1,769.0 | 240.2 | 7.36× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,212.0 | 299.5 | 7.39× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,488.1 | 603.0 | 7.44× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,201.5 | 295.0 | 7.46× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,425.1 | 589.0 | 7.51× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,622.0 | 2,071.5 | 7.54× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,604.4 | 210.8 | 7.61× faster |
| clip | 3 elements | 1,726.7 | 226.3 | 7.63× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,305.0 | 300.0 | 7.68× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,370.4 | 568.8 | 7.68× faster |
| Output reuse: all | 8 × 3, float64 | 1,855.5 | 241.1 | 7.70× faster |
| dot | 3 elements | 519.3 | 67.4 | 7.70× faster |
| 3D vector dot product | pre-existing rows | 521.1 | 67.6 | 7.71× faster |
| zeros like | 3 elements | 905.3 | 117.4 | 7.71× faster |
| 2D vector dot product | pre-existing rows | 520.6 | 67.5 | 7.71× faster |
| Output reuse: amax | 8 × 3, float64 | 2,041.1 | 263.4 | 7.75× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,749.0 | 3,313.5 | 7.77× faster |
| mean | 1,024 elements | 2,538.9 | 326.5 | 7.78× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,258.5 | 1,961.0 | 7.78× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,454.5 | 315.0 | 7.79× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,399.0 | 305.5 | 7.85× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,713.9 | 4,031.7 | 7.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,648.3 | 590.1 | 7.88× faster |
| Output reuse: amin | 8 × 3, float64 | 2,103.1 | 266.4 | 7.89× faster |
| Output reuse: any | 8 × 3, float64 | 1,870.0 | 234.6 | 7.97× faster |
| diagflat | 32 elements | 4,257.8 | 534.0 | 7.97× faster |
| Arguments: unique options | 512 elements | 31,027.1 | 3,863.1 | 8.03× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,203.0 | 274.0 | 8.04× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,296.5 | 284.0 | 8.09× faster |
| Output reuse: amin | 512 × 3, float64 | 18,879.7 | 2,306.1 | 8.19× faster |
| unique: return index | 8 elements | 4,534.5 | 553.2 | 8.20× faster |
| prod | 3 elements | 1,271.5 | 154.0 | 8.26× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,530.5 | 305.5 | 8.28× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,738.8 | 2,362.3 | 8.36× faster |
| 3D vector squared length | pre-existing rows | 556.0 | 66.4 | 8.37× faster |
| squared length | 3 elements | 557.1 | 66.4 | 8.39× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,460.9 | 173.1 | 8.44× faster |
| 2D vector squared length | pre-existing rows | 558.7 | 66.1 | 8.45× faster |
| Output reuse: amax | 512 × 3, float64 | 18,788.1 | 2,221.3 | 8.46× faster |
| diagflat | 3 elements | 3,741.2 | 439.8 | 8.51× faster |
| linalg.det | 3 × 3 | 2,277.0 | 263.2 | 8.65× faster |
| determinant | 3 × 3 | 2,284.8 | 263.0 | 8.69× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,418.5 | 277.0 | 8.73× faster |
| cumprod | 3 elements | 1,198.2 | 136.1 | 8.80× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,888.7 | 551.0 | 8.87× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,994.2 | 562.1 | 8.88× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,591.4 | 177.7 | 8.96× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,779.3 | 528.9 | 9.04× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,805.3 | 2,294.5 | 9.07× faster |
| isposinf | 3 elements | 1,560.1 | 171.0 | 9.12× faster |
| linspace: dtype=float64 | 8 samples | 4,684.0 | 511.9 | 9.15× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,579.7 | 172.6 | 9.15× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,220.9 | 2,199.2 | 9.19× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,600.0 | 2,197.7 | 9.37× faster |
| linspace: dtype=bool | 8 samples | 5,152.8 | 541.2 | 9.52× faster |
| Output reuse: prod | 512 × 3, float64 | 8,532.1 | 890.0 | 9.59× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,335.0 | 1,598.0 | 9.60× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,904.5 | 196.4 | 9.70× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,805.5 | 186.0 | 9.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,311.5 | 1,570.0 | 9.75× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,128.4 | 900.7 | 10.13× faster |
| Output reuse: any | 512 × 3, float64 | 7,439.4 | 733.6 | 10.14× faster |
| any | 3 elements | 2,169.3 | 213.3 | 10.17× faster |
| linspace: endpoint=False | 8 samples | 4,022.6 | 387.4 | 10.38× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,798.4 | 268.2 | 10.43× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,999.1 | 190.5 | 10.49× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,805.6 | 266.2 | 10.54× faster |
| amin | 3 elements | 1,215.1 | 114.8 | 10.58× faster |
| sum | 3 elements | 1,224.7 | 115.5 | 10.60× faster |
| amax | 3 elements | 1,219.8 | 115.0 | 10.61× faster |
| linspace: retstep=True | 8 samples | 4,387.5 | 413.5 | 10.61× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,731.2 | 339.0 | 11.01× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,872.6 | 343.4 | 11.28× faster |
| unravel index | 1,024 elements | 15,536.3 | 1,355.6 | 11.46× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,570.1 | 5,251.5 | 11.53× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,921.0 | 1,293.0 | 11.54× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,666.3 | 5,247.6 | 11.56× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,929.5 | 252.5 | 11.60× faster |
| mean | 3 elements | 2,172.3 | 184.9 | 11.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,603.0 | 5,204.7 | 11.84× faster |
| any | 1,024 elements | 2,528.6 | 213.0 | 11.87× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,928.9 | 5,284.3 | 11.91× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,273.8 | 5,284.5 | 11.97× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,736.7 | 5,260.9 | 12.12× faster |
| tile | 3 elements | 2,357.2 | 194.0 | 12.15× faster |
| nansum | 3 elements, finite/NaN | 3,602.2 | 295.7 | 12.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,214.0 | 1,248.5 | 12.19× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,978.1 | 5,218.5 | 12.26× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,152.3 | 1,317.2 | 12.26× faster |
| distance | 3 elements | 1,508.7 | 121.2 | 12.45× faster |
| roll | 1,024 elements | 6,253.3 | 501.6 | 12.47× faster |
| 3D vector distance | pre-existing rows | 1,528.0 | 121.2 | 12.61× faster |
| 2D vector distance | pre-existing rows | 1,514.6 | 120.1 | 12.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,798.0 | 993.0 | 12.89× faster |
| squared distance | 3 elements | 976.8 | 75.6 | 12.92× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,482.0 | 959.5 | 13.01× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,591.5 | 966.0 | 13.03× faster |
| 2D vector squared distance | pre-existing rows | 973.9 | 74.7 | 13.04× faster |
| 3D vector squared distance | pre-existing rows | 986.1 | 75.5 | 13.06× faster |
| linalg.norm | 3 elements | 1,024.1 | 77.7 | 13.18× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,871.0 | 217.7 | 13.19× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,322.0 | 4,634.4 | 13.23× faster |
| 2D vector length (norm) | pre-existing rows | 1,027.7 | 77.6 | 13.24× faster |
| 3D vector length (norm) | pre-existing rows | 1,034.2 | 77.9 | 13.28× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,627.5 | 1,025.0 | 13.30× faster |
| argwhere | 3 elements | 1,916.9 | 143.5 | 13.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,817.5 | 360.5 | 13.36× faster |
| unique: axis=0, return counts | 512 × 2 | 195,369.4 | 14,584.8 | 13.40× faster |
| all | 3 elements | 1,675.9 | 124.8 | 13.43× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,716.7 | 4,577.1 | 13.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,614.5 | 934.0 | 13.51× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,303.1 | 4,564.6 | 13.65× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,602.6 | 4,578.3 | 13.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,573.5 | 972.0 | 13.96× faster |
| random.randint | 3 elements | 4,149.9 | 294.9 | 14.07× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 73,361.2 | 5,180.5 | 14.16× faster |
| unique: axis=0, return index | 512 × 2 | 204,351.6 | 14,368.5 | 14.22× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,636.5 | 954.5 | 14.29× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,840.1 | 19,010.3 | 14.30× faster |
| normalize | 3 elements | 1,733.4 | 117.8 | 14.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,648.0 | 916.0 | 14.90× faster |
| Output reuse: mean | 8 × 3, float64 | 4,000.3 | 268.4 | 14.90× faster |
| 3D vector normalization | pre-existing rows | 1,813.2 | 120.3 | 15.07× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,483.6 | 164.7 | 15.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,683.0 | 308.0 | 15.20× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 227,605.8 | 14,799.4 | 15.38× faster |
| roll | 3 elements | 5,732.4 | 370.6 | 15.47× faster |
| 2D vector normalization | pre-existing rows | 1,840.5 | 118.2 | 15.57× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,833.7 | 3,768.0 | 15.61× faster |
| linspace | 3 elements | 3,938.8 | 250.9 | 15.70× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,076.7 | 187.6 | 16.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,807.0 | 718.5 | 16.43× faster |
| nanmax | 3 elements, finite/NaN | 2,464.7 | 149.6 | 16.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,312.5 | 730.5 | 16.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,879.5 | 680.5 | 17.46× faster |
| Output reuse: var | 8 × 3, float64 | 9,804.8 | 553.0 | 17.73× faster |
| nanmin | 3 elements, finite/NaN | 2,473.3 | 139.1 | 17.78× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,664.0 | 261.3 | 17.85× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,699.2 | 817.7 | 17.98× faster |
| unique: return counts | 8 elements | 8,927.2 | 495.0 | 18.03× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,045.5 | 666.5 | 18.07× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,972.5 | 709.0 | 18.30× faster |
| Output reuse: std | 8 × 3, float64 | 10,399.5 | 563.6 | 18.45× faster |
| Arguments: unique equal nan | 8 elements | 8,439.8 | 448.2 | 18.83× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,009.5 | 684.5 | 19.01× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,904.0 | 677.5 | 19.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,169.5 | 665.0 | 19.80× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,860.4 | 2,724.3 | 21.24× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,311.1 | 2,734.8 | 21.32× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,886.0 | 501.5 | 21.71× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,315.0 | 463.1 | 22.27× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,374.2 | 2,660.1 | 22.32× faster |
| Array protocol: contains | 3 int64 elements | 1,511.6 | 66.9 | 22.59× faster |
| Arguments: var correction | 8 × 3, float64 | 9,902.4 | 434.0 | 22.82× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,284.0 | 794.5 | 23.01× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,809.5 | 464.0 | 23.30× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,623.5 | 496.5 | 23.41× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,872.0 | 462.0 | 23.53× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,909.1 | 410.2 | 24.16× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,349.5 | 506.0 | 24.41× faster |
| Arguments: unique options | 8 elements | 18,337.8 | 750.0 | 24.45× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,591.0 | 513.5 | 24.52× faster |
| Arguments: std correction | 8 × 3, float64 | 10,432.8 | 421.7 | 24.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,579.0 | 461.0 | 25.12× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,442.7 | 412.9 | 25.29× faster |
| isclose | 3 elements | 13,567.9 | 512.4 | 26.48× faster |
| unique | 3 elements | 7,068.0 | 266.9 | 26.48× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,085.0 | 522.5 | 26.96× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,071.5 | 509.0 | 27.65× faster |
| std | 3 elements | 10,171.3 | 280.8 | 36.22× faster |
| allclose | 3 elements | 15,144.1 | 349.7 | 43.31× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,346.2 | 860.7 | 48.04× faster |
| unique: axis=0, return index | 8 × 2 | 32,187.6 | 642.1 | 50.13× faster |
| unique: axis=0, return counts | 8 × 2 | 38,703.3 | 679.7 | 56.94× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,781.1 | 889.9 | 57.06× faster |
| 3D vector cross product | pre-existing rows | 14,436.3 | 128.0 | 112.78× faster |
| cross | 3 elements | 14,533.5 | 126.4 | 114.98× faster |
| Array protocol: repr | 3 int64 elements | 19,050.5 | 101.7 | 187.32× faster |
| coplanar | 4 points | 21,119.8 | 68.2 | 309.67× faster |
| coplanar | 1,024 points | 1,088,416.6 | 1,684.9 | 645.98× faster |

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

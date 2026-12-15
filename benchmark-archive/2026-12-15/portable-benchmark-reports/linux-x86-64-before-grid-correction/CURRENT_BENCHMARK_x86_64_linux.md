# nvarray full benchmark (x86_64, linux)

**2026-12-14 18:38 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1898/1997**
Median nvarray vs NumPy: **2.46× faster** · Average nvarray vs NumPy: **4.37× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 743.9 | 2,879.1 | 3.87× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 744.8 | 2,240.5 | 3.01× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 750.8 | 2,223.5 | 2.96× slower |
| rint **NumPy wins** | 1,024 elements | 677.2 | 1,976.6 | 2.92× slower |
| floor **NumPy wins** | 1,024 elements | 608.0 | 1,675.2 | 2.76× slower |
| ceil **NumPy wins** | 1,024 elements | 597.9 | 1,644.5 | 2.75× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 751.7 | 2,039.7 | 2.71× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,368.4 | 3,306.4 | 2.42× slower |
| right shift **NumPy wins** | 1,024 elements | 717.3 | 1,718.4 | 2.40× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 774.2 | 1,693.1 | 2.19× slower |
| trunc **NumPy wins** | 1,024 elements | 692.7 | 1,441.0 | 2.08× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,189.6 | 12,438.9 | 2.01× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,244.1 | 15,019.4 | 1.62× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,194.7 | 10,016.9 | 1.62× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,817.3 | 12,558.0 | 1.61× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,782.8 | 5,982.5 | 1.58× slower |
| power **NumPy wins** | 1,024 elements | 16,692.9 | 25,847.2 | 1.55× slower |
| pow **NumPy wins** | 1,024 elements | 16,699.9 | 25,853.1 | 1.55× slower |
| divide **NumPy wins** | 1,024 elements | 936.1 | 1,446.3 | 1.55× slower |
| true divide **NumPy wins** | 1,024 elements | 938.9 | 1,441.6 | 1.54× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 25,140.2 | 38,474.6 | 1.53× slower |
| round **NumPy wins** | 1,024 elements | 1,245.6 | 1,885.2 | 1.51× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,539.3 | 14,428.0 | 1.51× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,041.0 | 28,379.0 | 1.49× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,059.5 | 28,184.0 | 1.48× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,905.4 | 13,139.6 | 1.48× slower |
| arctan **NumPy wins** | 1,024 elements | 6,232.2 | 9,101.6 | 1.46× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 802.8 | 1,159.8 | 1.44× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 823.1 | 1,152.9 | 1.40× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,560.0 | 25,895.0 | 1.40× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,845.5 | 24,788.0 | 1.39× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,004.0 | 2,782.0 | 1.39× slower |
| around **NumPy wins** | 1,024 elements | 1,405.9 | 1,949.6 | 1.39× slower |
| arccos **NumPy wins** | 1,024 elements | 6,623.0 | 9,164.3 | 1.38× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,771.0 | 25,895.0 | 1.38× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,996.0 | 24,822.0 | 1.38× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,715.5 | 30,879.9 | 1.36× slower |
| count nonzero **NumPy wins** | 1,024 elements | 818.3 | 1,104.3 | 1.35× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,718.5 | 2,200.0 | 1.28× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,648.0 | 4,638.2 | 1.27× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 891.5 | 1,106.5 | 1.24× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,727.5 | 4,617.8 | 1.24× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,136.3 | 14,952.0 | 1.23× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,094.0 | 7,489.5 | 1.23× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,138.0 | 7,541.0 | 1.23× slower |
| 2D arcsin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 948.0 | 1,158.5 | 1.22× slower |
| left shift **NumPy wins** | 1,024 elements | 656.7 | 799.5 | 1.22× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,491.6 | 1,785.3 | 1.20× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 700.1 | 833.6 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,357.5 | 21,817.5 | 1.19× slower |
| 2D arccos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 953.0 | 1,132.5 | 1.19× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,670.5 | 16,108.4 | 1.18× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 820.7 | 954.9 | 1.16× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 825.9 | 957.4 | 1.16× slower |
| isfinite **NumPy wins** | 1,024 elements | 627.3 | 725.4 | 1.16× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,952.0 | 19,598.0 | 1.16× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,997.5 | 19,491.5 | 1.15× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 821.2 | 936.8 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,012.5 | 21,653.5 | 1.14× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,102.2 | 2,384.5 | 1.13× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,854.0 | 19,085.5 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,832.5 | 18,973.5 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,781.0 | 19,992.0 | 1.12× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 592.2 | 664.3 | 1.12× slower |
| unique **NumPy wins** | 1,024 elements | 9,977.0 | 11,114.8 | 1.11× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,455.5 | 1,616.8 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,522.0 | 21,596.0 | 1.11× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 668.0 | 738.4 | 1.11× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 605.3 | 665.2 | 1.10× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,809.0 | 19,541.5 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,763.0 | 21,597.5 | 1.09× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 62,918.3 | 68,551.8 | 1.09× slower |
| vecdot **NumPy wins** | 1,024 elements | 851.5 | 921.3 | 1.08× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,381.1 | 2,556.4 | 1.07× slower |
| arctan2 **NumPy wins** | 1,024 elements | 16,689.7 | 17,888.6 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.5 | 88.5 | 1.06× slower |
| logical not **NumPy wins** | 1,024 elements | 1,069.4 | 1,129.1 | 1.06× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 594.6 | 627.7 | 1.06× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 625.2 | 659.2 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.3 | 87.8 | 1.05× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 596.8 | 627.9 | 1.05× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,920.7 | 15,630.4 | 1.05× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,167.0 | 18,985.5 | 1.05× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,214.5 | 19,028.5 | 1.04× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 65,610.4 | 68,522.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 83.3 | 86.5 | 1.04× slower |
| integer operator.not equal **NumPy wins** | 1,024 elements, int64 | 634.8 | 658.3 | 1.04× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,427.4 | 1,477.2 | 1.03× slower |
| remainder **NumPy wins** | 1,024 elements | 8,073.5 | 8,348.0 | 1.03× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 648.1 | 665.9 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 84.0 | 86.2 | 1.03× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 651.8 | 667.5 | 1.02× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 651.9 | 665.0 | 1.02× slower |
| 2D less with broadcast output **NumPy wins** | 8 × 3, float64/int64, contiguous | 1,187.5 | 1,203.0 | 1.01× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 656.4 | 664.6 | 1.01× slower |
| mod **NumPy wins** | 1,024 elements | 8,288.7 | 8,354.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.8 | 47.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.0 | 47.2 | 1.00× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,734.0 | 68,758.1 | 1.00× slower |
| Output reuse: signbit | 512 × 3, float64 | 599.3 | 597.9 | 1.00× faster |
| integer operator.absolute | 1,024 elements, int64 | 626.4 | 621.8 | 1.01× faster |
| integer multiply | 1,024 elements, int64 | 764.7 | 754.8 | 1.01× faster |
| Output reuse: arctan | 8 × 3, float64 | 510.0 | 502.4 | 1.02× faster |
| integer operator.less | 1,024 elements, int64 | 677.3 | 659.7 | 1.03× faster |
| Output reuse: isnan | 512 × 3, float64 | 629.2 | 607.5 | 1.04× faster |
| power | 3 elements | 413.2 | 398.3 | 1.04× faster |
| pow | 3 elements | 413.8 | 398.3 | 1.04× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 71,480.7 | 68,767.5 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 214.6 | 206.3 | 1.04× faster |
| integer operator.greater equal | 1,024 elements, int64 | 685.2 | 658.4 | 1.04× faster |
| Output reuse: arcsin | 8 × 3, float64 | 542.7 | 521.2 | 1.04× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,101.0 | 1,055.0 | 1.04× faster |
| floor divide | 1,024 elements | 8,991.6 | 8,566.8 | 1.05× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,191.1 | 2,087.3 | 1.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,051.0 | 4,791.0 | 1.05× faster |
| integer operator.greater | 1,024 elements, int64 | 697.6 | 658.9 | 1.06× faster |
| integer operator.less equal | 1,024 elements, int64 | 701.1 | 660.3 | 1.06× faster |
| linalg.norm | 1,024 elements | 1,137.1 | 1,061.3 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 64,309.8 | 59,930.1 | 1.07× faster |
| normalize | 1,024 elements | 2,615.2 | 2,432.3 | 1.08× faster |
| Output reuse: power | 8 × 3, float64 | 1,008.1 | 937.2 | 1.08× faster |
| Output reuse: greater equal | 512 × 3, float64 | 829.2 | 770.6 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,798.5 | 12,817.3 | 1.08× faster |
| isinf | 1,024 elements | 599.5 | 554.4 | 1.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,173.5 | 4,779.5 | 1.08× faster |
| in-place mod | 1,024 elements | 9,020.0 | 8,311.0 | 1.09× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,530.5 | 3,252.5 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,697.4 | 2,484.9 | 1.09× faster |
| Output reuse: square | 512 × 3, float64 | 752.7 | 693.3 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 73,258.6 | 67,073.1 | 1.09× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 879.5 | 804.5 | 1.09× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,338.7 | 2,136.5 | 1.09× faster |
| Output reuse: log | 512 × 3, float64 | 8,815.5 | 8,026.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 284.2 | 258.7 | 1.10× faster |
| Array method: transpose | 3 elements | 238.9 | 217.0 | 1.10× faster |
| Array method: transpose | 1,024 elements | 240.6 | 218.4 | 1.10× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,412.9 | 7,630.1 | 1.10× faster |
| integer mod | 1,024 elements, int64 | 8,448.3 | 7,644.6 | 1.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,676.5 | 1,515.5 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.4 | 127.7 | 1.11× faster |
| integer remainder | 1,024 elements, int64 | 8,476.2 | 7,643.1 | 1.11× faster |
| Array method: tolist | 3 elements | 126.3 | 113.7 | 1.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,888.0 | 3,498.0 | 1.11× faster |
| log | 1,024 elements | 6,080.1 | 5,465.7 | 1.11× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,410.8 | 16,489.4 | 1.12× faster |
| bincount | 1,024 elements | 1,288.3 | 1,149.3 | 1.12× faster |
| integer operator.multiply | 1,024 elements, int64 | 839.0 | 747.9 | 1.12× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,881.0 | 22,153.0 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 892.0 | 792.5 | 1.13× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,153.0 | 1.13× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,177.5 | 15,217.5 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.8 | 120.8 | 1.13× faster |
| fmin | 1,024 elements | 742.5 | 653.3 | 1.14× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,310.5 | 1,153.0 | 1.14× faster |
| Output reuse: log | 8 × 3, float64 | 502.7 | 442.1 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.1 | 120.2 | 1.14× faster |
| logical and | 1,024 elements | 1,588.7 | 1,388.4 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 139.6 | 121.9 | 1.15× faster |
| Output reuse: degrees | 8 × 3, float64 | 397.2 | 346.8 | 1.15× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,277.5 | 1,115.0 | 1.15× faster |
| fmax | 1,024 elements | 748.3 | 653.0 | 1.15× faster |
| integer maximum | 1,024 elements, int64 | 765.5 | 667.6 | 1.15× faster |
| log1p | 1,024 elements | 8,369.1 | 7,290.5 | 1.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,649.0 | 3,177.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 138.6 | 120.6 | 1.15× faster |
| square | 1,024 elements | 637.3 | 553.6 | 1.15× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,631.0 | 15,303.0 | 1.15× faster |
| integer minimum | 1,024 elements, int64 | 772.6 | 669.4 | 1.15× faster |
| not equal | 1,024 elements | 528.9 | 456.0 | 1.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,564.0 | 3,071.5 | 1.16× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,617.0 | 4,835.0 | 1.16× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,644.0 | 4,848.5 | 1.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,211.5 | 2,757.0 | 1.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,660.0 | 3,132.5 | 1.17× faster |
| less | 1,024 elements | 532.3 | 455.3 | 1.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,385.0 | 7,163.0 | 1.17× faster |
| signbit | 1,024 elements | 539.5 | 460.8 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,579.4 | 1,348.8 | 1.17× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,260.0 | 21,495.0 | 1.18× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,360.5 | 1,156.8 | 1.18× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,219.3 | 17,176.6 | 1.18× faster |
| Output reuse: log1p | 8 × 3, float64 | 563.6 | 478.6 | 1.18× faster |
| fmin.different | 1,024 elements | 714.0 | 605.9 | 1.18× faster |
| Output reuse: trunc | 8 × 3, float64 | 385.2 | 326.6 | 1.18× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,002.5 | 847.5 | 1.18× faster |
| add | 1,024 elements | 674.3 | 568.1 | 1.19× faster |
| divmod | 1,024 elements | 10,183.5 | 8,551.9 | 1.19× faster |
| greater | 1,024 elements | 536.1 | 449.4 | 1.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,714.0 | 3,110.5 | 1.19× faster |
| greater equal | 1,024 elements | 540.5 | 452.5 | 1.19× faster |
| exp | 1,024 elements | 6,049.5 | 5,062.2 | 1.20× faster |
| less equal | 1,024 elements | 540.4 | 452.1 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,227.5 | 6,881.5 | 1.20× faster |
| integer divmod | 1,024 elements, int64 | 10,025.3 | 8,377.6 | 1.20× faster |
| isnan | 1,024 elements | 562.3 | 469.8 | 1.20× faster |
| trunc | 3 elements | 374.6 | 312.8 | 1.20× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,941.5 | 14,115.5 | 1.20× faster |
| interp | 1,024 elements | 7,296.8 | 6,076.0 | 1.20× faster |
| operator.divmod | 1,024 elements | 10,125.3 | 8,409.4 | 1.20× faster |
| Output reuse: exp | 8 × 3, float64 | 501.0 | 414.3 | 1.21× faster |
| square | 3 elements | 374.3 | 309.1 | 1.21× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 948.0 | 782.5 | 1.21× faster |
| maximum | 1,024 elements | 703.3 | 579.9 | 1.21× faster |
| remainder | 3 elements | 408.4 | 336.6 | 1.21× faster |
| mod | 3 elements | 408.6 | 336.5 | 1.21× faster |
| Array method: tobytes | 3 elements | 106.8 | 87.9 | 1.22× faster |
| Output reuse: square | 8 × 3, float64 | 384.2 | 316.0 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,433.0 | 3,645.5 | 1.22× faster |
| logical xor | 1,024 elements | 1,591.3 | 1,306.4 | 1.22× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,819.3 | 10,518.4 | 1.22× faster |
| Array method: astype | 1,024 elements | 783.9 | 642.9 | 1.22× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 491.4 | 402.9 | 1.22× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,035.1 | 2,487.5 | 1.22× faster |
| take | 1,024 elements | 2,204.9 | 1,806.6 | 1.22× faster |
| equal | 1,024 elements | 549.8 | 450.0 | 1.22× faster |
| Output reuse: log2 | 8 × 3, float64 | 534.3 | 436.7 | 1.22× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,045.2 | 853.2 | 1.23× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,196.5 | 1,791.1 | 1.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,563.5 | 2,904.5 | 1.23× faster |
| bitwise and | 1,024 elements | 670.2 | 541.3 | 1.24× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,383.0 | 14,014.5 | 1.24× faster |
| log2 | 1,024 elements | 7,372.9 | 5,935.0 | 1.24× faster |
| minimum | 1,024 elements | 712.6 | 572.8 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 188.4 | 150.9 | 1.25× faster |
| Output reuse: log10 | 8 × 3, float64 | 592.9 | 473.6 | 1.25× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,206.2 | 962.5 | 1.25× faster |
| sign | 1,024 elements | 1,172.2 | 928.1 | 1.26× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,012.5 | 16,625.0 | 1.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,713.5 | 2,934.0 | 1.27× faster |
| Arguments: bincount weights | 512 elements | 1,042.1 | 822.0 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,511.5 | 9,844.4 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,556.7 | 9,858.4 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,931.3 | 46,235.0 | 1.27× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,800.8 | 8,469.7 | 1.28× faster |
| Output reuse: sign | 512 × 3, float64 | 1,617.8 | 1,268.6 | 1.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,489.0 | 3,520.0 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,366.1 | 51,062.4 | 1.28× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 684.9 | 534.8 | 1.28× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,571.0 | 1,224.0 | 1.28× faster |
| Output reuse: exp | 512 × 3, float64 | 8,631.5 | 6,720.8 | 1.28× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,326.5 | 2,583.5 | 1.29× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,460.5 | 16,655.0 | 1.29× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,149.9 | 892.1 | 1.29× faster |
| random.randint | 1,024 elements | 11,280.0 | 8,732.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,203.0 | 929.5 | 1.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,792.0 | 2,924.5 | 1.30× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,343.1 | 1,032.9 | 1.30× faster |
| floor divide | 3 elements | 411.6 | 316.0 | 1.30× faster |
| integer true divide | 1,024 elements, int64 | 2,348.7 | 1,795.7 | 1.31× faster |
| Arguments: astype dtype | 8 × 3, float64 | 350.4 | 267.7 | 1.31× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,904.5 | 2,982.0 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,560.3 | 9,591.4 | 1.31× faster |
| Array method: reshape | 1,024 elements | 206.7 | 156.9 | 1.32× faster |
| Output reuse: expm1 | 8 × 3, float64 | 546.2 | 414.3 | 1.32× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 965.5 | 729.1 | 1.32× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,191.1 | 898.7 | 1.33× faster |
| subtract | 1,024 elements | 772.0 | 580.7 | 1.33× faster |
| Output reuse: floor divide | 8 × 3, float64 | 804.4 | 603.0 | 1.33× faster |
| integer divide | 1,024 elements, int64 | 2,396.8 | 1,793.6 | 1.34× faster |
| Output reuse: isfinite | 512 × 3, float64 | 682.3 | 510.5 | 1.34× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,382.5 | 1,033.0 | 1.34× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,810.0 | 2,840.0 | 1.34× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,497.5 | 2,604.0 | 1.34× faster |
| sqrt | 1,024 elements | 1,150.4 | 856.4 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 159.1 | 118.1 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 159.1 | 118.0 | 1.35× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,406.0 | 1,781.7 | 1.35× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,380.5 | 1,021.5 | 1.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,537.5 | 2,615.5 | 1.35× faster |
| Output reuse: sinh | 8 × 3, float64 | 704.4 | 520.6 | 1.35× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,721.5 | 2,745.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,255.0 | 6,084.0 | 1.36× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,995.6 | 13,256.9 | 1.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,268.0 | 15,587.0 | 1.36× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,847.7 | 1,352.9 | 1.37× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,411.0 | 15,675.0 | 1.37× faster |
| squeeze | 1 × 3 | 278.3 | 202.8 | 1.37× faster |
| Output reuse: divide | 512 × 3, float64 | 1,472.1 | 1,072.2 | 1.37× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,521.0 | 15,660.0 | 1.37× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,465.0 | 2,513.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,489.0 | 6,140.5 | 1.38× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,178.6 | 851.3 | 1.38× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 507.1 | 366.2 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,032.0 | 15,177.0 | 1.39× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,441.7 | 1,036.4 | 1.39× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,992.0 | 2,869.0 | 1.39× faster |
| Output reuse: subtract | 512 × 3, float64 | 967.8 | 695.5 | 1.39× faster |
| concatenate | 1,024 elements | 1,014.7 | 727.5 | 1.39× faster |
| log10 | 1,024 elements | 9,375.8 | 6,707.0 | 1.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,621.9 | 9,738.6 | 1.40× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,047.9 | 748.0 | 1.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,136.5 | 2,952.5 | 1.40× faster |
| random.seed | seed value | 1,365.6 | 974.3 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,479.0 | 3,192.0 | 1.40× faster |
| hypot | 1,024 elements | 9,085.6 | 6,469.8 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,557.0 | 2,532.5 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,464.5 | 3,167.0 | 1.41× faster |
| expm1 | 1,024 elements | 7,454.5 | 5,281.5 | 1.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,608.0 | 2,549.5 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,885.0 | 15,463.0 | 1.42× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,389.0 | 980.5 | 1.42× faster |
| Array method: ravel | 1,024 elements | 138.0 | 97.4 | 1.42× faster |
| Output reuse: arccos | 8 × 3, float64 | 544.9 | 384.5 | 1.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,755.5 | 6,163.0 | 1.42× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,370.5 | 964.0 | 1.42× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,354.0 | 951.5 | 1.42× faster |
| Array method: ravel | 3 elements | 138.4 | 97.1 | 1.43× faster |
| operator.floordiv | 1,024 elements | 8,281.6 | 5,809.9 | 1.43× faster |
| Output reuse: remainder | 8 × 3, float64 | 782.5 | 547.8 | 1.43× faster |
| repeat | 1,024 elements | 2,865.1 | 2,005.5 | 1.43× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,079.4 | 3,550.9 | 1.43× faster |
| Array method: prod | 1,024 elements | 1,721.5 | 1,203.3 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,148.5 | 14,748.5 | 1.43× faster |
| nonzero | 1,024 elements | 2,919.7 | 2,036.1 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 8,348.4 | 5,819.9 | 1.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,007.5 | 6,275.0 | 1.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,437.5 | 12,144.0 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,395.0 | 971.0 | 1.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,716.8 | 3,279.6 | 1.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,948.5 | 4,813.5 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,371.5 | 947.5 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,564.0 | 14,891.5 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,468.0 | 1,013.5 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,506.5 | 14,147.0 | 1.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,017.5 | 2,079.5 | 1.45× faster |
| float64 | scalar 3 | 132.2 | 91.0 | 1.45× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,472.5 | 1,013.5 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,477.0 | 1,015.5 | 1.45× faster |
| multiply | 1,024 elements | 822.0 | 564.8 | 1.46× faster |
| float64 | scalar 1,024 | 132.4 | 90.9 | 1.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,006.0 | 4,807.0 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,077.0 | 2,111.0 | 1.46× faster |
| Arguments: take clip | 8 × 3, float64 | 1,004.7 | 687.0 | 1.46× faster |
| sqrt out | 512 elements | 773.4 | 528.8 | 1.46× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,408.0 | 960.0 | 1.47× faster |
| Array method: reshape | 3 elements | 206.2 | 140.1 | 1.47× faster |
| integer subtract | 1,024 elements, int64 | 639.9 | 434.1 | 1.47× faster |
| interp.periodic | 1,024 elements | 38,116.4 | 25,849.4 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,727.0 | 3,205.0 | 1.47× faster |
| fromiter | 1,024 elements | 20,049.6 | 13,577.2 | 1.48× faster |
| frombuffer.writable | 1,024 elements | 248.8 | 168.0 | 1.48× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,104.5 | 14,216.0 | 1.48× faster |
| Output reuse: invert | 512 × 3, int64 | 660.1 | 444.5 | 1.49× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,421.0 | 956.0 | 1.49× faster |
| iterable | 3 elements | 127.8 | 85.9 | 1.49× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,307.5 | 2,223.0 | 1.49× faster |
| sinh | 1,024 elements | 13,905.7 | 9,305.0 | 1.49× faster |
| atleast 1d | 1,024 elements | 246.5 | 164.9 | 1.49× faster |
| frombuffer.writable | 3 elements | 249.7 | 167.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,680.5 | 2,461.0 | 1.50× faster |
| atleast 1d | 3 elements | 247.7 | 165.1 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,419.5 | 945.5 | 1.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,723.5 | 18,462.5 | 1.50× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,578.7 | 7,705.9 | 1.50× faster |
| Arguments: fromiter count | 512 Python integers | 10,466.5 | 6,958.9 | 1.50× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,989.5 | 14,580.0 | 1.51× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,143.0 | 757.0 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,248.5 | 5,445.0 | 1.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,775.5 | 3,148.5 | 1.52× faster |
| frombuffer | 1,024 elements | 250.5 | 165.1 | 1.52× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,731.0 | 26,834.0 | 1.52× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,784.1 | 2,492.4 | 1.52× faster |
| frombuffer | 3 elements | 250.3 | 164.7 | 1.52× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,035.9 | 680.5 | 1.52× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,224.0 | 803.5 | 1.52× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,225.8 | 3,430.1 | 1.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,633.5 | 11,572.5 | 1.52× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,192.0 | 26,978.5 | 1.53× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,146.5 | 750.5 | 1.53× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,425.4 | 16,630.7 | 1.53× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,260.0 | 18,469.5 | 1.53× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 780.8 | 510.2 | 1.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,152.5 | 16,972.0 | 1.54× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,851.1 | 16,751.2 | 1.54× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,610.3 | 2,339.0 | 1.54× faster |
| Output reuse: abs | 512 × 3, float64 | 776.3 | 502.1 | 1.55× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,242.4 | 16,945.1 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,879.0 | 2,503.5 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,603.5 | 5,548.0 | 1.55× faster |
| concatenate | 3 elements | 582.9 | 375.4 | 1.55× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,146.0 | 738.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,805.5 | 3,089.0 | 1.56× faster |
| Output reuse: logical not | 8 × 3, float64 | 398.9 | 256.2 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,527.5 | 980.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,185.0 | 760.0 | 1.56× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,036.0 | 664.1 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,165.0 | 746.5 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,911.5 | 2,506.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,861.5 | 3,112.5 | 1.56× faster |
| integer add | 1,024 elements, int64 | 655.7 | 419.7 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,451.0 | 2,841.0 | 1.57× faster |
| flip | 3 elements | 408.6 | 260.7 | 1.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,551.0 | 2,264.5 | 1.57× faster |
| Arguments: transpose axes | 8 × 3, float64 | 472.4 | 301.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,060.5 | 675.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,156.0 | 735.5 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,366.5 | 12,314.5 | 1.57× faster |
| Arguments: transpose axes | 512 × 3, float64 | 473.6 | 301.1 | 1.57× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,991.0 | 17,160.0 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,705.5 | 11,235.0 | 1.58× faster |
| iterable | 1,024 elements | 134.6 | 85.4 | 1.58× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,339.6 | 2,118.5 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,536.0 | 2,874.0 | 1.58× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,242.5 | 786.0 | 1.58× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 848.1 | 535.9 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,912.5 | 11,940.0 | 1.58× faster |
| integer operator.add | 1,024 elements, int64 | 687.4 | 433.8 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,210.5 | 762.0 | 1.59× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,021.9 | 13,226.6 | 1.59× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,938.0 | 1,218.0 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,996.0 | 11,931.0 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,468.5 | 12,222.0 | 1.59× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,171.0 | 734.5 | 1.59× faster |
| flip | 1,024 elements | 417.9 | 261.5 | 1.60× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,824.5 | 1,138.5 | 1.60× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,070.2 | 667.7 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,029.5 | 2,513.5 | 1.60× faster |
| flatnonzero | 1,024 elements | 3,400.6 | 2,118.2 | 1.61× faster |
| Arguments: fromiter count | 8 Python integers | 690.7 | 430.0 | 1.61× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,114.0 | 693.5 | 1.61× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,384.0 | 857.5 | 1.61× faster |
| zeros | 3 elements | 169.6 | 104.9 | 1.62× faster |
| nvarray | 3 elements | 169.5 | 104.6 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 925.0 | 1.62× faster |
| in-place floor divide | 1,024 elements | 1,988.0 | 1,225.0 | 1.62× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,241.5 | 764.5 | 1.62× faster |
| integer negative | 1,024 elements, int64 | 528.4 | 324.9 | 1.63× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,118.8 | 1,301.7 | 1.63× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,236.0 | 759.0 | 1.63× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,181.5 | 725.5 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,071.5 | 11,688.0 | 1.63× faster |
| empty | 3 elements | 167.4 | 102.3 | 1.64× faster |
| Output reuse: add | 512 × 3, float64 | 999.6 | 610.5 | 1.64× faster |
| arange | 1,024 elements | 673.9 | 411.2 | 1.64× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,209.5 | 736.0 | 1.64× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,566.5 | 952.5 | 1.64× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,189.0 | 722.0 | 1.65× faster |
| bitwise or | 1,024 elements | 614.4 | 373.0 | 1.65× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,244.5 | 755.0 | 1.65× faster |
| Arguments: empty like shape | 8 × 3, float64 | 393.1 | 238.3 | 1.65× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,245.0 | 754.5 | 1.65× faster |
| in-place power | 1,024 elements | 773.0 | 467.5 | 1.65× faster |
| Arguments: take clip | 512 × 3, float64 | 2,444.3 | 1,476.0 | 1.66× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,208.5 | 728.0 | 1.66× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,211.0 | 729.5 | 1.66× faster |
| logical or | 1,024 elements | 1,591.5 | 957.4 | 1.66× faster |
| invert | 1,024 elements | 567.9 | 341.6 | 1.66× faster |
| integer operator.subtract | 1,024 elements, int64 | 705.9 | 424.0 | 1.66× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,225.5 | 736.0 | 1.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,154.0 | 15,693.0 | 1.67× faster |
| var | 1,024 elements | 10,044.3 | 6,023.6 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,078.5 | 4,838.0 | 1.67× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,465.0 | 16,414.0 | 1.67× faster |
| negative | 1,024 elements | 571.8 | 340.7 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 23,867.0 | 14,207.0 | 1.68× faster |
| bitwise xor | 1,024 elements | 615.9 | 366.4 | 1.68× faster |
| ndim | 1,024 elements | 180.1 | 106.9 | 1.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,899.5 | 4,684.5 | 1.69× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,580.5 | 937.0 | 1.69× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,229.5 | 728.5 | 1.69× faster |
| Output reuse: clip | 512 × 3, float64 | 2,440.6 | 1,445.7 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 758.5 | 448.9 | 1.69× faster |
| where(condition): 1d | 8 elements | 377.8 | 223.3 | 1.69× faster |
| ndim | 3 elements | 180.5 | 106.6 | 1.69× faster |
| copysign | 3 elements | 396.6 | 234.1 | 1.69× faster |
| copysign | 1,024 elements | 1,258.8 | 742.7 | 1.69× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,004.2 | 591.5 | 1.70× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,753.5 | 2,204.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,024.5 | 600.5 | 1.71× faster |
| indices | 32 × 32 | 3,219.2 | 1,885.5 | 1.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,550.0 | 14,369.0 | 1.71× faster |
| diagonal | 1 × 3 | 611.8 | 358.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,784.5 | 2,798.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,411.0 | 3,746.5 | 1.71× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,751.5 | 2,190.5 | 1.71× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,079.8 | 629.6 | 1.72× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,766.0 | 2,778.0 | 1.72× faster |
| fromiter | 3 elements | 536.4 | 312.5 | 1.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,262.5 | 735.5 | 1.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,228.0 | 715.0 | 1.72× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,349.0 | 784.5 | 1.72× faster |
| zeros | 1,024 elements | 316.3 | 183.8 | 1.72× faster |
| diagonal | 32 × 32 | 612.6 | 355.8 | 1.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,280.5 | 743.5 | 1.72× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,554.5 | 901.5 | 1.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,726.0 | 1,580.5 | 1.72× faster |
| integer operator.negative | 1,024 elements, int64 | 547.5 | 317.4 | 1.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,624.0 | 14,838.0 | 1.73× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,939.0 | 2,277.5 | 1.73× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,018.5 | 588.0 | 1.73× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,003.0 | 2,310.5 | 1.73× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,265.0 | 729.5 | 1.73× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.5 | 720.0 | 1.74× faster |
| array | 3 elements | 321.3 | 184.9 | 1.74× faster |
| Output reuse: take | 8 × 3, float64 | 1,507.6 | 867.2 | 1.74× faster |
| Array method: max | 1,024 elements | 709.0 | 407.4 | 1.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,884.5 | 2,805.5 | 1.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,395.0 | 12,858.5 | 1.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,432.5 | 2,544.5 | 1.74× faster |
| empty like | 3 elements | 281.8 | 161.7 | 1.74× faster |
| arcsinh | 1,024 elements | 17,021.6 | 9,734.5 | 1.75× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,039.0 | 2,308.5 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,018.0 | 581.5 | 1.75× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,993.0 | 2,280.5 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,031.0 | 588.5 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,615.5 | 918.5 | 1.76× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,235.0 | 701.5 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 391.5 | 222.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,211.5 | 1,819.0 | 1.77× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 668.3 | 378.5 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,893.5 | 2,202.5 | 1.77× faster |
| add | 3 elements | 369.7 | 209.1 | 1.77× faster |
| size | 3 elements | 217.0 | 122.6 | 1.77× faster |
| Arguments: tobytes order | 512 × 3, float64 | 927.4 | 523.0 | 1.77× faster |
| Output reuse: stack | 512 × 3, float64 | 6,959.5 | 3,924.7 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,336.5 | 3,572.0 | 1.77× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 421.0 | 237.0 | 1.78× faster |
| fmin | 3 elements | 428.2 | 240.9 | 1.78× faster |
| Arguments: empty like shape | 512 × 3, float64 | 426.5 | 239.9 | 1.78× faster |
| Array method: all | 1,024 elements | 1,228.3 | 690.3 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,160.0 | 2,336.0 | 1.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,115.5 | 14,643.0 | 1.78× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 424.0 | 237.5 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 2,800.0 | 1,563.9 | 1.79× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,031.5 | 576.0 | 1.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,885.5 | 13,330.0 | 1.79× faster |
| fmax | 3 elements | 430.1 | 240.0 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,273.0 | 709.5 | 1.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,040.0 | 2,251.5 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,281.0 | 2,385.5 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,509.0 | 2,512.5 | 1.79× faster |
| subtract | 3 elements | 368.4 | 205.1 | 1.80× faster |
| Array method: min | 1,024 elements | 720.3 | 400.9 | 1.80× faster |
| Output reuse: rint | 8 × 3, float64 | 373.7 | 207.8 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,611.5 | 2,564.0 | 1.80× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 441.9 | 245.5 | 1.80× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 402.0 | 223.0 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,700.5 | 12,037.5 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,667.0 | 10,353.0 | 1.80× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 441.4 | 244.8 | 1.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,961.5 | 12,726.0 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,002.5 | 9,977.0 | 1.80× faster |
| size | 1,024 elements | 220.7 | 122.3 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,191.5 | 2,322.5 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,036.5 | 574.0 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,026.0 | 2,782.0 | 1.81× faster |
| Output reuse: divide | 8 × 3, float64 | 602.4 | 333.1 | 1.81× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,911.0 | 2,162.5 | 1.81× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,892.5 | 2,152.0 | 1.81× faster |
| arcsin | 3 elements | 376.0 | 207.8 | 1.81× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,186.0 | 1,206.0 | 1.81× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,040.5 | 574.0 | 1.81× faster |
| var | 3 elements | 8,437.4 | 4,654.4 | 1.81× faster |
| Arguments: bincount weights | 8 elements | 508.9 | 280.7 | 1.81× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,089.6 | 600.4 | 1.81× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,066.0 | 587.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,645.5 | 2,556.5 | 1.82× faster |
| bincount | 3 elements | 349.5 | 192.3 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,902.5 | 10,397.0 | 1.82× faster |
| fabs | 3 elements | 362.6 | 199.2 | 1.82× faster |
| arctan | 3 elements | 375.2 | 206.1 | 1.82× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 409.0 | 224.5 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,091.0 | 13,218.0 | 1.82× faster |
| Output reuse: radians | 8 × 3, float64 | 399.4 | 219.0 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,443.5 | 2,982.5 | 1.83× faster |
| multiply | 3 elements | 377.5 | 206.8 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,218.5 | 1,763.0 | 1.83× faster |
| expm1 | 3 elements | 378.7 | 207.4 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,779.5 | 1,521.5 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,066.0 | 2,771.0 | 1.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,734.0 | 2,042.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,035.5 | 566.0 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 409.0 | 223.5 | 1.83× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,181.0 | 1,737.3 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,058.5 | 577.0 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,340.5 | 9,993.5 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,007.5 | 11,989.0 | 1.84× faster |
| bitwise not | 1,024 elements | 550.9 | 300.0 | 1.84× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,001.5 | 2,723.5 | 1.84× faster |
| column stack | 1,024 elements | 2,651.6 | 1,442.5 | 1.84× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,202.0 | 2,282.0 | 1.84× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,399.3 | 759.8 | 1.84× faster |
| bitwise invert | 1,024 elements | 550.4 | 298.8 | 1.84× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.5 | 581.0 | 1.84× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,045.5 | 567.0 | 1.84× faster |
| atleast 2d | 1,024 elements | 469.4 | 254.3 | 1.85× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,288.0 | 697.5 | 1.85× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,052.0 | 569.5 | 1.85× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,160.5 | 1,169.5 | 1.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,614.0 | 4,660.0 | 1.85× faster |
| empty | 1,024 elements | 217.6 | 117.4 | 1.85× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,971.7 | 1,063.7 | 1.85× faster |
| atleast 2d | 3 elements | 471.6 | 254.2 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,535.5 | 4,600.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,775.5 | 2,572.5 | 1.86× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,269.0 | 683.5 | 1.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,058.0 | 2,181.5 | 1.86× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,948.0 | 11,795.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,126.0 | 2,215.5 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,362.0 | 11,455.5 | 1.86× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,426.0 | 763.9 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,934.0 | 11,730.5 | 1.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,169.0 | 2,763.5 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,062.5 | 2,170.5 | 1.87× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,064.5 | 568.5 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,787.0 | 2,555.5 | 1.87× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,226.5 | 1,721.5 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,876.5 | 2,067.0 | 1.88× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,042.0 | 2,684.0 | 1.88× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 382.3 | 203.5 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,595.0 | 2,976.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,403.5 | 3,406.0 | 1.88× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,184.0 | 2,757.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,365.5 | 2,321.5 | 1.88× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,163.5 | 1,678.0 | 1.89× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,631.3 | 14,125.4 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,141.0 | 1,666.0 | 1.89× faster |
| Array method: copy | 3 elements | 242.0 | 128.3 | 1.89× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,892.0 | 2,593.5 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,023.5 | 542.0 | 1.89× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,469.7 | 14,011.4 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,014.5 | 537.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,242.5 | 2,243.5 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,025.0 | 541.5 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,324.5 | 699.5 | 1.89× faster |
| fmin.different | 3 elements | 390.5 | 206.1 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,951.0 | 2,613.0 | 1.89× faster |
| squeeze | 1 × 16 × 64 | 283.6 | 149.4 | 1.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,301.0 | 2,265.5 | 1.90× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,106.0 | 582.5 | 1.90× faster |
| log1p | 3 elements | 382.0 | 201.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,060.5 | 4,763.0 | 1.90× faster |
| Array method: flatten | 3 elements | 246.7 | 129.6 | 1.90× faster |
| exp | 3 elements | 376.1 | 197.5 | 1.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,547.5 | 3,433.5 | 1.91× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,160.0 | 1,132.0 | 1.91× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,326.0 | 694.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,317.5 | 2,782.5 | 1.91× faster |
| Output reuse: add | 8 × 3, float64 | 616.5 | 322.3 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,530.0 | 799.5 | 1.91× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,096.0 | 572.5 | 1.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,941.5 | 3,100.0 | 1.92× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,500.2 | 2,346.6 | 1.92× faster |
| log2 | 3 elements | 379.6 | 197.8 | 1.92× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,027.5 | 535.0 | 1.92× faster |
| rint | 3 elements | 360.7 | 187.8 | 1.92× faster |
| log10 | 3 elements | 383.7 | 199.7 | 1.92× faster |
| Output reuse: subtract | 8 × 3, float64 | 614.3 | 319.7 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,141.0 | 4,755.5 | 1.92× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,688.5 | 2,957.5 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,134.0 | 1,628.5 | 1.92× faster |
| sinh | 3 elements | 398.5 | 207.0 | 1.93× faster |
| log | 3 elements | 375.7 | 195.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,941.0 | 2,564.0 | 1.93× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,049.5 | 544.5 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,590.5 | 11,200.0 | 1.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,530.5 | 793.5 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,936.5 | 2,558.5 | 1.93× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,845.0 | 3,028.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,214.0 | 1,665.0 | 1.93× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,589.0 | 11,177.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,445.0 | 2,818.0 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,480.0 | 2,318.5 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,823.5 | 2,495.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,448.5 | 2,299.0 | 1.93× faster |
| array split | 1,024 elements | 5,618.5 | 2,903.1 | 1.94× faster |
| operator.xor | 1,024 elements | 692.3 | 357.4 | 1.94× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,048.0 | 540.5 | 1.94× faster |
| logical xor | 3 elements | 370.1 | 190.8 | 1.94× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,822.8 | 1,968.4 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,269.5 | 2,191.5 | 1.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,344.0 | 2,229.0 | 1.95× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,224.5 | 1,654.5 | 1.95× faster |
| operator.divmod | 3 elements | 926.6 | 475.3 | 1.95× faster |
| Output reuse: ceil | 8 × 3, float64 | 385.5 | 197.7 | 1.95× faster |
| Output reuse: floor | 8 × 3, float64 | 384.6 | 197.1 | 1.95× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 614.5 | 1.95× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,320.5 | 674.0 | 1.96× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,344.5 | 2,215.0 | 1.96× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.5 | 611.5 | 1.96× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,049.0 | 533.5 | 1.97× faster |
| empty like | 1,024 elements | 313.9 | 159.5 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,487.5 | 2,277.5 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,104.5 | 1,574.5 | 1.97× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,990.5 | 2,530.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,952.0 | 2,510.0 | 1.97× faster |
| 3D vector addition | pre-existing rows | 398.7 | 202.0 | 1.97× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 724.1 | 366.8 | 1.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,350.5 | 684.0 | 1.97× faster |
| arcsinh | 3 elements | 404.8 | 205.0 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,637.0 | 2,347.0 | 1.98× faster |
| 3D vector subtraction | pre-existing rows | 396.0 | 200.3 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,413.5 | 11,331.0 | 1.98× faster |
| arctan2 | 3 elements | 402.5 | 203.3 | 1.98× faster |
| logical or | 3 elements | 373.8 | 188.4 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.6 | 201.3 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,067.0 | 1,545.0 | 1.99× faster |
| 2D vector addition | pre-existing rows | 398.5 | 200.6 | 1.99× faster |
| 2D vector subtraction | pre-existing rows | 395.4 | 198.8 | 1.99× faster |
| nvarray | 1,024 elements | 328.5 | 165.1 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,831.0 | 1,422.5 | 1.99× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,333.0 | 1,674.0 | 1.99× faster |
| where(condition): 2d | 8 × 2 | 647.7 | 325.1 | 1.99× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,090.5 | 547.0 | 1.99× faster |
| divide | 3 elements | 356.8 | 178.8 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,232.5 | 617.5 | 2.00× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,392.8 | 2,701.8 | 2.00× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.9 | 199.8 | 2.00× faster |
| degrees | 3 elements | 330.8 | 165.6 | 2.00× faster |
| true divide | 3 elements | 357.2 | 178.7 | 2.00× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,623.0 | 5,812.1 | 2.00× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 730.5 | 365.2 | 2.00× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,069.0 | 24,985.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,641.0 | 818.5 | 2.00× faster |
| Output reuse: multiply | 8 × 3, float64 | 643.1 | 320.5 | 2.01× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,448.0 | 2,712.0 | 2.01× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,088.0 | 541.0 | 2.01× faster |
| rad2deg | 3 elements | 329.1 | 163.5 | 2.01× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,434.5 | 2,202.5 | 2.01× faster |
| where(condition): 1d | 512 elements | 1,457.7 | 722.9 | 2.02× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,190.5 | 590.0 | 2.02× faster |
| absolute | 1,024 elements | 598.5 | 296.6 | 2.02× faster |
| abs | 1,024 elements | 597.5 | 296.1 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,464.5 | 24,970.5 | 2.02× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,203.5 | 1,584.0 | 2.02× faster |
| integer operator.invert | 1,024 elements, int64 | 592.4 | 292.5 | 2.03× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,179.0 | 582.0 | 2.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,673.5 | 2,305.5 | 2.03× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,194.0 | 2,560.0 | 2.03× faster |
| Arguments: interp period | 512 elements | 16,214.2 | 7,991.0 | 2.03× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 735.5 | 362.3 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,453.5 | 2,192.5 | 2.03× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,225.0 | 602.0 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,384.0 | 1,662.5 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,421.0 | 3,641.0 | 2.04× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,008.5 | 1,476.0 | 2.04× faster |
| deg2rad | 3 elements | 330.5 | 162.1 | 2.04× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,474.8 | 2,683.6 | 2.04× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,313.5 | 643.5 | 2.04× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,987.5 | 2,443.0 | 2.04× faster |
| radians | 3 elements | 328.9 | 160.9 | 2.04× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,089.5 | 532.5 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,972.0 | 10,738.5 | 2.05× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,082.1 | 528.5 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,888.0 | 922.0 | 2.05× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,252.5 | 611.5 | 2.05× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.5 | 591.0 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,346.0 | 1,632.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,948.5 | 10,698.0 | 2.05× faster |
| cumprod | 1,024 elements | 5,217.0 | 2,542.4 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,320.0 | 2,591.0 | 2.05× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,207.5 | 587.5 | 2.06× faster |
| prod | 1,024 elements | 2,351.3 | 1,143.1 | 2.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,650.0 | 2,260.5 | 2.06× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,212.0 | 589.0 | 2.06× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,059.0 | 514.0 | 2.06× faster |
| signbit | 3 elements | 365.3 | 177.3 | 2.06× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,076.5 | 1,973.5 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,918.0 | 928.5 | 2.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,697.0 | 3,722.0 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,353.8 | 5,968.7 | 2.07× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,290.0 | 1,588.5 | 2.07× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,029.1 | 1,941.6 | 2.08× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,208.0 | 580.5 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 834.5 | 401.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,036.0 | 1,458.5 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,185.0 | 1,528.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,915.0 | 1,396.0 | 2.09× faster |
| integer divmod | 3 elements, int64 | 931.4 | 445.7 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,235.0 | 1,548.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,036.0 | 1,452.5 | 2.09× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,968.0 | 938.0 | 2.10× faster |
| isnan | 3 elements | 378.3 | 180.3 | 2.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,331.5 | 5,874.5 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,489.0 | 1,661.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,910.0 | 1,384.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,909.5 | 2,810.0 | 2.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,261.0 | 599.5 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,918.0 | 2,338.0 | 2.10× faster |
| Output reuse: concatenate | 8 × 3, float64 | 806.4 | 383.2 | 2.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,284.0 | 610.0 | 2.10× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 969.5 | 460.5 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,043.0 | 8,566.0 | 2.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,913.5 | 2,802.0 | 2.11× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,062.0 | 503.0 | 2.11× faster |
| arccos | 3 elements | 337.3 | 159.5 | 2.11× faster |
| split | 1,024 elements | 6,290.8 | 2,973.4 | 2.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,454.5 | 2,101.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,185.5 | 559.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,227.0 | 578.5 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,716.0 | 1,751.5 | 2.12× faster |
| Output reuse: isfinite | 8 × 3, float64 | 392.5 | 185.0 | 2.12× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,762.0 | 2,243.5 | 2.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,566.5 | 2,150.0 | 2.12× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,926.0 | 1,377.5 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,074.0 | 505.0 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,787.0 | 8,363.5 | 2.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,057.0 | 497.0 | 2.13× faster |
| Output reuse: sign | 8 × 3, float64 | 402.9 | 189.4 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,226.0 | 576.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,758.0 | 2,233.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,748.5 | 819.5 | 2.13× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,192.5 | 558.5 | 2.14× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 930.0 | 435.5 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,242.0 | 581.5 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,774.0 | 3,171.5 | 2.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,060.0 | 1,432.0 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 385.6 | 180.2 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,905.5 | 1,355.0 | 2.14× faster |
| copy | 3 elements | 424.9 | 198.1 | 2.14× faster |
| array split | 3 elements | 4,911.0 | 2,288.5 | 2.15× faster |
| Output reuse: sqrt | 8 × 3, float64 | 373.2 | 173.7 | 2.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,368.5 | 636.0 | 2.15× faster |
| Array method: astype | 3 elements | 308.8 | 143.5 | 2.15× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,271.5 | 590.5 | 2.15× faster |
| arange | 3 elements | 364.4 | 169.2 | 2.15× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,451.6 | 672.8 | 2.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,267.0 | 586.5 | 2.16× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,008.0 | 1,392.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,778.5 | 3,135.5 | 2.16× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,552.0 | 2,103.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,526.5 | 2,087.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,214.0 | 559.0 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,981.5 | 2,293.5 | 2.17× faster |
| integer remainder | 3 elements, int64 | 385.4 | 177.3 | 2.17× faster |
| integer mod | 3 elements, int64 | 385.9 | 177.4 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 710.5 | 326.5 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,162.0 | 1,453.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,642.5 | 1,672.0 | 2.18× faster |
| Output reuse: signbit | 8 × 3, float64 | 380.2 | 174.5 | 2.18× faster |
| Array method: copy | 1,024 elements | 409.4 | 187.9 | 2.18× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,378.5 | 632.5 | 2.18× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,262.5 | 579.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,711.0 | 2,160.5 | 2.18× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,382.5 | 633.5 | 2.18× faster |
| right shift | 3 elements | 362.7 | 165.9 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 859.0 | 392.0 | 2.19× faster |
| tan | 3 elements | 342.5 | 156.2 | 2.19× faster |
| unique: return counts | 512 elements | 12,055.0 | 5,491.4 | 2.20× faster |
| array equal | 1,024 elements | 1,584.4 | 721.7 | 2.20× faster |
| isfinite | 3 elements | 382.8 | 174.2 | 2.20× faster |
| Output reuse: isinf | 8 × 3, float64 | 393.9 | 179.2 | 2.20× faster |
| floor | 3 elements | 339.8 | 154.4 | 2.20× faster |
| bitwise xor | 3 elements | 363.8 | 165.1 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,232.0 | 1,464.5 | 2.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,738.0 | 1,693.5 | 2.21× faster |
| array equiv | 1,024 elements | 1,843.6 | 835.1 | 2.21× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,287.0 | 582.5 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 831.0 | 376.0 | 2.21× faster |
| argmax | 1,024 elements | 1,158.8 | 524.3 | 2.21× faster |
| searchsorted | 1,024 elements | 13,582.8 | 6,141.7 | 2.21× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,170.1 | 1,433.2 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,840.5 | 3,092.5 | 2.21× faster |
| integer power | 3 elements, int64 | 366.3 | 165.5 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 391.3 | 176.7 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 392.0 | 177.0 | 2.21× faster |
| cos | 3 elements | 342.4 | 154.5 | 2.22× faster |
| isinf | 3 elements | 379.5 | 171.2 | 2.22× faster |
| bitwise and | 3 elements | 363.4 | 163.8 | 2.22× faster |
| bitwise or | 3 elements | 364.3 | 164.2 | 2.22× faster |
| sin out | 8 elements | 427.9 | 192.8 | 2.22× faster |
| Output reuse: invert | 8 × 3, int64 | 375.4 | 169.1 | 2.22× faster |
| Output reuse: positive | 8 × 3, float64 | 386.7 | 174.1 | 2.22× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,392.2 | 626.5 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 729.0 | 328.0 | 2.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,870.0 | 2,189.5 | 2.22× faster |
| sqrt out | 8 elements | 367.5 | 164.9 | 2.23× faster |
| integer less equal | 3 elements, int64 | 366.5 | 164.4 | 2.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,718.5 | 770.5 | 2.23× faster |
| integer not equal | 3 elements, int64 | 365.5 | 163.8 | 2.23× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,160.4 | 1,413.8 | 2.24× faster |
| sin | 3 elements | 341.9 | 152.9 | 2.24× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,282.5 | 573.5 | 2.24× faster |
| left shift | 3 elements | 368.2 | 164.6 | 2.24× faster |
| Output reuse: tan | 8 × 3, float64 | 545.4 | 243.8 | 2.24× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,851.0 | 1,721.0 | 2.24× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,936.0 | 2,201.5 | 2.24× faster |
| Output reuse: abs | 8 × 3, float64 | 410.9 | 183.2 | 2.24× faster |
| integer less | 3 elements, int64 | 367.6 | 163.8 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 853.0 | 380.0 | 2.24× faster |
| hypot | 3 elements | 375.9 | 166.9 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,987.5 | 1,770.0 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,267.5 | 562.0 | 2.26× faster |
| integer greater equal | 3 elements, int64 | 367.5 | 162.9 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,938.5 | 7,951.5 | 2.26× faster |
| squared distance | 1,024 elements | 1,600.8 | 709.4 | 2.26× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,881.0 | 2,163.0 | 2.26× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,883.0 | 2,163.5 | 2.26× faster |
| integer greater | 3 elements, int64 | 368.0 | 163.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,914.0 | 2,173.5 | 2.26× faster |
| integer equal | 3 elements, int64 | 367.9 | 162.7 | 2.26× faster |
| Output reuse: right shift | 8 × 3, int64 | 725.5 | 320.3 | 2.27× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,370.0 | 604.5 | 2.27× faster |
| not equal | 3 elements | 376.6 | 165.9 | 2.27× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,930.9 | 2,171.6 | 2.27× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,249.5 | 549.0 | 2.28× faster |
| less equal | 3 elements | 377.5 | 165.8 | 2.28× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,176.8 | 954.9 | 2.28× faster |
| less | 3 elements | 380.3 | 166.7 | 2.28× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,275.5 | 557.0 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,771.5 | 773.5 | 2.29× faster |
| nonzero | 3 elements | 505.0 | 220.4 | 2.29× faster |
| ceil | 3 elements | 338.9 | 147.9 | 2.29× faster |
| Output reuse: fabs | 8 × 3, float64 | 398.0 | 173.5 | 2.29× faster |
| isneginf | 1,024 elements | 1,756.3 | 765.4 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 864.0 | 376.5 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,280.0 | 2,298.0 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,239.0 | 539.0 | 2.30× faster |
| Array protocol: pickle | 3 int64 elements | 4,151.4 | 1,805.6 | 2.30× faster |
| equal | 3 elements | 380.4 | 165.1 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 737.5 | 320.0 | 2.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,979.0 | 2,159.5 | 2.31× faster |
| split | 3 elements | 5,439.8 | 2,358.6 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,141.5 | 7,865.5 | 2.31× faster |
| greater equal | 3 elements | 379.0 | 164.3 | 2.31× faster |
| Output reuse: cos | 8 × 3, float64 | 523.0 | 226.6 | 2.31× faster |
| integer pow | 3 elements, int64 | 382.1 | 165.4 | 2.31× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,462.2 | 1,065.2 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,547.0 | 10,612.5 | 2.31× faster |
| greater | 3 elements | 378.9 | 163.8 | 2.31× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,263.0 | 546.0 | 2.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,417.5 | 610.5 | 2.32× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,358.5 | 585.0 | 2.32× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,907.0 | 2,111.5 | 2.32× faster |
| 3D vector component-wise division | pre-existing rows | 385.7 | 165.7 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,275.0 | 547.5 | 2.33× faster |
| Output reuse: left shift | 8 × 3, int64 | 731.6 | 314.0 | 2.33× faster |
| Output reuse: vecdot | 8 × 3, float64 | 890.2 | 381.6 | 2.33× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 854.0 | 365.9 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,323.5 | 2,279.0 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,150.0 | 11,191.5 | 2.34× faster |
| integer operator.power | 1,024 elements, int64 | 2,382.3 | 1,018.6 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,314.0 | 2,271.5 | 2.34× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,711.5 | 1,158.5 | 2.34× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,740.0 | 2,025.0 | 2.34× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,311.5 | 559.5 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,130.0 | 11,142.0 | 2.35× faster |
| in-place right shift | 1,024 elements | 1,279.0 | 545.0 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,252.0 | 2,237.5 | 2.35× faster |
| Output reuse: round | 8 × 3, float64 | 927.9 | 395.3 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,266.0 | 539.0 | 2.35× faster |
| integer power | 1,024 elements, int64 | 2,354.1 | 999.8 | 2.35× faster |
| logical and | 3 elements | 373.5 | 158.6 | 2.35× faster |
| 2D vector component-wise division | pre-existing rows | 384.9 | 163.4 | 2.36× faster |
| matmul | 1,024 elements | 801.4 | 340.2 | 2.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,617.0 | 1,110.0 | 2.36× faster |
| where | 1,024 elements | 1,703.9 | 722.6 | 2.36× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 643.5 | 272.5 | 2.36× faster |
| transpose | 1 × 3 | 358.1 | 151.6 | 2.36× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 769.0 | 325.5 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 876.5 | 370.0 | 2.37× faster |
| result type | 3 elements | 184.6 | 77.9 | 2.37× faster |
| result type | 1,024 elements | 184.6 | 77.9 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 897.0 | 378.5 | 2.37× faster |
| maximum | 3 elements | 380.7 | 160.6 | 2.37× faster |
| Output reuse: sin | 8 × 3, float64 | 542.8 | 228.9 | 2.37× faster |
| integer pow | 1,024 elements, int64 | 2,374.9 | 1,000.9 | 2.37× faster |
| operator.floordiv | 3 elements | 413.1 | 174.0 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,405.0 | 591.5 | 2.38× faster |
| transpose | 16 × 64 | 359.6 | 151.3 | 2.38× faster |
| integer add | 3 elements, int64 | 362.8 | 152.6 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,366.0 | 2,253.5 | 2.38× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,266.2 | 531.3 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 866.5 | 363.5 | 2.38× faster |
| shape | 3 elements | 203.5 | 85.3 | 2.39× faster |
| minimum | 3 elements | 382.8 | 160.2 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 892.5 | 373.5 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,650.5 | 10,726.0 | 2.39× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,222.5 | 511.0 | 2.39× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,619.5 | 1,512.0 | 2.39× faster |
| Output reuse: hypot | 8 × 3, float64 | 808.9 | 337.8 | 2.39× faster |
| integer subtract | 3 elements, int64 | 362.1 | 151.1 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 899.0 | 375.0 | 2.40× faster |
| Array method: flatten | 1,024 elements | 447.9 | 186.8 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,392.0 | 580.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,415.0 | 589.0 | 2.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,820.5 | 1,170.0 | 2.41× faster |
| integer operator.remainder | 3 elements, int64 | 406.6 | 168.6 | 2.41× faster |
| shape | 1,024 elements | 203.9 | 84.5 | 2.41× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,408.8 | 997.6 | 2.41× faster |
| integer multiply | 3 elements, int64 | 367.2 | 152.0 | 2.42× faster |
| vstack | 1,024 elements | 2,342.0 | 969.4 | 2.42× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 875.2 | 361.8 | 2.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,785.0 | 1,561.0 | 2.42× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,411.5 | 581.5 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,375.5 | 565.5 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,417.0 | 582.0 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,914.5 | 1,195.5 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,307.0 | 536.0 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 654.0 | 268.0 | 2.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,735.0 | 1,528.0 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 947.0 | 387.0 | 2.45× faster |
| Output reuse: tan | 512 × 3, float64 | 11,221.3 | 4,585.2 | 2.45× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,074.2 | 847.1 | 2.45× faster |
| divmod | 3 elements | 941.8 | 384.4 | 2.45× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,369.0 | 558.5 | 2.45× faster |
| Output reuse: take | 512 × 3, float64 | 3,504.7 | 1,427.9 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,987.5 | 9,762.0 | 2.46× faster |
| isscalar | 3 elements | 674.1 | 274.2 | 2.46× faster |
| isscalar | 1,024 elements | 675.6 | 274.7 | 2.46× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,381.0 | 561.5 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,260.0 | 512.0 | 2.46× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,308.0 | 531.5 | 2.46× faster |
| operator.right shift | 3 elements | 401.9 | 163.2 | 2.46× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,287.5 | 2,144.0 | 2.47× faster |
| integer operator.power | 3 elements, int64 | 387.5 | 157.0 | 2.47× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,410.0 | 571.0 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,746.0 | 1,112.0 | 2.47× faster |
| interp.unordered | 3 elements | 792.9 | 320.4 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,960.0 | 3,215.0 | 2.48× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 660.0 | 266.5 | 2.48× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,388.0 | 559.5 | 2.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,249.5 | 503.5 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 933.5 | 376.0 | 2.48× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,331.0 | 536.0 | 2.48× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,364.0 | 549.0 | 2.48× faster |
| copy | 1,024 elements | 647.3 | 260.5 | 2.48× faster |
| integer operator.greater | 3 elements, int64 | 394.5 | 158.7 | 2.49× faster |
| unravel index | 3 elements | 784.9 | 315.7 | 2.49× faster |
| integer positive | 3 elements, int64 | 328.1 | 131.9 | 2.49× faster |
| integer operator.less equal | 3 elements, int64 | 394.3 | 158.5 | 2.49× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,026.0 | 1,216.0 | 2.49× faster |
| integer operator.not equal | 3 elements, int64 | 394.5 | 158.5 | 2.49× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,846.0 | 1,142.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 756.5 | 303.5 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,478.5 | 9,818.5 | 2.49× faster |
| integer operator.equal | 3 elements, int64 | 394.0 | 158.0 | 2.49× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 577.5 | 231.1 | 2.50× faster |
| linspace: dtype=int64 | 512 samples | 7,036.2 | 2,812.4 | 2.50× faster |
| operator.left shift | 3 elements | 404.6 | 161.7 | 2.50× faster |
| operator.xor | 3 elements | 395.1 | 157.7 | 2.51× faster |
| integer operator.bitwise or | 3 elements, int64 | 393.4 | 157.0 | 2.51× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,270.0 | 3,299.5 | 2.51× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,522.5 | 1,804.0 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,242.5 | 495.5 | 2.51× faster |
| integer operator.greater equal | 3 elements, int64 | 395.0 | 157.4 | 2.51× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 745.0 | 296.5 | 2.51× faster |
| integer operator.less | 3 elements, int64 | 399.4 | 158.9 | 2.51× faster |
| integer negative | 3 elements, int64 | 333.6 | 132.7 | 2.51× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,414.5 | 562.5 | 2.51× faster |
| bitwise invert | 3 elements | 330.7 | 131.5 | 2.51× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,499.0 | 1,788.0 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 667.5 | 265.0 | 2.52× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,792.5 | 1,505.5 | 2.52× faster |
| invert | 3 elements | 330.8 | 131.1 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,582.0 | 1,813.0 | 2.53× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 685.0 | 271.0 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 758.5 | 300.0 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,260.5 | 1,683.0 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,522.0 | 9,288.5 | 2.53× faster |
| bitwise not | 3 elements | 331.8 | 131.0 | 2.53× faster |
| positive | 3 elements | 334.6 | 132.0 | 2.53× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,876.0 | 740.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,189.5 | 2,046.0 | 2.54× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,019.5 | 11,429.0 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,866.5 | 1,521.0 | 2.54× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,279.0 | 1,683.0 | 2.54× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,322.5 | 1,699.5 | 2.54× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,312.0 | 1,691.5 | 2.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,222.5 | 479.5 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,661.0 | 9,257.0 | 2.56× faster |
| logical not | 3 elements | 336.4 | 131.6 | 2.56× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 676.5 | 264.5 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,063.0 | 1,196.0 | 2.56× faster |
| sign | 3 elements | 342.5 | 133.6 | 2.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,320.5 | 515.0 | 2.56× faster |
| diff | 1,024 elements | 2,266.5 | 882.4 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,022.5 | 1,175.0 | 2.57× faster |
| interp | 3 elements | 791.1 | 307.4 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,354.5 | 526.0 | 2.58× faster |
| integer abs | 3 elements, int64 | 330.3 | 128.2 | 2.58× faster |
| integer maximum | 3 elements, int64 | 371.7 | 144.1 | 2.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,121.0 | 1,209.0 | 2.58× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,309.0 | 507.0 | 2.58× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 670.5 | 259.5 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,330.0 | 1,673.0 | 2.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,633.0 | 1,403.5 | 2.59× faster |
| integer absolute | 3 elements, int64 | 331.8 | 128.1 | 2.59× faster |
| integer operator.bitwise and | 3 elements, int64 | 406.2 | 156.7 | 2.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,907.5 | 7,677.5 | 2.59× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,715.0 | 2,202.5 | 2.59× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,331.0 | 1,667.5 | 2.60× faster |
| Arguments: tobytes order | 8 × 3, float64 | 391.7 | 150.8 | 2.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,688.5 | 1,419.5 | 2.60× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,158.5 | 1,600.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,278.0 | 2,030.0 | 2.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,387.5 | 1,687.5 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 2,153.0 | 2.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 778.0 | 299.0 | 2.60× faster |
| random.rand | 3 elements | 523.3 | 201.1 | 2.60× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,727.0 | 1,432.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,366.5 | 525.0 | 2.60× faster |
| integer minimum | 3 elements, int64 | 373.2 | 143.3 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,525.5 | 2,121.5 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,704.5 | 1,421.0 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,568.5 | 2,132.5 | 2.61× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,371.5 | 1,669.0 | 2.62× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,397.4 | 10,075.6 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,166.0 | 1,590.0 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,636.0 | 1,387.5 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,043.0 | 1,540.5 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,054.0 | 1,163.5 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,286.5 | 489.5 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,675.5 | 2,156.0 | 2.63× faster |
| reshape | 1,024 elements | 655.7 | 248.9 | 2.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,311.0 | 497.0 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,398.0 | 528.5 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,318.5 | 1,631.0 | 2.65× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,697.0 | 1,394.5 | 2.65× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,035.5 | 10,179.5 | 2.66× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,444.0 | 2,049.0 | 2.66× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,376.5 | 1,645.0 | 2.66× faster |
| sort | 3 elements, non-monotonic | 751.5 | 282.3 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,157.5 | 434.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,364.5 | 511.5 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,676.0 | 2,126.5 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,350.0 | 505.5 | 2.67× faster |
| around.decimals | 3 elements | 2,271.3 | 850.2 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,330.5 | 1,619.5 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,711.5 | 1,385.5 | 2.68× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,339.0 | 1,619.0 | 2.68× faster |
| frombuffer.offset | 3 elements | 479.0 | 178.5 | 2.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,322.5 | 1,610.0 | 2.68× faster |
| integer operator.subtract | 3 elements, int64 | 393.0 | 146.3 | 2.69× faster |
| in-place bitwise or | 1,024 elements | 1,135.5 | 422.0 | 2.69× faster |
| in-place floor divide | 3 elements | 928.5 | 345.0 | 2.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,238.5 | 1,202.0 | 2.69× faster |
| frombuffer.offset | 1,024 elements | 481.0 | 178.0 | 2.70× faster |
| in-place mod | 3 elements | 917.0 | 337.5 | 2.72× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 684.0 | 251.0 | 2.73× faster |
| integer operator.multiply | 3 elements, int64 | 396.9 | 145.6 | 2.73× faster |
| integer operator.add | 3 elements, int64 | 395.2 | 144.9 | 2.73× faster |
| sqrt | 3 elements | 328.3 | 120.1 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,388.0 | 1,604.5 | 2.73× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,292.5 | 472.5 | 2.74× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,308.5 | 478.0 | 2.74× faster |
| round.decimals | 3 elements | 2,343.1 | 854.4 | 2.74× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,166.6 | 1,152.5 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,289.0 | 2,277.5 | 2.76× faster |
| absolute | 3 elements | 343.3 | 124.1 | 2.77× faster |
| sin out | 512 elements | 4,001.3 | 1,446.3 | 2.77× faster |
| abs | 3 elements | 343.4 | 124.1 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,332.5 | 2,287.0 | 2.77× faster |
| integer divide | 3 elements, int64 | 809.5 | 292.3 | 2.77× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,582.5 | 7,068.5 | 2.77× faster |
| tan | 1,024 elements | 8,087.2 | 2,914.9 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,419.0 | 2,312.5 | 2.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,333.5 | 1,560.0 | 2.78× faster |
| 3D vector absolute value | pre-existing rows | 342.7 | 123.2 | 2.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,806.5 | 1,366.5 | 2.79× faster |
| integer operator.positive | 3 elements, int64 | 348.3 | 125.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,390.0 | 1,215.0 | 2.79× faster |
| fliplr | 3 elements | 343.5 | 123.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,418.5 | 2,297.5 | 2.79× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 414.3 | 148.2 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,302.5 | 1,180.5 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,315.0 | 470.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,257.5 | 1,163.5 | 2.80× faster |
| fliplr | 1,024 elements | 348.1 | 124.3 | 2.80× faster |
| 2D vector absolute value | pre-existing rows | 342.5 | 122.3 | 2.80× faster |
| integer operator.invert | 3 elements, int64 | 349.6 | 124.7 | 2.80× faster |
| dot | 1,024 elements | 665.9 | 237.5 | 2.80× faster |
| sin | 1,024 elements | 6,906.4 | 2,462.0 | 2.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,286.5 | 458.0 | 2.81× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,298.0 | 462.0 | 2.81× faster |
| integer true divide | 3 elements, int64 | 821.8 | 292.1 | 2.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,329.0 | 472.0 | 2.82× faster |
| isposinf | 1,024 elements | 2,165.5 | 768.7 | 2.82× faster |
| 2D vector unary plus | pre-existing rows | 353.7 | 125.1 | 2.83× faster |
| 3D vector unary plus | pre-existing rows | 354.4 | 125.3 | 2.83× faster |
| integer operator.negative | 3 elements, int64 | 353.9 | 124.9 | 2.83× faster |
| negative | 3 elements | 344.0 | 121.4 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,336.5 | 471.5 | 2.83× faster |
| Arguments: index range | 512 × 3, float64 | 26,815.8 | 9,455.9 | 2.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,872.5 | 4,533.0 | 2.84× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,353.5 | 476.5 | 2.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,397.0 | 1,195.5 | 2.84× faster |
| column stack | 3 elements | 1,600.7 | 563.2 | 2.84× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,272.0 | 447.5 | 2.84× faster |
| squared length | 1,024 elements | 654.1 | 230.0 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,385.5 | 486.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,339.5 | 469.5 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,373.5 | 481.0 | 2.86× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 696.5 | 243.5 | 2.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,987.0 | 1,390.5 | 2.87× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,496.5 | 521.8 | 2.87× faster |
| flatnonzero | 3 elements | 889.2 | 310.0 | 2.87× faster |
| reshape | 3 elements | 668.0 | 232.8 | 2.87× faster |
| inner | 1,024 elements | 817.6 | 284.9 | 2.87× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,490.5 | 7,488.5 | 2.87× faster |
| diff | 3 elements | 1,651.7 | 575.2 | 2.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,387.0 | 483.0 | 2.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,728.5 | 2,691.0 | 2.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,368.5 | 476.0 | 2.88× faster |
| Output reuse: sin | 512 × 3, float64 | 10,282.9 | 3,571.8 | 2.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,752.0 | 2,692.5 | 2.88× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,404.0 | 5,348.5 | 2.88× faster |
| integer operator.absolute | 3 elements, int64 | 350.4 | 121.6 | 2.88× faster |
| operator.matmul | 1,024 elements | 865.1 | 299.6 | 2.89× faster |
| array equiv | 3 elements | 1,479.9 | 512.3 | 2.89× faster |
| diag | 32 elements | 1,320.3 | 456.2 | 2.89× faster |
| diag | 3 elements | 1,022.4 | 352.7 | 2.90× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,226.7 | 3,175.6 | 2.91× faster |
| Output reuse: cos | 512 × 3, float64 | 10,670.0 | 3,670.7 | 2.91× faster |
| broadcast arrays | 3 elements | 1,053.5 | 362.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,312.0 | 2,168.5 | 2.91× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,617.4 | 4,328.9 | 2.91× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,049.5 | 7,194.0 | 2.93× faster |
| vstack | 3 elements | 1,775.3 | 605.4 | 2.93× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,231.4 | 418.8 | 2.94× faster |
| distance | 1,024 elements | 2,209.9 | 751.4 | 2.94× faster |
| Array protocol: iter | 1,024 int64 elements | 29,184.6 | 9,920.4 | 2.94× faster |
| integer positive | 1,024 elements, int64 | 575.1 | 195.3 | 2.94× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,021.0 | 5,079.5 | 2.96× faster |
| Output reuse: maximum | 8 × 3, float64 | 661.2 | 223.4 | 2.96× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,130.3 | 718.9 | 2.96× faster |
| broadcast arrays | 1,024 elements | 1,074.0 | 362.4 | 2.96× faster |
| linspace: endpoint=False | 512 samples | 4,549.7 | 1,534.9 | 2.96× faster |
| Output reuse: minimum | 8 × 3, float64 | 660.1 | 222.6 | 2.97× faster |
| Output reuse: fmin | 8 × 3, float64 | 647.2 | 217.7 | 2.97× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,913.0 | 1,313.5 | 2.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,882.5 | 4,321.5 | 2.98× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,161.9 | 724.4 | 2.98× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,475.0 | 5,184.5 | 2.98× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,574.0 | 2,201.0 | 2.99× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,006.5 | 2,669.0 | 3.00× faster |
| Array protocol: contains | 1,024 int64 elements | 1,717.5 | 569.9 | 3.01× faster |
| ptp | 1,024 elements | 2,372.5 | 786.3 | 3.02× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,428.8 | 803.8 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,322.0 | 437.5 | 3.02× faster |
| count nonzero | 3 elements | 300.3 | 99.3 | 3.02× faster |
| all | 1,024 elements | 1,917.5 | 633.7 | 3.03× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 759.0 | 250.5 | 3.03× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,890.0 | 1,281.0 | 3.04× faster |
| array equal | 3 elements | 1,229.2 | 404.0 | 3.04× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,202.3 | 722.9 | 3.05× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,948.7 | 639.1 | 3.05× faster |
| argmin | 1,024 elements | 1,160.9 | 380.4 | 3.05× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,321.5 | 433.0 | 3.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,340.5 | 439.0 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,584.0 | 1,500.5 | 3.05× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,347.5 | 441.0 | 3.06× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,344.0 | 439.5 | 3.06× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,488.3 | 486.2 | 3.06× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,852.5 | 4,852.0 | 3.06× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,483.0 | 1,790.6 | 3.06× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,306.5 | 426.5 | 3.06× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 610.6 | 199.1 | 3.07× faster |
| eye | 2 × 2 | 1,020.1 | 331.7 | 3.08× faster |
| Array method: sum | 1,024 elements | 760.4 | 247.2 | 3.08× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 666.6 | 216.7 | 3.08× faster |
| bool | scalar 1,024 | 257.8 | 83.8 | 3.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,869.4 | 607.6 | 3.08× faster |
| Array method: prod | 3 elements | 671.4 | 217.9 | 3.08× faster |
| stack | 1,024 elements | 2,612.9 | 847.9 | 3.08× faster |
| bool | scalar 3 | 258.3 | 83.8 | 3.08× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,894.0 | 1,587.5 | 3.08× faster |
| Output reuse: clip | 8 × 3, float64 | 1,816.4 | 588.6 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,572.0 | 1,481.0 | 3.09× faster |
| integer operator.true divide | 3 elements, int64 | 868.6 | 279.2 | 3.11× faster |
| nanmax | 1,024 elements, finite/NaN | 2,726.6 | 873.9 | 3.12× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,072.9 | 343.5 | 3.12× faster |
| cos | 1,024 elements | 7,620.0 | 2,437.4 | 3.13× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,869.0 | 1,236.0 | 3.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,329.5 | 424.0 | 3.14× faster |
| moveaxis | 1 × 3 | 2,121.7 | 674.7 | 3.14× faster |
| Output reuse: stack | 8 × 3, float64 | 2,215.2 | 704.1 | 3.15× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,098.4 | 983.9 | 3.15× faster |
| 3D vector negation | pre-existing rows | 363.2 | 115.0 | 3.16× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,525.5 | 1,432.0 | 3.16× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,510.0 | 1,426.0 | 3.16× faster |
| 2D vector negation | pre-existing rows | 363.1 | 114.7 | 3.17× faster |
| Arguments: unique equal nan | 512 elements | 10,513.8 | 3,316.8 | 3.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,860.5 | 1,216.5 | 3.17× faster |
| Output reuse: not equal | 8 × 3, float64 | 613.2 | 193.2 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,959.0 | 1,246.0 | 3.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,493.0 | 1,411.5 | 3.18× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,509.5 | 1,413.5 | 3.19× faster |
| integer operator.positive | 1,024 elements, int64 | 597.5 | 187.2 | 3.19× faster |
| Arguments: searchsorted right | 512 elements | 962.5 | 301.4 | 3.19× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,968.6 | 928.6 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,556.0 | 3,923.0 | 3.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,522.5 | 1,407.0 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,929.0 | 3,710.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,675.0 | 1,452.0 | 3.22× faster |
| in-place power | 3 elements | 445.0 | 138.0 | 3.22× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,563.5 | 1,414.5 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,366.0 | 3,832.5 | 3.23× faster |
| in-place bitwise and | 1,024 elements | 1,179.0 | 365.0 | 3.23× faster |
| Output reuse: copysign | 8 × 3, float64 | 635.2 | 196.3 | 3.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,963.5 | 1,532.5 | 3.24× faster |
| moveaxis | 16 × 64 | 2,118.0 | 653.8 | 3.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,554.0 | 1,405.5 | 3.24× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 672.4 | 207.2 | 3.25× faster |
| cumsum | 1,024 elements | 3,804.2 | 1,171.7 | 3.25× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,565.0 | 1,713.0 | 3.25× faster |
| trace | 32 × 32 | 1,012.3 | 311.5 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,879.0 | 3,653.0 | 3.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,587.0 | 1,716.5 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,811.0 | 3,931.5 | 3.26× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,874.5 | 1,188.0 | 3.26× faster |
| in-place bitwise xor | 1,024 elements | 1,143.5 | 350.5 | 3.26× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,391.5 | 1,345.0 | 3.27× faster |
| linspace: dtype=bool | 512 samples | 6,499.0 | 1,988.9 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,621.5 | 1,412.0 | 3.27× faster |
| linspace: dtype=float64 | 512 samples | 5,609.5 | 1,711.2 | 3.28× faster |
| Array method: min | 3 elements | 544.2 | 165.9 | 3.28× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,908.5 | 1,191.0 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,561.0 | 3,521.5 | 3.28× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,898.4 | 578.0 | 3.28× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,146.9 | 2,171.1 | 3.29× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,248.5 | 379.0 | 3.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,490.0 | 3,787.0 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,750.0 | 3,560.0 | 3.30× faster |
| Array method: max | 3 elements | 539.7 | 163.4 | 3.30× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 375.6 | 113.7 | 3.30× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,617.5 | 1,696.0 | 3.31× faster |
| full | 1,024 elements | 990.5 | 297.4 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,808.0 | 3,545.0 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,476.0 | 443.0 | 3.33× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 693.5 | 207.6 | 3.34× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,905.0 | 1,168.0 | 3.34× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,504.5 | 3,440.5 | 3.34× faster |
| Output reuse: positive | 512 × 3, float64 | 1,004.2 | 300.3 | 3.34× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,500.4 | 448.4 | 3.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,419.0 | 423.5 | 3.35× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,136.5 | 339.0 | 3.35× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,543.5 | 1,056.7 | 3.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,631.0 | 1,678.0 | 3.36× faster |
| Output reuse: less equal | 8 × 3, float64 | 640.3 | 190.5 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,367.5 | 3,375.0 | 3.37× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,818.5 | 539.7 | 3.37× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,523.4 | 451.9 | 3.37× faster |
| full like | 1,024 elements | 1,149.0 | 340.6 | 3.37× faster |
| Output reuse: less | 8 × 3, float64 | 642.4 | 190.3 | 3.38× faster |
| Output reuse: greater | 8 × 3, float64 | 640.3 | 189.4 | 3.38× faster |
| Output reuse: equal | 8 × 3, float64 | 646.1 | 191.1 | 3.38× faster |
| trace | 1 × 3 | 990.1 | 292.8 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,350.0 | 3,355.5 | 3.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,323.5 | 391.0 | 3.38× faster |
| in-place left shift | 1,024 elements | 1,167.0 | 344.5 | 3.39× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,939.8 | 867.2 | 3.39× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,982.6 | 878.6 | 3.39× faster |
| Array method: any | 3 elements | 1,103.4 | 324.9 | 3.40× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,463.0 | 1,605.0 | 3.40× faster |
| Output reuse: greater equal | 8 × 3, float64 | 638.7 | 187.5 | 3.41× faster |
| Output reuse: fmax | 8 × 3, float64 | 703.0 | 206.1 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,928.0 | 3,203.5 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,042.5 | 3,232.5 | 3.42× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,479.5 | 432.5 | 3.42× faster |
| take | 3 elements | 851.5 | 248.8 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,912.0 | 3,472.0 | 3.43× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,532.5 | 446.3 | 3.43× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,741.3 | 1,089.0 | 3.44× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,176.5 | 342.0 | 3.44× faster |
| nanmin | 1,024 elements, finite/NaN | 2,761.1 | 801.2 | 3.45× faster |
| where(condition): 2d | 512 × 2 | 5,470.6 | 1,586.0 | 3.45× faster |
| Output reuse: argmax | 8 × 3, float64 | 902.4 | 261.6 | 3.45× faster |
| Output reuse: argmin | 8 × 3, float64 | 899.1 | 260.6 | 3.45× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,230.5 | 356.5 | 3.45× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,486.5 | 1,589.5 | 3.45× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,559.7 | 1,030.8 | 3.45× faster |
| eye | 32 × 32 | 1,459.7 | 422.4 | 3.46× faster |
| rollaxis | 1 × 3 | 607.2 | 175.7 | 3.46× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,596.5 | 3,922.5 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,756.0 | 3,387.0 | 3.47× faster |
| ix  | 1,024 elements | 1,871.3 | 537.6 | 3.48× faster |
| rollaxis | 16 × 64 | 611.0 | 175.2 | 3.49× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,514.2 | 720.1 | 3.49× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,890.2 | 541.1 | 3.49× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,567.0 | 1,298.5 | 3.52× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,420.0 | 1,825.0 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,239.0 | 3,187.5 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,974.5 | 3,105.5 | 3.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,313.0 | 1,785.5 | 3.54× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,390.7 | 676.1 | 3.54× faster |
| int64 | scalar 1,024 | 290.5 | 82.1 | 3.54× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,634.5 | 3,851.5 | 3.54× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,277.5 | 360.5 | 3.54× faster |
| Arguments: index range | 8 × 3, float64 | 2,179.2 | 613.2 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,468.5 | 1,256.5 | 3.56× faster |
| int64 | scalar 3 | 291.1 | 81.7 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,903.0 | 3,901.0 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,618.0 | 3,817.0 | 3.57× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 780.7 | 218.6 | 3.57× faster |
| intp | scalar 1,024 | 293.2 | 81.9 | 3.58× faster |
| cross | 1,024 × 3 | 23,035.0 | 6,414.9 | 3.59× faster |
| hstack | 1,024 elements | 1,909.4 | 531.4 | 3.59× faster |
| intp | scalar 3 | 293.0 | 81.5 | 3.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,529.0 | 1,255.0 | 3.61× faster |
| ix  | 3 elements | 1,879.1 | 520.6 | 3.61× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,311.3 | 1,748.2 | 3.61× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,289.0 | 357.0 | 3.61× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,255.0 | 6,964.3 | 3.63× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,176.9 | 873.7 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,774.0 | 1,034.5 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,744.5 | 3,489.5 | 3.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,476.0 | 1,225.5 | 3.65× faster |
| stack | 3 elements | 1,844.9 | 505.0 | 3.65× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 805.4 | 220.3 | 3.66× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,095.5 | 570.5 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,956.0 | 2,979.5 | 3.68× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 799.0 | 216.9 | 3.68× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 791.4 | 214.1 | 3.70× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,917.5 | 518.2 | 3.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,874.0 | 1,044.0 | 3.71× faster |
| linspace: retstep=True | 512 samples | 5,306.5 | 1,428.3 | 3.72× faster |
| ravel multi index | 3 elements | 977.2 | 262.3 | 3.73× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 827.7 | 221.8 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,865.5 | 2,907.0 | 3.74× faster |
| full | 3 elements | 698.1 | 186.7 | 3.74× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 840.8 | 224.6 | 3.74× faster |
| rad2deg | 1,024 elements | 1,728.6 | 460.4 | 3.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 841.4 | 223.8 | 3.76× faster |
| Output reuse: sum | 512 × 3, float64 | 8,764.4 | 2,330.4 | 3.76× faster |
| expand dims | 3 elements | 1,281.6 | 340.7 | 3.76× faster |
| degrees | 1,024 elements | 1,732.1 | 460.1 | 3.76× faster |
| 2D vector addition | indexed row, tuple as right operand | 830.2 | 220.5 | 3.77× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,173.0 | 3,482.0 | 3.78× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 840.3 | 221.3 | 3.80× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,044.0 | 1,064.0 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,188.0 | 312.5 | 3.80× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 833.4 | 219.0 | 3.81× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,981.5 | 1,309.0 | 3.81× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 856.8 | 224.9 | 3.81× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 840.3 | 220.3 | 3.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,957.0 | 3,395.0 | 3.82× faster |
| 2D vector addition | indexed row, tuple as left operand | 861.3 | 225.1 | 3.83× faster |
| 3D vector addition | indexed row, tuple as right operand | 840.9 | 219.7 | 3.83× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,000.5 | 3,384.5 | 3.84× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,796.0 | 988.0 | 3.84× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,917.0 | 1,279.5 | 3.84× faster |
| argwhere | 1,024 elements | 5,256.4 | 1,365.2 | 3.85× faster |
| expand dims | 1,024 elements | 1,309.2 | 339.8 | 3.85× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,745.5 | 1,750.5 | 3.85× faster |
| 3D vector addition | indexed row, tuple as left operand | 869.0 | 224.9 | 3.86× faster |
| Arguments: searchsorted right | 8 elements | 939.1 | 242.8 | 3.87× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,548.0 | 1,434.0 | 3.87× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,080.5 | 1,054.0 | 3.87× faster |
| identity | 2 × 2 | 1,379.1 | 353.7 | 3.90× faster |
| Array protocol: iter | 3 int64 elements | 582.1 | 149.2 | 3.90× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,507.0 | 386.0 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,639.0 | 1,444.0 | 3.91× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,198.0 | 562.5 | 3.91× faster |
| clip | 1,024 elements | 2,268.3 | 579.2 | 3.92× faster |
| outer | 1,024 elements | 12,182.0 | 3,102.5 | 3.93× faster |
| amax | 1,024 elements | 1,394.6 | 354.9 | 3.93× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,098.5 | 534.0 | 3.93× faster |
| broadcast shapes | 1,024 elements | 1,089.3 | 276.5 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,096.5 | 1,293.5 | 3.94× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,605.7 | 406.8 | 3.95× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,083.0 | 526.0 | 3.96× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,848.5 | 1,472.5 | 3.97× faster |
| broadcast shapes | 3 elements | 1,096.2 | 275.9 | 3.97× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,960.0 | 1,246.0 | 3.98× faster |
| full like | 3 elements | 838.5 | 210.3 | 3.99× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,185.0 | 548.0 | 3.99× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,404.5 | 603.0 | 3.99× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,465.5 | 617.5 | 3.99× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,008.6 | 3,255.9 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,348.0 | 585.5 | 4.01× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 870.1 | 216.4 | 4.02× faster |
| amin | 1,024 elements | 1,400.3 | 348.2 | 4.02× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,463.7 | 2,352.8 | 4.02× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,476.9 | 2,346.4 | 4.04× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,517.5 | 623.0 | 4.04× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,247.5 | 555.5 | 4.05× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,400.0 | 1,580.5 | 4.05× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,126.0 | 525.0 | 4.05× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,151.2 | 530.5 | 4.06× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,574.5 | 634.0 | 4.06× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,248.5 | 552.5 | 4.07× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,273.0 | 558.5 | 4.07× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,762.5 | 1,414.0 | 4.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,203.0 | 537.0 | 4.10× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,676.3 | 408.3 | 4.11× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,304.5 | 317.5 | 4.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,310.5 | 562.0 | 4.11× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,330.0 | 566.0 | 4.12× faster |
| positive | 1,024 elements | 802.2 | 194.8 | 4.12× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,357.0 | 571.5 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,407.5 | 581.5 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,439.5 | 589.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,371.5 | 571.0 | 4.15× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,830.1 | 440.5 | 4.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,396.0 | 575.0 | 4.17× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,611.9 | 2,066.1 | 4.17× faster |
| meshgrid | two 32-element vectors | 11,656.2 | 2,791.9 | 4.18× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,354.0 | 560.5 | 4.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,904.9 | 691.6 | 4.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,308.5 | 549.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,512.5 | 597.5 | 4.21× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,296.5 | 546.0 | 4.21× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,388.0 | 567.5 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,451.5 | 581.5 | 4.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,486.5 | 589.5 | 4.22× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,379.0 | 564.0 | 4.22× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,333.0 | 316.0 | 4.22× faster |
| matmul | 3 elements | 718.7 | 170.3 | 4.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,466.0 | 584.0 | 4.22× faster |
| identity | 32 × 32 | 1,873.3 | 443.5 | 4.22× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,515.0 | 594.0 | 4.23× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,424.0 | 571.5 | 4.24× faster |
| Array method: any | 1,024 elements | 1,379.2 | 325.1 | 4.24× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,267.0 | 534.0 | 4.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,191.0 | 515.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,456.0 | 574.5 | 4.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,360.0 | 552.0 | 4.28× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,263.0 | 528.5 | 4.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,961.0 | 1,391.5 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,422.5 | 565.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,533.5 | 1,287.0 | 4.30× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,122.5 | 493.5 | 4.30× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,226.0 | 284.3 | 4.31× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,489.5 | 577.0 | 4.31× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,415.5 | 559.5 | 4.32× faster |
| repeat | 3 elements | 858.5 | 198.8 | 4.32× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,360.6 | 1,936.0 | 4.32× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,435.0 | 562.5 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,257.0 | 521.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,314.0 | 533.5 | 4.34× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,319.0 | 534.5 | 4.34× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,434.0 | 560.5 | 4.34× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,428.6 | 1,710.4 | 4.34× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,702.6 | 392.0 | 4.34× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,281.5 | 524.5 | 4.35× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,424.7 | 786.6 | 4.35× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,208.0 | 506.5 | 4.36× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,225.1 | 280.9 | 4.36× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,273.0 | 521.0 | 4.36× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,577.0 | 1,048.0 | 4.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,206.0 | 505.0 | 4.37× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,818.9 | 416.1 | 4.37× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,481.5 | 1,025.0 | 4.37× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,265.5 | 1,202.5 | 4.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,252.0 | 513.0 | 4.39× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,647.0 | 1,286.0 | 4.39× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,306.0 | 524.0 | 4.40× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,941.0 | 6,565.5 | 4.41× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 1,291.5 | 4.41× faster |
| linalg.det | 32 × 32 | 9,426.8 | 2,133.0 | 4.42× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,306.0 | 521.5 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,105.0 | 476.0 | 4.42× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,313.4 | 749.1 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,301.5 | 1,198.5 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,611.0 | 589.5 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,530.5 | 570.5 | 4.44× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,262.0 | 284.5 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,428.5 | 547.0 | 4.44× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,874.0 | 6,493.0 | 4.45× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,200.0 | 494.5 | 4.45× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,257.0 | 282.5 | 4.45× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,233.1 | 277.1 | 4.45× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,430.0 | 546.0 | 4.45× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,390.5 | 537.0 | 4.45× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,424.5 | 543.0 | 4.47× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,236.0 | 500.5 | 4.47× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,496.5 | 558.0 | 4.47× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,437.0 | 1,215.0 | 4.47× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,607.5 | 582.5 | 4.48× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,491.0 | 556.0 | 4.48× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,335.5 | 521.0 | 4.48× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,042.2 | 1,124.8 | 4.48× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,376.5 | 530.0 | 4.48× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,029.2 | 1,121.1 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,623.5 | 1,252.0 | 4.49× faster |
| determinant | 32 × 32 | 9,461.1 | 2,103.3 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,360.5 | 524.0 | 4.50× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 654.2 | 145.2 | 4.51× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,463.0 | 546.5 | 4.51× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,454.0 | 544.5 | 4.51× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,438.0 | 540.5 | 4.51× faster |
| 2D vector subtraction | existing row, tuple as left operand | 671.1 | 148.7 | 4.51× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 673.7 | 149.1 | 4.52× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,256.5 | 499.0 | 4.52× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,565.5 | 567.0 | 4.52× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,858.8 | 631.3 | 4.53× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,137.0 | 471.5 | 4.53× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,843.8 | 627.2 | 4.53× faster |
| ravel multi index | 1,024 elements | 5,745.3 | 1,265.6 | 4.54× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,446.0 | 537.0 | 4.55× faster |
| vecdot | 3 elements | 715.5 | 156.9 | 4.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,413.5 | 529.0 | 4.56× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 882.0 | 193.0 | 4.57× faster |
| 2D vector addition | existing row, tuple as left operand | 686.5 | 150.1 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,559.0 | 559.5 | 4.57× faster |
| Output reuse: radians | 512 × 3, float64 | 2,407.2 | 526.1 | 4.58× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,312.5 | 1,159.5 | 4.58× faster |
| Output reuse: std | 512 × 3, float64 | 28,926.3 | 6,312.5 | 4.58× faster |
| ones | 1,024 elements | 1,160.3 | 253.2 | 4.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,325.0 | 507.0 | 4.59× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,153.5 | 469.5 | 4.59× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,311.5 | 503.5 | 4.59× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 938.0 | 204.0 | 4.60× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,928.0 | 2,154.6 | 4.61× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,431.5 | 527.5 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,344.0 | 1,158.5 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,551.0 | 1,203.0 | 4.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,454.5 | 1,398.5 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,246.0 | 1,136.5 | 4.62× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,447.7 | 530.2 | 4.62× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,461.5 | 533.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,496.0 | 1,189.5 | 4.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,522.0 | 1,193.0 | 4.63× faster |
| 2D vector subtraction | existing row, tuple as right operand | 669.2 | 144.5 | 4.63× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,385.5 | 515.0 | 4.63× faster |
| where | 3 elements | 792.8 | 171.1 | 4.63× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,408.0 | 519.5 | 4.64× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,174.0 | 469.0 | 4.64× faster |
| ones like | 1,024 elements | 1,372.2 | 296.0 | 4.64× faster |
| 2D vector addition | existing row, tuple as right operand | 673.4 | 145.2 | 4.64× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,506.0 | 539.5 | 4.65× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,515.5 | 541.5 | 4.65× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,535.0 | 1,189.5 | 4.65× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,298.0 | 493.5 | 4.66× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,442.0 | 524.0 | 4.66× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,632.5 | 564.5 | 4.66× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,296.0 | 492.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,585.0 | 553.5 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,564.5 | 549.0 | 4.67× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 687.8 | 147.2 | 4.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,995.5 | 1,069.0 | 4.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,948.5 | 630.5 | 4.68× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,436.5 | 519.5 | 4.69× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 658.4 | 140.3 | 4.69× faster |
| broadcast to | 3 elements | 2,194.5 | 467.6 | 4.69× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 707.4 | 150.6 | 4.70× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,376.5 | 718.4 | 4.70× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,571.0 | 547.0 | 4.70× faster |
| 3D vector subtraction | existing row, tuple as left operand | 703.8 | 149.7 | 4.70× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,221.5 | 471.5 | 4.71× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,501.7 | 530.7 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,402.0 | 509.5 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,336.5 | 495.5 | 4.72× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,444.0 | 518.0 | 4.72× faster |
| fabs | 1,024 elements | 1,770.2 | 375.1 | 4.72× faster |
| broadcast to | 1,024 elements | 2,210.9 | 467.7 | 4.73× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,520.0 | 533.0 | 4.73× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,338.5 | 494.5 | 4.73× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,192.0 | 463.5 | 4.73× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,261.6 | 266.5 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,584.0 | 1,176.5 | 4.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,449.5 | 516.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,342.0 | 493.0 | 4.75× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,413.5 | 507.5 | 4.76× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,437.0 | 512.0 | 4.76× faster |
| Output reuse: mean | 512 × 3, float64 | 11,260.1 | 2,363.5 | 4.76× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,474.0 | 519.0 | 4.77× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,842.5 | 5,210.0 | 4.77× faster |
| 3D vector addition | existing row, tuple as left operand | 721.2 | 151.1 | 4.77× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 953.0 | 199.6 | 4.77× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,960.5 | 1,038.5 | 4.78× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,145.5 | 239.5 | 4.78× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,249.0 | 470.0 | 4.79× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,474.5 | 517.0 | 4.79× faster |
| unique: return index | 512 elements | 14,583.7 | 3,043.5 | 4.79× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,514.0 | 524.0 | 4.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,312.5 | 482.0 | 4.80× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,755.6 | 782.4 | 4.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,315.5 | 481.5 | 4.81× faster |
| Arguments: std correction | 512 × 3, float64 | 29,151.7 | 6,057.4 | 4.81× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,469.0 | 512.5 | 4.82× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,483.5 | 515.5 | 4.82× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 980.5 | 203.5 | 4.82× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,454.0 | 508.5 | 4.83× faster |
| 3D vector addition | existing row, tuple as right operand | 706.8 | 146.3 | 4.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 701.5 | 145.2 | 4.83× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 708.1 | 146.5 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,410.0 | 498.5 | 4.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,004.5 | 1,035.0 | 4.84× faster |
| 3D vector subtraction | existing row, tuple as right operand | 703.1 | 145.3 | 4.84× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,521.5 | 521.0 | 4.84× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,561.5 | 529.0 | 4.84× faster |
| Output reuse: var | 512 × 3, float64 | 27,820.4 | 5,745.3 | 4.84× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,421.8 | 6,070.9 | 4.85× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,503.4 | 6,075.1 | 4.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,295.0 | 471.0 | 4.87× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,975.5 | 610.5 | 4.87× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,457.5 | 1,119.5 | 4.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,408.5 | 494.0 | 4.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,369.5 | 485.5 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,602.0 | 533.0 | 4.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,458.5 | 503.5 | 4.88× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 693.6 | 141.7 | 4.89× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,358.5 | 481.0 | 4.90× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,148.5 | 234.0 | 4.91× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,774.6 | 565.2 | 4.91× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,451.7 | 701.5 | 4.92× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 992.0 | 200.5 | 4.95× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,145.5 | 1,039.0 | 4.95× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,151.5 | 232.5 | 4.95× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,499.0 | 504.5 | 4.95× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,472.5 | 498.5 | 4.96× faster |
| deg2rad | 1,024 elements | 1,732.8 | 349.1 | 4.96× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,181.0 | 237.0 | 4.98× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,228.5 | 246.5 | 4.98× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,451.0 | 491.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,491.5 | 498.5 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,143.0 | 228.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,583.0 | 516.0 | 5.01× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,735.0 | 943.5 | 5.02× faster |
| radians | 1,024 elements | 1,747.2 | 348.1 | 5.02× faster |
| integer operator.matmul | 3 elements, int64 | 718.1 | 143.0 | 5.02× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,458.5 | 489.0 | 5.03× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,172.0 | 233.0 | 5.03× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.5 | 179.0 | 5.03× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,648.5 | 526.0 | 5.04× faster |
| Array method: sum | 3 elements | 534.4 | 106.1 | 5.04× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,467.0 | 489.5 | 5.04× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,178.0 | 233.5 | 5.04× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,864.5 | 962.0 | 5.06× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,265.2 | 1,827.8 | 5.07× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 908.0 | 179.0 | 5.07× faster |
| Array method: mean | 1,024 elements | 2,270.3 | 447.2 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,496.5 | 489.5 | 5.10× faster |
| searchsorted | 3 elements | 867.6 | 170.1 | 5.10× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,153.5 | 226.0 | 5.10× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,365.0 | 463.0 | 5.11× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 489.0 | 5.11× faster |
| Arguments: var correction | 512 × 3, float64 | 28,281.9 | 5,520.4 | 5.12× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,256.0 | 245.0 | 5.13× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,684.6 | 5,577.9 | 5.14× faster |
| interp.unordered | 1,024 elements | 61,859.9 | 12,004.7 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,537.0 | 491.5 | 5.16× faster |
| Array protocol: repr | 1,024 int64 elements | 30,287.7 | 5,862.3 | 5.17× faster |
| outer | 3 elements | 1,804.8 | 348.8 | 5.17× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,459.2 | 5,495.1 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,976.0 | 956.5 | 5.20× faster |
| in-place right shift | 3 elements | 902.5 | 173.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,654.5 | 890.0 | 5.23× faster |
| zeros like: dtype=bool | 8 elements | 1,127.5 | 215.3 | 5.24× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,194.5 | 228.0 | 5.24× faster |
| zeros like: dtype=bool | 512 elements | 1,168.1 | 222.1 | 5.26× faster |
| zeros like: dtype=int | 8 elements | 1,114.0 | 211.8 | 5.26× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,185.5 | 4,529.5 | 5.34× faster |
| Array method: all | 3 elements | 960.8 | 179.7 | 5.35× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,453.0 | 458.5 | 5.35× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,957.9 | 735.4 | 5.38× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,697.3 | 500.4 | 5.39× faster |
| operator.matmul | 3 elements | 791.7 | 146.7 | 5.40× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,395.5 | 443.2 | 5.41× faster |
| Arguments: interp period | 8 elements | 9,021.1 | 1,663.6 | 5.42× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,455.2 | 1,558.3 | 5.43× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,497.5 | 460.0 | 5.43× faster |
| zeros like: dtype=float | 8 elements | 1,132.1 | 208.5 | 5.43× faster |
| linspace | 1,024 elements | 5,428.7 | 997.6 | 5.44× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,333.4 | 974.0 | 5.48× faster |
| in-place bitwise or | 3 elements | 894.0 | 163.0 | 5.48× faster |
| meshgrid | two 3-element vectors | 10,369.2 | 1,879.2 | 5.52× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,347.0 | 425.0 | 5.52× faster |
| around | 3 elements | 965.2 | 173.7 | 5.56× faster |
| zeros like: dtype=int | 512 elements | 1,329.9 | 237.7 | 5.59× faster |
| array | 1,024 elements | 30,124.6 | 5,372.5 | 5.61× faster |
| zeros like: dtype=float | 512 elements | 1,324.8 | 236.0 | 5.61× faster |
| in-place bitwise and | 3 elements | 880.0 | 156.0 | 5.64× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,838.7 | 502.1 | 5.65× faster |
| argsort | 3 elements, non-monotonic | 1,146.4 | 202.6 | 5.66× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,511.5 | 442.5 | 5.68× faster |
| interp.periodic | 3 elements | 8,914.5 | 1,550.0 | 5.75× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,080.4 | 11,577.9 | 5.79× faster |
| argmin | 3 elements | 959.6 | 165.6 | 5.79× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,003.4 | 857.4 | 5.84× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,361.5 | 403.5 | 5.85× faster |
| isclose | 1,024 elements | 16,699.5 | 2,819.0 | 5.92× faster |
| sum | 1,024 elements | 1,530.1 | 256.6 | 5.96× faster |
| std | 1,024 elements | 10,673.3 | 1,773.5 | 6.02× faster |
| argmax | 3 elements | 939.6 | 155.2 | 6.05× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 70,354.7 | 11,538.3 | 6.10× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,738.0 | 611.0 | 6.12× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,165.6 | 351.8 | 6.16× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,460.4 | 399.0 | 6.17× faster |
| in-place left shift | 3 elements | 897.0 | 144.0 | 6.23× faster |
| in-place bitwise xor | 3 elements | 869.0 | 139.5 | 6.23× faster |
| 2D vector cross product | pre-existing rows | 452.7 | 72.6 | 6.24× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,206.5 | 353.5 | 6.24× faster |
| inner | 3 elements | 745.3 | 118.8 | 6.27× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,352.9 | 9,779.4 | 6.27× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,606.0 | 571.5 | 6.31× faster |
| ptp | 3 elements | 1,962.9 | 308.1 | 6.37× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,810.6 | 1,999.7 | 6.41× faster |
| hstack | 3 elements | 1,210.6 | 188.5 | 6.42× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,785.6 | 3,524.8 | 6.46× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,056.4 | 936.4 | 6.47× faster |
| ones like | 3 elements | 1,059.0 | 163.4 | 6.48× faster |
| tile | 1,024 elements | 2,817.5 | 428.4 | 6.58× faster |
| Array method: mean | 3 elements | 1,938.2 | 294.3 | 6.59× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,623.3 | 9,655.8 | 6.59× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,153.8 | 629.7 | 6.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,788.5 | 568.0 | 6.67× faster |
| Output reuse: all | 512 × 3, float64 | 8,319.7 | 1,234.5 | 6.74× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,855.2 | 272.4 | 6.81× faster |
| nansum | 1,024 elements, finite/NaN | 6,861.9 | 1,007.0 | 6.81× faster |
| Output reuse: sum | 8 × 3, float64 | 1,851.9 | 266.6 | 6.95× faster |
| random.uniform | 3 elements | 1,673.8 | 240.9 | 6.95× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,238.1 | 608.8 | 6.96× faster |
| allclose | 1,024 elements | 18,384.6 | 2,630.4 | 6.99× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,746.5 | 249.3 | 7.01× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,290.0 | 326.0 | 7.02× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,645.1 | 5,216.2 | 7.03× faster |
| round | 3 elements | 895.9 | 127.2 | 7.04× faster |
| zeros like | 1,024 elements | 1,272.2 | 179.8 | 7.08× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,176.2 | 588.7 | 7.09× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,732.2 | 243.7 | 7.11× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,758.7 | 247.1 | 7.12× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,268.0 | 177.9 | 7.13× faster |
| linspace: dtype=int64 | 8 samples | 5,759.6 | 805.2 | 7.15× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,462.7 | 203.5 | 7.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,425.0 | 336.5 | 7.21× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,122.2 | 569.2 | 7.24× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,444.0 | 337.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,310.0 | 318.0 | 7.26× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,582.0 | 353.5 | 7.30× faster |
| cumsum | 3 elements | 1,347.5 | 184.4 | 7.31× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,887.1 | 2,711.2 | 7.34× faster |
| clip | 3 elements | 1,702.5 | 231.9 | 7.34× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,988.0 | 406.5 | 7.35× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,556.0 | 4,015.0 | 7.36× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,258.0 | 304.5 | 7.42× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,277.0 | 305.0 | 7.47× faster |
| diagflat | 32 elements | 4,005.3 | 535.8 | 7.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,528.0 | 1,542.0 | 7.48× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.5 | 334.0 | 7.49× faster |
| indices | 2 × 2 | 2,319.9 | 308.1 | 7.53× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,512.5 | 2,057.5 | 7.54× faster |
| Output reuse: prod | 8 × 3, float64 | 1,812.0 | 239.8 | 7.56× faster |
| Output reuse: amin | 8 × 3, float64 | 2,037.2 | 266.7 | 7.64× faster |
| isneginf | 3 elements | 1,285.5 | 167.2 | 7.69× faster |
| Output reuse: all | 8 × 3, float64 | 1,856.9 | 240.8 | 7.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,472.0 | 320.0 | 7.73× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,369.0 | 304.0 | 7.79× faster |
| Output reuse: amax | 8 × 3, float64 | 2,051.1 | 263.2 | 7.79× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,474.0 | 316.0 | 7.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,131.0 | 1,925.0 | 7.86× faster |
| mean | 1,024 elements | 2,573.8 | 327.0 | 7.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,379.0 | 299.5 | 7.94× faster |
| dot | 3 elements | 535.1 | 67.1 | 7.97× faster |
| 2D vector dot product | pre-existing rows | 536.7 | 67.3 | 7.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,330.0 | 292.0 | 7.98× faster |
| ones | 3 elements | 853.2 | 106.9 | 7.98× faster |
| any | 3 elements | 1,709.5 | 213.7 | 8.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,874.1 | 3,983.3 | 8.00× faster |
| Arguments: unique options | 512 elements | 30,908.1 | 3,839.5 | 8.05× faster |
| prod | 3 elements | 1,257.2 | 154.8 | 8.12× faster |
| 3D vector dot product | pre-existing rows | 550.7 | 67.8 | 8.12× faster |
| Output reuse: any | 8 × 3, float64 | 1,892.1 | 232.5 | 8.14× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,288.5 | 3,339.5 | 8.17× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,428.7 | 174.3 | 8.20× faster |
| diagflat | 3 elements | 3,594.7 | 437.3 | 8.22× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,866.5 | 591.4 | 8.23× faster |
| Output reuse: amin | 512 × 3, float64 | 18,744.0 | 2,257.2 | 8.30× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,769.3 | 212.6 | 8.32× faster |
| unique: return index | 8 elements | 4,584.6 | 550.2 | 8.33× faster |
| zeros like | 3 elements | 982.0 | 117.3 | 8.37× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,953.0 | 2,370.6 | 8.42× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,855.9 | 576.9 | 8.42× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,442.5 | 286.0 | 8.54× faster |
| linalg.det | 3 × 3 | 2,275.4 | 263.5 | 8.64× faster |
| Output reuse: amax | 512 × 3, float64 | 18,735.3 | 2,159.5 | 8.68× faster |
| squared length | 3 elements | 579.2 | 66.5 | 8.71× faster |
| 2D vector squared length | pre-existing rows | 582.2 | 66.8 | 8.72× faster |
| determinant | 3 × 3 | 2,306.2 | 263.8 | 8.74× faster |
| 3D vector squared length | pre-existing rows | 580.6 | 66.3 | 8.76× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,963.8 | 566.4 | 8.76× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,592.5 | 180.1 | 8.84× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,634.1 | 2,306.6 | 8.95× faster |
| cumprod | 3 elements | 1,222.1 | 136.3 | 8.97× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,846.4 | 2,189.9 | 9.06× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,709.0 | 187.0 | 9.14× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,831.1 | 528.4 | 9.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,197.9 | 2,197.6 | 9.19× faster |
| isposinf | 3 elements | 1,566.9 | 169.1 | 9.27× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,604.3 | 171.2 | 9.37× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,875.5 | 196.2 | 9.56× faster |
| linspace: dtype=bool | 8 samples | 5,358.5 | 558.7 | 9.59× faster |
| linspace: dtype=float64 | 8 samples | 4,853.7 | 502.9 | 9.65× faster |
| Output reuse: prod | 512 × 3, float64 | 8,533.1 | 881.9 | 9.68× faster |
| any | 1,024 elements | 2,110.5 | 213.6 | 9.88× faster |
| Output reuse: any | 512 × 3, float64 | 7,486.6 | 753.4 | 9.94× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,962.6 | 898.2 | 9.98× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,208.5 | 1,519.5 | 10.01× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,208.0 | 1,511.5 | 10.06× faster |
| linspace: endpoint=False | 8 samples | 3,835.3 | 378.2 | 10.14× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,688.1 | 345.1 | 10.69× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,704.7 | 346.4 | 10.69× faster |
| amax | 3 elements | 1,239.8 | 115.1 | 10.77× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,932.9 | 271.2 | 10.81× faster |
| amin | 3 elements | 1,245.3 | 114.9 | 10.84× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,085.3 | 191.9 | 10.87× faster |
| sum | 3 elements | 1,255.6 | 115.5 | 10.87× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,956.8 | 269.0 | 10.99× faster |
| unravel index | 1,024 elements | 15,416.6 | 1,374.4 | 11.22× faster |
| linspace: retstep=True | 8 samples | 4,548.9 | 405.5 | 11.22× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,909.2 | 258.3 | 11.26× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,739.8 | 1,394.0 | 11.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,508.8 | 5,261.8 | 11.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,839.5 | 1,289.5 | 11.51× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,603.7 | 5,235.3 | 11.58× faster |
| tile | 3 elements | 2,253.1 | 194.4 | 11.59× faster |
| nansum | 3 elements, finite/NaN | 3,418.5 | 293.5 | 11.65× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,299.5 | 1,289.0 | 11.87× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,202.3 | 5,298.6 | 11.93× faster |
| mean | 3 elements | 2,234.1 | 185.4 | 12.05× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,444.8 | 5,258.0 | 12.07× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,013.5 | 5,218.9 | 12.07× faster |
| roll | 1,024 elements | 6,185.6 | 506.6 | 12.21× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,434.5 | 1,001.5 | 12.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,487.5 | 1,005.5 | 12.42× faster |
| 3D vector distance | pre-existing rows | 1,516.3 | 121.2 | 12.51× faster |
| 2D vector distance | pre-existing rows | 1,518.9 | 119.9 | 12.67× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 66,534.0 | 5,246.7 | 12.68× faster |
| distance | 3 elements | 1,536.8 | 121.0 | 12.70× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 66,801.9 | 5,222.4 | 12.79× faster |
| all | 3 elements | 1,601.0 | 124.8 | 12.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,487.5 | 972.0 | 12.85× faster |
| squared distance | 3 elements | 993.7 | 76.9 | 12.92× faster |
| 3D vector squared distance | pre-existing rows | 982.5 | 75.6 | 13.00× faster |
| 2D vector squared distance | pre-existing rows | 980.3 | 74.4 | 13.18× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,377.6 | 4,643.6 | 13.22× faster |
| 3D vector length (norm) | pre-existing rows | 1,038.0 | 77.6 | 13.38× faster |
| linalg.norm | 3 elements | 1,040.8 | 77.8 | 13.38× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,478.5 | 931.5 | 13.40× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,751.7 | 4,591.6 | 13.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,532.5 | 1,003.5 | 13.49× faster |
| unique: axis=0, return counts | 512 × 2 | 196,413.4 | 14,536.9 | 13.51× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,951.2 | 218.0 | 13.54× faster |
| 2D vector length (norm) | pre-existing rows | 1,041.7 | 76.3 | 13.65× faster |
| random.randint | 3 elements | 3,879.1 | 282.9 | 13.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,900.0 | 996.0 | 13.96× faster |
| argwhere | 3 elements | 1,999.9 | 143.3 | 13.96× faster |
| mean function: out | 512 × 4 × 3, float64 | 65,064.8 | 4,595.1 | 14.16× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 65,161.5 | 4,571.2 | 14.25× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,102.0 | 5,185.9 | 14.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,425.0 | 937.5 | 14.32× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 274,529.1 | 19,143.7 | 14.34× faster |
| unique: axis=0, return index | 512 × 2 | 205,375.2 | 14,247.5 | 14.41× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,848.5 | 334.5 | 14.49× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,610.5 | 930.5 | 14.63× faster |
| Output reuse: mean | 8 × 3, float64 | 3,977.6 | 267.9 | 14.85× faster |
| normalize | 3 elements | 1,740.4 | 116.8 | 14.90× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,508.6 | 166.4 | 15.08× faster |
| 2D vector normalization | pre-existing rows | 1,780.3 | 116.4 | 15.29× faster |
| 3D vector normalization | pre-existing rows | 1,785.1 | 116.6 | 15.31× faster |
| roll | 3 elements | 5,662.9 | 367.4 | 15.41× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,849.3 | 14,872.2 | 15.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,768.5 | 308.5 | 15.46× faster |
| sum function: out | 512 × 4 × 3, float64 | 60,612.0 | 3,859.9 | 15.70× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,996.6 | 190.1 | 15.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,778.0 | 740.0 | 15.92× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,755.5 | 732.5 | 16.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,645.0 | 722.5 | 16.12× faster |
| linspace | 3 elements | 4,192.8 | 254.4 | 16.48× faster |
| Output reuse: var | 8 × 3, float64 | 9,667.8 | 586.3 | 16.49× faster |
| nanmax | 3 elements, finite/NaN | 2,330.9 | 140.0 | 16.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,814.0 | 707.0 | 16.71× faster |
| nanmin | 3 elements, finite/NaN | 2,377.7 | 140.9 | 16.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,932.0 | 750.5 | 17.23× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,726.1 | 842.3 | 17.48× faster |
| unique: return counts | 8 elements | 8,672.0 | 488.9 | 17.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,194.0 | 733.0 | 18.00× faster |
| Output reuse: std | 8 × 3, float64 | 10,119.0 | 560.9 | 18.04× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,726.4 | 261.6 | 18.07× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,726.5 | 691.5 | 18.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,936.0 | 699.5 | 18.49× faster |
| Arguments: unique equal nan | 8 elements | 8,528.7 | 447.3 | 19.07× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,824.2 | 477.4 | 20.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,763.5 | 517.5 | 20.80× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,910.9 | 2,731.7 | 21.20× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,001.3 | 2,712.8 | 21.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,659.5 | 498.5 | 21.38× faster |
| Array protocol: contains | 3 int64 elements | 1,461.2 | 67.7 | 21.58× faster |
| Arguments: var correction | 8 × 3, float64 | 9,717.0 | 435.1 | 22.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,425.0 | 510.0 | 22.40× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,444.0 | 456.7 | 22.87× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 60,928.8 | 2,655.8 | 22.94× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,275.5 | 480.0 | 23.49× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,728.6 | 790.8 | 23.68× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,815.0 | 411.7 | 23.84× faster |
| Arguments: std correction | 8 × 3, float64 | 10,331.5 | 420.5 | 24.57× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,293.6 | 417.2 | 24.67× faster |
| Arguments: unique options | 8 elements | 18,273.6 | 737.1 | 24.79× faster |
| isclose | 3 elements | 13,255.9 | 512.4 | 25.87× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,589.0 | 484.5 | 25.98× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,552.5 | 482.0 | 26.04× faster |
| unique | 3 elements | 7,206.0 | 268.3 | 26.86× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,618.5 | 515.0 | 28.39× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,379.5 | 490.0 | 29.35× faster |
| std | 3 elements | 9,026.3 | 282.1 | 32.00× faster |
| allclose | 3 elements | 14,739.0 | 355.2 | 41.49× faster |
| unique: axis=0, return index | 8 × 2 | 32,519.0 | 672.7 | 48.34× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,733.7 | 872.2 | 49.00× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,968.4 | 902.3 | 57.60× faster |
| unique: axis=0, return counts | 8 × 2 | 39,175.3 | 658.3 | 59.51× faster |
| cross | 3 elements | 14,593.4 | 127.3 | 114.64× faster |
| 3D vector cross product | pre-existing rows | 14,721.9 | 127.5 | 115.47× faster |
| Array protocol: repr | 3 int64 elements | 19,271.0 | 100.5 | 191.75× faster |
| coplanar | 4 points | 19,487.5 | 68.5 | 284.49× faster |
| coplanar | 1,024 points | 1,103,575.3 | 1,689.2 | 653.31× faster |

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

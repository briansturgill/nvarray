# nvarray full benchmark (x86_64, linux)

**2026-12-15 13:19 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1922/1997**
Median nvarray vs NumPy: **2.54× faster** · Average nvarray vs NumPy: **4.50× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 743.6 | 2,871.2 | 3.86× slower |
| rint **NumPy wins** | 1,024 elements | 661.6 | 1,961.8 | 2.97× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 796.8 | 2,196.3 | 2.76× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 801.8 | 2,204.7 | 2.75× slower |
| floor **NumPy wins** | 1,024 elements | 635.7 | 1,652.3 | 2.60× slower |
| ceil **NumPy wins** | 1,024 elements | 633.0 | 1,643.3 | 2.60× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 786.7 | 2,038.5 | 2.59× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,441.1 | 3,333.9 | 2.31× slower |
| right shift **NumPy wins** | 1,024 elements | 788.5 | 1,721.2 | 2.18× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 797.3 | 1,719.1 | 2.16× slower |
| trunc **NumPy wins** | 1,024 elements | 673.6 | 1,443.0 | 2.14× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,287.4 | 12,452.7 | 1.98× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,755.5 | 6,080.3 | 1.62× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,956.4 | 12,570.0 | 1.58× slower |
| divide **NumPy wins** | 1,024 elements | 966.7 | 1,443.0 | 1.49× slower |
| true divide **NumPy wins** | 1,024 elements | 973.7 | 1,443.6 | 1.48× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 807.3 | 1,182.9 | 1.47× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 817.3 | 1,177.2 | 1.44× slower |
| round **NumPy wins** | 1,024 elements | 1,335.4 | 1,891.9 | 1.42× slower |
| count nonzero **NumPy wins** | 1,024 elements | 786.6 | 1,102.5 | 1.40× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,104.0 | 2,784.0 | 1.32× slower |
| around **NumPy wins** | 1,024 elements | 1,501.6 | 1,964.2 | 1.31× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,090.4 | 14,944.6 | 1.24× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,741.0 | 4,590.4 | 1.23× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,738.5 | 4,558.9 | 1.22× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,812.0 | 2,197.5 | 1.21× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 799.2 | 960.8 | 1.20× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,259.0 | 7,515.0 | 1.20× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,264.0 | 7,519.0 | 1.20× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,494.6 | 1,788.5 | 1.20× slower |
| isfinite **NumPy wins** | 1,024 elements | 610.3 | 722.7 | 1.18× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 811.5 | 960.5 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,511.5 | 21,903.0 | 1.18× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,282.3 | 7,414.4 | 1.18× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,656.3 | 15,942.5 | 1.17× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,063.6 | 2,383.7 | 1.16× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,396.6 | 1,611.7 | 1.15× slower |
| left shift **NumPy wins** | 1,024 elements | 697.0 | 801.4 | 1.15× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,009.5 | 19,522.5 | 1.15× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,045.5 | 19,485.5 | 1.14× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,614.7 | 25,729.3 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,113.0 | 21,653.0 | 1.13× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,225.5 | 10,347.0 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,957.0 | 18,948.5 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,029.0 | 18,935.5 | 1.11× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 852.3 | 937.7 | 1.10× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,811.0 | 19,525.0 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,689.5 | 21,569.5 | 1.10× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,913.5 | 19,560.5 | 1.09× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 608.6 | 664.2 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,834.5 | 21,554.0 | 1.09× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,320.5 | 68,699.2 | 1.08× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 684.3 | 739.7 | 1.08× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 733.0 | 790.3 | 1.08× slower |
| unique **NumPy wins** | 1,024 elements | 10,267.0 | 11,040.2 | 1.08× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,522.8 | 15,535.2 | 1.07× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 621.9 | 665.1 | 1.07× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,160.7 | 68,519.5 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 82.4 | 87.4 | 1.06× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,403.7 | 1,482.2 | 1.06× slower |
| arctan **NumPy wins** | 1,024 elements | 6,293.3 | 6,641.1 | 1.06× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,424.0 | 2,556.8 | 1.05× slower |
| logical not **NumPy wins** | 1,024 elements | 1,073.0 | 1,130.9 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.4 | 87.6 | 1.05× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 627.6 | 658.8 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 82.8 | 86.9 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.0 | 87.1 | 1.05× slower |
| vecdot **NumPy wins** | 1,024 elements | 884.9 | 927.1 | 1.05× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,291.5 | 19,053.5 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,299.5 | 19,061.5 | 1.04× slower |
| remainder **NumPy wins** | 1,024 elements | 8,100.9 | 8,350.5 | 1.03× slower |
| mod **NumPy wins** | 1,024 elements | 8,098.5 | 8,334.6 | 1.03× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 650.8 | 664.0 | 1.02× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 622.6 | 626.7 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.8 | 47.0 | 1.00× slower |
| integer operator.not equal | 1,024 elements, int64 | 659.0 | 658.1 | 1.00× faster |
| Output reuse: signbit | 512 × 3, float64 | 599.3 | 596.1 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 47.4 | 47.1 | 1.01× faster |
| integer less | 1,024 elements, int64 | 670.1 | 665.0 | 1.01× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,924.3 | 8,843.7 | 1.01× faster |
| integer less equal | 1,024 elements, int64 | 673.4 | 666.5 | 1.01× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,536.8 | 68,675.9 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 25,089.3 | 24,768.1 | 1.01× faster |
| integer greater equal | 1,024 elements, int64 | 674.5 | 664.3 | 1.02× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,756.5 | 68,658.9 | 1.02× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,794.1 | 61,357.5 | 1.02× faster |
| Output reuse: isnan | 512 × 3, float64 | 631.4 | 610.4 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,586.8 | 9,267.2 | 1.03× faster |
| integer operator.less equal | 1,024 elements, int64 | 683.9 | 659.5 | 1.04× faster |
| integer operator.absolute | 1,024 elements, int64 | 648.4 | 621.3 | 1.04× faster |
| log | 1,024 elements | 6,148.4 | 5,865.2 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 217.9 | 207.7 | 1.05× faster |
| floor divide | 1,024 elements | 9,010.5 | 8,587.0 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,461.3 | 66,959.4 | 1.05× faster |
| Output reuse: greater equal | 512 × 3, float64 | 814.6 | 773.3 | 1.05× faster |
| Output reuse: log | 512 × 3, float64 | 8,833.5 | 8,332.9 | 1.06× faster |
| integer operator.less | 1,024 elements, int64 | 700.1 | 659.0 | 1.06× faster |
| integer operator.greater | 1,024 elements, int64 | 701.1 | 658.3 | 1.07× faster |
| integer operator.greater equal | 1,024 elements, int64 | 702.7 | 658.4 | 1.07× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,274.9 | 2,124.6 | 1.07× faster |
| pow | 1,024 elements | 16,735.5 | 15,541.4 | 1.08× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 959.5 | 891.0 | 1.08× faster |
| power | 1,024 elements | 16,740.1 | 15,540.4 | 1.08× faster |
| isinf | 1,024 elements | 595.3 | 552.2 | 1.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,261.0 | 4,872.0 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,860.7 | 12,829.6 | 1.08× faster |
| Output reuse: square | 512 × 3, float64 | 761.0 | 697.8 | 1.09× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 138.4 | 126.6 | 1.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,196.5 | 4,750.0 | 1.09× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 914.5 | 834.0 | 1.10× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,618.0 | 3,275.0 | 1.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 967.5 | 875.0 | 1.11× faster |
| in-place mod | 1,024 elements | 9,113.5 | 8,239.5 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,745.3 | 2,481.6 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 287.4 | 258.7 | 1.11× faster |
| integer mod | 1,024 elements, int64 | 8,483.1 | 7,634.2 | 1.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,904.5 | 3,510.0 | 1.11× faster |
| integer remainder | 1,024 elements, int64 | 8,505.8 | 7,634.4 | 1.11× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,608.0 | 16,691.1 | 1.11× faster |
| normalize | 1,024 elements | 2,743.4 | 2,456.2 | 1.12× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,333.7 | 2,088.1 | 1.12× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,527.7 | 7,627.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 976.0 | 871.5 | 1.12× faster |
| log1p | 1,024 elements | 8,400.6 | 7,478.5 | 1.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,723.5 | 1,526.0 | 1.13× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,129.0 | 999.0 | 1.13× faster |
| Array method: transpose | 1,024 elements | 237.5 | 210.0 | 1.13× faster |
| bincount | 1,024 elements | 1,276.5 | 1,127.3 | 1.13× faster |
| linalg.norm | 1,024 elements | 1,204.7 | 1,060.9 | 1.14× faster |
| pow | 3 elements | 427.5 | 375.9 | 1.14× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,110.5 | 17,660.1 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.8 | 120.1 | 1.14× faster |
| Array method: transpose | 3 elements | 238.0 | 208.9 | 1.14× faster |
| power | 3 elements | 429.0 | 376.1 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 139.8 | 121.4 | 1.15× faster |
| logical and | 1,024 elements | 1,603.6 | 1,390.3 | 1.15× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 906.0 | 785.0 | 1.15× faster |
| mod | 3 elements | 389.9 | 337.6 | 1.15× faster |
| arctan2 | 1,024 elements | 16,741.8 | 14,484.7 | 1.16× faster |
| Arguments: asarray copy | 512 × 3, float64 | 139.0 | 120.1 | 1.16× faster |
| Array method: tolist | 3 elements | 131.4 | 113.5 | 1.16× faster |
| remainder | 3 elements | 390.5 | 337.0 | 1.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,745.5 | 3,224.5 | 1.16× faster |
| Output reuse: arctan | 8 × 3, float64 | 514.9 | 441.9 | 1.17× faster |
| Output reuse: degrees | 8 × 3, float64 | 403.4 | 344.8 | 1.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,429.5 | 3,785.0 | 1.17× faster |
| Output reuse: log1p | 8 × 3, float64 | 569.5 | 485.3 | 1.17× faster |
| Arguments: array copy | 8 × 3, float64 | 142.2 | 121.1 | 1.17× faster |
| exp | 1,024 elements | 6,095.2 | 5,186.5 | 1.18× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,222.5 | 2,721.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 178.2 | 149.8 | 1.19× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,605.4 | 1,347.0 | 1.19× faster |
| trunc | 3 elements | 373.3 | 313.0 | 1.19× faster |
| Output reuse: arcsin | 8 × 3, float64 | 527.6 | 440.2 | 1.20× faster |
| Output reuse: log | 8 × 3, float64 | 534.3 | 444.9 | 1.20× faster |
| interp | 1,024 elements | 7,337.7 | 6,107.9 | 1.20× faster |
| divmod | 1,024 elements | 10,323.1 | 8,567.8 | 1.20× faster |
| Array method: tobytes | 3 elements | 107.3 | 89.0 | 1.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,729.5 | 3,085.5 | 1.21× faster |
| integer divmod | 1,024 elements, int64 | 10,153.7 | 8,379.8 | 1.21× faster |
| not equal | 1,024 elements | 550.9 | 454.6 | 1.21× faster |
| operator.divmod | 1,024 elements | 10,189.2 | 8,400.6 | 1.21× faster |
| logical xor | 1,024 elements | 1,587.9 | 1,304.3 | 1.22× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,893.4 | 10,590.0 | 1.22× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,026.5 | 841.5 | 1.22× faster |
| square | 3 elements | 369.9 | 303.1 | 1.22× faster |
| fmin | 1,024 elements | 800.6 | 654.9 | 1.22× faster |
| fmin.different | 1,024 elements | 738.1 | 603.3 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,821.0 | 3,116.5 | 1.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,832.0 | 4,755.5 | 1.23× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,425.2 | 1,159.4 | 1.23× faster |
| minimum | 1,024 elements | 728.6 | 592.3 | 1.23× faster |
| Output reuse: square | 8 × 3, float64 | 386.7 | 314.1 | 1.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,908.0 | 4,794.5 | 1.23× faster |
| floor divide | 3 elements | 391.8 | 317.9 | 1.23× faster |
| maximum | 1,024 elements | 715.7 | 580.6 | 1.23× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 993.0 | 803.0 | 1.24× faster |
| Array method: astype | 1,024 elements | 805.6 | 646.8 | 1.25× faster |
| greater | 1,024 elements | 559.4 | 448.3 | 1.25× faster |
| signbit | 1,024 elements | 570.1 | 456.5 | 1.25× faster |
| log2 | 1,024 elements | 7,451.0 | 5,965.3 | 1.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,964.0 | 3,171.5 | 1.25× faster |
| isnan | 1,024 elements | 574.3 | 459.0 | 1.25× faster |
| fmax | 1,024 elements | 817.2 | 651.2 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,152.6 | 2,507.6 | 1.26× faster |
| greater equal | 1,024 elements | 572.7 | 453.3 | 1.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,446.0 | 6,676.0 | 1.27× faster |
| Output reuse: trunc | 8 × 3, float64 | 411.5 | 324.6 | 1.27× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,080.0 | 850.3 | 1.27× faster |
| Output reuse: exp | 8 × 3, float64 | 529.6 | 416.7 | 1.27× faster |
| less | 1,024 elements | 573.0 | 450.5 | 1.27× faster |
| bitwise and | 1,024 elements | 688.4 | 541.2 | 1.27× faster |
| less equal | 1,024 elements | 576.0 | 452.8 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,772.5 | 2,963.5 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,545.2 | 9,853.5 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,373.0 | 45,836.2 | 1.27× faster |
| take | 1,024 elements | 2,304.8 | 1,807.4 | 1.28× faster |
| equal | 1,024 elements | 569.2 | 446.3 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,036.9 | 50,722.2 | 1.28× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,760.5 | 2,930.0 | 1.28× faster |
| Output reuse: log2 | 8 × 3, float64 | 563.4 | 435.4 | 1.29× faster |
| Output reuse: exp | 512 × 3, float64 | 8,706.5 | 6,720.4 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,756.6 | 9,839.0 | 1.30× faster |
| square | 1,024 elements | 718.6 | 553.6 | 1.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,565.0 | 3,510.0 | 1.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,584.5 | 6,576.0 | 1.31× faster |
| random.randint | 1,024 elements | 11,521.2 | 8,823.8 | 1.31× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,838.5 | 8,247.0 | 1.31× faster |
| Array method: reshape | 1,024 elements | 207.0 | 157.3 | 1.32× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,307.1 | 1,751.2 | 1.32× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,467.0 | 2,628.0 | 1.32× faster |
| Output reuse: expm1 | 8 × 3, float64 | 552.1 | 417.7 | 1.32× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,513.0 | 2,642.5 | 1.33× faster |
| integer minimum | 1,024 elements, int64 | 730.5 | 549.0 | 1.33× faster |
| Arguments: bincount weights | 512 elements | 1,098.2 | 824.8 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,727.0 | 1,294.0 | 1.33× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 538.9 | 402.8 | 1.34× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,581.0 | 2,674.0 | 1.34× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,862.3 | 9,604.1 | 1.34× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 717.3 | 534.3 | 1.34× faster |
| Output reuse: log10 | 8 × 3, float64 | 625.2 | 465.3 | 1.34× faster |
| integer maximum | 1,024 elements, int64 | 712.5 | 530.0 | 1.34× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,366.5 | 1,015.8 | 1.35× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,291.3 | 959.0 | 1.35× faster |
| Output reuse: divide | 512 × 3, float64 | 1,450.0 | 1,076.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,008.0 | 2,973.5 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.9 | 117.1 | 1.35× faster |
| Output reuse: sign | 512 × 3, float64 | 1,718.0 | 1,272.1 | 1.35× faster |
| integer multiply | 1,024 elements, int64 | 721.2 | 531.5 | 1.36× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,038.2 | 13,285.7 | 1.36× faster |
| frombuffer.writable | 1,024 elements | 251.2 | 184.3 | 1.36× faster |
| sqrt | 1,024 elements | 1,169.9 | 856.6 | 1.37× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,279.5 | 929.5 | 1.38× faster |
| Arguments: astype copy | 512 × 3, float64 | 159.1 | 115.5 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,515.0 | 6,177.0 | 1.38× faster |
| Arguments: astype dtype | 8 × 3, float64 | 369.7 | 268.1 | 1.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,037.5 | 2,925.0 | 1.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,820.5 | 2,767.5 | 1.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,197.6 | 865.2 | 1.38× faster |
| add | 1,024 elements | 800.8 | 578.4 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,628.0 | 14,877.0 | 1.39× faster |
| squeeze | 1 × 3 | 281.0 | 202.5 | 1.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,478.2 | 1,782.9 | 1.39× faster |
| expm1 | 1,024 elements | 7,509.5 | 5,381.7 | 1.40× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,196.8 | 855.0 | 1.40× faster |
| Output reuse: isfinite | 512 × 3, float64 | 719.3 | 511.8 | 1.41× faster |
| sign | 1,024 elements | 1,196.3 | 850.1 | 1.41× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,081.5 | 2,899.5 | 1.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,838.0 | 6,259.0 | 1.41× faster |
| Array method: ravel | 3 elements | 138.6 | 98.1 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,662.5 | 14,619.5 | 1.41× faster |
| hypot | 1,024 elements | 9,235.2 | 6,525.5 | 1.42× faster |
| random.seed | seed value | 1,384.5 | 976.4 | 1.42× faster |
| Output reuse: floor divide | 8 × 3, float64 | 830.5 | 585.5 | 1.42× faster |
| Array method: ravel | 1,024 elements | 138.7 | 97.6 | 1.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,016.5 | 2,824.5 | 1.42× faster |
| operator.floordiv | 1,024 elements | 8,280.2 | 5,817.3 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,760.0 | 15,261.5 | 1.43× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,196.0 | 2,938.5 | 1.43× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,209.8 | 845.9 | 1.43× faster |
| Array method: prod | 1,024 elements | 1,718.1 | 1,201.3 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,566.5 | 14,375.5 | 1.43× faster |
| concatenate | 3 elements | 586.5 | 409.4 | 1.43× faster |
| repeat | 1,024 elements | 2,883.8 | 2,005.1 | 1.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,728.0 | 2,591.5 | 1.44× faster |
| Output reuse: power | 8 × 3, float64 | 1,029.9 | 715.1 | 1.44× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,627.0 | 2,515.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,203.0 | 6,371.0 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,449.0 | 1,001.0 | 1.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,975.0 | 6,197.5 | 1.45× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,199.0 | 3,589.1 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,645.0 | 14,236.0 | 1.45× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,486.3 | 1,024.1 | 1.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,003.5 | 11,711.5 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,666.5 | 3,204.5 | 1.46× faster |
| integer floor divide | 1,024 elements, int64 | 8,471.2 | 5,814.8 | 1.46× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,884.0 | 15,020.5 | 1.46× faster |
| Arguments: take clip | 8 × 3, float64 | 1,036.7 | 711.4 | 1.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,014.0 | 11,665.0 | 1.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,714.0 | 2,543.0 | 1.46× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,019.4 | 697.1 | 1.46× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,811.6 | 3,289.9 | 1.46× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,974.8 | 1,349.5 | 1.46× faster |
| Output reuse: invert | 512 × 3, int64 | 648.2 | 442.7 | 1.46× faster |
| nonzero | 1,024 elements | 2,965.5 | 2,025.0 | 1.46× faster |
| log10 | 1,024 elements | 9,439.0 | 6,435.9 | 1.47× faster |
| float64 | scalar 3 | 132.1 | 89.8 | 1.47× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,047.0 | 4,787.5 | 1.47× faster |
| float64 | scalar 1,024 | 132.0 | 89.6 | 1.47× faster |
| Arguments: fromiter count | 512 Python integers | 10,277.0 | 6,956.2 | 1.48× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,535.0 | 1,037.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,207.0 | 2,166.5 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,123.0 | 2,109.5 | 1.48× faster |
| frombuffer.writable | 3 elements | 247.9 | 167.4 | 1.48× faster |
| multiply | 1,024 elements | 838.4 | 565.7 | 1.48× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,348.0 | 15,070.0 | 1.48× faster |
| Output reuse: remainder | 8 × 3, float64 | 811.0 | 546.5 | 1.48× faster |
| atleast 1d | 1,024 elements | 243.6 | 164.1 | 1.48× faster |
| atleast 1d | 3 elements | 243.8 | 163.9 | 1.49× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,342.5 | 2,240.5 | 1.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,851.5 | 3,251.5 | 1.49× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,112.6 | 744.8 | 1.49× faster |
| fromiter | 1,024 elements | 20,137.7 | 13,475.2 | 1.49× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,463.5 | 979.0 | 1.49× faster |
| Array method: reshape | 3 elements | 209.3 | 139.9 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,787.0 | 3,197.5 | 1.50× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,595.9 | 7,713.9 | 1.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,228.0 | 4,807.0 | 1.50× faster |
| interp.periodic | 1,024 elements | 38,456.7 | 25,507.8 | 1.51× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,702.0 | 3,116.5 | 1.51× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,363.5 | 901.5 | 1.51× faster |
| frombuffer | 3 elements | 249.9 | 165.0 | 1.51× faster |
| sqrt out | 512 elements | 801.1 | 528.6 | 1.52× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,287.5 | 849.0 | 1.52× faster |
| frombuffer | 1,024 elements | 249.4 | 164.4 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,422.0 | 14,753.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,791.5 | 3,149.0 | 1.52× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,423.5 | 933.0 | 1.53× faster |
| zeros | 1,024 elements | 284.9 | 186.2 | 1.53× faster |
| concatenate | 1,024 elements | 1,121.9 | 731.5 | 1.53× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,368.5 | 890.5 | 1.54× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,873.2 | 16,821.4 | 1.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,821.5 | 12,225.5 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,457.0 | 946.0 | 1.54× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,441.0 | 935.5 | 1.54× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 973.1 | 631.3 | 1.54× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,449.5 | 940.0 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,902.0 | 3,177.0 | 1.54× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,084.5 | 12,359.0 | 1.54× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,145.5 | 12,374.5 | 1.55× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,879.4 | 2,506.8 | 1.55× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,961.7 | 16,772.1 | 1.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,542.5 | 11,976.0 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,523.5 | 983.0 | 1.55× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,623.0 | 2,337.3 | 1.55× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 570.1 | 367.6 | 1.55× faster |
| iterable | 3 elements | 129.6 | 83.3 | 1.56× faster |
| Output reuse: abs | 512 × 3, float64 | 770.1 | 494.8 | 1.56× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,959.0 | 17,307.0 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 467.9 | 300.1 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,875.0 | 2,481.0 | 1.56× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 842.1 | 538.5 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 470.5 | 300.1 | 1.57× faster |
| iterable | 1,024 elements | 131.0 | 83.4 | 1.57× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,534.4 | 16,883.9 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,942.0 | 2,508.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,530.0 | 972.0 | 1.57× faster |
| flip | 3 elements | 411.1 | 260.9 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,844.0 | 11,933.0 | 1.58× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,670.0 | 8,633.4 | 1.58× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,207.5 | 762.5 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,595.5 | 12,346.0 | 1.59× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,183.5 | 16,494.5 | 1.59× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,512.5 | 952.0 | 1.59× faster |
| flip | 1,024 elements | 415.2 | 261.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,059.5 | 2,551.0 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,833.5 | 11,827.0 | 1.59× faster |
| Output reuse: negative | 512 × 3, float64 | 706.3 | 443.5 | 1.59× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,398.5 | 877.5 | 1.59× faster |
| Output reuse: logical not | 8 × 3, float64 | 403.7 | 253.2 | 1.59× faster |
| Arguments: fromiter count | 8 Python integers | 713.1 | 445.7 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,072.0 | 2,545.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,217.0 | 760.5 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,209.0 | 754.0 | 1.60× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,571.0 | 977.5 | 1.61× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,299.0 | 808.0 | 1.61× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,188.5 | 738.5 | 1.61× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,173.5 | 1,348.9 | 1.61× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,213.5 | 753.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,548.0 | 12,124.5 | 1.61× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,516.5 | 940.0 | 1.61× faster |
| zeros | 3 elements | 169.6 | 105.1 | 1.61× faster |
| nvarray | 3 elements | 169.7 | 104.6 | 1.62× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,392.1 | 2,088.9 | 1.62× faster |
| subtract | 1,024 elements | 829.0 | 510.4 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,509.5 | 928.5 | 1.63× faster |
| flatnonzero | 1,024 elements | 3,434.4 | 2,110.2 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 666.5 | 409.4 | 1.63× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,057.7 | 649.2 | 1.63× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,530.3 | 3,391.5 | 1.63× faster |
| diagonal | 1 × 3 | 610.4 | 374.3 | 1.63× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,232.5 | 755.5 | 1.63× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,228.0 | 752.5 | 1.63× faster |
| diagonal | 32 × 32 | 612.4 | 374.9 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,669.5 | 2,856.0 | 1.63× faster |
| where(condition): 1d | 8 elements | 374.2 | 228.5 | 1.64× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,072.7 | 652.3 | 1.64× faster |
| Arguments: tobytes order | 512 × 3, float64 | 881.3 | 535.3 | 1.65× faster |
| empty | 3 elements | 167.9 | 101.9 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,756.0 | 2,884.0 | 1.65× faster |
| arange | 1,024 elements | 675.0 | 409.2 | 1.65× faster |
| integer negative | 1,024 elements, int64 | 534.2 | 323.6 | 1.65× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,413.5 | 855.5 | 1.65× faster |
| Output reuse: sinh | 8 × 3, float64 | 732.1 | 441.7 | 1.66× faster |
| Arguments: empty like shape | 8 × 3, float64 | 397.9 | 239.9 | 1.66× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,066.0 | 15,711.0 | 1.66× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 698.9 | 421.2 | 1.66× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,544.5 | 930.0 | 1.66× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,278.0 | 769.5 | 1.66× faster |
| Arguments: take clip | 512 × 3, float64 | 2,477.1 | 1,483.6 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,217.5 | 4,920.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,228.5 | 735.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,313.0 | 785.0 | 1.67× faster |
| ndim | 1,024 elements | 179.4 | 107.2 | 1.67× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,421.5 | 16,367.0 | 1.68× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,312.5 | 783.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,529.5 | 5,074.5 | 1.68× faster |
| Output reuse: add | 512 × 3, float64 | 1,015.1 | 603.8 | 1.68× faster |
| ndim | 3 elements | 178.9 | 106.2 | 1.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,145.5 | 4,833.0 | 1.69× faster |
| var | 1,024 elements | 10,371.1 | 6,150.1 | 1.69× faster |
| integer add | 1,024 elements, int64 | 690.7 | 408.4 | 1.69× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,395.5 | 825.0 | 1.69× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,298.5 | 767.5 | 1.69× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,276.0 | 753.0 | 1.69× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,547.0 | 910.5 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,231.0 | 724.5 | 1.70× faster |
| copysign | 3 elements | 396.3 | 233.2 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,326.5 | 780.5 | 1.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,803.0 | 2,235.5 | 1.70× faster |
| Output reuse: clip | 512 × 3, float64 | 2,416.4 | 1,419.9 | 1.70× faster |
| logical or | 1,024 elements | 1,626.4 | 953.4 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,709.5 | 5,099.0 | 1.71× faster |
| fromiter | 3 elements | 534.2 | 312.4 | 1.71× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,817.0 | 2,229.5 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,286.5 | 747.0 | 1.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,294.5 | 751.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,541.5 | 3,793.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,309.0 | 3,656.5 | 1.73× faster |
| array | 3 elements | 319.3 | 184.9 | 1.73× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,630.0 | 942.5 | 1.73× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,301.0 | 750.5 | 1.73× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,256.5 | 723.0 | 1.74× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,133.4 | 651.1 | 1.74× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,905.0 | 2,240.0 | 1.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,686.0 | 14,711.5 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,596.5 | 914.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,348.5 | 770.5 | 1.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,021.0 | 14,853.5 | 1.75× faster |
| Output reuse: radians | 8 × 3, float64 | 403.6 | 230.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,836.0 | 2,753.5 | 1.76× faster |
| indices | 32 × 32 | 3,321.7 | 1,886.2 | 1.76× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,304.5 | 740.0 | 1.76× faster |
| size | 1,024 elements | 218.4 | 123.8 | 1.76× faster |
| copysign | 1,024 elements | 1,310.1 | 742.6 | 1.76× faster |
| in-place floor divide | 1,024 elements | 2,088.5 | 1,182.0 | 1.77× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,046.8 | 592.3 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,170.0 | 662.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,002.5 | 2,828.5 | 1.77× faster |
| add | 3 elements | 370.8 | 209.2 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,284.0 | 1,852.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,013.5 | 2,826.5 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,057.5 | 2,848.0 | 1.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,429.5 | 14,305.5 | 1.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,301.0 | 14,214.0 | 1.78× faster |
| fmax | 3 elements | 426.5 | 239.4 | 1.78× faster |
| size | 3 elements | 218.6 | 122.7 | 1.78× faster |
| Array protocol: unpickle | 3 int64 elements | 2,880.6 | 1,613.5 | 1.79× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,115.0 | 2,304.5 | 1.79× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 784.2 | 439.0 | 1.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,180.5 | 12,965.5 | 1.79× faster |
| multiply | 3 elements | 370.7 | 207.2 | 1.79× faster |
| fmin | 3 elements | 427.7 | 239.0 | 1.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,222.5 | 13,526.0 | 1.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,063.5 | 2,269.0 | 1.79× faster |
| empty like | 3 elements | 280.1 | 156.4 | 1.79× faster |
| Array method: min | 1,024 elements | 723.9 | 404.2 | 1.79× faster |
| Output reuse: arccos | 8 × 3, float64 | 531.6 | 296.6 | 1.79× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 447.6 | 249.7 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,892.0 | 1,613.0 | 1.79× faster |
| subtract | 3 elements | 368.3 | 205.2 | 1.79× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,123.5 | 2,295.0 | 1.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,112.0 | 2,286.0 | 1.80× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,141.8 | 634.7 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,561.5 | 2,533.0 | 1.80× faster |
| Array method: max | 1,024 elements | 739.8 | 410.7 | 1.80× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,223.5 | 1,233.5 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,639.0 | 909.0 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,262.0 | 10,122.0 | 1.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,111.0 | 12,792.0 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,059.5 | 2,798.0 | 1.81× faster |
| var | 3 elements | 8,718.5 | 4,819.9 | 1.81× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 446.7 | 246.8 | 1.81× faster |
| bitwise or | 1,024 elements | 663.9 | 366.5 | 1.81× faster |
| atleast 2d | 1,024 elements | 468.5 | 258.6 | 1.81× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,314.5 | 725.5 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,528.5 | 4,706.5 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,820.0 | 1,554.5 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,230.5 | 10,596.5 | 1.81× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,953.0 | 9,340.5 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,611.0 | 887.0 | 1.82× faster |
| bincount | 3 elements | 349.4 | 192.2 | 1.82× faster |
| fabs | 3 elements | 359.9 | 197.9 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,693.5 | 4,774.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,388.5 | 3,506.5 | 1.82× faster |
| atleast 2d | 3 elements | 471.3 | 258.6 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,097.5 | 602.0 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,337.0 | 10,597.5 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,323.0 | 725.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,669.5 | 2,558.5 | 1.83× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,933.5 | 12,012.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,266.0 | 2,336.0 | 1.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,307.5 | 13,310.0 | 1.83× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,605.7 | 2,521.2 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,617.0 | 2,526.5 | 1.83× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,416.5 | 9,515.0 | 1.83× faster |
| integer operator.negative | 1,024 elements, int64 | 580.1 | 316.9 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,448.5 | 10,052.5 | 1.84× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,129.5 | 2,247.0 | 1.84× faster |
| Output reuse: stack | 512 × 3, float64 | 7,185.4 | 3,907.2 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,815.0 | 2,074.0 | 1.84× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 604.5 | 1.84× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,402.0 | 761.1 | 1.84× faster |
| Output reuse: rint | 8 × 3, float64 | 375.9 | 203.8 | 1.84× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,136.5 | 2,783.0 | 1.85× faster |
| Array method: all | 1,024 elements | 1,271.4 | 688.2 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,281.0 | 2,314.5 | 1.85× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,089.0 | 588.5 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,322.5 | 1,794.5 | 1.85× faster |
| expm1 | 3 elements | 376.0 | 202.8 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,230.5 | 2,278.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,827.5 | 2,598.0 | 1.86× faster |
| bitwise xor | 1,024 elements | 683.1 | 367.1 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,959.0 | 2,126.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,121.5 | 601.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,245.0 | 2,274.5 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,418.3 | 759.8 | 1.87× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 379.1 | 203.0 | 1.87× faster |
| Arguments: empty like shape | 512 × 3, float64 | 447.6 | 239.5 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,988.5 | 2,129.5 | 1.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,783.0 | 2,551.0 | 1.87× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,123.9 | 598.9 | 1.88× faster |
| abs | 1,024 elements | 628.3 | 334.5 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,896.5 | 11,650.5 | 1.88× faster |
| Output reuse: take | 8 × 3, float64 | 1,595.7 | 846.8 | 1.88× faster |
| integer true divide | 1,024 elements, int64 | 3,386.9 | 1,793.5 | 1.89× faster |
| arcsin | 3 elements | 374.5 | 198.3 | 1.89× faster |
| Array method: copy | 3 elements | 241.9 | 128.0 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,127.5 | 596.5 | 1.89× faster |
| in-place power | 1,024 elements | 881.0 | 466.0 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,847.0 | 2,034.5 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,247.5 | 2,246.0 | 1.89× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,250.0 | 1,718.5 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,317.5 | 696.5 | 1.89× faster |
| empty | 1,024 elements | 218.7 | 115.5 | 1.89× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,241.5 | 1,711.5 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,193.0 | 629.5 | 1.90× faster |
| Output reuse: divide | 8 × 3, float64 | 624.1 | 329.3 | 1.90× faster |
| column stack | 1,024 elements | 2,693.7 | 1,420.3 | 1.90× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,031.5 | 3,177.5 | 1.90× faster |
| negative | 1,024 elements | 566.3 | 297.7 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,142.5 | 4,805.5 | 1.90× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,706.5 | 11,407.0 | 1.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,483.0 | 2,355.5 | 1.90× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,247.5 | 2,752.5 | 1.91× faster |
| arctan | 3 elements | 375.2 | 196.7 | 1.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,777.0 | 3,551.0 | 1.91× faster |
| Array method: flatten | 3 elements | 248.0 | 129.8 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,353.5 | 2,276.5 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,374.0 | 718.0 | 1.91× faster |
| radians | 3 elements | 328.9 | 171.8 | 1.91× faster |
| squeeze | 1 × 16 × 64 | 284.4 | 148.4 | 1.92× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,277.5 | 1,710.2 | 1.92× faster |
| bitwise not | 1,024 elements | 572.1 | 298.5 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,357.5 | 708.0 | 1.92× faster |
| deg2rad | 3 elements | 329.2 | 171.6 | 1.92× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,343.5 | 700.0 | 1.92× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 586.0 | 1.92× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,440.9 | 14,290.9 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,261.5 | 1,698.5 | 1.92× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,860.5 | 2,530.0 | 1.92× faster |
| log | 3 elements | 373.5 | 194.4 | 1.92× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,115.0 | 579.5 | 1.92× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,668.5 | 866.5 | 1.93× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,045.0 | 1,062.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,270.0 | 1,697.5 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,370.5 | 4,864.0 | 1.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,665.5 | 2,940.0 | 1.93× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 492.5 | 255.5 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,482.0 | 2,324.0 | 1.93× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,151.5 | 3,188.5 | 1.93× faster |
| log1p | 3 elements | 380.8 | 196.8 | 1.93× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,663.5 | 2,925.5 | 1.94× faster |
| logical xor | 3 elements | 370.2 | 191.2 | 1.94× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,140.5 | 589.0 | 1.94× faster |
| integer divide | 1,024 elements, int64 | 3,472.0 | 1,792.7 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,275.5 | 2,206.5 | 1.94× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,417.0 | 11,047.5 | 1.94× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,142.5 | 588.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,944.5 | 2,544.5 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,112.5 | 2,625.5 | 1.95× faster |
| bitwise invert | 1,024 elements | 582.0 | 298.7 | 1.95× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,976.0 | 2,553.0 | 1.95× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,369.5 | 702.5 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,431.0 | 3,809.0 | 1.95× faster |
| rint | 3 elements | 359.4 | 183.9 | 1.95× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,843.5 | 2,476.5 | 1.96× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,353.5 | 691.5 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,646.0 | 2,372.5 | 1.96× faster |
| log2 | 3 elements | 378.0 | 193.0 | 1.96× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,130.5 | 577.0 | 1.96× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,347.0 | 687.5 | 1.96× faster |
| sinh | 3 elements | 397.6 | 202.7 | 1.96× faster |
| exp | 3 elements | 373.3 | 190.3 | 1.96× faster |
| fmin.different | 3 elements | 389.0 | 198.2 | 1.96× faster |
| array split | 1,024 elements | 5,688.6 | 2,898.2 | 1.96× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,355.0 | 2,728.0 | 1.96× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,465.5 | 2,274.0 | 1.96× faster |
| integer operator.invert | 1,024 elements, int64 | 573.8 | 292.2 | 1.96× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,275.0 | 1,158.5 | 1.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,560.5 | 794.5 | 1.96× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,156.0 | 588.5 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,630.0 | 2,862.0 | 1.97× faster |
| log10 | 3 elements | 383.5 | 194.9 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,441.0 | 1,748.5 | 1.97× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,234.5 | 1,643.5 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,960.0 | 11,158.0 | 1.97× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,573.0 | 2,831.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,330.5 | 2,707.5 | 1.97× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,219.5 | 2,142.5 | 1.97× faster |
| nvarray | 1,024 elements | 328.7 | 166.9 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,109.0 | 2,593.0 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,388.5 | 1,718.0 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,368.0 | 10,830.5 | 1.97× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,202.5 | 2,130.0 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,124.5 | 10,697.0 | 1.97× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 476.0 | 241.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,919.0 | 11,097.5 | 1.98× faster |
| 3D vector addition | pre-existing rows | 399.7 | 202.3 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,379.5 | 11,320.0 | 1.98× faster |
| logical or | 3 elements | 389.8 | 197.1 | 1.98× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,612.0 | 10,921.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,761.5 | 11,493.5 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.8 | 201.8 | 1.98× faster |
| operator.xor | 1,024 elements | 708.7 | 357.7 | 1.98× faster |
| 2D vector addition | pre-existing rows | 399.0 | 201.0 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,656.0 | 2,345.0 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,582.0 | 796.0 | 1.99× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.4 | 200.8 | 1.99× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,065.0 | 2,543.5 | 1.99× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,155.0 | 580.0 | 1.99× faster |
| 2D vector subtraction | pre-existing rows | 396.2 | 198.9 | 1.99× faster |
| 3D vector subtraction | pre-existing rows | 399.1 | 200.1 | 1.99× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,157.0 | 580.0 | 1.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 550.5 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,141.0 | 2,574.0 | 2.00× faster |
| true divide | 3 elements | 357.1 | 178.7 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,667.5 | 2,334.0 | 2.00× faster |
| divide | 3 elements | 357.6 | 178.8 | 2.00× faster |
| Arguments: bincount weights | 8 elements | 553.0 | 276.5 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,120.0 | 559.5 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,597.5 | 2,795.5 | 2.00× faster |
| Output reuse: add | 8 × 3, float64 | 639.8 | 319.5 | 2.00× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,405.7 | 2,697.4 | 2.00× faster |
| degrees | 3 elements | 329.2 | 164.2 | 2.00× faster |
| invert | 1,024 elements | 596.7 | 297.6 | 2.01× faster |
| integer absolute | 1,024 elements, int64 | 1,259.5 | 626.9 | 2.01× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,233.0 | 2,601.5 | 2.01× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,336.5 | 3,646.5 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,341.5 | 1,660.5 | 2.01× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,666.0 | 2,815.5 | 2.01× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,264.5 | 1,622.0 | 2.01× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 457.0 | 227.0 | 2.01× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 737.9 | 366.5 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,510.5 | 11,173.5 | 2.01× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,498.0 | 2,230.0 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,629.0 | 1,797.0 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,779.0 | 2,364.0 | 2.02× faster |
| rad2deg | 3 elements | 332.4 | 164.3 | 2.02× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,981.0 | 1,472.5 | 2.02× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,390.5 | 1,674.5 | 2.02× faster |
| where(condition): 2d | 8 × 2 | 673.1 | 332.3 | 2.03× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,696.6 | 5,773.2 | 2.03× faster |
| where(condition): 1d | 512 elements | 1,488.4 | 734.4 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,678.5 | 2,308.0 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 775.7 | 382.3 | 2.03× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,871.5 | 1,414.5 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,627.5 | 2,278.5 | 2.03× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,259.0 | 619.5 | 2.03× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,220.0 | 599.5 | 2.04× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 745.4 | 365.3 | 2.04× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,859.5 | 910.5 | 2.04× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,242.5 | 608.0 | 2.04× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,230.0 | 601.5 | 2.04× faster |
| Output reuse: subtract | 8 × 3, float64 | 644.8 | 315.0 | 2.05× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,977.5 | 2,430.0 | 2.05× faster |
| Array method: flatten | 1,024 elements | 417.2 | 203.4 | 2.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,504.0 | 2,192.0 | 2.05× faster |
| cumprod | 1,024 elements | 5,214.3 | 2,534.6 | 2.06× faster |
| Output reuse: multiply | 8 × 3, float64 | 645.4 | 313.6 | 2.06× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,248.0 | 606.0 | 2.06× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 748.2 | 362.8 | 2.06× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,387.0 | 672.5 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,906.0 | 923.5 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,538.0 | 1,710.0 | 2.07× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,546.7 | 2,680.7 | 2.07× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,129.5 | 545.5 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,845.0 | 891.0 | 2.07× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,337.0 | 2,574.5 | 2.07× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.5 | 534.5 | 2.07× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,096.2 | 1,971.4 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,396.5 | 671.1 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,220.5 | 586.5 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,905.5 | 2,836.5 | 2.08× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,128.5 | 542.0 | 2.08× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,084.5 | 1,960.4 | 2.08× faster |
| prod | 1,024 elements | 2,392.0 | 1,147.7 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,151.0 | 1,990.5 | 2.09× faster |
| arcsinh | 3 elements | 402.8 | 193.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,289.5 | 1,576.0 | 2.09× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 472.0 | 226.0 | 2.09× faster |
| arctan2 | 3 elements | 400.9 | 191.9 | 2.09× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,220.5 | 584.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,427.5 | 2,594.5 | 2.09× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,131.0 | 540.5 | 2.09× faster |
| signbit | 3 elements | 363.7 | 173.8 | 2.09× faster |
| arange | 3 elements | 354.4 | 169.0 | 2.10× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,412.4 | 673.1 | 2.10× faster |
| Arguments: interp period | 512 elements | 16,778.7 | 7,986.9 | 2.10× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,201.0 | 571.5 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,458.0 | 1,644.5 | 2.10× faster |
| operator.divmod | 3 elements | 986.7 | 469.1 | 2.10× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,107.3 | 526.0 | 2.11× faster |
| Output reuse: floor | 8 × 3, float64 | 409.6 | 194.4 | 2.11× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,629.5 | 2,196.0 | 2.11× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,550.4 | 5,952.7 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,223.0 | 579.0 | 2.11× faster |
| Output reuse: ceil | 8 × 3, float64 | 413.6 | 195.6 | 2.11× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,138.5 | 537.0 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,124.5 | 529.0 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 384.4 | 180.4 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,952.0 | 1,384.5 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,231.0 | 577.0 | 2.13× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,245.0 | 583.5 | 2.13× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,282.5 | 601.0 | 2.13× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,276.0 | 597.5 | 2.14× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 499.0 | 233.5 | 2.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,299.5 | 608.0 | 2.14× faster |
| absolute | 1,024 elements | 631.0 | 293.9 | 2.15× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,409.0 | 656.0 | 2.15× faster |
| argmax | 1,024 elements | 1,121.0 | 521.6 | 2.15× faster |
| integer divmod | 3 elements, int64 | 967.8 | 450.3 | 2.15× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,610.0 | 2,142.5 | 2.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,009.5 | 1,397.5 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,825.0 | 2,240.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,328.0 | 8,495.0 | 2.16× faster |
| copy | 3 elements | 435.4 | 201.7 | 2.16× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,122.5 | 520.0 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 753.5 | 349.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,808.5 | 3,153.5 | 2.16× faster |
| Array method: astype | 3 elements | 309.2 | 143.2 | 2.16× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,034.0 | 941.0 | 2.16× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,011.5 | 2,318.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,155.0 | 1,458.5 | 2.16× faster |
| integer remainder | 3 elements, int64 | 384.7 | 177.7 | 2.16× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 2,263.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,231.5 | 568.5 | 2.17× faster |
| integer mod | 3 elements, int64 | 385.1 | 177.7 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,813.5 | 3,144.0 | 2.17× faster |
| Output reuse: signbit | 8 × 3, float64 | 382.0 | 176.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,079.0 | 1,418.5 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 799.0 | 368.0 | 2.17× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,060.5 | 949.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,875.0 | 862.5 | 2.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,154.5 | 2,828.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,343.0 | 1,536.0 | 2.18× faster |
| Output reuse: isfinite | 8 × 3, float64 | 396.8 | 182.3 | 2.18× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,596.0 | 2,111.5 | 2.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,069.5 | 1,409.5 | 2.18× faster |
| empty like | 1,024 elements | 339.2 | 155.7 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,890.0 | 2,244.0 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,211.0 | 555.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,739.5 | 1,713.0 | 2.18× faster |
| Output reuse: sign | 8 × 3, float64 | 408.1 | 186.9 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,960.0 | 1,813.5 | 2.18× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,287.5 | 589.5 | 2.18× faster |
| Array method: copy | 1,024 elements | 416.3 | 190.6 | 2.18× faster |
| split | 1,024 elements | 6,283.7 | 2,876.2 | 2.18× faster |
| right shift | 3 elements | 362.9 | 166.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,697.0 | 2,148.5 | 2.19× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,149.5 | 525.5 | 2.19× faster |
| Output reuse: sqrt | 8 × 3, float64 | 378.5 | 173.0 | 2.19× faster |
| tan | 3 elements | 342.7 | 156.3 | 2.19× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,337.0 | 608.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,260.0 | 572.5 | 2.20× faster |
| integer power | 3 elements, int64 | 365.8 | 166.2 | 2.20× faster |
| integer pow | 3 elements, int64 | 365.6 | 166.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 804.5 | 365.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,129.0 | 512.0 | 2.21× faster |
| bitwise xor | 3 elements | 364.1 | 165.1 | 2.21× faster |
| isnan | 3 elements | 376.4 | 170.6 | 2.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,607.0 | 5,712.5 | 2.21× faster |
| Output reuse: isinf | 8 × 3, float64 | 397.3 | 179.8 | 2.21× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,268.0 | 573.5 | 2.21× faster |
| integer less equal | 3 elements, int64 | 366.5 | 165.7 | 2.21× faster |
| bitwise or | 3 elements | 363.6 | 164.2 | 2.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,777.0 | 1,705.0 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 868.5 | 392.0 | 2.22× faster |
| hypot | 3 elements | 375.7 | 169.4 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,465.0 | 660.5 | 2.22× faster |
| bitwise and | 3 elements | 363.8 | 164.0 | 2.22× faster |
| integer less | 3 elements, int64 | 366.9 | 165.3 | 2.22× faster |
| minimum | 3 elements | 381.7 | 171.7 | 2.22× faster |
| isinf | 3 elements | 378.5 | 170.2 | 2.22× faster |
| Output reuse: isnan | 8 × 3, float64 | 397.2 | 178.6 | 2.22× faster |
| cos | 3 elements | 342.5 | 153.9 | 2.23× faster |
| integer equal | 3 elements, int64 | 367.2 | 164.9 | 2.23× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,285.0 | 577.0 | 2.23× faster |
| integer greater equal | 3 elements, int64 | 367.4 | 164.9 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 795.5 | 357.0 | 2.23× faster |
| unique: return counts | 512 elements | 12,228.2 | 5,486.2 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,041.0 | 1,364.0 | 2.23× faster |
| isfinite | 3 elements | 381.1 | 170.9 | 2.23× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,223.0 | 1,445.0 | 2.23× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,323.0 | 593.0 | 2.23× faster |
| integer greater | 3 elements, int64 | 367.7 | 164.8 | 2.23× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,315.5 | 589.5 | 2.23× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,327.0 | 1,490.5 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 862.0 | 386.0 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,302.0 | 1,478.0 | 2.23× faster |
| left shift | 3 elements | 368.9 | 165.1 | 2.23× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,970.5 | 11,164.0 | 2.24× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.0 | 496.5 | 2.24× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,352.5 | 603.0 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 796.5 | 355.0 | 2.24× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,340.0 | 597.0 | 2.24× faster |
| sin out | 8 elements | 432.8 | 192.8 | 2.24× faster |
| arccos | 3 elements | 338.1 | 150.5 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,132.5 | 504.0 | 2.25× faster |
| sinh | 1,024 elements | 13,966.4 | 6,208.8 | 2.25× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,962.5 | 3,094.5 | 2.25× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 831.4 | 369.1 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,005.0 | 2,218.0 | 2.26× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 989.5 | 438.5 | 2.26× faster |
| Output reuse: tan | 8 × 3, float64 | 549.4 | 243.4 | 2.26× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,336.5 | 592.0 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,083.5 | 8,450.5 | 2.26× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,139.5 | 504.0 | 2.26× faster |
| array split | 3 elements | 4,953.8 | 2,190.3 | 2.26× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,973.3 | 2,197.2 | 2.26× faster |
| sin | 3 elements | 342.1 | 151.1 | 2.26× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 746.0 | 329.0 | 2.27× faster |
| Output reuse: invert | 8 × 3, int64 | 378.9 | 166.9 | 2.27× faster |
| not equal | 3 elements | 377.1 | 166.1 | 2.27× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,337.0 | 588.5 | 2.27× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,327.0 | 584.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,490.0 | 11,216.5 | 2.27× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,851.5 | 2,134.0 | 2.27× faster |
| sqrt out | 8 elements | 374.8 | 164.8 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,382.5 | 1,485.5 | 2.28× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,289.0 | 11,104.5 | 2.28× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 512.0 | 224.5 | 2.28× faster |
| Array protocol: pickle | 3 int64 elements | 4,279.6 | 1,876.4 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,315.0 | 8,028.0 | 2.28× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,207.6 | 1,404.4 | 2.28× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,351.0 | 591.5 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,262.5 | 552.0 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 875.0 | 382.5 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 750.5 | 328.0 | 2.29× faster |
| less | 3 elements | 379.6 | 165.8 | 2.29× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,247.9 | 1,418.6 | 2.29× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.5 | 2,137.0 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 852.0 | 371.5 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,180.0 | 514.5 | 2.29× faster |
| equal | 3 elements | 378.9 | 165.2 | 2.29× faster |
| Output reuse: abs | 8 × 3, float64 | 392.3 | 171.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,237.0 | 539.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,823.5 | 794.0 | 2.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,440.0 | 626.5 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,269.0 | 552.0 | 2.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,108.5 | 2,221.5 | 2.30× faster |
| Output reuse: right shift | 8 × 3, int64 | 738.8 | 321.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,576.5 | 8,071.0 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 821.5 | 356.0 | 2.31× faster |
| greater | 3 elements | 378.9 | 164.1 | 2.31× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,972.0 | 1,716.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,009.0 | 11,236.0 | 2.31× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,153.0 | 7,396.0 | 2.32× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,058.5 | 2,180.0 | 2.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,884.0 | 1,242.5 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 878.0 | 377.5 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,310.5 | 563.0 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,472.0 | 632.0 | 2.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,967.5 | 2,130.0 | 2.33× faster |
| Output reuse: positive | 8 × 3, float64 | 393.1 | 168.5 | 2.33× faster |
| 3D vector component-wise division | pre-existing rows | 386.3 | 165.4 | 2.34× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,026.5 | 439.5 | 2.34× faster |
| integer operator.power | 1,024 elements, int64 | 2,379.6 | 1,016.9 | 2.34× faster |
| isneginf | 1,024 elements | 1,791.7 | 765.6 | 2.34× faster |
| where | 1,024 elements | 1,720.8 | 735.2 | 2.34× faster |
| integer not equal | 3 elements, int64 | 389.1 | 165.9 | 2.35× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,486.0 | 633.0 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 1,703.5 | 2.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,855.5 | 790.0 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,411.5 | 2,303.0 | 2.35× faster |
| 2D vector component-wise division | pre-existing rows | 385.5 | 163.8 | 2.35× faster |
| Output reuse: left shift | 8 × 3, int64 | 738.7 | 313.7 | 2.35× faster |
| Output reuse: cos | 8 × 3, float64 | 526.3 | 223.5 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,208.5 | 2,208.0 | 2.36× faster |
| Output reuse: fabs | 8 × 3, float64 | 400.6 | 169.5 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,392.5 | 2,275.0 | 2.37× faster |
| maximum | 3 elements | 381.5 | 160.9 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,409.5 | 2,280.5 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,534.0 | 10,754.5 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,244.5 | 524.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,275.5 | 3,482.0 | 2.38× faster |
| operator.floordiv | 3 elements | 413.9 | 174.1 | 2.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,144.0 | 2,162.5 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,432.0 | 2,283.0 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,994.5 | 1,258.5 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,474.0 | 618.5 | 2.38× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,503.4 | 11,118.4 | 2.38× faster |
| shape | 3 elements | 203.6 | 85.4 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,429.5 | 2,277.0 | 2.38× faster |
| integer multiply | 3 elements, int64 | 364.5 | 152.7 | 2.39× faster |
| searchsorted | 1,024 elements | 14,667.3 | 6,142.6 | 2.39× faster |
| split | 3 elements | 5,574.3 | 2,333.2 | 2.39× faster |
| transpose | 16 × 64 | 361.4 | 151.0 | 2.39× faster |
| integer subtract | 3 elements, int64 | 362.5 | 151.1 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,078.5 | 3,365.0 | 2.40× faster |
| array equal | 1,024 elements | 1,712.2 | 712.5 | 2.40× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,466.0 | 610.0 | 2.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,844.5 | 1,183.5 | 2.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,025.0 | 1,258.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 869.0 | 361.5 | 2.40× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,563.6 | 1,066.2 | 2.40× faster |
| less equal | 3 elements | 399.4 | 165.8 | 2.41× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,907.5 | 2,037.0 | 2.41× faster |
| integer minimum | 3 elements, int64 | 373.2 | 154.8 | 2.41× faster |
| integer add | 3 elements, int64 | 369.9 | 153.2 | 2.41× faster |
| integer operator.remainder | 3 elements, int64 | 408.1 | 168.9 | 2.42× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 878.7 | 363.5 | 2.42× faster |
| result type | 1,024 elements | 183.5 | 75.8 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 892.5 | 368.5 | 2.42× faster |
| result type | 3 elements | 183.6 | 75.8 | 2.42× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,843.0 | 1,586.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,060.5 | 10,734.5 | 2.43× faster |
| floor | 3 elements | 359.2 | 147.9 | 2.43× faster |
| shape | 1,024 elements | 203.0 | 83.5 | 2.43× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,663.0 | 7,257.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,793.5 | 1,147.5 | 2.43× faster |
| Output reuse: round | 8 × 3, float64 | 964.3 | 395.9 | 2.44× faster |
| squared distance | 1,024 elements | 1,709.5 | 701.5 | 2.44× faster |
| matmul | 1,024 elements | 884.4 | 362.9 | 2.44× faster |
| transpose | 1 × 3 | 367.5 | 150.7 | 2.44× faster |
| ceil | 3 elements | 358.5 | 147.0 | 2.44× faster |
| isscalar | 1,024 elements | 687.7 | 281.6 | 2.44× faster |
| Output reuse: tan | 512 × 3, float64 | 11,174.5 | 4,571.7 | 2.44× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,810.0 | 7,279.0 | 2.45× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,078.5 | 8,614.1 | 2.45× faster |
| greater equal | 3 elements | 402.7 | 164.4 | 2.45× faster |
| Output reuse: hypot | 8 × 3, float64 | 809.6 | 330.5 | 2.45× faster |
| logical and | 3 elements | 389.3 | 158.9 | 2.45× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,004.5 | 1,223.0 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,092.0 | 9,801.5 | 2.46× faster |
| integer operator.equal | 3 elements, int64 | 393.4 | 159.9 | 2.46× faster |
| integer operator.greater | 3 elements, int64 | 395.7 | 160.8 | 2.46× faster |
| integer operator.less | 3 elements, int64 | 394.2 | 160.1 | 2.46× faster |
| nonzero | 3 elements | 516.7 | 209.7 | 2.46× faster |
| Output reuse: negative | 8 × 3, float64 | 421.1 | 170.9 | 2.46× faster |
| integer operator.less equal | 3 elements, int64 | 395.0 | 160.3 | 2.46× faster |
| integer operator.power | 3 elements, int64 | 385.9 | 156.6 | 2.46× faster |
| isscalar | 3 elements | 689.6 | 279.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,130.0 | 457.5 | 2.47× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,286.2 | 925.6 | 2.47× faster |
| vstack | 1,024 elements | 2,378.7 | 961.8 | 2.47× faster |
| Output reuse: sin | 8 × 3, float64 | 552.2 | 223.0 | 2.48× faster |
| integer operator.greater equal | 3 elements, int64 | 395.2 | 159.5 | 2.48× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,024.0 | 7,262.5 | 2.48× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,242.0 | 902.0 | 2.49× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,269.0 | 1,715.0 | 2.49× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,474.5 | 993.9 | 2.49× faster |
| integer positive | 3 elements, int64 | 329.2 | 131.9 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,496.0 | 9,812.5 | 2.50× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,321.2 | 528.0 | 2.50× faster |
| operator.xor | 3 elements | 394.5 | 157.5 | 2.50× faster |
| integer pow | 1,024 elements, int64 | 2,574.3 | 1,026.9 | 2.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,921.0 | 764.0 | 2.51× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,600.5 | 7,397.5 | 2.51× faster |
| integer power | 1,024 elements, int64 | 2,514.1 | 999.2 | 2.52× faster |
| bitwise invert | 3 elements | 330.7 | 131.4 | 2.52× faster |
| invert | 3 elements | 330.1 | 131.1 | 2.52× faster |
| integer operator.bitwise and | 3 elements, int64 | 395.1 | 156.9 | 2.52× faster |
| Arguments: tobytes order | 8 × 3, float64 | 379.5 | 150.7 | 2.52× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,374.0 | 1,736.5 | 2.52× faster |
| integer operator.bitwise or | 3 elements, int64 | 395.9 | 157.1 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 809.0 | 321.0 | 2.52× faster |
| bitwise not | 3 elements | 330.6 | 131.1 | 2.52× faster |
| unravel index | 3 elements | 786.8 | 311.8 | 2.52× faster |
| reshape | 1,024 elements | 632.7 | 250.7 | 2.52× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,398.0 | 553.5 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,334.0 | 1,715.5 | 2.53× faster |
| integer negative | 3 elements, int64 | 334.9 | 132.4 | 2.53× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 577.1 | 228.1 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,652.0 | 9,345.5 | 2.53× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 816.5 | 322.0 | 2.54× faster |
| positive | 3 elements | 334.7 | 131.9 | 2.54× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 684.0 | 269.5 | 2.54× faster |
| operator.left shift | 3 elements | 397.8 | 156.7 | 2.54× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,275.0 | 502.0 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,606.5 | 1,811.0 | 2.54× faster |
| array equiv | 1,024 elements | 2,117.4 | 830.9 | 2.55× faster |
| linspace: dtype=int64 | 512 samples | 7,106.7 | 2,787.5 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,376.5 | 1,716.5 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,710.5 | 9,294.5 | 2.55× faster |
| divmod | 3 elements | 980.8 | 384.3 | 2.55× faster |
| logical not | 3 elements | 336.4 | 131.8 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,349.0 | 1,701.5 | 2.56× faster |
| interp.unordered | 3 elements | 806.0 | 315.3 | 2.56× faster |
| sign | 3 elements | 341.8 | 133.7 | 2.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,519.0 | 594.0 | 2.56× faster |
| Output reuse: take | 512 × 3, float64 | 3,680.8 | 1,438.6 | 2.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,493.0 | 2,144.0 | 2.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,398.5 | 545.5 | 2.56× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,938.5 | 7,771.0 | 2.57× faster |
| Output reuse: vecdot | 8 × 3, float64 | 969.3 | 377.1 | 2.57× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,704.0 | 1,439.0 | 2.57× faster |
| integer abs | 3 elements, int64 | 330.6 | 128.3 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,012.0 | 1,167.0 | 2.58× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,381.0 | 1,696.5 | 2.58× faster |
| integer operator.not equal | 3 elements, int64 | 414.1 | 160.3 | 2.58× faster |
| integer absolute | 3 elements, int64 | 331.8 | 128.3 | 2.59× faster |
| integer maximum | 3 elements, int64 | 373.0 | 144.1 | 2.59× faster |
| random.rand | 3 elements | 518.9 | 200.4 | 2.59× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,191.4 | 846.2 | 2.59× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,214.0 | 1,627.0 | 2.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,122.5 | 1,591.5 | 2.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,021.5 | 1,549.5 | 2.60× faster |
| interp | 3 elements | 802.1 | 308.7 | 2.60× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,602.0 | 1,771.0 | 2.60× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,596.5 | 11,379.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,215.5 | 1,618.5 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,618.0 | 1,773.0 | 2.60× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,882.5 | 7,245.5 | 2.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,405.0 | 539.0 | 2.61× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,422.5 | 545.5 | 2.61× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,455.0 | 1,707.0 | 2.61× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,740.0 | 1,432.0 | 2.61× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,071.5 | 1,549.5 | 2.63× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 776.5 | 295.5 | 2.63× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 709.5 | 270.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,441.5 | 2,070.5 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,615.0 | 2,130.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,530.0 | 2,097.5 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,009.0 | 1,520.0 | 2.64× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,416.5 | 536.0 | 2.64× faster |
| operator.right shift | 3 elements | 418.4 | 158.3 | 2.64× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,363.5 | 1,650.5 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,727.5 | 1,408.5 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,597.5 | 2,113.5 | 2.65× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 697.0 | 263.0 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,794.0 | 1,428.5 | 2.66× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 789.5 | 297.0 | 2.66× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,416.0 | 532.0 | 2.66× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,660.0 | 2,126.0 | 2.66× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,535.0 | 1,703.0 | 2.66× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,042.5 | 1,142.5 | 2.66× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,406.5 | 528.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,486.5 | 2,057.5 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,479.5 | 554.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 820.0 | 307.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,774.0 | 1,038.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,779.0 | 1,414.0 | 2.67× faster |
| arcsinh | 1,024 elements | 17,085.1 | 6,391.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,761.0 | 1,404.0 | 2.68× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,408.0 | 524.5 | 2.68× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,318.5 | 491.0 | 2.69× faster |
| integer operator.subtract | 3 elements, int64 | 393.5 | 146.4 | 2.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,609.5 | 2,086.5 | 2.69× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,993.3 | 741.3 | 2.69× faster |
| frombuffer.offset | 1,024 elements | 478.5 | 177.8 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,656.0 | 2,101.5 | 2.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,685.5 | 2,109.5 | 2.70× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,397.5 | 518.5 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,431.5 | 531.0 | 2.70× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,396.5 | 518.0 | 2.70× faster |
| copy | 1,024 elements | 730.0 | 270.5 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,347.0 | 1,610.5 | 2.70× faster |
| dot | 1,024 elements | 641.8 | 237.5 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,367.5 | 505.5 | 2.71× faster |
| in-place right shift | 1,024 elements | 1,378.5 | 509.5 | 2.71× faster |
| frombuffer.offset | 3 elements | 481.9 | 178.1 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,285.5 | 1,213.5 | 2.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,396.0 | 1,621.5 | 2.71× faster |
| integer operator.multiply | 3 elements, int64 | 394.2 | 145.4 | 2.71× faster |
| around.decimals | 3 elements | 2,329.2 | 858.7 | 2.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,418.0 | 522.5 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,235.5 | 1,190.5 | 2.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,388.0 | 1,614.5 | 2.72× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,505.5 | 10,113.0 | 2.72× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,476.0 | 542.0 | 2.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,910.5 | 1,434.5 | 2.73× faster |
| sqrt | 3 elements | 327.5 | 120.1 | 2.73× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 754.0 | 276.0 | 2.73× faster |
| integer operator.add | 3 elements, int64 | 395.6 | 144.8 | 2.73× faster |
| round.decimals | 3 elements | 2,347.8 | 859.2 | 2.73× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 412.8 | 151.0 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,759.5 | 1,375.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,389.5 | 1,237.0 | 2.74× faster |
| count nonzero | 3 elements | 269.1 | 97.8 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,506.0 | 547.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,315.5 | 1,562.0 | 2.76× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 753.0 | 271.5 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,959.0 | 2,143.5 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,372.0 | 1,212.0 | 2.78× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,666.5 | 7,065.0 | 2.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,384.5 | 497.0 | 2.79× faster |
| tan | 1,024 elements | 8,128.1 | 2,914.8 | 2.79× faster |
| abs | 3 elements | 342.8 | 122.9 | 2.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,533.5 | 1,625.0 | 2.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,463.0 | 1,599.5 | 2.79× faster |
| 3D vector absolute value | pre-existing rows | 343.1 | 122.9 | 2.79× faster |
| absolute | 3 elements | 343.3 | 122.9 | 2.79× faster |
| 2D vector absolute value | pre-existing rows | 343.0 | 122.6 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,910.0 | 1,396.5 | 2.80× faster |
| integer operator.invert | 3 elements, int64 | 349.8 | 124.7 | 2.81× faster |
| sin out | 512 elements | 4,016.2 | 1,425.1 | 2.82× faster |
| fliplr | 1,024 elements | 349.3 | 123.7 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,457.5 | 2,286.5 | 2.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,369.0 | 2,255.0 | 2.82× faster |
| integer divide | 3 elements, int64 | 830.7 | 294.1 | 2.82× faster |
| vstack | 3 elements | 1,829.2 | 647.6 | 2.82× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,376.0 | 487.0 | 2.83× faster |
| Arguments: index range | 512 × 3, float64 | 26,936.1 | 9,515.9 | 2.83× faster |
| integer operator.negative | 3 elements, int64 | 354.0 | 125.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,594.5 | 2,328.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,497.5 | 1,234.5 | 2.83× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 739.5 | 261.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,495.0 | 2,290.0 | 2.84× faster |
| integer true divide | 3 elements, int64 | 835.0 | 294.3 | 2.84× faster |
| inner | 1,024 elements | 805.5 | 283.8 | 2.84× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,495.8 | 526.4 | 2.84× faster |
| fliplr | 3 elements | 348.7 | 122.7 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,640.0 | 2,335.5 | 2.84× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,079.0 | 7,411.0 | 2.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,503.0 | 528.0 | 2.85× faster |
| sort | 3 elements, non-monotonic | 808.6 | 283.5 | 2.85× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,388.0 | 1,537.0 | 2.85× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,476.5 | 516.5 | 2.86× faster |
| broadcast arrays | 1,024 elements | 1,049.4 | 366.8 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,384.5 | 483.5 | 2.86× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,505.5 | 525.3 | 2.87× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,429.5 | 1,196.5 | 2.87× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,895.6 | 4,487.2 | 2.87× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,524.5 | 7,485.0 | 2.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,773.0 | 2,703.0 | 2.88× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 774.5 | 269.0 | 2.88× faster |
| reshape | 3 elements | 670.8 | 232.9 | 2.88× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,480.5 | 513.5 | 2.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,466.0 | 4,668.0 | 2.88× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,404.5 | 3,259.4 | 2.89× faster |
| integer operator.absolute | 3 elements, int64 | 351.0 | 121.6 | 2.89× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,430.5 | 5,343.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,741.0 | 2,329.5 | 2.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,394.5 | 480.5 | 2.90× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,775.0 | 2,674.5 | 2.91× faster |
| Array protocol: iter | 1,024 int64 elements | 28,974.8 | 9,966.6 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,419.5 | 488.0 | 2.91× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,436.8 | 493.4 | 2.91× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,588.0 | 1,231.5 | 2.91× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.4 | 734.6 | 2.91× faster |
| broadcast arrays | 3 elements | 1,072.3 | 367.5 | 2.92× faster |
| isposinf | 1,024 elements | 2,231.9 | 764.9 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,540.5 | 1,213.0 | 2.92× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,041.0 | 7,187.5 | 2.93× faster |
| diff | 1,024 elements | 2,551.6 | 870.0 | 2.93× faster |
| arccos | 1,024 elements | 6,369.6 | 2,170.9 | 2.93× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,151.1 | 731.6 | 2.94× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 786.0 | 267.0 | 2.94× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,381.5 | 468.5 | 2.95× faster |
| column stack | 3 elements | 1,677.3 | 568.6 | 2.95× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,389.5 | 471.0 | 2.95× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,478.5 | 500.0 | 2.96× faster |
| in-place bitwise or | 1,024 elements | 1,213.0 | 410.0 | 2.96× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,445.7 | 826.6 | 2.96× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,545.8 | 8,970.9 | 2.96× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,241.4 | 418.2 | 2.97× faster |
| flatnonzero | 3 elements | 890.2 | 299.8 | 2.97× faster |
| in-place mod | 3 elements | 972.5 | 327.5 | 2.97× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,600.0 | 7,272.0 | 2.97× faster |
| Output reuse: minimum | 8 × 3, float64 | 653.5 | 219.3 | 2.98× faster |
| Output reuse: fmin | 8 × 3, float64 | 657.5 | 220.6 | 2.98× faster |
| Output reuse: cos | 512 × 3, float64 | 10,678.0 | 3,572.8 | 2.99× faster |
| squared length | 1,024 elements | 689.1 | 230.3 | 2.99× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,170.5 | 5,067.5 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,479.5 | 494.0 | 2.99× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,456.0 | 486.0 | 3.00× faster |
| negative | 3 elements | 364.7 | 121.4 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,482.0 | 493.0 | 3.01× faster |
| Output reuse: maximum | 8 × 3, float64 | 658.7 | 219.1 | 3.01× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,465.6 | 1,151.4 | 3.01× faster |
| Output reuse: sin | 512 × 3, float64 | 10,378.1 | 3,446.7 | 3.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,475.5 | 489.0 | 3.02× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 659.6 | 218.6 | 3.02× faster |
| ptp | 1,024 elements | 2,379.0 | 787.9 | 3.02× faster |
| integer positive | 1,024 elements, int64 | 575.2 | 190.1 | 3.03× faster |
| integer operator.positive | 3 elements, int64 | 379.6 | 125.4 | 3.03× faster |
| argmin | 1,024 elements | 1,114.5 | 367.8 | 3.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,124.5 | 2,676.0 | 3.04× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,289.4 | 752.0 | 3.04× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,526.5 | 501.0 | 3.05× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 790.5 | 259.0 | 3.05× faster |
| bool | scalar 1,024 | 255.5 | 83.7 | 3.05× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,682.5 | 5,129.0 | 3.06× faster |
| Output reuse: clip | 8 × 3, float64 | 1,821.0 | 595.3 | 3.06× faster |
| moveaxis | 1 × 3 | 2,088.2 | 682.6 | 3.06× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,397.0 | 456.5 | 3.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,420.5 | 464.0 | 3.06× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,469.5 | 480.0 | 3.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,429.0 | 4,383.5 | 3.06× faster |
| in-place bitwise xor | 1,024 elements | 1,226.5 | 400.0 | 3.07× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,521.5 | 496.0 | 3.07× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,055.6 | 344.1 | 3.07× faster |
| integer operator.add | 1,024 elements, int64 | 1,228.9 | 399.3 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,507.5 | 489.5 | 3.08× faster |
| 2D vector unary plus | pre-existing rows | 386.2 | 125.1 | 3.09× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,244.9 | 403.0 | 3.09× faster |
| 3D vector unary plus | pre-existing rows | 387.0 | 125.2 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,808.0 | 1,554.5 | 3.09× faster |
| bool | scalar 3 | 255.4 | 82.5 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,392.0 | 449.5 | 3.10× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,533.5 | 494.5 | 3.10× faster |
| linspace: endpoint=False | 512 samples | 4,780.6 | 1,537.5 | 3.11× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 620.9 | 199.6 | 3.11× faster |
| operator.matmul | 1,024 elements | 934.6 | 300.2 | 3.11× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,225.8 | 1,034.4 | 3.12× faster |
| array equal | 3 elements | 1,248.2 | 399.8 | 3.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,448.0 | 463.5 | 3.12× faster |
| Array protocol: contains | 1,024 int64 elements | 1,783.9 | 570.7 | 3.13× faster |
| sin | 1,024 elements | 6,838.4 | 2,187.7 | 3.13× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,205.5 | 4,863.0 | 3.13× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,747.5 | 1,518.0 | 3.13× faster |
| diag | 32 elements | 1,416.6 | 452.4 | 3.13× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,368.0 | 434.5 | 3.15× faster |
| Array method: sum | 1,024 elements | 778.2 | 247.1 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,729.0 | 3,717.0 | 3.16× faster |
| diag | 3 elements | 1,114.1 | 353.0 | 3.16× faster |
| Output reuse: fmax | 8 × 3, float64 | 654.3 | 207.0 | 3.16× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 653.4 | 205.9 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,145.5 | 1,305.0 | 3.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,774.0 | 4,019.5 | 3.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,890.0 | 4,040.0 | 3.19× faster |
| moveaxis | 16 × 64 | 2,128.3 | 665.9 | 3.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,182.5 | 1,308.5 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,441.5 | 450.5 | 3.20× faster |
| distance | 1,024 elements | 2,404.8 | 751.5 | 3.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,077.5 | 1,273.5 | 3.20× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,625.5 | 1,756.9 | 3.20× faster |
| stack | 1,024 elements | 2,803.2 | 874.7 | 3.20× faster |
| Arguments: unique equal nan | 512 elements | 10,859.4 | 3,384.5 | 3.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,096.5 | 1,276.5 | 3.21× faster |
| Array method: prod | 3 elements | 674.2 | 210.0 | 3.21× faster |
| integer operator.true divide | 3 elements, int64 | 897.7 | 279.5 | 3.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,587.0 | 1,426.5 | 3.22× faster |
| array equiv | 3 elements | 1,607.5 | 499.9 | 3.22× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,608.0 | 1,432.0 | 3.22× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,580.5 | 1,422.5 | 3.22× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,052.0 | 634.9 | 3.23× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,513.0 | 468.0 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,099.5 | 3,742.0 | 3.23× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,609.5 | 1,422.0 | 3.24× faster |
| linspace: dtype=bool | 512 samples | 6,416.0 | 1,978.3 | 3.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,973.3 | 608.4 | 3.24× faster |
| Array method: min | 3 elements | 545.2 | 168.0 | 3.25× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,989.2 | 920.5 | 3.25× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 367.4 | 113.0 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,830.0 | 3,946.0 | 3.25× faster |
| diff | 3 elements | 1,784.4 | 548.0 | 3.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,835.5 | 3,941.0 | 3.26× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,664.0 | 1,432.0 | 3.26× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,537.5 | 1,389.0 | 3.27× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,692.5 | 1,434.5 | 3.27× faster |
| nanmax | 1,024 elements, finite/NaN | 2,838.1 | 867.5 | 3.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,447.5 | 441.5 | 3.28× faster |
| all | 1,024 elements | 2,086.1 | 635.8 | 3.28× faster |
| integer operator.positive | 1,024 elements, int64 | 623.1 | 189.8 | 3.28× faster |
| Output reuse: stack | 8 × 3, float64 | 2,409.3 | 732.0 | 3.29× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,651.0 | 1,715.5 | 3.29× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,455.3 | 441.6 | 3.30× faster |
| where(condition): 2d | 512 × 2 | 5,469.5 | 1,657.5 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,207.0 | 1,577.0 | 3.30× faster |
| Output reuse: not equal | 8 × 3, float64 | 639.7 | 193.6 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,246.0 | 1,586.0 | 3.31× faster |
| in-place floor divide | 3 elements | 1,002.5 | 303.0 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,076.5 | 3,650.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,033.0 | 1,217.0 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,642.5 | 1,702.5 | 3.31× faster |
| Output reuse: copysign | 8 × 3, float64 | 635.7 | 191.6 | 3.32× faster |
| Array method: any | 3 elements | 1,088.0 | 327.8 | 3.32× faster |
| Array method: max | 3 elements | 554.5 | 166.9 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,187.5 | 3,667.5 | 3.32× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,520.3 | 457.0 | 3.33× faster |
| trace | 32 × 32 | 1,043.9 | 312.5 | 3.34× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,975.5 | 890.7 | 3.34× faster |
| linspace: dtype=float64 | 512 samples | 5,812.2 | 1,739.7 | 3.34× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,859.0 | 1,454.0 | 3.34× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,657.0 | 1,392.5 | 3.34× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,665.0 | 1,692.0 | 3.35× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,191.0 | 1,251.0 | 3.35× faster |
| trace | 1 × 3 | 986.0 | 294.3 | 3.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,687.0 | 1,696.5 | 3.35× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,745.5 | 1,415.0 | 3.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,442.5 | 430.0 | 3.35× faster |
| Output reuse: equal | 8 × 3, float64 | 638.8 | 190.3 | 3.36× faster |
| Output reuse: less equal | 8 × 3, float64 | 636.6 | 189.0 | 3.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,469.5 | 435.5 | 3.37× faster |
| Output reuse: greater | 8 × 3, float64 | 636.7 | 188.6 | 3.38× faster |
| 3D vector negation | pre-existing rows | 389.6 | 115.2 | 3.38× faster |
| 2D vector negation | pre-existing rows | 388.3 | 114.8 | 3.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,465.5 | 433.0 | 3.38× faster |
| Output reuse: less | 8 × 3, float64 | 636.7 | 188.1 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,065.0 | 904.7 | 3.39× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,509.2 | 444.9 | 3.39× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 834.5 | 246.0 | 3.39× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,426.5 | 420.0 | 3.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,245.0 | 366.0 | 3.40× faster |
| Output reuse: positive | 512 × 3, float64 | 1,006.1 | 295.5 | 3.40× faster |
| cumsum | 1,024 elements | 3,972.3 | 1,166.0 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,206.5 | 3,287.0 | 3.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,715.0 | 4,011.5 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,293.0 | 3,592.5 | 3.42× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,767.3 | 1,100.3 | 3.42× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,494.0 | 1,602.0 | 3.43× faster |
| Output reuse: greater equal | 8 × 3, float64 | 640.8 | 186.2 | 3.44× faster |
| Output reuse: argmin | 8 × 3, float64 | 932.7 | 270.8 | 3.44× faster |
| take | 3 elements | 857.6 | 248.8 | 3.45× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,464.5 | 424.5 | 3.45× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,181.0 | 342.0 | 3.45× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,034.8 | 588.8 | 3.46× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,495.5 | 3,612.5 | 3.46× faster |
| rollaxis | 1 × 3 | 618.2 | 178.7 | 3.46× faster |
| eye | 2 × 2 | 1,147.4 | 331.4 | 3.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,535.5 | 1,598.5 | 3.46× faster |
| Arguments: searchsorted right | 512 elements | 1,040.7 | 300.5 | 3.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,507.0 | 435.0 | 3.46× faster |
| ix  | 1,024 elements | 1,866.4 | 537.8 | 3.47× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,898.4 | 1,122.5 | 3.47× faster |
| Output reuse: argmax | 8 × 3, float64 | 931.6 | 268.2 | 3.47× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,891.3 | 544.0 | 3.48× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,396.8 | 2,126.5 | 3.48× faster |
| cos | 1,024 elements | 7,613.4 | 2,188.6 | 3.48× faster |
| nanmin | 1,024 elements, finite/NaN | 2,781.2 | 799.2 | 3.48× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,289.5 | 369.5 | 3.49× faster |
| Arguments: index range | 8 × 3, float64 | 2,276.9 | 652.2 | 3.49× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,291.5 | 3,231.5 | 3.49× faster |
| hstack | 1,024 elements | 1,857.3 | 530.9 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,267.0 | 362.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,724.0 | 3,347.0 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,358.5 | 3,526.5 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,263.5 | 1,216.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,796.5 | 3,360.0 | 3.51× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,916.0 | 544.9 | 3.52× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,523.0 | 1,850.0 | 3.53× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,074.0 | 3,984.0 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,569.0 | 3,274.0 | 3.53× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 731.9 | 206.9 | 3.54× faster |
| rollaxis | 16 × 64 | 623.4 | 176.2 | 3.54× faster |
| intp | scalar 1,024 | 289.5 | 81.7 | 3.54× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,424.5 | 1,811.5 | 3.55× faster |
| int64 | scalar 3 | 289.3 | 81.4 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,249.0 | 1,195.0 | 3.56× faster |
| full | 1,024 elements | 1,055.1 | 296.6 | 3.56× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,567.5 | 440.0 | 3.56× faster |
| intp | scalar 3 | 290.6 | 81.4 | 3.57× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,374.5 | 385.0 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,868.0 | 3,880.5 | 3.57× faster |
| ix  | 3 elements | 1,866.7 | 521.1 | 3.58× faster |
| int64 | scalar 1,024 | 289.9 | 80.9 | 3.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,491.5 | 3,485.5 | 3.58× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,989.0 | 3,898.0 | 3.59× faster |
| cross | 1,024 × 3 | 22,982.2 | 6,394.7 | 3.59× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,766.1 | 1,045.9 | 3.60× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,256.4 | 1,719.9 | 3.64× faster |
| in-place bitwise and | 1,024 elements | 1,211.0 | 332.5 | 3.64× faster |
| full like | 1,024 elements | 1,244.4 | 340.7 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,888.0 | 3,252.5 | 3.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 5,751.0 | 1,566.0 | 3.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,159.5 | 3,579.5 | 3.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,837.5 | 1,315.5 | 3.68× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,268.3 | 888.0 | 3.68× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,723.0 | 1,819.0 | 3.70× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,575.0 | 425.5 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,777.0 | 1,288.0 | 3.71× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,454.1 | 661.3 | 3.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,846.5 | 1,301.0 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,142.0 | 1,108.5 | 3.74× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,086.0 | 1,092.5 | 3.74× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,223.0 | 326.5 | 3.75× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,852.5 | 1,026.9 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,725.0 | 1,257.5 | 3.76× faster |
| meshgrid | two 32-element vectors | 11,299.6 | 2,996.4 | 3.77× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,608.0 | 7,033.8 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,258.5 | 2,975.0 | 3.78× faster |
| in-place power | 3 elements | 520.5 | 137.5 | 3.79× faster |
| linspace: retstep=True | 512 samples | 5,441.2 | 1,436.5 | 3.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,476.5 | 3,553.5 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,101.0 | 1,078.5 | 3.80× faster |
| clip | 1,024 elements | 2,225.3 | 585.0 | 3.80× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,742.5 | 720.7 | 3.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,437.5 | 3,525.5 | 3.81× faster |
| eye | 32 × 32 | 1,615.5 | 423.6 | 3.81× faster |
| argwhere | 1,024 elements | 5,195.8 | 1,361.8 | 3.82× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,420.5 | 372.0 | 3.82× faster |
| Output reuse: sum | 512 × 3, float64 | 8,852.1 | 2,316.8 | 3.82× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,482.0 | 3,515.5 | 3.84× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,536.0 | 400.0 | 3.84× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,786.5 | 7,236.0 | 3.84× faster |
| Array protocol: iter | 3 int64 elements | 573.4 | 148.9 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.5 | 1,115.5 | 3.86× faster |
| outer | 1,024 elements | 12,008.5 | 3,090.9 | 3.89× faster |
| rad2deg | 1,024 elements | 1,760.8 | 452.5 | 3.89× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,312.0 | 593.0 | 3.90× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,051.4 | 525.6 | 3.90× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,329.5 | 1,358.0 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,293.0 | 2,875.0 | 3.93× faster |
| degrees | 1,024 elements | 1,760.3 | 447.7 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,212.5 | 1,325.0 | 3.93× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,729.7 | 438.2 | 3.95× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,730.6 | 438.0 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,396.5 | 1,614.5 | 3.96× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,276.5 | 7,128.0 | 3.97× faster |
| stack | 3 elements | 1,912.1 | 481.8 | 3.97× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,353.5 | 590.5 | 3.99× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 884.5 | 221.8 | 3.99× faster |
| ravel multi index | 3 elements | 1,035.2 | 259.3 | 3.99× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,219.0 | 554.0 | 4.01× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,990.7 | 3,237.5 | 4.01× faster |
| 2D vector addition | indexed row, tuple as left operand | 905.7 | 225.5 | 4.02× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 878.0 | 218.4 | 4.02× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,315.5 | 1,320.0 | 4.03× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,286.5 | 318.0 | 4.05× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,619.0 | 2,373.3 | 4.05× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 903.9 | 223.0 | 4.05× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,814.0 | 1,432.5 | 4.06× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,641.5 | 2,367.5 | 4.07× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,476.0 | 606.5 | 4.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,674.0 | 1,389.5 | 4.08× faster |
| expand dims | 3 elements | 1,325.8 | 324.5 | 4.09× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 887.1 | 217.1 | 4.09× faster |
| expand dims | 1,024 elements | 1,324.7 | 323.6 | 4.09× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 916.4 | 223.4 | 4.10× faster |
| 3D vector addition | indexed row, tuple as left operand | 921.5 | 224.6 | 4.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,205.0 | 1,268.5 | 4.10× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,292.0 | 558.5 | 4.10× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,237.5 | 545.0 | 4.11× faster |
| 2D vector addition | indexed row, tuple as right operand | 898.9 | 218.9 | 4.11× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 916.6 | 222.7 | 4.12× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,405.5 | 584.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,064.5 | 1,470.5 | 4.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,667.0 | 1,372.0 | 4.13× faster |
| matmul | 3 elements | 793.0 | 191.9 | 4.13× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,152.4 | 278.5 | 4.14× faster |
| amax | 1,024 elements | 1,486.7 | 359.2 | 4.14× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 913.3 | 220.4 | 4.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,275.0 | 549.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,384.5 | 1,299.0 | 4.15× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,215.6 | 533.7 | 4.15× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,554.5 | 1,337.5 | 4.15× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,001.0 | 1,445.0 | 4.15× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,002.1 | 721.4 | 4.16× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,693.0 | 1,367.5 | 4.16× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,347.0 | 563.5 | 4.17× faster |
| broadcast shapes | 1,024 elements | 1,143.0 | 274.2 | 4.17× faster |
| Arguments: searchsorted right | 8 elements | 1,005.3 | 240.7 | 4.18× faster |
| full like | 3 elements | 879.5 | 210.5 | 4.18× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 894.8 | 213.5 | 4.19× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,353.0 | 322.0 | 4.20× faster |
| amin | 1,024 elements | 1,480.3 | 352.1 | 4.20× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 942.4 | 224.1 | 4.21× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,595.0 | 617.0 | 4.21× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,335.5 | 553.0 | 4.22× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 924.6 | 218.6 | 4.23× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,502.0 | 591.0 | 4.23× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,581.0 | 609.0 | 4.24× faster |
| Array method: any | 1,024 elements | 1,394.0 | 328.8 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,359.5 | 320.5 | 4.24× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,383.0 | 561.5 | 4.24× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 924.2 | 217.5 | 4.25× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,789.7 | 2,067.3 | 4.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,726.5 | 641.0 | 4.25× faster |
| full | 3 elements | 710.9 | 167.1 | 4.25× faster |
| broadcast shapes | 3 elements | 1,169.4 | 274.5 | 4.26× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,388.0 | 560.0 | 4.26× faster |
| repeat | 3 elements | 837.5 | 196.3 | 4.27× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,261.0 | 529.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,555.0 | 597.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,583.5 | 603.0 | 4.28× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,200.6 | 280.2 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,535.0 | 591.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,523.5 | 588.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,353.5 | 547.5 | 4.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,620.5 | 609.5 | 4.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,021.5 | 1,398.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,528.5 | 1,283.0 | 4.31× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,379.5 | 552.0 | 4.31× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 949.5 | 220.2 | 4.31× faster |
| identity | 2 × 2 | 1,536.1 | 355.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,542.0 | 586.5 | 4.33× faster |
| where | 3 elements | 795.8 | 183.5 | 4.34× faster |
| 3D vector addition | indexed row, tuple as right operand | 952.0 | 219.5 | 4.34× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,556.5 | 589.0 | 4.34× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,551.5 | 1,969.6 | 4.34× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,762.5 | 636.0 | 4.34× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,212.1 | 278.6 | 4.35× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,650.0 | 608.5 | 4.35× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,868.0 | 9,370.5 | 4.36× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,514.0 | 576.0 | 4.36× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,632.0 | 602.5 | 4.37× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,594.0 | 1,278.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,784.0 | 1,319.5 | 4.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,340.5 | 533.5 | 4.39× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,672.0 | 607.0 | 4.40× faster |
| determinant | 32 × 32 | 9,641.6 | 2,189.8 | 4.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,289.5 | 9,369.5 | 4.41× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,545.3 | 1,712.1 | 4.41× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,489.0 | 1,245.0 | 4.41× faster |
| ones | 1,024 elements | 1,118.5 | 253.3 | 4.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,890.5 | 1,107.5 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,614.0 | 1,270.0 | 4.42× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,672.5 | 604.5 | 4.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,758.5 | 1,076.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,418.0 | 1,224.0 | 4.43× faster |
| positive | 1,024 elements | 842.0 | 190.2 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,650.5 | 598.5 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,220.0 | 501.0 | 4.43× faster |
| linalg.det | 32 × 32 | 9,640.9 | 2,175.3 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,579.0 | 1,258.5 | 4.43× faster |
| broadcast to | 3 elements | 2,076.9 | 468.3 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,679.5 | 604.0 | 4.44× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,326.0 | 524.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,521.0 | 567.5 | 4.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,683.5 | 604.0 | 4.44× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,475.0 | 556.5 | 4.45× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,653.0 | 596.0 | 4.45× faster |
| broadcast to | 1,024 elements | 2,079.2 | 466.8 | 4.45× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,315.5 | 519.0 | 4.46× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,576.0 | 577.0 | 4.46× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,604.0 | 583.0 | 4.47× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 559.5 | 4.47× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,557.0 | 571.5 | 4.47× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,622.2 | 808.9 | 4.48× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,292.5 | 511.5 | 4.48× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,951.9 | 658.5 | 4.48× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,079.0 | 1,132.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,519.0 | 561.0 | 4.49× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,575.5 | 573.0 | 4.49× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,678.5 | 595.5 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,678.5 | 1,261.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,706.5 | 601.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,413.5 | 1,202.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,051.5 | 1,120.0 | 4.51× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,409.5 | 1,199.0 | 4.51× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,521.5 | 557.5 | 4.52× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,584.0 | 570.0 | 4.53× faster |
| identity | 32 × 32 | 2,039.2 | 449.7 | 4.53× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,485.0 | 547.5 | 4.54× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,560.7 | 782.6 | 4.55× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,454.5 | 539.0 | 4.55× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,190.0 | 261.0 | 4.56× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,535.0 | 555.5 | 4.56× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,575.0 | 564.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,690.5 | 589.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,491.0 | 545.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,543.5 | 1,212.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,686.5 | 586.5 | 4.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,427.0 | 1,402.0 | 4.58× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,985.2 | 651.1 | 4.58× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,930.4 | 420.8 | 4.59× faster |
| ravel multi index | 1,024 elements | 5,804.1 | 1,264.1 | 4.59× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,058.2 | 1,101.5 | 4.59× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,923.0 | 636.0 | 4.60× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,783.5 | 6,256.5 | 4.60× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,610.5 | 567.0 | 4.60× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,537.0 | 550.0 | 4.61× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,569.5 | 557.0 | 4.61× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,562.0 | 554.5 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,576.0 | 557.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,709.5 | 1,234.5 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,780.0 | 601.0 | 4.63× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,370.0 | 512.0 | 4.63× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,081.9 | 1,097.3 | 4.63× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,501.0 | 540.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,751.5 | 594.0 | 4.63× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,733.0 | 6,202.5 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,792.0 | 602.5 | 4.63× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,689.5 | 580.0 | 4.64× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,746.5 | 592.0 | 4.64× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,662.0 | 573.5 | 4.64× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,828.3 | 393.7 | 4.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,168.5 | 1,112.5 | 4.65× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,808.5 | 603.5 | 4.65× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,716.5 | 583.5 | 4.66× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,649.0 | 569.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,494.0 | 535.5 | 4.66× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,058.8 | 2,150.7 | 4.68× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,797.0 | 598.0 | 4.68× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,544.0 | 541.5 | 4.70× faster |
| Output reuse: std | 512 × 3, float64 | 29,630.6 | 6,301.4 | 4.70× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,393.0 | 508.5 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,705.5 | 574.5 | 4.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,318.0 | 279.0 | 4.72× faster |
| Output reuse: radians | 512 × 3, float64 | 2,459.8 | 520.6 | 4.72× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,357.5 | 1,133.5 | 4.73× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,601.5 | 759.2 | 4.74× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,526.0 | 532.0 | 4.75× faster |
| vecdot | 3 elements | 737.6 | 155.3 | 4.75× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,971.4 | 414.6 | 4.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,620.5 | 550.5 | 4.76× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,654.0 | 556.5 | 4.77× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,445.0 | 511.0 | 4.78× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,291.7 | 269.4 | 4.79× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,910.0 | 5,195.0 | 4.79× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,605.5 | 542.0 | 4.81× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,642.0 | 549.5 | 4.81× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,619.0 | 544.5 | 4.81× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,468.5 | 512.5 | 4.82× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,822.0 | 791.2 | 4.83× faster |
| ones like | 1,024 elements | 1,440.7 | 298.0 | 4.83× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,028.0 | 626.0 | 4.84× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,499.0 | 516.5 | 4.84× faster |
| Output reuse: mean | 512 × 3, float64 | 11,368.4 | 2,349.3 | 4.84× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,645.5 | 546.5 | 4.84× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,524.5 | 521.5 | 4.84× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,687.0 | 554.5 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,618.5 | 540.0 | 4.85× faster |
| fabs | 1,024 elements | 1,815.3 | 373.4 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 545.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,995.0 | 1,027.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,484.5 | 510.5 | 4.87× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,775.0 | 570.0 | 4.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,945.0 | 1,015.5 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,634.5 | 540.5 | 4.87× faster |
| Arguments: std correction | 512 × 3, float64 | 29,483.6 | 6,041.3 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,841.5 | 581.5 | 4.89× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,792.9 | 571.3 | 4.89× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,686.5 | 547.5 | 4.91× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,630.0 | 535.5 | 4.91× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 965.5 | 196.5 | 4.91× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,085.5 | 1,035.0 | 4.91× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,472.0 | 503.0 | 4.91× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,607.5 | 734.0 | 4.91× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,983.4 | 6,099.7 | 4.92× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,851.3 | 6,072.8 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,606.0 | 530.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,678.5 | 544.5 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,538.5 | 516.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,802.0 | 568.0 | 4.93× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,369.0 | 1,898.7 | 4.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 547.0 | 4.94× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 978.0 | 198.0 | 4.94× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,824.0 | 976.5 | 4.94× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.5 | 546.5 | 4.94× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,589.5 | 524.0 | 4.94× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,615.0 | 528.5 | 4.95× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,582.0 | 521.5 | 4.95× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,682.0 | 541.5 | 4.95× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,575.5 | 519.5 | 4.96× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,569.0 | 517.5 | 4.96× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,742.0 | 552.0 | 4.97× faster |
| unique: return index | 512 elements | 14,732.8 | 2,965.1 | 4.97× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,620.5 | 527.0 | 4.97× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,188.5 | 239.0 | 4.97× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,641.5 | 531.0 | 4.97× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,692.5 | 541.0 | 4.98× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,329.5 | 267.0 | 4.98× faster |
| Output reuse: var | 512 × 3, float64 | 28,600.2 | 5,742.5 | 4.98× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,602.0 | 521.0 | 4.99× faster |
| Array method: mean | 1,024 elements | 2,252.4 | 450.7 | 5.00× faster |
| 2D vector subtraction | existing row, tuple as left operand | 746.7 | 149.4 | 5.00× faster |
| 2D vector subtraction | existing row, tuple as right operand | 734.4 | 146.7 | 5.01× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,705.5 | 539.5 | 5.01× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 998.0 | 199.0 | 5.02× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,539.0 | 506.0 | 5.02× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,626.0 | 523.0 | 5.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,234.0 | 245.0 | 5.04× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,703.0 | 536.5 | 5.04× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.5 | 516.0 | 5.04× faster |
| 2D vector addition | existing row, tuple as left operand | 756.8 | 150.1 | 5.04× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 738.4 | 146.1 | 5.05× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,178.0 | 233.0 | 5.06× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,629.5 | 518.5 | 5.07× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,179.5 | 232.0 | 5.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,546.5 | 500.5 | 5.09× faster |
| zeros like: dtype=bool | 8 elements | 1,030.9 | 202.6 | 5.09× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 762.6 | 149.8 | 5.09× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,724.8 | 534.1 | 5.10× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,460.0 | 482.0 | 5.10× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,577.5 | 504.5 | 5.11× faster |
| interp.unordered | 1,024 elements | 61,464.0 | 12,021.9 | 5.11× faster |
| Arguments: var correction | 512 × 3, float64 | 28,306.9 | 5,535.7 | 5.11× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,184.0 | 231.5 | 5.11× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,185.0 | 231.5 | 5.12× faster |
| radians | 1,024 elements | 1,760.9 | 343.9 | 5.12× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,606.5 | 508.5 | 5.13× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,693.0 | 524.5 | 5.13× faster |
| 3D vector subtraction | existing row, tuple as left operand | 772.9 | 150.5 | 5.14× faster |
| 2D vector addition | existing row, tuple as right operand | 746.2 | 145.3 | 5.14× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,167.5 | 227.0 | 5.14× faster |
| 3D vector addition | existing row, tuple as right operand | 753.4 | 146.3 | 5.15× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 731.3 | 142.0 | 5.15× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 755.6 | 146.6 | 5.15× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,509.5 | 486.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,774.0 | 536.5 | 5.17× faster |
| 3D vector addition | existing row, tuple as left operand | 783.2 | 151.4 | 5.17× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,764.1 | 534.2 | 5.17× faster |
| deg2rad | 1,024 elements | 1,756.5 | 339.3 | 5.18× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 761.6 | 147.1 | 5.18× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,626.5 | 507.0 | 5.18× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,326.5 | 256.0 | 5.18× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,747.1 | 5,544.5 | 5.18× faster |
| outer | 3 elements | 1,796.3 | 346.4 | 5.19× faster |
| Array protocol: repr | 1,024 int64 elements | 30,311.0 | 5,830.2 | 5.20× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 972.5 | 187.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,611.5 | 501.5 | 5.21× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,317.5 | 4,651.0 | 5.23× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 790.3 | 151.1 | 5.23× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,820.9 | 5,507.3 | 5.23× faster |
| searchsorted | 3 elements | 885.3 | 168.4 | 5.26× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,740.0 | 520.5 | 5.26× faster |
| 3D vector subtraction | existing row, tuple as right operand | 770.7 | 146.4 | 5.26× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,925.6 | 743.2 | 5.28× faster |
| Array method: sum | 3 elements | 556.0 | 105.1 | 5.29× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,406.1 | 453.3 | 5.31× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,730.5 | 513.5 | 5.32× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 979.0 | 184.0 | 5.32× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 783.2 | 147.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,721.0 | 509.5 | 5.34× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 977.5 | 182.5 | 5.36× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,308.0 | 243.5 | 5.37× faster |
| zeros like: dtype=bool | 512 elements | 1,077.8 | 200.2 | 5.38× faster |
| meshgrid | two 3-element vectors | 10,201.5 | 1,891.4 | 5.39× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,735.1 | 505.5 | 5.41× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 767.2 | 141.7 | 5.41× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 973.0 | 179.0 | 5.44× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,608.3 | 1,574.3 | 5.47× faster |
| integer operator.matmul | 3 elements, int64 | 784.1 | 143.2 | 5.48× faster |
| linspace | 1,024 elements | 5,497.1 | 996.5 | 5.52× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,240.5 | 224.0 | 5.54× faster |
| Array method: all | 3 elements | 992.2 | 178.8 | 5.55× faster |
| zeros like: dtype=int | 8 elements | 1,036.4 | 186.2 | 5.57× faster |
| array | 1,024 elements | 29,659.1 | 5,280.9 | 5.62× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,525.1 | 981.8 | 5.63× faster |
| around | 3 elements | 979.3 | 173.1 | 5.66× faster |
| argmin | 3 elements | 874.4 | 154.5 | 5.66× faster |
| argmax | 3 elements | 876.6 | 153.9 | 5.70× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,046.9 | 884.5 | 5.71× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,074.5 | 8,732.0 | 5.73× faster |
| zeros like: dtype=float | 8 elements | 1,068.5 | 186.2 | 5.74× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,528.0 | 439.5 | 5.75× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,071.6 | 11,627.8 | 5.77× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,760.5 | 477.0 | 5.79× faster |
| Arguments: interp period | 8 elements | 9,478.3 | 1,635.4 | 5.80× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,465.0 | 8,690.5 | 5.81× faster |
| argsort | 3 elements, non-monotonic | 1,201.5 | 206.1 | 5.83× faster |
| zeros like: dtype=int | 512 elements | 1,281.9 | 218.2 | 5.87× faster |
| zeros like: dtype=float | 512 elements | 1,292.0 | 219.7 | 5.88× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,065.1 | 11,517.7 | 5.91× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,597.5 | 439.5 | 5.91× faster |
| inner | 3 elements | 699.9 | 118.1 | 5.93× faster |
| sum | 1,024 elements | 1,560.8 | 260.8 | 5.98× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,817.0 | 463.5 | 6.08× faster |
| 2D vector cross product | pre-existing rows | 444.7 | 72.8 | 6.11× faster |
| interp.periodic | 3 elements | 9,201.7 | 1,497.3 | 6.15× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,977.4 | 482.2 | 6.17× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,428.8 | 9,885.7 | 6.21× faster |
| Array method: mean | 3 elements | 1,903.7 | 306.0 | 6.22× faster |
| hstack | 3 elements | 1,171.3 | 188.2 | 6.22× faster |
| isclose | 1,024 elements | 17,537.8 | 2,813.8 | 6.23× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,239.9 | 356.8 | 6.28× faster |
| operator.matmul | 3 elements | 835.3 | 133.0 | 6.28× faster |
| std | 1,024 elements | 11,071.2 | 1,756.0 | 6.30× faster |
| ptp | 3 elements | 1,988.0 | 307.6 | 6.46× faster |
| ones like | 3 elements | 1,066.6 | 164.9 | 6.47× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,681.9 | 9,678.3 | 6.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,907.5 | 599.0 | 6.52× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,142.0 | 2,006.6 | 6.55× faster |
| in-place right shift | 3 elements | 925.0 | 141.0 | 6.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,980.0 | 605.0 | 6.58× faster |
| in-place left shift | 3 elements | 953.5 | 144.0 | 6.62× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,230.5 | 939.3 | 6.63× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,098.5 | 616.0 | 6.65× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,662.4 | 400.1 | 6.65× faster |
| in-place bitwise or | 3 elements | 920.0 | 138.0 | 6.67× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,659.4 | 248.6 | 6.67× faster |
| in-place bitwise xor | 3 elements | 932.0 | 139.0 | 6.71× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,489.3 | 3,492.5 | 6.73× faster |
| in-place bitwise and | 3 elements | 939.0 | 139.0 | 6.76× faster |
| Output reuse: all | 512 × 3, float64 | 8,409.1 | 1,238.5 | 6.79× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,695.6 | 249.0 | 6.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,322.8 | 632.7 | 6.83× faster |
| zeros like | 1,024 elements | 1,222.2 | 177.8 | 6.87× faster |
| random.uniform | 3 elements | 1,692.8 | 244.6 | 6.92× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,233.4 | 178.1 | 6.93× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,912.4 | 271.0 | 7.06× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,847.5 | 5,210.1 | 7.07× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,410.5 | 339.0 | 7.11× faster |
| round | 3 elements | 913.4 | 127.3 | 7.18× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,732.0 | 379.5 | 7.20× faster |
| Output reuse: sum | 8 × 3, float64 | 1,951.9 | 270.8 | 7.21× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,504.4 | 617.5 | 7.29× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,808.6 | 247.3 | 7.31× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,461.0 | 336.0 | 7.32× faster |
| indices | 2 × 2 | 2,282.4 | 311.3 | 7.33× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,358.9 | 594.0 | 7.34× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,959.0 | 2,715.7 | 7.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,838.0 | 1,607.5 | 7.36× faster |
| tile | 1,024 elements | 3,054.7 | 414.7 | 7.37× faster |
| isneginf | 3 elements | 1,237.6 | 167.8 | 7.38× faster |
| allclose | 1,024 elements | 19,317.2 | 2,614.4 | 7.39× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,671.5 | 361.5 | 7.39× faster |
| clip | 3 elements | 1,701.8 | 230.2 | 7.39× faster |
| nansum | 1,024 elements, finite/NaN | 7,499.1 | 1,013.2 | 7.40× faster |
| cumsum | 3 elements | 1,347.9 | 182.0 | 7.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,646.0 | 2,104.5 | 7.43× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,271.5 | 439.5 | 7.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,528.0 | 339.5 | 7.45× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,381.5 | 315.5 | 7.55× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,538.3 | 203.5 | 7.56× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,573.5 | 339.5 | 7.58× faster |
| Arguments: unique options | 512 elements | 31,958.7 | 4,203.2 | 7.60× faster |
| ones | 3 elements | 815.9 | 107.1 | 7.62× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,141.0 | 3,946.0 | 7.64× faster |
| linspace: dtype=int64 | 8 samples | 5,824.7 | 762.1 | 7.64× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,813.0 | 367.0 | 7.66× faster |
| Output reuse: prod | 8 × 3, float64 | 1,883.6 | 244.4 | 7.71× faster |
| mean | 1,024 elements | 2,516.8 | 326.1 | 7.72× faster |
| zeros like | 3 elements | 904.8 | 117.2 | 7.72× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,662.0 | 214.5 | 7.75× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,443.5 | 573.4 | 7.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,732.0 | 350.0 | 7.81× faster |
| any | 3 elements | 1,686.2 | 215.2 | 7.84× faster |
| Output reuse: amin | 8 × 3, float64 | 2,128.6 | 270.4 | 7.87× faster |
| Output reuse: all | 8 × 3, float64 | 1,952.3 | 246.7 | 7.91× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,338.5 | 1,930.0 | 7.95× faster |
| dot | 3 elements | 537.7 | 67.5 | 7.97× faster |
| Output reuse: amax | 8 × 3, float64 | 2,134.9 | 267.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,558.0 | 318.5 | 8.03× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,682.5 | 333.0 | 8.06× faster |
| prod | 3 elements | 1,258.5 | 155.9 | 8.07× faster |
| Output reuse: amin | 512 × 3, float64 | 18,865.7 | 2,334.0 | 8.08× faster |
| 3D vector dot product | pre-existing rows | 544.9 | 67.3 | 8.10× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,444.0 | 301.5 | 8.11× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,409.5 | 3,997.5 | 8.11× faster |
| 2D vector dot product | pre-existing rows | 544.5 | 67.1 | 8.11× faster |
| Output reuse: any | 8 × 3, float64 | 1,976.1 | 239.1 | 8.26× faster |
| diagflat | 32 elements | 4,434.6 | 535.3 | 8.28× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,956.3 | 597.1 | 8.30× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,616.0 | 315.0 | 8.30× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,617.5 | 313.0 | 8.36× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,951.1 | 2,369.6 | 8.42× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,424.0 | 286.5 | 8.46× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,782.0 | 3,277.0 | 8.48× faster |
| Output reuse: amax | 512 × 3, float64 | 18,913.1 | 2,229.1 | 8.48× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,949.0 | 570.3 | 8.68× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,539.2 | 175.6 | 8.77× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,903.4 | 213.4 | 8.92× faster |
| determinant | 3 × 3 | 2,347.9 | 263.2 | 8.92× faster |
| unique: return index | 8 elements | 4,991.4 | 556.0 | 8.98× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,604.4 | 178.7 | 8.98× faster |
| diagflat | 3 elements | 3,935.1 | 435.5 | 9.04× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,177.1 | 2,326.0 | 9.10× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,078.6 | 557.8 | 9.10× faster |
| linalg.det | 3 × 3 | 2,409.4 | 263.5 | 9.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,562.7 | 2,238.5 | 9.19× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,668.2 | 2,232.8 | 9.26× faster |
| 3D vector squared length | pre-existing rows | 616.3 | 66.5 | 9.27× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,025.2 | 536.5 | 9.37× faster |
| squared length | 3 elements | 625.4 | 66.6 | 9.39× faster |
| isposinf | 3 elements | 1,588.7 | 168.0 | 9.46× faster |
| 2D vector squared length | pre-existing rows | 627.6 | 66.0 | 9.51× faster |
| Output reuse: prod | 512 × 3, float64 | 8,601.3 | 894.7 | 9.61× faster |
| cumprod | 3 elements | 1,322.8 | 136.1 | 9.72× faster |
| any | 1,024 elements | 2,104.2 | 215.2 | 9.78× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,077.6 | 924.0 | 9.82× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,696.0 | 172.6 | 9.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,345.5 | 1,561.5 | 9.83× faster |
| linspace: dtype=float64 | 8 samples | 5,009.7 | 508.0 | 9.86× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,832.1 | 185.7 | 9.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,316.0 | 1,532.5 | 9.99× faster |
| linspace: dtype=bool | 8 samples | 5,463.3 | 540.9 | 10.10× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,996.3 | 294.1 | 10.19× faster |
| Output reuse: any | 512 × 3, float64 | 7,583.5 | 738.9 | 10.26× faster |
| linspace: endpoint=False | 8 samples | 3,975.4 | 383.6 | 10.36× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,923.1 | 273.8 | 10.68× faster |
| amax | 3 elements | 1,272.7 | 118.8 | 10.71× faster |
| amin | 3 elements | 1,280.7 | 118.5 | 10.81× faster |
| sum | 3 elements | 1,306.1 | 119.1 | 10.97× faster |
| linspace: retstep=True | 8 samples | 4,700.8 | 416.7 | 11.28× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,076.5 | 1,313.0 | 11.48× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,205.8 | 192.0 | 11.49× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,980.9 | 345.7 | 11.52× faster |
| unravel index | 1,024 elements | 15,489.4 | 1,344.4 | 11.52× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,806.1 | 5,273.6 | 11.53× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,853.1 | 5,251.5 | 11.59× faster |
| nansum | 3 elements, finite/NaN | 3,442.2 | 294.5 | 11.69× faster |
| mean | 3 elements | 2,171.2 | 184.4 | 11.77× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,500.4 | 5,218.8 | 11.78× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,000.8 | 339.0 | 11.80× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,029.1 | 256.6 | 11.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,288.0 | 1,279.0 | 11.95× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,462.9 | 5,293.8 | 11.99× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,701.6 | 5,279.0 | 12.07× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,070.4 | 5,269.2 | 12.16× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,876.2 | 5,227.0 | 12.22× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,427.5 | 1,339.7 | 12.26× faster |
| tile | 3 elements | 2,388.8 | 192.4 | 12.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,591.0 | 1,013.5 | 12.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,728.0 | 1,001.0 | 12.72× faster |
| roll | 1,024 elements | 6,505.9 | 509.0 | 12.78× faster |
| distance | 3 elements | 1,606.5 | 121.2 | 13.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,714.5 | 955.0 | 13.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,923.5 | 970.5 | 13.32× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,063.2 | 4,643.9 | 13.36× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,939.9 | 218.7 | 13.44× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,768.0 | 4,585.8 | 13.47× faster |
| all | 3 elements | 1,743.0 | 129.1 | 13.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,937.5 | 365.5 | 13.51× faster |
| unique: axis=0, return counts | 512 × 2 | 195,259.1 | 14,451.4 | 13.51× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,381.2 | 4,616.8 | 13.51× faster |
| 2D vector distance | pre-existing rows | 1,635.9 | 120.9 | 13.53× faster |
| linalg.norm | 3 elements | 1,050.3 | 77.6 | 13.53× faster |
| 2D vector length (norm) | pre-existing rows | 1,043.6 | 77.1 | 13.54× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,245.8 | 4,570.6 | 13.62× faster |
| 3D vector distance | pre-existing rows | 1,653.4 | 121.2 | 13.64× faster |
| 3D vector squared distance | pre-existing rows | 1,067.0 | 77.7 | 13.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 71,555.9 | 5,204.2 | 13.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,053.0 | 1,019.5 | 13.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,863.5 | 1,001.0 | 13.85× faster |
| argwhere | 3 elements | 1,998.1 | 144.1 | 13.87× faster |
| 3D vector length (norm) | pre-existing rows | 1,082.8 | 77.7 | 13.94× faster |
| random.randint | 3 elements | 4,081.6 | 286.2 | 14.26× faster |
| 2D vector squared distance | pre-existing rows | 1,062.4 | 74.4 | 14.28× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 273,241.1 | 19,120.8 | 14.29× faster |
| squared distance | 3 elements | 1,084.7 | 75.6 | 14.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,749.5 | 958.0 | 14.35× faster |
| unique: axis=0, return index | 512 × 2 | 205,850.6 | 14,253.6 | 14.44× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,798.5 | 945.5 | 14.59× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,756.5 | 323.5 | 14.70× faster |
| Output reuse: mean | 8 × 3, float64 | 4,044.4 | 272.0 | 14.87× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,658.9 | 3,796.1 | 15.45× faster |
| roll | 3 elements | 5,759.1 | 370.6 | 15.54× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,309.4 | 14,744.6 | 15.55× faster |
| normalize | 3 elements | 1,855.8 | 117.2 | 15.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,057.5 | 748.5 | 16.11× faster |
| 2D vector normalization | pre-existing rows | 1,880.1 | 116.7 | 16.11× faster |
| 3D vector normalization | pre-existing rows | 1,881.3 | 116.5 | 16.15× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,710.8 | 167.3 | 16.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,350.5 | 757.0 | 16.32× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,212.1 | 189.1 | 16.99× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,053.0 | 698.0 | 17.27× faster |
| Output reuse: var | 8 × 3, float64 | 10,075.8 | 582.5 | 17.30× faster |
| linspace | 3 elements | 4,373.9 | 251.0 | 17.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,074.0 | 747.0 | 17.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,363.0 | 698.0 | 17.71× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,739.6 | 267.3 | 17.73× faster |
| nanmin | 3 elements, finite/NaN | 2,449.7 | 138.0 | 17.75× faster |
| nanmax | 3 elements, finite/NaN | 2,505.5 | 140.8 | 17.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,330.5 | 745.0 | 17.89× faster |
| unique: return counts | 8 elements | 8,813.3 | 491.6 | 17.93× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,001.4 | 811.3 | 18.49× faster |
| Output reuse: std | 8 × 3, float64 | 10,498.0 | 564.4 | 18.60× faster |
| Arguments: unique equal nan | 8 elements | 8,539.8 | 451.8 | 18.90× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,335.0 | 696.5 | 19.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,420.0 | 697.0 | 19.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,196.5 | 530.0 | 21.13× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,168.2 | 2,725.4 | 21.34× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,225.8 | 477.6 | 21.41× faster |
| Array protocol: contains | 3 int64 elements | 1,462.1 | 68.0 | 21.50× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,488.5 | 2,711.3 | 21.57× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,064.6 | 2,661.6 | 22.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,767.0 | 522.5 | 22.52× faster |
| Arguments: var correction | 8 × 3, float64 | 10,093.7 | 445.1 | 22.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,366.0 | 493.0 | 23.05× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,832.6 | 463.2 | 23.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,537.0 | 491.5 | 23.47× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,315.3 | 776.9 | 23.57× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,209.5 | 419.4 | 24.34× faster |
| Arguments: unique options | 8 elements | 18,081.4 | 739.0 | 24.47× faster |
| Arguments: std correction | 8 × 3, float64 | 10,605.7 | 431.1 | 24.60× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,739.1 | 422.0 | 25.45× faster |
| isclose | 3 elements | 13,197.9 | 506.0 | 26.08× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,171.5 | 498.5 | 26.42× faster |
| unique | 3 elements | 7,308.0 | 268.6 | 27.21× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,350.0 | 483.0 | 27.64× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,086.0 | 515.5 | 29.26× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,896.5 | 476.0 | 31.30× faster |
| std | 3 elements | 9,330.3 | 278.8 | 33.47× faster |
| allclose | 3 elements | 14,922.6 | 350.7 | 42.55× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,658.7 | 887.2 | 48.08× faster |
| unique: axis=0, return index | 8 × 2 | 33,051.7 | 684.9 | 48.26× faster |
| unique: axis=0, return counts | 8 × 2 | 39,058.0 | 661.0 | 59.09× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,208.8 | 863.9 | 60.43× faster |
| cross | 3 elements | 14,838.5 | 127.2 | 116.65× faster |
| 3D vector cross product | pre-existing rows | 15,038.8 | 127.3 | 118.14× faster |
| Array protocol: repr | 3 int64 elements | 19,479.5 | 100.0 | 194.79× faster |
| coplanar | 4 points | 20,603.2 | 68.8 | 299.47× faster |
| coplanar | 1,024 points | 1,091,805.7 | 1,703.4 | 640.96× faster |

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
